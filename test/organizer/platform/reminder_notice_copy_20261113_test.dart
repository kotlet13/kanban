import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kanban/organizer/domain/notification_models.dart';
import 'package:kanban/organizer/platform/flutter_notification_scheduler.dart';
import 'package:kanban/organizer/platform/local_notification_scheduler.dart';
import 'package:kanban/organizer/platform/reminder_notice_copy.dart';
import 'package:kanban/organizer/platform/remote_push/system_push_display.dart';
import 'package:timezone/timezone.dart' as tz;

const _server = '11111111-1111-4111-a111-111111111111';
const _account = '22222222-2222-4222-a222-222222222222';
const _privateTitle = 'PRIVATE_TASK_TITLE_SENTINEL';
const _privateBody = 'PRIVATE_FINANCIAL_AMOUNT_SENTINEL';
const _channel = MethodChannel('dexterous.com/flutter/local_notifications');
const _reference = {
  'type': 'familyhub.inbox.v1',
  'serverId': _server,
  'accountId': _account,
  'notificationId': '131',
};

Map<String, Object?> _data(String language) => {
  ..._reference,
  'displayVersion': '2',
  'title': _privateTitle,
  'body': _privateBody,
  'language': language,
  'sound': '1',
  'eventKind': 'reminder.due',
};

ReminderPlan _plan({
  String type = 'task',
  String reason = 'task_due',
  int? offset,
  bool snoozed = false,
  DateTime? at,
  List<NotificationRecordTarget>? records,
}) => ReminderPlan(
  stableKey: 'synthetic-reminder',
  scheduledAt: at ?? DateTime.utc(2030, 1, 4, 15),
  target: NotificationTarget(
    localSpaceId: 'synthetic-home',
    records:
        records ?? [NotificationRecordTarget(type: type, recordId: 'record')],
  ),
  reason: reason,
  deadlineOffsetMinutes: offset,
  isSnoozed: snoozed,
);

void _registerPlatform(TargetPlatform platform) {
  debugDefaultTargetPlatformOverride = platform;
  switch (platform) {
    case TargetPlatform.iOS:
      IOSFlutterLocalNotificationsPlugin.registerWith();
    case TargetPlatform.macOS:
      MacOSFlutterLocalNotificationsPlugin.registerWith();
    default:
      AndroidFlutterLocalNotificationsPlugin.registerWith();
  }
  addTearDown(() => debugDefaultTargetPlatformOverride = null);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final fixture =
      jsonDecode(
            File(
              'server/tests/fixtures/reminder-presentation-v1.json',
            ).readAsStringSync(),
          )
          as Map<String, dynamic>;
  final kinds = (fixture['kinds'] as List).cast<Map<String, dynamic>>();

  for (final language in ['sl', 'en']) {
    test(
      '$language local and remote reminder copy obey the shared contract',
      () {
        expect(fixture['version'], 1);
        final copy = ReminderNoticeCopy(language);
        expect(
          copy.titles.keys.toSet(),
          kinds.map((row) => row['kind']).toSet(),
        );
        expect(copy.body, fixture['body'][language]);
        for (final row in kinds) {
          expect(copy.title(row['kind']), row[language]);
          final message = SystemPushMessage.tryParse({
            ..._data(language),
            'reminderKind': row['kind'],
          })!;
          expect(
            message.title,
            row['remote'] == true
                ? row[language]
                : fixture['fallback'][language],
          );
          expect(message.body, fixture['body'][language]);
          expect(
            '${message.title} ${message.body}',
            isNot(contains('SENTINEL')),
          );
        }
      },
    );
  }

  test(
    'local deadline, advance, event and finance meanings match source plans',
    () {
      for (final offset in [null, 0]) {
        expect(
          ReminderNoticeCopy.kindForPlan(_plan(offset: offset)),
          'task_due',
        );
      }
      for (final offset in [60, 1440]) {
        expect(
          ReminderNoticeCopy.kindForPlan(_plan(offset: offset)),
          'task_before_due',
        );
      }
      for (final offset in [-1, 15, 100000]) {
        expect(ReminderNoticeCopy.kindForPlan(_plan(offset: offset)), 'task');
      }
      expect(
        ReminderNoticeCopy.kindForPlan(
          _plan(type: 'event', reason: 'event_start'),
        ),
        'event_start',
      );
      for (final type in ['financeEntry', 'personalFinanceEntry']) {
        for (final reason in ['salary_check', 'income_check', 'finance_due']) {
          expect(
            ReminderNoticeCopy.kindForPlan(_plan(type: type, reason: reason)),
            'finance',
          );
        }
      }
      for (final plan in [
        _plan(type: 'event'),
        _plan(reason: 'event_start'),
        _plan(reason: 'task_due $_privateTitle'),
        _plan(type: 'task', reason: 'finance_due'),
        _plan(records: const []),
        _plan(
          records: const [
            NotificationRecordTarget(type: 'task', recordId: 'one'),
            NotificationRecordTarget(type: 'task', recordId: 'two'),
          ],
        ),
      ]) {
        expect(ReminderNoticeCopy.kindForPlan(plan), isNull);
        expect(
          ReminderNoticeCopy('sl').title(ReminderNoticeCopy.kindForPlan(plan)),
          'Opomnik',
        );
      }
      for (final offset in [null, 0, 60, 1440]) {
        final plan = _plan(offset: offset, snoozed: true);
        expect(ReminderNoticeCopy.kindForPlan(plan), 'snoozed');
        expect(
          ReminderNoticeCopy('sl').title(ReminderNoticeCopy.kindForPlan(plan)),
          'Odloženi opomnik',
        );
      }
    },
  );

  test(
    'missing or malformed remote hints stay generic and cannot relabel other events',
    () {
      for (final language in ['sl', 'en']) {
        expect(
          SystemPushMessage.tryParse(_data(language))!.title,
          fixture['fallback'][language],
        );
        for (final hint in <Object?>[
          null,
          '',
          60,
          true,
          ['task_due'],
          {'kind': 'task_due'},
          'task_due $_privateTitle',
          'crypto2.task_due',
          'TASK_DUE',
          'event_start',
          'snoozed',
        ]) {
          final message = SystemPushMessage.tryParse({
            ..._data(language),
            'reminderKind': hint,
          })!;
          expect(message.title, fixture['fallback'][language]);
          expect(
            '${message.title} ${message.body}',
            isNot(contains('SENTINEL')),
          );
        }
        final ordinary = SystemPushMessage.tryParse({
          ..._data(language),
          'eventKind': 'task.assigned',
          'reminderKind': 'task_due',
        })!;
        expect(
          ordinary.title,
          language == 'sl'
              ? 'Dodeljeno vam je opravilo'
              : 'Task assigned to you',
        );
        final unknown = SystemPushMessage.tryParse({
          ..._data(language),
          'eventKind': null,
          'reminderKind': 'task_due',
        })!;
        expect(
          unknown.title,
          language == 'sl' ? 'Novo obvestilo' : 'New notification',
        );
      }
    },
  );

  test(
    'all remote reminder variants retain exact routing payload and notification IDs',
    () {
      final baseline = SystemPushMessage.tryParse(_data('sl'))!;
      for (final row in kinds) {
        final data = {
          ..._data('en'),
          'reminderKind': row['kind'],
          'targetId': 'untrusted-record',
          'scopeId': 'untrusted-space',
          'serverUrl': 'https://untrusted.invalid',
        };
        final message = SystemPushMessage.tryParse(data)!;
        expect(SystemPushMessage.referenceData(data), _reference);
        expect(message.reference.toData(), _reference);
        expect(message.id, baseline.id);
        expect(message.summaryId, baseline.summaryId);
        expect(message.groupKey, baseline.groupKey);
        for (final summary in [false, true]) {
          expect(jsonDecode(message.payload(summary: summary)), {
            'type': 'familyhub.system.v2',
            'reference': _reference,
            'summary': summary,
          });
        }
      }
    },
  );

  for (final language in ['sl', 'en']) {
    test(
      '$language mixed local and remote summaries keep only known titles',
      () {
        final current = SystemPushMessage.tryParse({
          ..._data(language),
          'reminderKind': 'task_before_due',
        })!;
        final group = SystemPushGroup(current, [
          ActiveNotification(
            id: 1,
            groupKey: current.groupKey,
            title: 'Task due',
            body: _privateBody,
          ),
          ActiveNotification(
            id: 2,
            groupKey: current.groupKey,
            title: 'Odloženi opomnik',
            body: _privateBody,
          ),
          ActiveNotification(
            id: 3,
            groupKey: current.groupKey,
            title: 'Event starting',
            body: _privateBody,
          ),
          ActiveNotification(
            id: 4,
            groupKey: current.groupKey,
            title: 'Opomnik',
          ),
          ActiveNotification(
            id: 5,
            groupKey: current.groupKey,
            title: 'Jivie',
            body: 'V aplikaciji Jivie imate opomnik.',
          ),
          ActiveNotification(
            id: 6,
            groupKey: current.groupKey,
            title: 'Task due · $_privateTitle',
          ),
          ActiveNotification(
            id: current.id,
            groupKey: current.groupKey,
            title: 'Duplicate',
          ),
          ActiveNotification(
            id: current.summaryId,
            groupKey: current.groupKey,
            title: 'Summary',
          ),
          const ActiveNotification(
            id: 7,
            groupKey: 'another-account',
            title: _privateTitle,
          ),
        ]);
        expect(
          group.lines,
          language == 'sl'
              ? [
                  'Rok opravila',
                  'Odloženi opomnik',
                  'Začetek dogodka',
                  'Opomnik',
                  'Novo obvestilo',
                  'Novo obvestilo',
                  'Opomnik pred rokom opravila',
                ]
              : [
                  'Task due',
                  'Snoozed reminder',
                  'Event starting',
                  'Reminder',
                  'New notification',
                  'New notification',
                  'Task due soon',
                ],
        );
        expect(group.count, 7);
        expect(group.lines.join(), isNot(contains('SENTINEL')));
      },
    );
  }

  for (final platform in [
    TargetPlatform.android,
    TargetPlatform.iOS,
    TargetPlatform.macOS,
  ]) {
    test(
      '$platform native scheduling receives fixed reminder copy and unchanged timing, payload and sound',
      () async {
        _registerPlatform(platform);
        final calls = <Map<dynamic, dynamic>>[];
        final messenger =
            TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
        messenger.setMockMethodCallHandler(_channel, (call) async {
          if (call.method == 'zonedSchedule') calls.add(call.arguments as Map);
          if (call.method == 'initialize') return true;
          return null;
        });
        addTearDown(() => messenger.setMockMethodCallHandler(_channel, null));
        final scheduler = FlutterNotificationScheduler();
        await scheduler.initialize((_) {});
        tz.setLocalLocation(tz.getLocation('Europe/Ljubljana'));
        final at = DateTime.now().toUtc().add(const Duration(days: 2));
        final scenarios = [
          (_plan(at: at), 'task_due'),
          (_plan(at: at, offset: 0), 'task_due'),
          (_plan(at: at, offset: 60), 'task_before_due'),
          (_plan(at: at, offset: 1440), 'task_before_due'),
          (_plan(at: at, offset: 60, snoozed: true), 'snoozed'),
          (_plan(at: at, type: 'event', reason: 'event_start'), 'event_start'),
          (
            _plan(at: at, type: 'financeEntry', reason: 'finance_due'),
            'finance',
          ),
          (
            _plan(at: at, type: 'personalFinanceEntry', reason: 'salary_check'),
            'finance',
          ),
          (_plan(at: at, reason: 'unknown'), null),
        ];
        var index = 0;
        for (final language in ['sl', 'en']) {
          for (final scenario in scenarios) {
            final id = ++index;
            final plan = scenario.$1;
            final payload = jsonEncode(plan.target.toJson());
            final sound = id.isEven;
            await scheduler.schedule(
              id,
              LocalNotificationRequest(
                plan: plan,
                title: _privateTitle,
                body: _privateBody,
                languageCode: language,
                sound: sound,
              ),
              payload,
            );
            final call = calls.last;
            expect(call['id'], id);
            final expected = scenario.$2 == null
                ? fixture['fallback'][language]
                : kinds.singleWhere(
                    (row) => row['kind'] == scenario.$2,
                  )[language];
            expect(call['title'], expected);
            expect(call['body'], fixture['body'][language]);
            expect(call['payload'], payload);
            expect(call['timeZoneName'], 'Europe/Ljubljana');
            expect(
              DateTime.parse(
                call['scheduledDateTimeISO8601'] as String,
              ).toUtc(),
              at,
            );
            expect(call.toString(), isNot(contains('SENTINEL')));
            final specifics = call['platformSpecifics'] as Map;
            if (platform == TargetPlatform.android) {
              expect(
                specifics['channelId'],
                sound ? 'reminders_sound_v1' : 'reminders_quiet_v1',
              );
              expect(specifics['playSound'], sound);
              expect(specifics['enableVibration'], sound);
              expect(specifics['scheduleMode'], 'inexactAllowWhileIdle');
              expect(specifics['groupKey'], 'jivie.local.synthetic-home');
            } else {
              expect(specifics['presentSound'], sound);
              expect(specifics['presentAlert'], true);
              expect(specifics['presentBadge'], false);
              expect(
                specifics['threadIdentifier'],
                'jivie.local.synthetic-home',
              );
            }
          }
        }
        expect(calls, hasLength(18));
      },
    );
  }

  test(
    'Android actual remote display passes the reminder subtype and keeps click reference',
    () async {
      _registerPlatform(TargetPlatform.android);
      final calls = <MethodCall>[];
      final messenger =
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      messenger.setMockMethodCallHandler(_channel, (call) async {
        calls.add(call);
        if (call.method == 'initialize') return true;
        if (call.method == 'getActiveNotifications') {
          return <Map<String, Object?>>[];
        }
        return null;
      });
      addTearDown(() => messenger.setMockMethodCallHandler(_channel, null));
      await displaySystemPush({..._data('sl'), 'reminderKind': 'task'});
      final shown =
          calls.singleWhere((call) => call.method == 'show').arguments as Map;
      expect(shown['title'], 'Opomnik za opravilo');
      expect(shown['body'], fixture['body']['sl']);
      expect(jsonDecode(shown['payload'] as String), {
        'type': 'familyhub.system.v2',
        'reference': _reference,
        'summary': false,
      });
      expect(shown.toString(), isNot(contains('SENTINEL')));
    },
  );
}
