import 'dart:convert';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kanban/organizer/data/collaboration_database.dart';
import 'package:kanban/organizer/data/collaboration_repository.dart';
import 'package:kanban/organizer/domain/collaboration_models.dart';

import '../support/synthetic_content_route_guard.dart';
import 'collaboration_repository_test.dart'
    show FakeServer, FakeTransport, MemorySessionStore;

void main() {
  late CollaborationDatabase db;
  late CollaborationRepository repo;
  late FakeServer server;
  late AccountSession session;
  late String identity;
  var now = DateTime.utc(2026, 11, 27);

  setUp(() async {
    now = DateTime.utc(2026, 11, 27);
    db = CollaborationDatabase(NativeDatabase.memory());
    server = FakeServer();
    repo = CollaborationRepository(
      db,
      FakeTransport(server),
      MemorySessionStore(),
      clock: () => now,
      contentRouteGuard: const SyntheticContentRouteGuard(),
    );
    await repo.initialize();
    await repo.login(
      serverUrl: 'https://synthetic.invalid/',
      username: 'alice',
      password: 'synthetic-password',
    );
    session = repo.state.session!;
    identity = repo.backgroundSyncIdentity!;
    server.calls.clear();
  });
  tearDown(() => repo.close());

  Future<void> signed(
    String id,
    String op,
    String state,
    String partition,
  ) => db.execute(
    'INSERT INTO crypto_outbox(partition,request_id,operation,state,signed_body,request_hash) VALUES(?,?,?,?,?,?)',
    [partition, id, op, state, 'private body', 'private hash'],
  );

  test(
    'only current pending rows; local metadata and allowlisted audit only',
    () async {
      final p = session.partition;
      await signed('a', 'crypto2.records.batch', 'pending', p);
      await signed('b', 'private@example.invalid', 'pending', p);
      await signed('c', 'crypto2.inbox.read', 'applied', p);
      await signed('d', 'crypto2.inbox.read', 'blocked', p);
      await signed('e', 'crypto2.inbox.read', 'pending', 'another account');
      for (final (id, event, reason) in [
        ('a', 'blocked', 'historical private reason'),
        ('a', 'retry', 'scope_rotation_required'),
        ('b', 'private event', 'sensitive text'),
      ]) {
        await db.execute(
          'INSERT INTO crypto_outbox_attempts(partition, request_id, event, details) VALUES(?,?,?,?)',
          [
            p,
            id,
            event,
            jsonEncode({'code': reason}),
          ],
        );
      }
      await db.execute(
        'INSERT INTO crypto_outbox_records VALUES(?,?,?,?,?,?)',
        [p, 'private scope', 'content', 'private record', 1, 'a'],
      );
      for (final (id, partition, state) in [
        ('p1', p, 'pending'),
        ('p2', null, 'waiting_source_publication'),
        ('p3', 'another account', 'pending'),
        ('p4', p, 'complete'),
      ]) {
        await db.execute('INSERT INTO linked_payment_intents VALUES(?,?,?)', [
          id,
          jsonEncode({'partition': partition}),
          state,
        ]);
      }

      final rows = await repo.pendingSyncDiagnostics(identity, session);
      expect(rows.map((r) => r.operation), [
        'crypto2.records.batch',
        'other',
        null,
        null,
      ]);
      expect(rows.first.hasRecordClaims, isTrue);
      expect(rows.first.lastEvent, 'retry');
      expect(rows.first.previousReason, 'scope_rotation_required');
      expect(rows[1].previousReason, 'unknown');
      expect(rows[1].lastEvent, 'other');
      expect(rows[2].waitingForSource, isFalse);
      expect(rows[3].waitingForSource, isTrue);
      expect(server.calls, isEmpty);
      expect(
        (await db.rows('SELECT COUNT(*) AS n FROM crypto_outbox')).single['n'],
        5,
      );
    },
  );

  test('sample bound, stale identity and expiry', () async {
    for (var i = 0; i < 12; i++) {
      await signed(
        's$i',
        'crypto2.domain.checkpoint',
        'pending',
        session.partition,
      );
    }
    final rows = await repo.pendingSyncDiagnostics(identity, session);
    expect(rows.length, 10);
    expect(rows.every((r) => r.lastEvent == null), isTrue);
    final expired = throwsA(
      isA<CollaborationException>().having(
        (e) => e.code,
        'code',
        'session_changed',
      ),
    );
    await expectLater(
      repo.pendingSyncDiagnostics('previous epoch', session),
      expired,
    );
    now = session.expiresAt;
    await expectLater(repo.pendingSyncDiagnostics(identity, session), expired);
    expect(server.calls, isEmpty);
  });
}
