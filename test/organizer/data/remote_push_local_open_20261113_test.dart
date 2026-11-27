import 'dart:convert';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kanban/organizer/data/collaboration_database.dart';
import 'package:kanban/organizer/data/collaboration_repository.dart';
import 'package:kanban/organizer/data/device_session_store.dart';
import 'package:kanban/organizer/data/e2ee/crypto_domain_router.dart';
import 'package:kanban/organizer/domain/collaboration_models.dart';

import '../support/synthetic_content_route_guard.dart';
import 'collaboration_repository_test.dart'
    show FakeServer, MemorySessionStore, code;
import 'remote_push_test_support.dart';

class _NoCryptoAdmission implements CryptoDomainRouter {
  @override
  Future<Map<String, dynamic>> dispatch({
    required DeviceSession session,
    required String operation,
    required Map<String, Object?> params,
    required Set<String> protectedScopeIds,
  }) async => throw StateError('Unexpected crypto admission: $operation');
}

class _Fixture {
  _Fixture(this.repo, this.transport, this.scope, this.reference);
  final CollaborationRepository repo;
  final PushTransport transport;
  final String scope;
  final RemotePushReference reference;
  String get partition => repo.state.session!.partition;
}

Future<_Fixture> _setup() async {
  final transport = PushTransport(FakeServer());
  final repo = CollaborationRepository(
    CollaborationDatabase(NativeDatabase.memory()),
    transport,
    MemorySessionStore(),
    contentRouteGuard: const SyntheticContentRouteGuard(),
    cryptoRouter: _NoCryptoAdmission(),
  );
  addTearDown(repo.close);
  await repo.initialize();
  await repo.login(
    serverUrl: 'https://synthetic.invalid/',
    username: 'alice',
    password: 'synthetic',
  );
  final scope = await repo.createScope('Native cached group');
  for (var id = 1; id <= 2; id++) {
    final task = await repo.createTask(
      scopeId: scope,
      title: 'Admitted task $id',
    );
    transport.items.add(
      SharedInboxEntry(
        id: id,
        revision: 1,
        targetRevision: 1,
        scopeId: scope,
        kind: 'task.assigned',
        category: 'tasks',
        audience: InboxAudience.personal,
        targetType: 'task',
        targetId: task,
        groupKey: 'synthetic-group',
        createdAt: DateTime.utc(2026, 11, 13),
      ),
    );
  }
  await repo.syncNow();
  expect(repo.state.lastError, isNull);
  final p = repo.state.session!.partition;
  final capRow = (await repo.database.rows(
    'SELECT value FROM local_meta WHERE name=?',
    ['capabilities:$p'],
  )).single;
  final caps = Map<String, dynamic>.from(
    jsonDecode(capRow['value'] as String) as Map,
  )..['accountChangeVersions'] = [1];
  await repo.database.execute('UPDATE local_meta SET value=? WHERE name=?', [
    jsonEncode(caps),
    'capabilities:$p',
  ]);
  // Synthetic retained proof of a previously completed group enumeration.
  await repo.database.execute(
    'INSERT INTO local_meta(name,value) VALUES(?,?)',
    [
      'push_group:$p:2',
      jsonEncode({
        'ids': [2, 1],
        'scopeId': scope,
        'category': 'tasks',
      }),
    ],
  );
  for (final entry in transport.items) {
    await repo.database.execute(
      'INSERT INTO inbox(partition,id,data,remote) VALUES(?,?,?,?)',
      [p, entry.id, jsonEncode(entry.toJson()), jsonEncode(entry.toJson())],
    );
    await repo.database.execute(
      'INSERT INTO local_meta(name,value) VALUES(?,?)',
      ['push_reference:$p:${entry.id}', jsonEncode(entry.toJson())],
    );
  }
  await repo.refreshLocal();
  transport.calls.clear();
  return _Fixture(
    repo,
    transport,
    scope,
    RemotePushReference(
      serverId: repo.state.session!.serverId,
      accountId: repo.state.session!.accountId,
      notificationId: 2,
    ),
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test(
    'completed native group opens exact admitted tasks without network or sync',
    () async {
      final f = await _setup();
      final result = await f.repo.openRemotePushReference(f.reference);
      expect(result.status, RemotePushOpenStatus.available);
      expect(
        result.target!.records.map((r) => r.recordId).toSet(),
        f.transport.items.map((e) => e.targetId).toSet(),
      );
      expect(f.transport.calls, isEmpty);
      expect(f.repo.state.dataForScope(f.scope).tasks, hasLength(2));
    },
  );
  for (final incomplete in [
    'unknown reference',
    'missing group marker',
    'missing group member',
  ]) {
    test(
      'native $incomplete retains ordinary discovery instead of assuming inbox completeness',
      () async {
        final f = await _setup();
        if (incomplete == 'missing group marker') {
          await f.repo.database.execute('DELETE FROM local_meta WHERE name=?', [
            'push_group:${f.partition}:2',
          ]);
        }
        if (incomplete == 'missing group member') {
          await f.repo.database.execute('DELETE FROM local_meta WHERE name=?', [
            'push_reference:${f.partition}:1',
          ]);
        }
        f.transport.before = (operation, _, _) async {
          if (operation == 'capabilities') {
            throw const CollaborationException('network');
          }
        };
        final ref = incomplete == 'unknown reference'
            ? RemotePushReference(
                serverId: f.reference.serverId,
                accountId: f.reference.accountId,
                notificationId: 99,
              )
            : f.reference;
        final result = await f.repo.openRemotePushReference(ref);
        expect(result.status, RemotePushOpenStatus.requiresConnection);
        expect(f.transport.calls.map((c) => c.operation), ['capabilities']);
      },
    );
  }
  test(
    'completed native group cannot display after durable coordinator revocation',
    () async {
      final f = await _setup();
      final row = (await f.repo.database.rows(
        'SELECT data FROM scopes WHERE id=?',
        [f.scope],
      )).single;
      final scope = Map<String, dynamic>.from(
        jsonDecode(row['data'] as String) as Map,
      )..['revoked'] = true;
      await f.repo.database.execute('UPDATE scopes SET data=? WHERE id=?', [
        jsonEncode(scope),
        f.scope,
      ]);
      // Deliberately leave UI projection stale to exercise the common durable gate.
      expect(f.repo.state.scopes.single.revoked, isFalse);
      expect(
        (await f.repo.openRemotePushReference(f.reference)).status,
        RemotePushOpenStatus.permissionDenied,
      );
      expect(f.transport.calls, isEmpty);
    },
  );
  test(
    'completed native marker cannot substitute a duplicate retained entry',
    () async {
      final f = await _setup();
      await f.repo.database
          .execute('UPDATE local_meta SET value=? WHERE name=?', [
            jsonEncode(f.transport.items.last.toJson()),
            'push_reference:${f.partition}:1',
          ]);
      await expectLater(
        f.repo.openRemotePushReference(f.reference),
        throwsA(code('invalid_response')),
      );
      expect(f.transport.calls, isEmpty);
    },
  );
}
