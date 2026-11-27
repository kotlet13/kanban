import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:kanban/organizer/data/local_vault_preferences.dart';
import 'package:kanban/organizer/domain/notification_models.dart';
import 'package:kanban/organizer/platform/local_notification_adapter.dart';
import 'package:kanban/organizer/platform/local_notification_scheduler.dart';
import 'package:kanban/organizer/platform/reminder_notice_copy.dart';

const _key = 'organizer_notification_ids_v1';
const _grouping = 'darwin-shared-thread-sha256-v1';
final _now = DateTime.utc(2026, 11, 13, 12);

class _Scheduler implements LocalNotificationScheduler {
  final pending = <int>{};
  final presented = <int>{};
  final cancelled = <int>[];
  final scheduled = <(int, LocalNotificationRequest, String)>[];
  int clears = 0;
  @override
  bool get supported => true;
  @override
  bool get inexact => true;
  @override
  Future<String?> initialize(void Function(String) onOpen) async => null;
  @override
  Future<LocalNotificationPermission> permissionStatus() async =>
      LocalNotificationPermission.granted;
  @override
  Future<LocalNotificationPermission> requestPermission() => permissionStatus();
  @override
  Future<String> refreshTimezone() async => 'Europe/Ljubljana';
  @override
  Future<Set<int>> pendingIds() async => {...pending};
  @override
  Future<void> clearPresentedAndPending() async {
    clears++;
    pending.clear();
    presented.clear();
  }

  @override
  Future<void> cancel(int id) async {
    cancelled.add(id);
    pending.remove(id);
    presented.remove(id);
  }

  @override
  Future<void> schedule(
    int id,
    LocalNotificationRequest request,
    String payload,
  ) async {
    pending.add(id);
    scheduled.add((id, request, payload));
  }
}

LocalNotificationRequest _request(
  int index,
  DateTime at, {
  String language = 'sl',
  bool shared = false,
  String? title,
  String? body,
}) {
  final plan = ReminderPlan(
    stableKey: 'task:$index',
    scheduledAt: at,
    reason: 'task_due',
    target: NotificationTarget(
      serverUrl: shared ? 'https://synthetic.invalid' : null,
      serverId: shared ? 'server' : null,
      accountId: shared ? 'account' : null,
      scopeId: shared ? 'scope' : null,
      records: [
        NotificationRecordTarget(type: 'task', recordId: 'task-$index'),
      ],
    ),
  );
  final copy = ReminderNoticeCopy(language);
  return LocalNotificationRequest(
    plan: plan,
    title: title ?? copy.title(ReminderNoticeCopy.kindForPlan(plan)),
    body: body ?? copy.body,
    languageCode: language,
  );
}

List<Object?> _legacyFields(LocalNotificationRequest request) => [
  request.plan.scheduledAt.toUtc().toIso8601String(),
  'Europe/Ljubljana',
  'Jivie',
  request.languageCode == 'en'
      ? 'You have a reminder in Jivie.'
      : 'V aplikaciji Jivie imate opomnik.',
  request.sound,
  request.languageCode,
  jsonEncode(request.plan.target.toJson()),
];

Future<SharedPreferences> _seed(
  List<LocalNotificationRequest> requests, {
  List<Object?> Function(List<Object?>)? alter,
}) async {
  SharedPreferences.setMockInitialValues({
    _key: jsonEncode({
      'presentationVersion': 3,
      'nextId': 50,
      'ids': {
        for (var i = 0; i < requests.length; i++)
          requests[i].plan.stableKey: 21 + i,
      },
      'fingerprints': {
        for (final request in requests)
          request.plan.stableKey: jsonEncode(
            alter?.call(_legacyFields(request)) ?? _legacyFields(request),
          ),
      },
    }),
  });
  return SharedPreferences.getInstance();
}

LocalNotificationAdapter _adapter(
  SharedPreferences prefs,
  _Scheduler scheduler,
) => LocalNotificationAdapter(
  scheduler: scheduler,
  preferences: TestLocalVaultPreferences(prefs),
  now: () => _now,
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  for (final language in ['sl', 'en']) {
    test(
      '$language upgrade replaces only future copy and retains past across restart',
      () async {
        final requests = [
          _request(1, _now.add(const Duration(hours: 1)), language: language),
          _request(
            2,
            _now.subtract(const Duration(minutes: 1)),
            language: language,
          ),
          _request(
            3,
            _now.subtract(const Duration(minutes: 2)),
            language: language,
          ),
        ];
        final prefs = await _seed(requests);
        final before = jsonDecode(prefs.getString(_key)!) as Map;
        final scheduler = _Scheduler()
          ..pending.addAll([21, 22])
          ..presented.addAll([23, 99]);
        final adapter = _adapter(prefs, scheduler);
        await adapter.initialize((_) {});
        await adapter.reconcile(requests);
        expect(scheduler.clears, 0);
        expect(scheduler.cancelled, [21]);
        expect(scheduler.pending, {21, 22});
        expect(scheduler.presented, {23, 99});
        expect(scheduler.scheduled, hasLength(1));
        expect(scheduler.scheduled.single.$1, 21);
        expect(scheduler.scheduled.single.$2.title, requests.first.title);
        expect(
          jsonDecode(scheduler.scheduled.single.$3),
          requests.first.plan.target.toJson(),
        );
        final after = jsonDecode(prefs.getString(_key)!) as Map;
        expect(after['presentationVersion'], 3);
        expect(after['ids'], before['ids']);
        expect(
          after['fingerprints']['task:1'],
          isNot(before['fingerprints']['task:1']),
        );
        expect(
          after['fingerprints']['task:2'],
          before['fingerprints']['task:2'],
        );
        expect(
          after['fingerprints']['task:3'],
          before['fingerprints']['task:3'],
        );
        final reopened = _adapter(prefs, scheduler);
        await reopened.initialize((_) {});
        await reopened.reconcile(requests);
        expect(scheduler.scheduled, hasLength(1));
        expect(scheduler.cancelled, [21]);
        expect(scheduler.clears, 0);
        await reopened.cancelAll();
        expect(scheduler.cancelled.toSet(), {21, 22, 23});
        expect(scheduler.presented, {99});
      },
    );
  }

  for (final previousGrouping in [false, true]) {
    test(
      'Darwin past safe copy survives with previous grouping=$previousGrouping',
      () async {
        debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
        addTearDown(() => debugDefaultTargetPlatformOverride = null);
        final request = _request(
          1,
          _now.subtract(const Duration(minutes: 1)),
          shared: true,
        );
        final prefs = await _seed([
          request,
        ], alter: (fields) => [...fields, if (previousGrouping) _grouping]);
        final before = prefs.getString(_key);
        final scheduler = _Scheduler()..pending.add(21);
        final adapter = _adapter(prefs, scheduler);
        await adapter.initialize((_) {});
        await adapter.reconcile([request]);
        expect(scheduler.pending, {21});
        expect(scheduler.cancelled, isEmpty);
        expect(scheduler.scheduled, isEmpty);
        expect(scheduler.clears, 0);
        expect(prefs.getString(_key), before);
      },
    );
  }

  final changes = <String, List<Object?> Function(List<Object?>)>{
    'changed date': (fields) =>
        fields..[0] = _now.subtract(const Duration(hours: 1)).toIso8601String(),
    'invalid timezone': (fields) => fields..[1] = 12,
    'changed sound': (fields) => fields..[4] = false,
    'changed language': (fields) => fields..[5] = 'en',
    'changed exact target': (fields) => fields
      ..[6] = jsonEncode({
        'records': [
          {'type': 'task', 'recordId': 'other-task'},
        ],
      }),
    'private old title': (fields) => fields..[2] = 'PRIVATE_TASK_TITLE',
    'private old body': (fields) => fields..[3] = 'PRIVATE_FINANCE_AMOUNT',
    'unrecognized suffix': (fields) => [...fields, 'unknown-migration'],
  };
  for (final change in changes.entries) {
    test('past copy retention rejects ${change.key}', () async {
      final request = _request(1, _now.subtract(const Duration(minutes: 1)));
      final prefs = await _seed([request], alter: change.value);
      final scheduler = _Scheduler()
        ..pending.add(21)
        ..presented.add(21);
      final adapter = _adapter(prefs, scheduler);
      await adapter.initialize((_) {});
      await adapter.reconcile([request]);
      expect(scheduler.cancelled, [21]);
      expect(scheduler.pending, isEmpty);
      expect(scheduler.presented, isEmpty);
      expect(scheduler.scheduled, isEmpty);
      expect((jsonDecode(prefs.getString(_key)!) as Map)['ids'], isEmpty);
      expect(scheduler.clears, 0);
    });
  }

  for (final privateField in ['title', 'body']) {
    test('past copy retention rejects arbitrary new $privateField', () async {
      final request = _request(
        1,
        _now.subtract(const Duration(minutes: 1)),
        title: privateField == 'title' ? 'PRIVATE_TASK_TITLE' : null,
        body: privateField == 'body' ? 'PRIVATE_FINANCE_AMOUNT' : null,
      );
      final prefs = await _seed([request]);
      final scheduler = _Scheduler()..pending.add(21);
      final adapter = _adapter(prefs, scheduler);
      await adapter.initialize((_) {});
      await adapter.reconcile([request]);
      expect(scheduler.cancelled, [21]);
      expect(scheduler.scheduled, isEmpty);
    });
  }
}
