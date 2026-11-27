import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kanban/organizer/platform/remote_push/push_notice_copy.dart';
import 'package:kanban/organizer/platform/remote_push/system_push_display.dart';

const _server = '11111111-1111-4111-a111-111111111111';
const _account = '22222222-2222-4222-a222-222222222222';
const _privateTitle = 'PRIVATE_TASK_TITLE_SENTINEL';
const _privateBody = 'PRIVATE_FINANCE_AMOUNT_AND_BODY_SENTINEL';
const _channel = MethodChannel('dexterous.com/flutter/local_notifications');

Map<String, Object?> _data({String language = 'sl', bool sound = true}) => {
  'type': 'familyhub.inbox.v1',
  'serverId': _server,
  'accountId': _account,
  'notificationId': '131',
  'displayVersion': '2',
  'title': _privateTitle,
  'body': _privateBody,
  'language': language,
  'sound': sound ? '1' : '0',
};

Map<String, Object?> get _reference => {
  'type': 'familyhub.inbox.v1',
  'serverId': _server,
  'accountId': _account,
  'notificationId': '131',
};

Future<List<MethodCall>> _captureDisplay(
  Map<String, Object?> data, {
  List<Map<String, Object?>> active = const [],
}) async {
  debugDefaultTargetPlatformOverride = TargetPlatform.android;
  AndroidFlutterLocalNotificationsPlugin.registerWith();
  final calls = <MethodCall>[];
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  messenger.setMockMethodCallHandler(_channel, (call) async {
    calls.add(call);
    if (call.method == 'initialize') return true;
    if (call.method == 'getActiveNotifications') return active;
    return null;
  });
  addTearDown(() {
    messenger.setMockMethodCallHandler(_channel, null);
    debugDefaultTargetPlatformOverride = null;
  });
  await displaySystemPush(data, plugin: FlutterLocalNotificationsPlugin());
  return calls;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final fixture =
      jsonDecode(
            File(
              'server/tests/fixtures/notification-presentation-v1.json',
            ).readAsStringSync(),
          )
          as Map<String, dynamic>;
  final events = (fixture['events'] as List).cast<Map<String, dynamic>>();

  for (final language in ['sl', 'en']) {
    test('$language rendered push copy matches the shared server contract', () {
      expect(fixture['version'], 1);
      expect(events.map((row) => row['kind']).toSet().length, events.length);
      final copy = PushNoticeCopy(language);
      expect(copy.genericTitle, fixture['fallback'][language]);
      expect(copy.body, fixture['body'][language]);
      expect(
        copy.titles.keys.toSet(),
        events.map((row) => row['kind']).toSet(),
      );
      for (final row in events) {
        final message = SystemPushMessage.tryParse({
          ..._data(language: language),
          'eventKind': row['kind'],
        });
        expect(message, isNotNull, reason: row['kind'] as String);
        expect(message!.title, row[language], reason: row['kind'] as String);
        expect(message.body, fixture['body'][language]);
        expect('${message.title} ${message.body}', isNot(contains('SENTINEL')));
      }
    });
  }

  test('legacy, unknown and malformed hints remain neutral and private', () {
    final hints = <Object?>[
      null,
      '',
      'crypto2.reminder.due',
      'reminder.due.with-private-title',
      'unknown.future.event',
      'task.created $_privateTitle',
      131,
      true,
      ['reminder.due'],
      {'kind': 'reminder.due'},
    ];
    for (final language in ['sl', 'en']) {
      final legacy = SystemPushMessage.tryParse(_data(language: language))!;
      expect(legacy.title, fixture['fallback'][language]);
      for (final hint in hints) {
        final message = SystemPushMessage.tryParse({
          ..._data(language: language),
          'eventKind': hint,
        });
        expect(message, isNotNull, reason: '$language: $hint');
        expect(message!.title, fixture['fallback'][language]);
        expect(message.body, fixture['body'][language]);
        expect('${message.title} ${message.body}', isNot(contains('SENTINEL')));
      }
    }
  });

  test(
    'presentation never changes strict routing, click payload or stable IDs',
    () {
      final legacy = SystemPushMessage.tryParse(_data())!;
      final variants = [
        _data(),
        {..._data(), 'eventKind': 'reminder.due'},
        {
          ..._data(language: 'en', sound: false),
          'eventKind': 'financeEntry.created',
        },
        {
          ..._data(),
          'eventKind': 'task.assigned',
          'targetId': 'untrusted-target',
          'scopeId': 'untrusted-scope',
          'serverUrl': 'https://untrusted.invalid',
        },
      ];
      for (final data in variants) {
        final message = SystemPushMessage.tryParse(data)!;
        expect(SystemPushMessage.referenceData(data), _reference);
        expect(message.reference.toData(), _reference);
        expect(message.id, legacy.id);
        expect(message.summaryId, legacy.summaryId);
        expect(message.groupKey, legacy.groupKey);
        for (final summary in [false, true]) {
          expect(jsonDecode(message.payload(summary: summary)), {
            'type': 'familyhub.system.v2',
            'reference': _reference,
            'summary': summary,
          });
        }
      }
      expect(
        SystemPushMessage.tryParse({..._data(), 'accountId': 'invalid'}),
        isNull,
      );
      expect(
        SystemPushMessage.tryParse({..._data(), 'notificationId': '0'}),
        isNull,
      );
    },
  );

  for (final language in ['sl', 'en']) {
    test(
      '$language mixed groups preserve event meanings without private text',
      () {
        final current = SystemPushMessage.tryParse({
          ..._data(language: language),
          'eventKind': 'financeEntry.created',
        })!;
        final group = SystemPushGroup(current, [
          ActiveNotification(
            id: 10,
            groupKey: current.groupKey,
            title: 'Task assigned to you',
            body: _privateBody,
          ),
          ActiveNotification(
            id: 11,
            groupKey: current.groupKey,
            title: 'Opomnik',
            body: _privateBody,
          ),
          ActiveNotification(
            id: 12,
            groupKey: current.groupKey,
            title: _privateTitle,
          ),
          ActiveNotification(
            id: 13,
            groupKey: current.groupKey,
            title: 'Task added · $_privateTitle',
          ),
          ActiveNotification(
            id: current.id,
            groupKey: current.groupKey,
            title: 'Task completed',
          ),
          ActiveNotification(
            id: current.summaryId,
            groupKey: current.groupKey,
            title: 'Summary',
          ),
          const ActiveNotification(
            id: 14,
            groupKey: 'jivie.another-account',
            title: 'Project deleted',
          ),
        ]);
        expect(
          group.lines,
          language == 'sl'
              ? [
                  'Dodeljeno vam je opravilo',
                  'Opomnik',
                  'Novo obvestilo',
                  'Novo obvestilo',
                  'Dodan finančni vnos',
                ]
              : [
                  'Task assigned to you',
                  'Reminder',
                  'New notification',
                  'New notification',
                  'Financial entry added',
                ],
        );
        expect(group.count, 5);
        expect(group.lines.join(), isNot(contains('SENTINEL')));
      },
    );
  }

  for (final sound in [false, true]) {
    test(
      'actual display arguments preserve privacy, summary and sound=$sound',
      () async {
        final data = {
          ..._data(sound: sound),
          'eventKind': 'shoppingItem.checked',
        };
        final current = SystemPushMessage.tryParse(data)!;
        final calls = await _captureDisplay(
          data,
          active: [
            {
              'id': 10,
              'groupKey': current.groupKey,
              'title': 'Reminder',
              'body': _privateBody,
            },
            {
              'id': 11,
              'groupKey': current.groupKey,
              'title': _privateTitle,
              'body': _privateBody,
            },
            {
              'id': current.id,
              'groupKey': current.groupKey,
              'title': 'Task assigned to you',
            },
            {
              'id': current.summaryId,
              'groupKey': current.groupKey,
              'title': 'Summary',
            },
            {'id': 12, 'groupKey': 'another-account', 'title': _privateTitle},
          ],
        );
        final shown = calls
            .where((call) => call.method == 'show')
            .map((call) => call.arguments as Map)
            .toList();
        expect(shown, hasLength(2));
        expect(shown[0]['id'], current.id);
        expect(shown[0]['title'], 'Izdelek označen kot kupljen');
        expect(shown[0]['body'], 'Odprite Jivie za ogled podrobnosti.');
        expect(jsonDecode(shown[0]['payload'] as String), {
          'type': 'familyhub.system.v2',
          'reference': _reference,
          'summary': false,
        });
        final child = shown[0]['platformSpecifics'] as Map;
        expect(
          child['channelId'],
          sound ? 'familyhub_push_sound_v1' : 'familyhub_push_silent_v1',
        );
        expect(child['playSound'], sound);
        expect(child['enableVibration'], sound);
        expect(child['groupKey'], current.groupKey);
        expect(shown[1]['id'], current.summaryId);
        expect(shown[1]['title'], 'Jivie');
        expect(shown[1]['body'], 'Nova obvestila (3)');
        expect(jsonDecode(shown[1]['payload'] as String), {
          'type': 'familyhub.system.v2',
          'reference': _reference,
          'summary': true,
        });
        final summary = shown[1]['platformSpecifics'] as Map;
        expect(summary['channelId'], child['channelId']);
        expect(summary['setAsGroupSummary'], true);
        expect(summary['playSound'], false);
        expect(summary['enableVibration'], false);
        expect(summary['number'], 3);
        expect((summary['styleInformation'] as Map)['lines'], [
          'Izdelek označen kot kupljen',
          'Novo obvestilo',
          'Opomnik',
        ]);
        expect(shown.toString(), isNot(contains('SENTINEL')));
        expect(calls.where((call) => call.method == 'cancel'), isEmpty);
      },
    );
  }

  test(
    'old-server single display is neutral and removes its stale summary',
    () async {
      final data = _data(language: 'en');
      final current = SystemPushMessage.tryParse(data)!;
      final calls = await _captureDisplay(
        data,
        active: [
          {
            'id': current.summaryId,
            'groupKey': current.groupKey,
            'title': _privateTitle,
          },
          {'id': current.id, 'groupKey': current.groupKey, 'title': 'Reminder'},
        ],
      );
      final shown =
          calls.singleWhere((call) => call.method == 'show').arguments as Map;
      expect(shown['title'], 'New notification');
      expect(shown['body'], 'Open Jivie to view details.');
      expect(shown.toString(), isNot(contains('SENTINEL')));
      final cancelled =
          calls.singleWhere((call) => call.method == 'cancel').arguments as Map;
      expect(cancelled['id'], current.summaryId);
    },
  );

  test('invalid route never invokes the OS notification plugin', () async {
    final calls = await _captureDisplay({
      ..._data(),
      'eventKind': 'reminder.due',
      'serverId': 'not-a-server-id',
    });
    expect(calls, isEmpty);
  });
}
