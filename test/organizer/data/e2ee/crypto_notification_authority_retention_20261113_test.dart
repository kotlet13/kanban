import 'dart:convert';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kanban/organizer/data/account_work_coordinator.dart';
import 'package:kanban/organizer/data/authority_reuse_controller.dart';
import 'package:kanban/organizer/data/collaboration_database.dart';
import 'package:kanban/organizer/data/collaboration_transport.dart';
import 'package:kanban/organizer/data/device_session_store.dart';
import 'package:kanban/organizer/data/e2ee/account_crypto_store.dart';
import 'package:kanban/organizer/data/e2ee/account_directory_repository.dart';
import 'package:kanban/organizer/data/e2ee/account_directory_v2.dart';
import 'package:kanban/organizer/data/e2ee/crypto_identity_store.dart';
import 'package:kanban/organizer/data/e2ee/crypto_json.dart';
import 'package:kanban/organizer/domain/collaboration_models.dart';

const _scope = 'scope-A', _other = 'scope-B', _own = 'own';
final _head = 'a' * 64;
String _canonical(Map<String, dynamic> value) =>
    utf8.decode(CryptoJson.encode(value));

class _Secure implements AccountCryptoStore {
  final values = <String, String>{};
  @override
  Future<String?> read(String key) async => values[key];
  @override
  Future<void> write(String key, String value) async => values[key] = value;
}

// Admission is the seam: these tests exercise repository transport and actual
// retained wire evidence, not cryptographic verification of a synthetic head.
class _Reducer implements AccountDirectoryV2 {
  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw StateError('Unexpected directory reducer in retention test');
}

class _Wire implements CollaborationTransport {
  final calls = <String>[];
  String? failure;
  void Function(String operation)? beforeSend;
  int get snapshots =>
      calls.where((op) => op == 'crypto2.authority.snapshot').length;

  @override
  Future<Map<String, dynamic>> call({
    required String serverUrl,
    required String operation,
    Map<String, Object?> params = const {},
    String? token,
    bool allowLocalHttp = false,
  }) async {
    calls.add(operation);
    beforeSend?.call(operation);
    final error = failure;
    if (error != null) throw CollaborationApiException(error);
    if (operation == 'capabilities') {
      return {
        'serverId': 'server',
        'cryptoAuthoritySnapshotVersions': [1],
      };
    }
    if (operation == 'crypto2.authority.snapshot') {
      return {
        'version': 1,
        'serverId': 'server',
        'accountId': _own,
        'deviceId': 'device',
        'entries': [
          {
            'operation': 'crypto2.scope.headGet',
            'params': {'scopeId': _scope},
            'result': {'headHash': _head},
          },
        ],
      };
    }
    return {'operation': operation};
  }

  @override
  void close() {}
}

class _Fixture {
  _Fixture() {
    final session = DeviceSession(
      AccountSession(
        serverUrl: 'https://synthetic.invalid/',
        serverId: 'server',
        accountId: _own,
        deviceId: 'device',
        userId: 1,
        username: 'synthetic',
        displayName: 'Synthetic',
        expiresAt: DateTime.utc(2030),
      ),
      'synthetic',
    );
    final partition = session.profile.partition;
    secure.values['scope2:$partition:$_scope'] = _canonical({
      'epoch': 1,
      'headHash': _head,
    });
    secure.values['directory2:$partition:$_own'] = _canonical({
      'generation': 1,
      'headHash': 'b' * 64,
      'snapshotHash': 'c' * 64,
      'deviceSnapshotHash': 'd' * 64,
      'trustState': 'verified',
    });
    repo = AccountDirectoryRepository(
      reducer: _Reducer(),
      session: session,
      transport: wire,
      store: CryptoIdentityStore(db, secure, partition),
      isCurrent: () => current,
      authorityReuse: controller,
    );
    addTearDown(db.close);
  }

  final db = CollaborationDatabase(NativeDatabase.memory());
  final secure = _Secure(), wire = _Wire();
  final controller = AuthorityReuseController()..allowIfCurrent(0);
  late final AccountDirectoryRepository repo;
  bool current = true;

  Future<void> read({bool admit = false}) => repo.withRetainedAuthorityReads(
    () => repo.withAuthoritySnapshot(
      () async {
        expect(await repo.call('crypto2.scope.headGet', {'scopeId': _scope}), {
          'headHash': _head,
        });
        if (admit) {
          await repo.admitVerifiedScopeAuthority(_scope, _head, [_own]);
        }
      },
      isValid: () async => current,
      onMutation: () {},
    ),
  );
}

void main() {
  for (final operation in const [
    'crypto2.inbox.open',
    'crypto2.inbox.group',
    'crypto2.inbox.read',
    'crypto2.inbox.preferences.set',
    'crypto2.reminders.put',
    'crypto2.reminders.cancel',
  ]) {
    test('$operation keeps admitted authority but still dispatches', () async {
      final f = _Fixture();
      await f.read(admit: true);
      final generation = f.controller.generation;
      final other = f.controller.tokenForScope(_other);
      var operationBarriers = 0;
      final signed =
          !operation.endsWith('.open') && !operation.endsWith('.group');
      await f.repo.withAuthoritySnapshot(
        () async {
          await f.repo.call(operation, {
            if (signed) 'commandBase64': 'synthetic-command',
            'scopeId': _scope,
          });
        },
        isValid: () async => true,
        onMutation: () => operationBarriers++,
      );
      await f.read();
      expect(f.controller.generation, generation);
      expect(identical(f.controller.tokenForScope(_other), other), isTrue);
      expect(f.wire.snapshots, 1);
      expect(f.wire.calls.where((op) => op == operation), hasLength(1));
      expect(operationBarriers, 1);
      expect(AccountWorkCoordinator.readOperations, isNot(contains(operation)));
    });
  }

  for (final operation in const [
    'crypto2.future.authorityWrite',
    'crypto2.scope.rotate',
    'crypto2.inbox.open',
  ]) {
    test('signed $operation retires evidence before transport', () async {
      final f = _Fixture();
      await f.read(admit: true);
      final generation = f.controller.generation;
      f.wire.beforeSend = (op) {
        if (op == operation) {
          expect(f.controller.generation, generation + 1);
        }
      };
      await f.repo.call(operation, {'commandBase64': 'synthetic-command'});
      await f.read();
      expect(f.wire.snapshots, 2);
    });
  }

  test('known scope denial retires only its evidence', () async {
    final f = _Fixture();
    await f.read(admit: true);
    final other = f.controller.tokenForScope(_other);
    f.wire.failure = 'permission_revoked';
    await expectLater(
      f.repo.call('crypto2.inbox.read', {'scopeId': _scope}),
      throwsA(isA<CollaborationApiException>()),
    );
    f.wire.failure = null;
    expect(identical(f.controller.tokenForScope(_other), other), isTrue);
    await f.read();
    expect(f.wire.snapshots, 2);
  });

  for (final error in const [
    'device_revoked',
    'auth_required',
    'session_expired',
    'invalid_credentials',
    'server_identity_changed',
  ]) {
    test('$error retires account evidence even on a scoped request', () async {
      final f = _Fixture();
      await f.read(admit: true);
      final other = f.controller.tokenForScope(_other);
      final account = f.controller.tokenForScope(null);
      f.wire.failure = error;
      await expectLater(
        f.repo.call('crypto2.inbox.read', {'scopeId': _scope}),
        throwsA(isA<CollaborationApiException>()),
      );
      f.wire.failure = null;
      expect(identical(f.controller.tokenForScope(_other), other), isFalse);
      expect(identical(f.controller.tokenForScope(null), account), isFalse);
      await f.read();
      expect(f.wire.snapshots, 2);
    });
  }

  test(
    'notification transport failure does not invent an access change',
    () async {
      final f = _Fixture();
      await f.read(admit: true);
      final generation = f.controller.generation;
      f.wire.failure = 'network';
      await expectLater(
        f.repo.call('crypto2.inbox.open', {'id': 1}),
        throwsA(isA<CollaborationApiException>()),
      );
      f.wire.failure = null;
      await f.read();
      expect(f.controller.generation, generation);
      expect(f.wire.snapshots, 1);
    },
  );
}
