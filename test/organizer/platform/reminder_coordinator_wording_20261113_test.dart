import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kanban/l10n/app_localizations.dart';
import 'package:kanban/organizer/domain/organizer_models.dart';
import 'package:kanban/organizer/platform/notification_coordinator.dart';
import 'package:kanban/organizer/platform/notification_providers.dart';
import 'package:kanban/organizer/state/collaboration_provider.dart';
import 'package:kanban/organizer/state/notification_local_spaces_provider.dart';
import 'package:kanban/organizer/state/reminder_snooze_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/local_vault_test_overrides.dart';
import 'local_notification_adapter_test.dart' show FakeScheduler;

class _EmptyCollaboration extends CollaborationController {
  @override
  Future<CollaborationState> build() async => CollaborationState();
}

void main() {
  testWidgets(
    'coordinator passes distinct reminder copy through real adapter with exact plans and click targets',
    (tester) async {
      SharedPreferences.setMockInitialValues({
        'organizer_local_reminders_enabled_v1': true,
        'organizer_local_reminders_sound_v1': false,
      });
      final now = DateTime.now().toUtc();
      final due = now.add(const Duration(days: 2));
      final scheduler = FakeScheduler();
      final plans = [
        for (final kind in ['due', 'before', 'snoozed'])
          ReminderPlan(
            stableKey: 'personal:task:$kind:due',
            scheduledAt: switch (kind) {
              'before' => due.subtract(const Duration(hours: 1)),
              'snoozed' => now.add(const Duration(hours: 2)),
              _ => due,
            },
            target: NotificationTarget(
              records: [NotificationRecordTarget(type: 'task', recordId: kind)],
            ),
            reason: 'task_due',
            deadlineOffsetMinutes: kind == 'due' ? null : 60,
            isSnoozed: kind == 'snoozed',
          ),
      ];
      final snapshot = OrganizerSnapshot(
        tasks: [
          for (final plan in plans)
            LocalTask(
              id: plan.target.records.single.recordId,
              title: 'PRIVATE_TASK_TITLE_SENTINEL',
              notes: 'PRIVATE_NOTES_SENTINEL',
              projectId: null,
              dueAt: due,
              isCompleted: false,
              createdAt: now,
              updatedAt: now,
            ),
        ],
      );
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            localVaultTestPreferencesOverride(),
            collaborationProvider.overrideWith(_EmptyCollaboration.new),
            notificationLocalSnapshotsProvider.overrideWith(
              (ref) async => [snapshot],
            ),
            effectiveReminderPlansProvider.overrideWith((ref) async => plans),
            localNotificationSchedulerProvider.overrideWithValue(scheduler),
          ],
          child: MaterialApp(
            locale: const Locale('sl'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const LocalNotificationCoordinator(
              child: Scaffold(body: Text('coordinator ready')),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(scheduler.pending, hasLength(3));
      expect(scheduler.scheduled, hasLength(3));
      final expectedTitles = {
        'due': 'Rok opravila',
        'before': 'Opomnik pred rokom opravila',
        'snoozed': 'Odloženi opomnik',
      };
      final container = ProviderScope.containerOf(
        tester.element(find.text('coordinator ready')),
      );
      for (final scheduled in scheduler.scheduled.entries) {
        final request = scheduled.value;
        final original = plans.singleWhere(
          (plan) => plan.stableKey == request.plan.stableKey,
        );
        final recordId = original.target.records.single.recordId;
        expect(identical(request.plan, original), isTrue);
        expect(request.title, expectedTitles[recordId]);
        expect(request.body, 'Odprite Jivie za ogled podrobnosti.');
        expect(request.languageCode, 'sl');
        expect(request.sound, isFalse);
        expect(request.plan.scheduledAt, original.scheduledAt);
        final payload = scheduler.payloads[scheduled.key]!;
        expect(jsonDecode(payload), original.target.toJson());
        expect(
          '${request.title} ${request.body} $payload',
          isNot(contains('SENTINEL')),
        );
        scheduler.onOpen!(payload);
        expect(
          container.read(notificationLaunchTargetProvider)?.toJson(),
          original.target.toJson(),
        );
      }
      expect(
        container.read(localNotificationDeviceStatusProvider).hasError,
        isFalse,
      );
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump();
    },
  );
}
