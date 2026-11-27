import 'dart:convert';
import 'package:flutter/widgets.dart';
import 'package:kanban/organizer/data/e2ee/scope_crypto_codec.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kanban/organizer/data/collaboration_database.dart';
import 'package:kanban/organizer/data/collaboration_transport.dart';
import 'package:kanban/organizer/data/device_session_store.dart';
import 'package:kanban/organizer/data/e2ee/account_crypto_store.dart';
import 'package:kanban/organizer/data/e2ee/account_crypto_v2_workflow.dart';
import 'package:kanban/organizer/data/e2ee/account_directory_repository.dart';
import 'package:kanban/organizer/data/e2ee/account_directory_v2.dart';
import 'package:kanban/organizer/data/e2ee/crypto_business_router.dart';
import 'package:kanban/organizer/data/e2ee/crypto_codec.dart';
import 'package:kanban/organizer/data/e2ee/crypto_domain_checkpoint.dart';
import 'package:kanban/organizer/data/e2ee/crypto_identity_store.dart';
import 'package:kanban/organizer/data/e2ee/crypto_json.dart';
import 'package:kanban/organizer/data/e2ee/crypto_record_proof_codec.dart';
import 'package:kanban/organizer/data/e2ee/crypto_sync_repository.dart';
import 'package:kanban/organizer/data/e2ee/crypto_sync_store.dart';
import 'package:kanban/organizer/data/e2ee/session_crypto_access.dart';
import 'package:kanban/organizer/domain/collaboration_models.dart';
import 'package:sodium/sodium.dart';

class _Secure implements AccountCryptoStore {
  final values = <String, String>{};
  @override
  Future<String?> read(String key) async => values[key];
  @override
  Future<void> write(String key, String value) async => values[key] = value;
}

class _DirectoryState implements VerifiedAccountDirectory {
  @override
  String get headHash => 'b' * 64;
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Directory extends AccountDirectoryRepository {
  _Directory({
    required super.reducer,
    required super.session,
    required super.transport,
    required super.store,
  }) : super(isCurrent: () => (transport as _Wire).current);
  @override
  Future<VerifiedAccountDirectory> cachedVerifiedDirectory() async =>
      _DirectoryState();
}

class _ObservationStop implements Exception {}

class _Head implements VerifiedScopeHead {
  @override
  String get headHash => 'a' * 64;
  @override
  Map<String, dynamic> get authorization => const {};
  @override
  List<Map<String, dynamic>> get members => const [];
  @override
  Map<String, dynamic> member(String id) => {'financeRole': 'none'};
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

// Already-admitted scope/key seams; real operation leases, authority memo,
// publisher, signed checkpoint reader, observation coordinates and SQL execute.
// Stop before lifecycle admission: this is not a complete scope-proof test.
class _Access extends SessionCryptoAccess {
  _Access({
    required super.account,
    super.singleScopeId,
    required this.wire,
    required this.signer,
    required this.mode,
  });
  final _Wire wire;
  final KeyPair signer;
  final String mode;
  int observedProofs = 0;
  final tailSnapshots = <int>[];
  static final read = CryptoReadContext(
    epoch: 1,
    accessRevision: 0,
    headHash: 'a' * 64,
  );
  Future<void> authorityRead() => withVerifiedOperation(() async {
    await account.directory.call('crypto2.account.status');
  });
  @override
  Future<void> ensureScopeReadKeys(String scopeId, String domain) async {}
  @override
  Future<CryptoReadContext> readContext(String scopeId, String domain) async {
    await authorityRead();
    return read;
  }

  @override
  Future<VerifiedScopeHead> currentHead(
    String scopeId, {
    bool online = false,
  }) async {
    expect(online, true);
    await authorityRead();
    tailSnapshots.add(wire.snapshots);
    if (mode == 'mutation') invalidateAuthorityOperation();
    if (mode == 'expiry') {
      await Future<void>.delayed(const Duration(milliseconds: 5100));
    }
    if (mode == 'lifecycle') {
      WidgetsBinding.instance.handleAppLifecycleStateChanged(
        AppLifecycleState.paused,
      );
    }
    if (mode == 'identity') wire.current = false;
    if (mode == 'coordinates') {
      await account.store.database.execute(
        'UPDATE crypto_domain_checkpoints SET head_hash=? WHERE partition=? AND scope_id=?',
        ['f' * 64, account.store.partition, scopeId],
      );
    }
    if (mode == 'signature') {
      await account.store.database.execute(
        'UPDATE crypto_domain_checkpoints SET authorization=? WHERE partition=? AND scope_id=?',
        [
          jsonEncode({
            ...wire.proof!,
            'signatureBase64': base64Encode(List.filled(64, 0)),
          }),
          account.store.partition,
          scopeId,
        ],
      );
    }
    return _Head();
  }

  @override
  Future<CryptoCheckpointAuthority> verifyDomainCheckpoint(
    Map<String, dynamic> proof, {
    bool onlineAuthorDirectory = false,
  }) async {
    expect(onlineAuthorDirectory, true);
    await authorityRead();
    if (!wire.current) {
      throw const CryptoAuthorityPending('crypto_stale_identity');
    }
    account.directory.reducer.crypto.verifyDomain(
      proof,
      signer.publicKey,
      'JivieE2EE/v2\n',
    );
    observedProofs++;
    tailSnapshots.add(wire.snapshots);
    return CryptoCheckpointAuthority(
      head: _Head(),
      historyBasis: 'verifiedCheckpoint',
    );
  }

  @override
  Future<String> verifiedLifecycleHash(String scopeId) async {
    await authorityRead();
    tailSnapshots.add(wire.snapshots);
    throw _ObservationStop();
  }
}

class _Wire implements CollaborationTransport {
  _Wire(this.scope);
  final String scope;
  Map<String, dynamic>? proof;
  int inventoryReads = 0, snapshots = 0;
  bool current = true, denyAfterPublish = false, revoked = false;
  final snapshotSelectors = <Map<String, Object?>>[];
  late DeviceSession session;
  @override
  Future<Map<String, dynamic>> call({
    required String serverUrl,
    required String operation,
    Map<String, Object?> params = const {},
    String? token,
    bool allowLocalHttp = false,
  }) async {
    if (operation == 'capabilities') {
      return {
        'serverId': session.profile.serverId,
        'cryptoAuthoritySnapshotVersions': [1],
      };
    }
    if (operation == 'crypto2.account.status') return {'syntheticStatus': true};
    if (operation == 'crypto2.authority.snapshot') {
      snapshots++;
      snapshotSelectors.add(params);
      if (revoked || denyAfterPublish && proof != null) {
        throw const CollaborationApiException('permission_revoked');
      }
      return {
        'version': 1,
        'serverId': session.profile.serverId,
        'accountId': session.profile.accountId,
        'deviceId': session.profile.deviceId,
        'entries': [
          {
            'operation': 'crypto2.account.status',
            'params': <String, dynamic>{},
            'result': {'syntheticStatus': true},
          },
        ],
      };
    }
    if (operation != 'crypto2.domain.inventory') {
      throw StateError('unexpected_checkpoint_boundary_operation');
    }
    inventoryReads++;
    final payload = proof == null
        ? null
        : (CryptoJson.decode(cryptoBase64(proof!['commandBase64']))
                  as Map)['payload']
              as Map;
    return {
      'scopeId': scope,
      'domain': 'content',
      'epoch': 1,
      'membershipHeadHash': _Access.read.headHash,
      'scopeSequence': 0,
      'descriptors': [],
      'hasMore': false,
      'checkpoint': payload == null
          ? null
          : {
              'manifestHash': payload['manifestHash'],
              'recordCount': 0,
              'membershipHeadHash': _Access.read.headHash,
              'domainSequence': 0,
              'attestations': [
                {'authorization': proof},
              ],
              'hasMore': false,
            },
    };
  }

  @override
  void close() {}
}

// The command seam models the durable queue's direct transport mutation and
// nested fresh pre-delivery review. Inventory memo, signed reader, publisher,
// scope-state SQL and outer operation lease are the real implementations.
class _Commands implements CryptoSyncRepository {
  _Commands(this.access, this.wire, this.codec, this.key, this.pending);
  final _Access access;
  final _Wire wire;
  final CryptoRecordProofCodec codec;
  final KeyPair key;
  final bool pending;
  late Map<String, dynamic> command;
  @override
  Future<void> pull({
    required String scopeId,
    required String domain,
    required int accessRevision,
  }) async {}
  @override
  Future<String> enqueueCommand({
    required String actionKey,
    required String operation,
    required Map<String, dynamic> payload,
    String? requestId,
  }) async {
    command = codec.signCommand({
      'version': 2,
      'operation': operation,
      'requestId': codec.crypto.randomId(),
      'serverId': access.account.directory.session.profile.serverId,
      'accountId': access.account.directory.accountId,
      'deviceId': access.account.deviceId,
      'signer': 'device',
      'payload': payload,
    }, key.secretKey);
    return 'checkpoint-request';
  }

  @override
  Future<void> resumeUnresolved({Set<String>? requestIds}) async {
    if (access.mode == 'scopedRevokedBeforeWrite') {
      // The outer pull already admitted this scope. The real queued-command
      // guard must see a newly revoked membership before sending the command.
      wire.revoked = true;
      await access.beforeDelivery(command);
    } else {
      await access.withVerifiedOperation(() async {
        if (access.singleScopeId != null) await access.authorityRead();
      }, freshBoundary: true);
    }
    if (!pending) wire.proof = command;
  }

  @override
  Future<Map<String, dynamic>> commandResult(String requestId) async {
    if (pending) {
      throw const CryptoAuthorityPending('crypto_command_receipt_pending');
    }
    return {};
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Context extends CryptoBusinessSession {
  _Context(super.account, super.access, super.db, this.commands, this.signer);
  final _Commands commands;
  final KeyPair signer;
  @override
  CryptoSyncRepository get queue => commands;
  @override
  CryptoDomainCheckpointReader get checkpoints => CryptoDomainCheckpointReader(
    database: database,
    partition: partition,
    codec: codec,
    call: (op, params) => account.directory.call(op, params),
    verify: (proof) async {
      codec.crypto.verifyDomain(proof, signer.publicKey, 'JivieE2EE/v2\n');
      return 'verifiedCheckpoint';
    },
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  for (final mode in [
    'shared',
    'scoped',
    'scopedRevokedBeforeWrite',
    'mutation',
    'expiry',
    'lifecycle',
    'identity',
    'denied',
    'coordinates',
    'signature',
  ]) {
    test('verified pull completion authority boundary $mode', () async {
      final db = CollaborationDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final crypto = CryptoCodec(await SodiumInit.init());
      final key = crypto.sodium.crypto.sign.keyPair();
      addTearDown(key.dispose);
      final scope = crypto.randomId();
      final wire = _Wire(scope)..denyAfterPublish = mode == 'denied';
      final session = DeviceSession(
        AccountSession(
          serverUrl: 'https://completion.invalid',
          serverId: crypto.randomId(),
          accountId: crypto.randomId(),
          userId: 1,
          username: 'synthetic',
          displayName: 'Synthetic',
          deviceId: crypto.randomId(),
          expiresAt: DateTime.utc(2030),
        ),
        'synthetic-token',
      );
      wire.session = session;
      final directory = _Directory(
        reducer: AccountDirectoryV2(crypto),
        session: session,
        transport: wire,
        store: CryptoIdentityStore(db, _Secure(), session.profile.partition),
      );
      if (mode == 'scopedRevokedBeforeWrite') {
        await directory.store.pinRoot(
          directory.accountId,
          session.profile.serverId,
          crypto.fingerprint(key.publicKey, key.publicKey),
        );
      }
      final account = AccountCryptoV2Workflow(directory);
      final access = _Access(
        account: account,
        singleScopeId: mode.startsWith('scoped') ? scope : null,
        wire: wire,
        signer: key,
        mode: mode,
      );
      final commands = _Commands(
        access,
        wire,
        CryptoRecordProofCodec(crypto),
        key,
        false,
      );
      final context = _Context(account, access, db, commands, key);
      await CryptoSyncStore(db, session.profile.partition).checkpoint(
        scopeId: scope,
        domain: 'content',
        epoch: 1,
        accessRevision: 0,
        transportCursor: 0,
        projectionCursor: 0,
        scopeSequence: 0,
        complete: false,
      );
      await expectLater(
        context.pullVerified(scope, 'content'),
        throwsA(
          mode == 'denied' || mode == 'scopedRevokedBeforeWrite'
              ? isA<CollaborationApiException>().having(
                  (e) => e.code,
                  'code',
                  'permission_revoked',
                )
              : mode == 'identity'
              ? isA<CryptoDirectoryException>().having(
                  (e) => e.code,
                  'code',
                  'directory_stale_identity',
                )
              : mode == 'coordinates'
              ? isA<FormatException>()
              : mode == 'signature'
              ? isA<FormatException>().having(
                  (e) => e.message,
                  'message',
                  'crypto_signature',
                )
              : isA<_ObservationStop>(),
        ),
      );
      if (mode == 'lifecycle') {
        WidgetsBinding.instance.handleAppLifecycleStateChanged(
          AppLifecycleState.resumed,
        );
      }
      expect(
        (await db.rows(
          'SELECT complete FROM crypto_scope_state',
        )).single['complete'],
        mode == 'scopedRevokedBeforeWrite' ? 0 : 1,
      );
      if (access.singleScopeId != null) {
        for (final selector in wire.snapshotSelectors) {
          expect(selector['scopeId'], scope);
          expect(selector['includeChildren'], false);
        }
      }
      if (mode == 'shared') {
        expect(
          wire.snapshots,
          2,
        ); // initial read + one new post-publication read
        expect(access.tailSnapshots, [2, 2, 2]);
        expect(access.observedProofs, 1);
      } else if (mode == 'scoped') {
        // Initial pull, fresh command guard, new observation/proof boundary.
        expect(wire.snapshots, 3);
        expect(access.tailSnapshots, [3, 3, 3]);
        expect(access.observedProofs, 1);
      } else if (mode == 'scopedRevokedBeforeWrite') {
        expect(wire.snapshots, 2);
        expect(wire.proof, isNull);
        expect(access.observedProofs, 0);
        expect(
          await db.rows('SELECT * FROM crypto_domain_checkpoints'),
          isEmpty,
        );
      } else if (['mutation', 'expiry', 'lifecycle'].contains(mode)) {
        expect(access.tailSnapshots.first, 2);
        expect(access.tailSnapshots[1], greaterThan(2));
        expect(access.observedProofs, 1);
      } else if (mode == 'coordinates') {
        expect(access.observedProofs, 1);
      } else {
        expect(access.observedProofs, 0);
      }
      expect(
        await db.rows(
          "SELECT * FROM crypto_membership_intents WHERE state='scopeObservationCandidate'",
        ),
        isEmpty,
      );
    });
  }
}
