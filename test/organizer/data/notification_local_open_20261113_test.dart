import 'dart:async';
import 'dart:convert';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kanban/organizer/data/collaboration_database.dart';
import 'package:kanban/organizer/data/collaboration_repository.dart';
import 'package:kanban/organizer/domain/collaboration_models.dart';

import '../support/synthetic_content_route_guard.dart';
import 'collaboration_repository_test.dart'
    show FakeServer, FakeTransport, MemorySessionStore, code;

class _Fixture {
  _Fixture(this.repo, this.server, this.transport, this.scope, this.task);
  final CollaborationRepository repo;
  final FakeServer server;
  final FakeTransport transport;
  final String scope, task;
  String get partition => repo.state.session!.partition;

  NotificationTarget target({
    String? id,
    String type = 'task',
    List<int> inbox = const [7],
  }) {
    final session = repo.state.session!;
    return NotificationTarget(
      serverUrl: session.serverUrl,
      serverId: session.serverId,
      accountId: session.accountId,
      scopeId: scope,
      records: [NotificationRecordTarget(type: type, recordId: id ?? task)],
      inboxIds: inbox,
    );
  }

  Future<void> inbox({
    int revision = 1,
    String? id,
    String type = 'task',
  }) async {
    final entry = SharedInboxEntry(
      id: 7,
      revision: 1,
      targetRevision: revision,
      scopeId: scope,
      kind: 'task.assigned',
      category: 'tasks',
      audience: InboxAudience.personal,
      targetType: type,
      targetId: id ?? task,
      groupKey: 'synthetic',
      createdAt: DateTime.utc(2026, 11, 13),
    );
    await repo.database.execute(
      'INSERT OR REPLACE INTO inbox(partition,id,data,remote) VALUES(?,?,?,?)',
      [partition, 7, jsonEncode(entry.toJson()), jsonEncode(entry.toJson())],
    );
  }

  static const parentId = 'test-parent';
  Future<void> setParent(
    SharedRole role, {
    int policy = 2,
    bool leader = true,
    bool revoked = false,
  }) async {
    final parent = SharedScope(
      id: parentId,
      name: 'Organization',
      kind: SharedScopeKind.organization,
      role: role,
      accessPolicyVersion: policy,
      organizationLeader: leader,
      revoked: revoked,
    );
    await repo.database.execute(
      'INSERT INTO scopes(partition,id,data) VALUES(?,?,?) ON CONFLICT(partition,id) DO UPDATE SET data=excluded.data',
      [partition, parent.id, jsonEncode(parent.toJson())],
    );
  }

  Future<void> setProject(String source, SharedRole role, {int policy = 2}) =>
      scopeFlags({
        'kind': 'project',
        'role': role.name,
        'accessPolicyVersion': policy,
        'organizationLeader': true,
        'accessSource': source,
        'parentScopeId': parentId,
        'parentScopeKind': 'organization',
      });

  Future<void> scopeFlags(
    Map<String, Object?> flags, {
    bool publish = true,
  }) async {
    final row = (await repo.database.rows(
      'SELECT data FROM scopes WHERE partition=? AND id=?',
      [partition, scope],
    )).single;
    final data = Map<String, dynamic>.from(
      jsonDecode(row['data'] as String) as Map,
    )..addAll(flags);
    await repo.database.execute(
      'UPDATE scopes SET data=? WHERE partition=? AND id=?',
      [jsonEncode(data), partition, scope],
    );
    if (publish) await repo.refreshLocal();
  }
}

void main() {
  Future<_Fixture> fixture() async {
    final server = FakeServer(), transport = FakeTransport(server);
    final repo = CollaborationRepository(
      CollaborationDatabase(NativeDatabase.memory()),
      transport,
      MemorySessionStore(),
      contentRouteGuard: const SyntheticContentRouteGuard(),
      cryptoRouter: SyntheticLegacyRouter(),
    );
    addTearDown(repo.close);
    await repo.initialize();
    await repo.login(
      serverUrl: 'https://test.invalid',
      username: 'alice',
      password: 'synthetic',
    );
    final scope = await repo.createScope('Cached content');
    final task = await repo.createTask(scopeId: scope, title: 'Admitted task');
    await repo.syncNow();
    expect(repo.state.lastError, isNull);
    final f = _Fixture(repo, server, transport, scope, task);
    final caps = (await repo.database.rows(
      'SELECT value FROM local_meta WHERE name=?',
      ['capabilities:${f.partition}'],
    )).single;
    final data = Map<String, dynamic>.from(
      jsonDecode(caps['value'] as String) as Map,
    )..['accountChangeVersions'] = [1];
    await repo.database.execute('UPDATE local_meta SET value=? WHERE name=?', [
      jsonEncode(data),
      'capabilities:${f.partition}',
    ]);
    await f.inbox();
    await repo.refreshLocal();
    server.calls.clear();
    return f;
  }

  test(
    'exact admitted inbox target opens locally without changing read state or queue',
    () async {
      final f = await fixture();
      final inbox = await f.repo.database.rows('SELECT * FROM inbox');
      final commands = await f.repo.database.rows('SELECT * FROM commands');
      final result = await f.repo.openNotificationTarget(f.target());
      expect(result.status, NotificationOpenStatus.available);
      expect(
        f.repo.state.dataForScope(f.scope).tasks.single.title,
        'Admitted task',
      );
      expect(f.server.calls, isEmpty);
      expect(await f.repo.database.rows('SELECT * FROM inbox'), inbox);
      expect(await f.repo.database.rows('SELECT * FROM commands'), commands);
    },
  );

  test(
    'cached task opens offline with disabled process authority reuse',
    () async {
      final f = await fixture();
      f.transport.offline = true;
      f.repo.authorityReuse.invalidate();
      expect(
        (await f.repo.openNotificationTarget(f.target())).status,
        NotificationOpenStatus.available,
      );
      expect(f.repo.authorityReuse.enabled, isFalse);
      expect(f.server.calls, isEmpty);
    },
  );

  test(
    'cached target opens while unrelated account sync network is still blocked',
    () async {
      final f = await fixture(),
          entered = Completer<void>(),
          release = Completer<void>();
      f.server.beforeCall = (operation, _, _) async {
        if (operation == 'account.changes' && !entered.isCompleted) {
          entered.complete();
          await release.future;
          throw const CollaborationException('network');
        }
      };
      var completed = false;
      final sync = f.repo.syncNow().then<void>(
        (_) {
          completed = true;
        },
        onError: (Object error) {
          expect(error, code('network'));
          completed = true;
        },
      );
      await entered.future.timeout(const Duration(seconds: 3));
      final before = f.server.calls.length;
      try {
        expect(completed, isFalse);
        expect(
          (await f.repo
                  .openNotificationTarget(f.target())
                  .timeout(const Duration(seconds: 2)))
              .status,
          NotificationOpenStatus.available,
        );
        expect(f.server.calls.length, before);
        expect(release.isCompleted, isFalse);
      } finally {
        release.complete();
        await sync;
      }
    },
  );

  test(
    'coordinator changes durable revocation before projection: no stale read',
    () async {
      final f = await fixture();
      await f.scopeFlags({'revoked': true}, publish: false);
      expect(f.repo.state.scopes.single.revoked, isFalse);
      expect(
        (await f.repo.openNotificationTarget(f.target())).status,
        NotificationOpenStatus.permissionDenied,
      );
      expect(f.server.calls, isEmpty);
    },
  );

  for (final flags in [
    <String, Object?>{'deleted': true},
    {'archived': true},
    {'accessPolicyVersion': 99},
    {'role': 'viewer'},
  ]) {
    test('known local denial $flags blocks cached target', () async {
      final f = await fixture();
      await f.scopeFlags(flags);
      expect(
        (await f.repo.openNotificationTarget(f.target())).status,
        NotificationOpenStatus.permissionDenied,
      );
      expect(f.server.calls, isEmpty);
    });
  }

  test(
    'legacy viewer cache hides content and inbox until membership returns',
    () async {
      final f = await fixture();
      await f.scopeFlags({'role': 'viewer'});
      expect(f.repo.state.data.containsKey(f.scope), isFalse);
      expect(f.repo.state.inbox, isEmpty);
      expect(
        (await f.repo.openNotificationTarget(f.target())).status,
        NotificationOpenStatus.permissionDenied,
      );
      await f.scopeFlags({'role': 'member'});
      expect(f.repo.state.data.containsKey(f.scope), isTrue);
      expect(
        (await f.repo.openNotificationTarget(f.target())).status,
        NotificationOpenStatus.available,
      );
      expect(f.server.calls, isEmpty);
    },
  );

  test(
    'legacy project leadership follows the current parent membership offline',
    () async {
      final f = await fixture();
      await f.setParent(SharedRole.member);
      await f.setProject('leadership', SharedRole.viewer);
      f.transport.offline = true;
      expect(f.repo.state.dataForScope(f.scope).tasks.single.id, f.task);
      expect(
        (await f.repo.openNotificationTarget(f.target())).status,
        NotificationOpenStatus.available,
      );
      final rawChild = await f.repo.database.rows(
        'SELECT data FROM scopes WHERE partition=? AND id=?',
        [f.partition, f.scope],
      );
      final rawTask = await f.repo.database.rows(
        'SELECT * FROM records WHERE partition=? AND id=?',
        [f.partition, f.task],
      );
      // The parent row is committed while the coordinator's UI state is still stale.
      await f.setParent(SharedRole.viewer);
      expect(f.repo.state.dataForScope(f.scope).tasks.single.id, f.task);
      expect(
        (await f.repo.openNotificationTarget(f.target())).status,
        NotificationOpenStatus.permissionDenied,
      );
      expect(
        (await f.repo.refreshVisibleTaskTarget(f.target(inbox: []))).status,
        NotificationOpenStatus.permissionDenied,
      );
      await f.repo.refreshLocal(scopeIds: {_Fixture.parentId});
      expect(f.repo.state.data.containsKey(f.scope), isFalse);
      expect(f.repo.state.financePolicyForScope(f.scope).canRead, isFalse);
      expect(f.repo.state.inbox, isEmpty);
      await expectLater(
        f.repo.members(f.scope),
        throwsA(code('permission_revoked')),
      );
      await f.setParent(SharedRole.member, leader: false);
      await f.repo.refreshLocal(scopeIds: {_Fixture.parentId});
      expect(f.repo.state.data.containsKey(f.scope), isFalse);
      await f.setParent(SharedRole.owner, leader: false);
      await f.repo.refreshLocal(scopeIds: {_Fixture.parentId});
      expect(f.repo.state.dataForScope(f.scope).tasks.single.id, f.task);
      expect(
        (await f.repo.openNotificationTarget(f.target())).status,
        NotificationOpenStatus.available,
      );
      expect(
        await f.repo.database.rows(
          'SELECT data FROM scopes WHERE partition=? AND id=?',
          [f.partition, f.scope],
        ),
        rawChild,
      );
      expect(
        await f.repo.database.rows(
          'SELECT * FROM records WHERE partition=? AND id=?',
          [f.partition, f.task],
        ),
        rawTask,
      );
      expect(f.server.calls, isEmpty);
    },
  );

  test(
    'legacy project leadership fallback rechecks the stored parent without change hints',
    () async {
      final f = await fixture();
      await f.setParent(SharedRole.owner);
      await f.setProject('leadership', SharedRole.viewer);
      final key = 'capabilities:${f.partition}';
      final row = (await f.repo.database.rows(
        'SELECT value FROM local_meta WHERE name=?',
        [key],
      )).single;
      final caps = jsonDecode(row['value'] as String) as Map<String, dynamic>;
      caps['accountChangeVersions'] = [];
      await f.repo.database.execute(
        'UPDATE local_meta SET value=? WHERE name=?',
        [jsonEncode(caps), key],
      );
      await f.setParent(SharedRole.viewer);
      f.transport.offline = true;
      expect(
        (await f.repo.openNotificationTarget(f.target())).status,
        NotificationOpenStatus.permissionDenied,
      );
      expect(f.server.calls, isEmpty);
    },
  );

  test('inherited project access requires an active matching parent', () async {
    final f = await fixture();
    await f.setProject('spaceMembership', SharedRole.member, policy: 3);
    f.transport.offline = true;
    Future<void> expectRead(bool allowed) async {
      await f.repo.refreshLocal(scopeIds: {_Fixture.parentId});
      expect(f.repo.state.data.containsKey(f.scope), allowed);
      expect(
        (await f.repo.openNotificationTarget(f.target())).status,
        allowed
            ? NotificationOpenStatus.available
            : NotificationOpenStatus.permissionDenied,
      );
    }

    await expectRead(false); // No parent in this account partition.
    await f.setParent(SharedRole.member);
    await expectRead(false); // The parent uses a different sharing policy.
    await f.setParent(SharedRole.member, policy: 3, revoked: true);
    await expectRead(false);
    await f.setParent(SharedRole.viewer, policy: 3);
    await expectRead(false);
    await f.setParent(SharedRole.member, policy: 3, leader: false);
    await expectRead(true);
    expect(f.server.calls, isEmpty);
  });

  test(
    'direct project membership survives retired or missing parent membership',
    () async {
      final f = await fixture();
      await f.setProject('direct', SharedRole.member);
      f.transport.offline = true;
      expect(
        (await f.repo.openNotificationTarget(f.target())).status,
        NotificationOpenStatus.available,
      );
      await f.setParent(SharedRole.viewer);
      await f.repo.refreshLocal(scopeIds: {_Fixture.parentId});
      expect(f.repo.state.dataForScope(f.scope).tasks.single.id, f.task);
      expect(
        (await f.repo.openNotificationTarget(f.target())).status,
        NotificationOpenStatus.available,
      );
      expect(f.server.calls, isEmpty);
    },
  );

  test(
    'project document cache with stale child loses access as soon as parent is retired',
    () async {
      final f = await fixture();
      await f.setParent(SharedRole.owner);
      await f.setProject('leadership', SharedRole.viewer);
      final documents = await f.repo.openDocuments(
        f.scope,
        localPreviewFeature: 'attachments',
      );
      await documents.putCache('attachments', f.task, ['Synthetic attachment']);
      expect(await documents.cache('attachments', f.task), [
        'Synthetic attachment',
      ]);
      f.transport.offline = true;
      f.server.calls.clear();
      await f.setParent(SharedRole.viewer);
      expect(f.repo.state.data.containsKey(f.scope), isTrue);
      await expectLater(
        documents.cache('attachments', f.task),
        throwsA(code('permission_revoked')),
      );
      await expectLater(
        f.repo.openDocuments(f.scope, localPreviewFeature: 'attachments'),
        throwsA(code('permission_revoked')),
      );
      expect(documents.isCurrent, isFalse);
      expect(f.server.calls, isEmpty);
    },
  );

  test(
    'project draft readers recheck the parent before returning local content',
    () async {
      final f = await fixture();
      await f.setParent(SharedRole.owner);
      await f.setProject('leadership', SharedRole.viewer);
      final documents = await f.repo.openDocuments(
        f.scope,
        localPreviewFeature: 'attachments',
      );
      final ideas = SharedIdeaStorage(f.repo, f.partition, f.scope);
      await ideas.checkDurableAccess();
      // An invalid old draft makes access denial distinguishable from parsing the cache.
      await f.repo.database
          .execute('INSERT INTO local_meta(name,value) VALUES(?,?)', [
            'table_draft:${f.partition}:${f.scope}:${f.task}',
            'private unfinished draft',
          ]);
      f.transport.offline = true;
      f.server.calls.clear();
      await f.setParent(SharedRole.viewer);
      await expectLater(
        ideas.checkDurableAccess(),
        throwsA(code('permission_revoked')),
      );
      await expectLater(
        documents.tables.loadDraft(f.task),
        throwsA(code('permission_revoked')),
      );
      expect(f.server.calls, isEmpty);
    },
  );

  test(
    'visible task closes when a parent retires during a failed legacy access refresh',
    () async {
      final f = await fixture();
      await f.setParent(SharedRole.owner);
      await f.setProject('leadership', SharedRole.viewer);
      final key = 'capabilities:${f.partition}';
      final row = (await f.repo.database.rows(
        'SELECT value FROM local_meta WHERE name=?',
        [key],
      )).single;
      final caps = jsonDecode(row['value'] as String) as Map<String, dynamic>;
      caps['accountChangeVersions'] = [];
      await f.repo.database.execute(
        'UPDATE local_meta SET value=? WHERE name=?',
        [jsonEncode(caps), key],
      );
      var changed = false;
      f.server.beforeCall = (operation, _, _) async {
        if (operation == 'scopes.list') {
          await f.setParent(SharedRole.viewer);
          changed = true;
          throw const CollaborationException('network');
        }
      };
      final result = await f.repo.refreshVisibleTaskTarget(f.target(inbox: []));
      expect(changed, isTrue);
      expect(result.status, NotificationOpenStatus.permissionDenied);
      await f.repo.refreshLocal(scopeIds: {_Fixture.parentId});
      expect(f.repo.state.data.containsKey(f.scope), isFalse);
    },
  );

  test(
    'write blocked member and reconciliation debt still permit admitted reads',
    () async {
      final f = await fixture();
      await f.scopeFlags({'role': 'member'});
      await f.repo.database.execute('UPDATE scopes SET blocked=1 WHERE id=?', [
        f.scope,
      ]);
      await f.repo.database.execute(
        'INSERT OR REPLACE INTO local_meta(name,value) VALUES(?,?)',
        ['scope_reconciliation:${f.partition}:${f.scope}', 'missing'],
      );
      await f.repo.refreshLocal();
      expect(f.repo.state.scopes.single.blocked, isTrue);
      expect(
        (await f.repo.openNotificationTarget(f.target())).status,
        NotificationOpenStatus.available,
      );
      expect(f.server.calls, isEmpty);
    },
  );

  test(
    'durable invalid session blocks fast path before refreshLocal',
    () async {
      final f = await fixture();
      await f.repo.database
          .execute('INSERT INTO local_meta(name,value) VALUES(?,?)', [
            'invalid_session:${f.partition}:${f.repo.state.session!.deviceId}',
            'device_revoked',
          ]);
      expect(
        (await f.repo.openNotificationTarget(f.target())).status,
        NotificationOpenStatus.permissionDenied,
      );
      expect(f.server.calls, isEmpty);
    },
  );

  test('restore fence cannot expose cached projection as ready', () async {
    final f = await fixture();
    await f.repo.database.execute(
      'INSERT INTO crypto_restore_fences(partition,minimum_transport,backup_id,state) VALUES(?,2,?,?)',
      [f.partition, 'synthetic-backup', 'requires_reconciliation'],
    );
    expect(
      (await f.repo.openNotificationTarget(f.target())).status,
      NotificationOpenStatus.requiresConnection,
    );
    expect(f.server.calls, isEmpty);
  });

  test('an inbox id cannot be substituted for another target', () async {
    final f = await fixture();
    await f.inbox(id: newSharedId());
    await expectLater(
      f.repo.openNotificationTarget(f.target()),
      throwsA(code('invalid_notification_target')),
    );
    expect(f.server.calls, isEmpty);
  });

  for (final mode in ['newer', 'missing inbox', 'missing record']) {
    test('$mode cannot be reported as a local hit', () async {
      final f = await fixture();
      if (mode == 'newer') await f.inbox(revision: 2);
      if (mode == 'missing inbox') {
        await f.repo.database.execute('DELETE FROM inbox');
      }
      if (mode == 'missing record') {
        await f.repo.database.execute('DELETE FROM records WHERE id=?', [
          f.task,
        ]);
      }
      f.server.beforeCall = (operation, _, _) async {
        if (operation == 'inbox.open') {
          throw const CollaborationException('network');
        }
      };
      final result = await f.repo.openNotificationTarget(f.target());
      expect(f.server.calls.map((c) => c.operation), ['inbox.open']);
      expect(
        result.status,
        mode == 'missing record'
            ? NotificationOpenStatus.requiresConnection
            : NotificationOpenStatus.offline,
      );
    });
  }

  test('known tombstone returns deleted without network', () async {
    final f = await fixture();
    await f.repo.database.execute('UPDATE records SET deleted=1 WHERE id=?', [
      f.task,
    ]);
    expect(
      (await f.repo.openNotificationTarget(f.target())).status,
      NotificationOpenStatus.deleted,
    );
    expect(f.server.calls, isEmpty);
  });

  test(
    'shopping item carries its admitted list context without network',
    () async {
      final f = await fixture();
      final list = await f.repo.createShoppingList(
        scopeId: f.scope,
        title: 'List',
      );
      final item = await f.repo.createShoppingItem(
        scopeId: f.scope,
        listId: list,
        title: 'Item',
      );
      await f.inbox(id: item, type: 'shoppingItem', revision: 0);
      f.server.calls.clear();
      final result = await f.repo.openNotificationTarget(
        f.target(id: item, type: 'shoppingItem'),
      );
      expect(result.status, NotificationOpenStatus.available);
      expect(result.target.records.map((r) => '${r.type}:${r.recordId}'), [
        'shoppingItem:$item',
        'shoppingList:$list',
      ]);
      expect(f.server.calls, isEmpty);
    },
  );

  test(
    'finance uses locally complete projection and rejects durable grant loss',
    () async {
      final f = await fixture();
      final id = newSharedId(), date = DateTime.utc(2026, 11, 13);
      final payload = SharedFinanceAccount(
        id: id,
        createdAt: date,
        updatedAt: date,
        name: 'Account',
        currency: 'EUR',
      ).toPayload();
      const grant = SharedFinancePolicy(
        enabled: true,
        grant: SharedFinanceGrant.read,
        revision: 1,
      );
      await f.repo.database.execute(
        'INSERT INTO finance_records(partition,scope_id,id,type,local_revision,server_revision,payload,deleted) VALUES(?,?,?,\'financeAccount\',1,1,?,0)',
        [f.partition, f.scope, id, jsonEncode(payload)],
      );
      await f.repo.database.execute(
        'UPDATE scopes SET finance_policy=?,finance_complete=1 WHERE id=?',
        [jsonEncode(grant.toJson()), f.scope],
      );
      await f.inbox(id: id, type: 'financeAccount');
      await f.repo.refreshLocal();
      final target = f.target(id: id, type: 'financeAccount');
      expect(
        (await f.repo.openNotificationTarget(target)).status,
        NotificationOpenStatus.available,
      );
      await f.repo.database.execute(
        'UPDATE scopes SET finance_policy=? WHERE id=?',
        [jsonEncode(const SharedFinancePolicy().toJson()), f.scope],
      );
      expect(
        (await f.repo.openNotificationTarget(target)).status,
        NotificationOpenStatus.permissionDenied,
      );
      expect(f.server.calls, isEmpty);
    },
  );
}
