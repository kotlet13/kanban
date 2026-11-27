import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:kanban/organizer/data/collaboration_transport.dart';
import 'package:kanban/organizer/diagnostics/notification_open_timing.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('timing preserves return values and original thrown objects', () async {
    final marker = Object();
    expect(
      await NotificationOpenTiming.measure(
        NotificationTimingStage.resolveTarget,
        () async => marker,
      ),
      same(marker),
    );
    try {
      await NotificationOpenTiming.measure<void>(
        NotificationTimingStage.resolveTarget,
        () async => throw marker,
      );
      fail('Expected the original error');
    } catch (error) {
      expect(error, same(marker));
    }
    if (!NotificationOpenTiming.enabled) {
      expect(NotificationOpenTiming.snapshot()['events'], isEmpty);
    }
  });

  if (NotificationOpenTiming.enabled) {
    test(
      'queued HTTP attempt stays attributed to the requesting open',
      () async {
        final ready = Completer<void>();
        final response = Completer<Map<String, dynamic>>();
        late CollaborationAttempt send;
        late int trace;
        final transport = HttpCollaborationTransport(
          client: MockClient(
            (_) async => http.Response('{"v":1,"data":{"ok":true}}', 200),
          ),
        );
        addTearDown(transport.close);
        final opening = NotificationOpenTiming.open(() async {
          trace = NotificationOpenTiming.current!.id;
          return transport.callWithAttemptGate(
            serverUrl: 'https://example.invalid',
            operation: 'crypto2.inbox.open',
            gate: (attempt) {
              send = attempt;
              ready.complete();
              return response.future;
            },
          );
        }, syncActive: true);
        await ready.future;
        // Invoke from the scheduler's zone, outside the opening's zone.
        expect(NotificationOpenTiming.current, isNull);
        response.complete(await send());
        expect(await opening, {'ok': true});
        final events = NotificationOpenTiming.snapshot()['events'] as List;
        expect(
          events.where(
            (e) =>
                e['kind'] == 'begin' &&
                e['stage'] == 'httpAttempt' &&
                e['trace'] == trace,
          ),
          hasLength(1),
        );
      },
    );

    test(
      'overlapping opens retain separate trace identities and one frame',
      () async {
        final entered = Completer<void>(), resume = Completer<void>();
        NotificationOpenTiming? first, second;
        final one = NotificationOpenTiming.open(() async {
          first = NotificationOpenTiming.current;
          entered.complete();
          await resume.future;
          expect(NotificationOpenTiming.current, same(first));
          first!.taskFrame(syncActive: false);
          first!.taskFrame(syncActive: true);
        }, syncActive: true);
        await entered.future;
        await NotificationOpenTiming.open(() async {
          second = NotificationOpenTiming.current;
          expect(second, isNot(same(first)));
          second!.taskFrame(syncActive: false);
        }, syncActive: false);
        resume.complete();
        await one;
        expect(NotificationOpenTiming.current, isNull);
        final events = NotificationOpenTiming.snapshot()['events'] as List;
        for (final trace in [first!, second!]) {
          expect(
            events.where((e) => e['kind'] == 'frame' && e['trace'] == trace.id),
            hasLength(1),
          );
        }
      },
    );

    test(
      'unknown operation and exception contents never enter the report',
      () async {
        const secret = 'private-payload-token-must-not-appear';
        try {
          await NotificationOpenTiming.measure<void>(
            NotificationTimingStage.httpAttempt,
            () async => throw StateError(secret),
            operation: secret,
          );
        } catch (_) {}
        expect(
          jsonEncode(NotificationOpenTiming.snapshot()),
          isNot(contains(secret)),
        );
      },
    );

    test('background ring is bounded and reports truncation', () async {
      for (var i = 0; i < NotificationOpenTiming.eventLimit; i++) {
        await NotificationOpenTiming.measure(
          NotificationTimingStage.httpAttempt,
          () async => 1,
        );
      }
      final report = NotificationOpenTiming.snapshot();
      expect(
        report['events'] as List,
        hasLength(NotificationOpenTiming.eventLimit),
      );
      expect(report['droppedEvents'] as int, greaterThan(0));
    });
  }
}
