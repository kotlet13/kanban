import 'dart:convert';
import 'dart:typed_data';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sodium/sodium.dart';
import 'package:kanban/organizer/data/collaboration_database.dart';
import 'package:kanban/organizer/data/collaboration_transport.dart';
import 'package:kanban/organizer/data/device_session_store.dart';
import 'package:kanban/organizer/data/e2ee/account_crypto_store.dart';
import 'package:kanban/organizer/data/e2ee/account_crypto_v2_workflow.dart';
import 'package:kanban/organizer/data/e2ee/account_directory_repository.dart';
import 'package:kanban/organizer/data/e2ee/account_directory_v2.dart';
import 'package:kanban/organizer/data/e2ee/crypto_business_router.dart';
import 'package:kanban/organizer/data/e2ee/scope_crypto_manager.dart';
import 'package:kanban/organizer/data/e2ee/crypto_codec.dart';
import 'package:kanban/organizer/data/e2ee/crypto_domain_router.dart';
import 'package:kanban/organizer/data/e2ee/crypto_identity_store.dart';
import 'package:kanban/organizer/data/e2ee/crypto_lifecycle_evidence.dart';
import 'package:kanban/organizer/data/e2ee/crypto_record_address.dart';
import 'package:kanban/organizer/data/e2ee/crypto_sync_repository.dart';
import 'package:kanban/organizer/data/e2ee/scope_crypto_codec.dart';
import 'package:kanban/organizer/data/e2ee/session_crypto_access.dart';
import 'package:kanban/organizer/domain/collaboration_models.dart';

// Handcrafted already-verified authority/projection seams. Real BusinessSession
// scope projection, lifecycle traversal, SQL, policy rollback and parent-token
// binding run unchanged. This is not a new signature/server verification test.
class _Secure implements AccountCryptoStore {
  final values = <String, String>{};
  @override
  Future<String?> read(String key) async => values[key];
  @override
  Future<void> write(String key, String value) async {
    values[key] = value;
  }
}

class _Own implements VerifiedAccountDirectory {
  _Own(this.accountId, this.serverId);
  @override
  final String accountId;
  @override
  final String serverId;
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

class _Head implements VerifiedScopeHead {
  _Head(
    this.scopeId,
    this.account,
    this.role, {
    this.basis = const [],
    this.others = const [],
    this.intents = const [],
    this.conditions = const [],
  });
  final List<Map<String, dynamic>> basis, others, intents, conditions;
  @override
  List<Map<String, dynamic>> get members => [member(account), ...others];
  @override
  final String scopeId;
  final String account, role;
  @override
  String get headHash => 'a' * 64;
  @override
  int get epoch => 1;
  @override
  int get accessRevision => 2;
  @override
  Map<String, dynamic> get body => {
    'accessBasis': basis,
    'membershipIntents': intents,
    'invitationPreauthorizations': conditions,
    'initialLifecycleHash': '1' * 64,
    'previousHeadHash': '0' * 64,
    'previousLifecycleHash': null,
  };
  @override
  Map<String, dynamic> member(String id) {
    if (id != account) throw const FormatException('fixture_member');
    return {'accountId': id, 'role': role, 'financeRole': 'none'};
  }

  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

class _Transport implements CollaborationTransport {
  _Transport(this.f);
  final _Fixture f;
  final calls = <({String op, Map<String, Object?> params})>[];
  @override
  Future<Map<String, dynamic>> call({
    required String serverUrl,
    required String operation,
    Map<String, Object?> params = const {},
    String? token,
    bool allowLocalHttp = false,
  }) async {
    calls.add((op: operation, params: params));
    if (operation == 'capabilities') {
      return {
        'serverId': f.session.profile.serverId,
        'recordPolicyVersions': <int>[],
      };
    }
    if (operation == 'crypto2.scopes.catalog') {
      final ids = f.descriptors.keys.toList()..sort();
      return {
        'scopes': [
          for (final id in ids)
            {
              'id': id,
              'kind': f.descriptors[id]!['kind'],
              'cryptoOrigin': f.nativeOrigin,
            },
        ],
        'hasMore': false,
      };
    }
    if (operation == 'crypto2.scope.lifecycle.baseline') {
      return {
        'initialLifecycleBaseline': {
          'ownArchived': false,
          'inheritedArchived': false,
        },
      };
    }
    if (operation == 'crypto2.scope.lifecycle.list') {
      return {'states': <Object>[], 'hasMore': false, 'currentRevision': 0};
    }
    throw StateError('Unexpected fixture transport $operation');
  }

  @override
  void close() {}
}

class _Directory implements AccountDirectoryRepository {
  _Directory(this.session, this.reducer, this.store, this.transport, this.own);
  @override
  final DeviceSession session;
  @override
  final AccountDirectoryV2 reducer;
  @override
  final CryptoIdentityStore store;
  @override
  final CollaborationTransport transport;
  final VerifiedAccountDirectory own;
  @override
  String get accountId => session.profile.accountId;
  @override
  bool Function() get isCurrent =>
      () => true;
  @override
  Future<VerifiedAccountDirectory> requireFresh() async => own;
  @override
  Future<Map<String, dynamic>> call(
    String op, [
    Map<String, dynamic> params = const {},
  ]) => transport.call(
    serverUrl: session.profile.serverUrl,
    operation: op,
    params: params,
    token: session.token,
  );
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

class _Access extends SessionCryptoAccess {
  _Access(this.f) : super(account: f.account);
  final _Fixture f;
  final heads = <String>[],
      descriptorReads = <String>[],
      ownerChecks = <String?>[];
  @override
  Future<VerifiedScopeHead> currentHead(
    String scope, {
    bool online = false,
  }) async {
    heads.add(scope);
    if (f.revoked.contains(scope)) {
      throw const CollaborationApiException('permission_revoked');
    }
    return _Head(
      scope,
      f.session.profile.accountId,
      f.roles[scope] ?? 'owner',
      basis: f.bases[scope] ?? const [],
      others: f.others[scope] ?? const [],
      intents: f.intents[scope] ?? const [],
      conditions: f.conditions[scope] ?? const [],
    );
  }

  @override
  Future<Map<String, dynamic>> verifiedScopeDescriptor(
    String scope, {
    bool online = false,
  }) async {
    descriptorReads.add(scope);
    return f.descriptors[scope]!;
  }

  @override
  Future<String> verifyInitialLifecycle(
    String scope,
    Map<String, dynamic> wire, {
    required String scopeHeadHash,
  }) async => '1' * 64;
  @override
  Set<String> observedLifecycleHashes(String scope) => {};
  @override
  Future<bool> isRecordOwner(
    String scope,
    String account, {
    VerifiedScopeHead? head,
    String? parentScopeId,
    bool requireParentEvidence = false,
  }) async {
    ownerChecks.add(parentScopeId);
    return false;
  }
}

class _Fixture {
  _Fixture(this.crypto);
  final CryptoCodec crypto;
  final db = CollaborationDatabase(NativeDatabase.memory());
  late final target = crypto.randomId(),
      other = crypto.randomId(),
      parent = crypto.randomId(),
      task = crypto.randomId();
  final descriptors = <String, Map<String, dynamic>>{};
  final roles = <String, String>{};
  final bases = <String, List<Map<String, dynamic>>>{},
      others = <String, List<Map<String, dynamic>>>{};
  final intents = <String, List<Map<String, dynamic>>>{};
  final conditions = <String, List<Map<String, dynamic>>>{};
  final revoked = <String>{};
  bool nativeOrigin = false;
  late DeviceSession session;
  late AccountCryptoV2Workflow account;
  late _Transport transport;
  late _Access access;
  late CryptoBusinessSession business;
  String get p => session.profile.partition;
  Future<void> initialize() async {
    final profile = AccountSession(
      serverUrl: 'https://fixture.invalid/',
      serverId: crypto.randomId(),
      accountId: crypto.randomId(),
      deviceId: crypto.randomId(),
      userId: 1,
      username: 'fixture',
      displayName: 'Fixture',
      expiresAt: DateTime.utc(2030),
    );
    session = DeviceSession(profile, 'synthetic');
    await db.execute('INSERT INTO accounts(partition,profile) VALUES(?,?)', [
      p,
      jsonEncode(profile.toJson()),
    ]);
    transport = _Transport(this);
    account = AccountCryptoV2Workflow(
      _Directory(
        session,
        AccountDirectoryV2(crypto),
        CryptoIdentityStore(db, _Secure(), p),
        transport,
        _Own(profile.accountId, profile.serverId),
      ),
    );
    access = _Access(this);
    business = CryptoBusinessSession(account, access, db);
    for (final id in [target, other, parent]) {
      descriptors[id] = {'kind': 'household', 'accessPolicyVersion': 3};
      await db.execute('INSERT INTO scopes(partition,id,data) VALUES(?,?,?)', [
        p,
        id,
        jsonEncode(
          SharedScope(
            id: id,
            name: 'Cached',
            kind: SharedScopeKind.household,
            role: SharedRole.member,
          ).toJson(),
        ),
      ]);
      final metadata = await business.reservedRecordId(id, 'scopeMetadata');
      final wire = cryptoWireRecordId(
        profile.serverId,
        id,
        'scopeMetadata',
        metadata,
      );
      await db.execute(
        "INSERT INTO crypto_business_records(partition,scope_id,domain,id,type,crypto_revision,record_proof_hash,deleted,raw_payload,projection,history_basis) VALUES(?,?,'content',?,'scopeMetadata',1,?,0,?,?,'currentEpoch')",
        [
          p,
          id,
          wire,
          'b' * 64,
          jsonEncode({'name': 'Verified $id', 'address': null}),
          jsonEncode({'id': metadata}),
        ],
      );
    }
    await db.execute(
      "INSERT INTO records(partition,scope_id,id,type,local_revision,server_revision,payload,deleted) VALUES(?,?,?,'task',1,1,'{}',0)",
      [p, target, task],
    );
    roles[target] = 'member';
  }

  Future<void> cache(Map<String, Object?> changes) async {
    final row = (await db.rows('SELECT data FROM scopes WHERE id=?', [
      target,
    ])).single;
    await db.execute('UPDATE scopes SET data=? WHERE id=?', [
      jsonEncode({...jsonDecode(row['data'] as String) as Map, ...changes}),
      target,
    ]);
  }

  Future<Map<String, dynamic>?> read() =>
      business.visibleTaskScope(CryptoVisibleTaskMetadataTarget(target, task));
}

void main() {
  late CryptoCodec crypto;
  setUpAll(() async {
    crypto = CryptoCodec(await SodiumInit.init());
  });
  Future<_Fixture> setup() async {
    final f = _Fixture(crypto);
    addTearDown(f.db.close);
    await f.initialize();
    return f;
  }

  test(
    'direct project re-invitation releases a previous parent dependency',
    () async {
      final f = await setup();
      f.descriptors[f.target] = {
        'kind': 'project',
        'accessPolicyVersion': 3,
        'parentScopeToken': await CryptoLifecycleEvidence(
          f.access,
        ).parentToken(f.target, f.parent),
      };
      await f.cache({
        'kind': 'project',
        'accessPolicyVersion': 3,
        'accessSource': 'spaceMembership',
        'parentScopeId': f.parent,
        'parentScopeKind': 'household',
      });
      Future<String?> source() async =>
          ((await f.read())?['scopes'] as List?)?.single['accessSource']
              as String?;
      expect(await source(), 'spaceMembership');
      f.intents[f.target] = [
        {
          'accountId': f.session.profile.accountId,
          'invitationId': crypto.randomId(),
          'acceptanceProofHash': 'c' * 64,
        },
      ];
      expect(await source(), 'direct');
    },
  );

  test(
    'preparing a direct project invitation cannot detach inherited access before confirmed consent',
    () async {
      final f = await setup();
      f.descriptors[f.target] = {
        'kind': 'project',
        'accessPolicyVersion': 3,
        'parentScopeToken': await CryptoLifecycleEvidence(
          f.access,
        ).parentToken(f.target, f.parent),
      };
      await f.cache({
        'kind': 'project',
        'accessPolicyVersion': 3,
        'accessSource': 'spaceMembership',
        'parentScopeId': f.parent,
        'parentScopeKind': 'household',
      });
      final invite = crypto.randomId(),
          proof = Uint8List.fromList(utf8.encode('synthetic verified anchor'));
      f.conditions[f.target] = [
        {
          'accountId': f.session.profile.accountId,
          'invitationId': invite,
          'invitationScopeId': f.target,
          'preauthorizationProofHash': await cryptoSha256(proof),
        },
      ];
      Future<String?> source() async =>
          ((await f.read())?['scopes'] as List?)?.single['accessSource']
              as String?;
      await f.db.execute(
        'INSERT INTO crypto_membership_intents VALUES(?,?,?,?,?,?)',
        [f.p, f.target, invite, 'invitationPendingAnchor', proof, proof],
      );
      expect(await source(), 'spaceMembership');
      await f.db.execute(
        "UPDATE crypto_membership_intents SET state='invitationScopeAnchor' WHERE scope_id=?",
        [f.target],
      );
      expect(await source(), 'direct');
    },
  );

  test(
    'new native project refuses an old viewer roster before staging any key',
    () async {
      final f = await setup();
      f.nativeOrigin = true;
      f.descriptors[f.target]!['kind'] = 'project';
      await expectLater(
        ScopeCryptoManager(f.access).initializeEmptyScope(
          scopeId: f.target,
          accessRevision: 0,
          members: [
            {'accountId': f.session.profile.accountId, 'role': 'owner'},
            {'accountId': crypto.randomId(), 'role': 'viewer'},
          ],
        ),
        throwsA(
          isA<CryptoAuthorityPending>().having(
            (e) => e.reason,
            'reason',
            'scope_rotation_required',
          ),
        ),
      );
      expect(f.transport.calls.map((op) => op.op), ['crypto2.scopes.catalog']);
      expect(await f.db.rows('SELECT 1 FROM crypto_scope_keys'), isEmpty);
    },
  );

  test(
    'retired reader cannot obtain a cached key, read context, or record-policy write authority',
    () async {
      final f = await setup();
      f.roles[f.target] = 'viewer';
      final denied = throwsA(
        isA<CryptoAuthorityPending>().having(
          (e) => e.reason,
          'reason',
          'scope_read_forbidden',
        ),
      );
      await expectLater(f.access.getScopeKey(f.target, 'content', 1), denied);
      await expectLater(f.access.readContext(f.target, 'content'), denied);
      await expectLater(
        f.access.writeContext(f.target, 'content', allowRecordPolicy: true),
        denied,
      );
      f.roles[f.target] = 'member';
      expect((await f.access.readContext(f.target, 'content')).epoch, 1);
    },
  );

  test(
    'an admitted writer cannot use a content key still held by a retired reader',
    () async {
      final f = await setup();
      f.others[f.target] = [
        {'accountId': crypto.randomId(), 'role': 'viewer'},
      ];
      await expectLater(
        f.access.writeContext(f.target, 'content'),
        throwsA(
          isA<CryptoAuthorityPending>().having(
            (e) => e.reason,
            'reason',
            'scope_rotation_required',
          ),
        ),
      );
    },
  );

  test(
    'owner rekey drops a direct reader and retains an independently signed organization leader',
    () async {
      final f = await setup();
      final reader = crypto.randomId(), leader = crypto.randomId();
      f.roles[f.target] = 'owner';
      f.descriptors[f.target] = {
        'kind': 'project',
        'accessPolicyVersion': 2,
        'parentScopeToken': await CryptoLifecycleEvidence(
          f.access,
        ).parentToken(f.target, f.parent),
      };
      f.descriptors[f.parent] = {
        'kind': 'organization',
        'accessPolicyVersion': 2,
        'leaderAccountIds': [leader],
      };
      f.others[f.target] = [
        {'accountId': reader, 'role': 'viewer'},
        {'accountId': leader, 'role': 'viewer'},
      ];
      f.others[f.parent] = [
        {'accountId': leader, 'role': 'member'},
      ];
      f.bases[f.target] = [
        {
          'scopeToken': await cryptoSha256(
            utf8.encode(
              'JivieScopeAccessBasis/v2\n${f.session.profile.serverId}:${f.target}:${f.parent}',
            ),
          ),
          'accessRevision': 2,
        },
        {'scopeToken': '0' * 64, 'accessRevision': 0},
      ];
      final manager = ScopeCryptoManager(f.access);
      final source = await f.access.currentHead(f.target);
      final kept = await manager.membersAfterReaderRetirement(source);
      expect(kept.map((m) => m['accountId']), [
        f.session.profile.accountId,
        leader,
      ]);
      expect(source.members.map((m) => m['accountId']), contains(reader));
      f.bases[f.target]!.first['accessRevision'] = 1;
      expect(
        (await manager.membersAfterReaderRetirement(
          await f.access.currentHead(f.target),
        )).map((m) => m['role']),
        ['owner'],
      );
      f.bases[f.target]!.first['accessRevision'] = 2;
      f.others[f.parent]!.single['role'] = 'viewer';
      expect(
        (await manager.membersAfterReaderRetirement(
          await f.access.currentHead(f.target),
        )).map((m) => m['role']),
        ['owner'],
      );
    },
  );

  test(
    'a signed direct viewer supersedes a cached member and closes the target',
    () async {
      final f = await setup();
      f.roles[f.target] = 'viewer';
      expect(await f.read(), isNull);
      final full = await f.business.scopes();
      expect(full['revokedScopeIds'], contains(f.target));
      expect(
        (full['scopes'] as List).map((s) => s['id']),
        isNot(contains(f.target)),
      );
      f.roles[f.target] = 'member';
      expect((await f.read())?['scopes'], isNotEmpty);
    },
  );

  test(
    'preview projection: scoped helper matches full projector without unrelated reads',
    () async {
      final f = await setup();
      final scoped = await f.read();
      expect(scoped, isNotNull);
      expect(
        f.transport.calls.where((x) => x.op == 'crypto2.scopes.catalog'),
        isEmpty,
      );
      expect(
        f.transport.calls
            .where((x) => x.params.containsKey('scopeId'))
            .every((x) => x.params['scopeId'] == f.target),
        isTrue,
      );
      expect(f.access.heads.toSet(), {f.target});
      expect(f.access.descriptorReads.toSet(), {f.target});
      final scope = (scoped!['scopes'] as List).single as Map;
      expect(scope['name'], 'Verified ${f.target}');
      expect(scope['role'], 'member');
      expect(scope['verifiedParentOwner'], isFalse);
      final full = await f.business.scopes();
      expect(
        (full['scopes'] as List).cast<Map>().singleWhere(
          (x) => x['id'] == f.target,
        ),
        scope,
      );
      expect(f.access.descriptorReads.toSet(), {f.target, f.other, f.parent});
    },
  );
  test(
    'preview projection: signed parent binding resolves or safely falls back',
    () async {
      for (final mode in ['current', 'stale', 'revokedParent']) {
        final f = await setup();
        f.descriptors[f.target] = {
          'kind': 'project',
          'accessPolicyVersion': 3,
          'parentScopeToken': await CryptoLifecycleEvidence(f.access)
              .parentToken(
                f.target,
                mode == 'stale' ? crypto.randomId() : f.parent,
              ),
        };
        await f.cache({
          'kind': 'project',
          'parentScopeId': f.parent,
          'parentScopeKind': 'household',
          'verifiedParentOwner': true,
        });
        if (mode == 'revokedParent') {
          final row = (await f.db.rows('SELECT data FROM scopes WHERE id=?', [
            f.parent,
          ])).single;
          await f.db.execute('UPDATE scopes SET data=? WHERE id=?', [
            jsonEncode({
              ...jsonDecode(row['data'] as String) as Map,
              'revoked': true,
            }),
            f.parent,
          ]);
        }
        final result = await f.read();
        if (mode == 'stale') {
          expect(result, isNull);
          continue;
        }
        final scope = (result!['scopes'] as List).single as Map;
        expect(scope['parentScopeId'], f.parent);
        expect(scope['verifiedParentOwner'], isFalse);
        expect(
          scope['parentScopeKind'],
          mode == 'current' ? 'household' : null,
        );
        expect(f.access.descriptorReads.contains(f.parent), mode == 'current');
        expect(f.access.ownerChecks.last, f.parent);
      }
    },
  );
  test(
    'preview projection: missing evidence rollback and target revocation stay guarded',
    () async {
      for (final mode in ['missing', 'rollback', 'revoked']) {
        final f = await setup();
        if (mode == 'missing') {
          await f.db.execute(
            "DELETE FROM crypto_business_records WHERE scope_id=? AND type='scopeMetadata'",
            [f.target],
          );
          expect(await f.read(), isNull);
          expect(f.transport.calls, isEmpty);
          expect(f.access.heads, isEmpty);
        } else if (mode == 'rollback') {
          await f.cache({'recordPolicyVersion': 1});
          await expectLater(
            f.read(),
            throwsA(
              isA<CryptoAuthorityPending>().having(
                (x) => x.reason,
                'reason',
                'crypto_record_policy_activation_rollback',
              ),
            ),
          );
        } else {
          f.revoked.add(f.target);
          await expectLater(
            f.read(),
            throwsA(
              isA<CollaborationApiException>().having(
                (x) => x.code,
                'code',
                'permission_revoked',
              ),
            ),
          );
        }
        expect(
          (await f.db.rows('SELECT blocked FROM scopes WHERE id=?', [
            f.target,
          ])).single['blocked'],
          0,
        );
        expect(
          f.transport.calls.where((x) => x.op == 'crypto2.records.pull'),
          isEmpty,
        );
      }
    },
  );
}
