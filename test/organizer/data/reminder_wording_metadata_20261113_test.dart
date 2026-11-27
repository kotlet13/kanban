import 'dart:convert';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kanban/organizer/data/collaboration_database.dart';
import 'package:kanban/organizer/data/organizer_repository.dart';
import 'package:kanban/organizer/data/reminder_snooze_store.dart';
import 'package:kanban/organizer/data/sqlite_organizer_storage.dart';
import 'package:kanban/organizer/domain/collaboration_models.dart';
import 'package:kanban/organizer/domain/organizer_projections.dart';
import 'package:kanban/organizer/platform/reminder_notice_copy.dart';

void main() {
  final now = DateTime.utc(2026, 11, 13, 10);
  final due = now.add(const Duration(days: 3));
  late CollaborationDatabase database;
  late OrganizerRepository repository;
  late ReminderSnoozeStore store;

  List<ReminderPlan> plans() => desiredReminderPlans(
    personal: repository.snapshot,
    shared: CollaborationState(),
  );

  setUp(() async {
    database = CollaborationDatabase(NativeDatabase.memory());
    final storage = SqliteOrganizerStorage(database);
    await storage.initialize();
    repository = OrganizerRepository(storage, clock: () => now);
    await repository.initialize();
    await repository.createProject(title: 'PRIVATE_PROJECT');
    await repository.createTask(
      projectId: repository.snapshot.projects.single.id,
      title: 'PRIVATE_TASK',
      dueAt: due,
    );
    store = ReminderSnoozeStore(database, clock: () => now);
  });
  tearDown(() async {
    await repository.close();
    await database.close();
  });

  for (final offset in [0, 60, 1440]) {
    test(
      'SQLite offset $offset changes copy without changing schedule identity',
      () async {
        final original = plans().single;
        final before = repository.snapshot.toJson();
        await store.setDeadlineOffset(
          original,
          offset,
          stillCurrent: () => true,
        );
        final resolved = (await store.resolveDeadlineOffsets(plans())).single;
        expect(resolved.scheduledAt, due.subtract(Duration(minutes: offset)));
        expect(resolved.deadlineOffsetMinutes, offset);
        expect(resolved.stableKey, original.stableKey);
        expect(resolved.target.toJson(), original.target.toJson());
        expect(resolved.reason, original.reason);
        expect(repository.snapshot.toJson(), before);
        expect(
          ReminderNoticeCopy(
            'sl',
          ).title(ReminderNoticeCopy.kindForPlan(resolved)),
          offset == 0 ? 'Rok opravila' : 'Opomnik pred rokom opravila',
        );
        final restarted = ReminderSnoozeStore(database, clock: () => now);
        final again = (await restarted.resolveDeadlineOffsets(plans())).single;
        expect(again.deadlineOffsetMinutes, offset);
        expect(again.scheduledAt, resolved.scheduledAt);
        final rows = await database.rows(
          'SELECT value FROM local_meta WHERE name LIKE ?',
          ['${ReminderSnoozeStore.deadlinePrefix}%'],
        );
        expect(rows, hasLength(1));
        expect(jsonDecode(rows.single['value'] as String).keys.toSet(), {
          'createdAt',
          'offsetMinutes',
          'enabled',
          'lastRemindAt',
        });
        expect(rows.toString(), isNot(contains('PRIVATE_')));
      },
    );
  }

  test(
    'pre-upgrade snooze signature survives new presentation metadata',
    () async {
      final original = plans().single;
      await store.setDeadlineOffset(original, 60, stillCurrent: () => true);
      final resolved = (await store.resolveDeadlineOffsets(plans())).single;
      final oldPlan = ReminderPlan(
        stableKey: resolved.stableKey,
        scheduledAt: resolved.scheduledAt,
        target: resolved.target,
        reason: resolved.reason,
      );
      expect(
        ReminderSnoozeStore.signature(oldPlan),
        ReminderSnoozeStore.signature(resolved),
      );
      final until = due.add(const Duration(hours: 1));
      await store.snooze(oldPlan, until, stillCurrent: () => true);
      final before = await database.rows(
        'SELECT name,value FROM local_meta WHERE name LIKE ?',
        ['${ReminderSnoozeStore.prefix}%'],
      );
      final effective = (await ReminderSnoozeStore(
        database,
        clock: () => now,
      ).resolve([resolved])).single;
      expect(effective.scheduledAt, until);
      expect(effective.isSnoozed, isTrue);
      expect(effective.deadlineOffsetMinutes, 60);
      expect(effective.target.toJson(), resolved.target.toJson());
      expect(ReminderNoticeCopy.kindForPlan(effective), 'snoozed');
      expect(
        ReminderNoticeCopy(
          'sl',
        ).title(ReminderNoticeCopy.kindForPlan(effective)),
        'Odloženi opomnik',
      );
      expect(
        await database.rows(
          'SELECT name,value FROM local_meta WHERE name LIKE ?',
          ['${ReminderSnoozeStore.prefix}%'],
        ),
        before,
      );
    },
  );
}
