import 'dart:convert';
import 'dart:typed_data';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kanban/organizer/data/authority_reuse_controller.dart';
import 'package:kanban/organizer/data/collaboration_database.dart';
import 'package:kanban/organizer/data/collaboration_transport.dart';
import 'package:kanban/organizer/data/device_session_store.dart';
import 'package:kanban/organizer/data/e2ee/account_crypto_store.dart';
import 'package:kanban/organizer/data/e2ee/account_crypto_v2_workflow.dart';
import 'package:kanban/organizer/data/e2ee/account_directory_repository.dart';
import 'package:kanban/organizer/data/e2ee/account_directory_v2.dart';
import 'package:kanban/organizer/data/e2ee/crypto_codec.dart';
import 'package:kanban/organizer/data/e2ee/crypto_identity_store.dart';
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

class _Wire implements CollaborationTransport {
  _Wire(this.own, this.failure);
  final VerifiedAccountDirectory own;
  final Object failure;
  final calls = <String>[];
  @override
  Future<Map<String, dynamic>> call({
    required String serverUrl,
    required String operation,
    Map<String, Object?> params = const {},
    String? token,
    bool allowLocalHttp = false,
  }) async {
    calls.add(operation);
    if (operation == 'capabilities') {
      return {'serverId': own.serverId, 'cryptoAuthoritySnapshotVersions': []};
    }
    if (operation == 'crypto2.account.scopeObservations') {
      return {'observations': [], 'hasMore': false};
    }
    if (operation == 'crypto2.account.status') {
      return {
        'serverId': own.serverId,
        'accountId': own.accountId,
        'initialized': true,
        'generation': own.generation,
        'headHash': own.headHash,
        'snapshotHash': own.snapshotHash,
        'deviceSnapshotHash': own.deviceSnapshotHash,
      };
    }
    if (operation == 'crypto2.scope.headGet' ||
        operation == 'crypto2.directory.status') {
      throw failure;
    }
    throw StateError('Unexpected transport operation $operation');
  }

  @override
  void close() {}
}

Future<(SessionCryptoAccess, _Wire, AuthorityReuseController)> _setup(
  Object failure,
) async {
  final crypto = CryptoCodec(await SodiumInit.init());
  final reducer = AccountDirectoryV2(crypto);
  final root = crypto.sodium.crypto.sign.keyPair();
  final box = crypto.sodium.crypto.box.keyPair();
  final device = crypto.sodium.crypto.sign.keyPair();
  addTearDown(() {
    root.dispose();
    box.dispose();
    device.dispose();
  });
  final server = crypto.randomId();
  final account = crypto.randomId();
  final deviceId = crypto.randomId();
  final fingerprint = crypto.fingerprint(root.publicKey, box.publicKey);
  final init = await reducer.prepare(
    previous: null,
    serverId: server,
    accountId: account,
    deviceId: deviceId,
    identityEpochId: crypto.randomId(),
    operation: 'crypto2.account.initialize',
    signer: 'root',
    pinnedRootFingerprint: fingerprint,
    signingKey: root.secretKey,
    payload: {
      'rootSigningKeyBase64': base64Encode(root.publicKey),
      'rootEncryptionKeyBase64': base64Encode(box.publicKey),
      'deviceSigningKeyBase64': base64Encode(device.publicKey),
      'deviceEncryptionKeyBase64': base64Encode(box.publicKey),
      'keyringCiphertextBase64': base64Encode(Uint8List(48)),
    },
  );
  final db = CollaborationDatabase(NativeDatabase.memory());
  addTearDown(db.close);
  final session = DeviceSession(
    AccountSession(
      serverUrl: 'https://synthetic.invalid/',
      serverId: server,
      accountId: account,
      deviceId: deviceId,
      userId: 1,
      username: 'synthetic',
      displayName: 'Synthetic',
      expiresAt: DateTime.utc(2030),
    ),
    'synthetic',
  );
  final store = CryptoIdentityStore(db, _Secure(), session.profile.partition);
  await store.pinRoot(
    account,
    server,
    fingerprint,
    genesisFingerprint: fingerprint,
  );
  await store.append(account, init.entry);
  await store.remember(init.result, 'verified');
  final wire = _Wire(init.result, failure);
  final controller = AuthorityReuseController()..allowIfCurrent(0);
  final directory = AccountDirectoryRepository(
    reducer: reducer,
    session: session,
    transport: wire,
    store: store,
    isCurrent: () => true,
    authorityReuse: controller,
  );
  return (
    SessionCryptoAccess(account: AccountCryptoV2Workflow(directory)),
    wire,
    controller,
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const scope = 'ee052f2b-dda3-40d1-8907-4121e17d458f';
  for (final member in [false, true]) {
    for (final failure in <Object>[
      const CollaborationException('network'),
      const CollaborationApiException('rate_limited'),
      const CollaborationApiException('permission_revoked'),
      const FormatException('signature_invalid'),
    ]) {
      test(
        'real authority ${member ? 'member' : 'head'} failure $failure',
        () async {
          final (access, wire, controller) = await _setup(failure);
          final before = controller.tokenForScope(scope);
          final other = controller.tokenForScope('independent');
          final operation = access.createReadOperation();
          await expectLater(
            operation.run(
              () => member
                  ? access.currentMemberDirectory(
                      scope,
                      'a' * 64,
                      access.account.directory.accountId,
                    )
                  : access.currentHead(scope, online: true),
            ),
            throwsA(same(failure)),
          );
          expect(
            wire.calls,
            contains(
              member ? 'crypto2.directory.status' : 'crypto2.scope.headGet',
            ),
          );
          expect(
            operation.isActive,
            isFalse,
            reason:
                'A failed short proof lease must close even when durable evidence survives',
          );
          final transient =
              failure is CollaborationException &&
              ['network', 'rate_limited'].contains(failure.code);
          expect(identical(controller.tokenForScope(scope), before), transient);
          if (transient || failure is FormatException) {
            expect(controller.tokenForScope('independent'), same(other));
          }
        },
      );
    }
  }
}
