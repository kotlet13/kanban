import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kanban/organizer/data/collaboration_database.dart';
import 'package:kanban/organizer/data/collaboration_repository.dart';
import 'package:kanban/organizer/data/device_session_store.dart';
import 'package:kanban/organizer/data/e2ee/crypto_business_payload.dart';
import 'package:kanban/organizer/data/e2ee/crypto_domain_router.dart';
import 'package:kanban/organizer/data/garden_repository.dart';
import 'package:kanban/organizer/data/garden_storage.dart';
import 'package:kanban/organizer/data/portable_backup_document.dart';
import 'package:kanban/organizer/domain/collaboration_models.dart';
import 'package:kanban/organizer/domain/garden_models.dart';
import 'package:kanban/organizer/domain/garden_scene.dart';
import 'package:kanban/organizer/domain/shared_payload_validation.dart';

import '../support/synthetic_content_route_guard.dart';
import 'collaboration_repository_test.dart'
    show FakeServer, FakeTransport, MemorySessionStore;
import 'garden_repository_test.dart' as original;
import 'garden_scene_test.dart' show sceneGarden;
import 'garden_seasons_test.dart' as seasonal;

Map<String, dynamic> _map(Object value) =>
    jsonDecode(jsonEncode(value)) as Map<String, dynamic>;

Garden positionedGarden() => sceneGarden().copyWith(
  seasons: [
    GardenSeason(
      year: 2028,
      plantings: [
        seasonal
            .planting(id: 61)
            .copyWith(placement: const GardenPlantingPlacement(x: .2, y: .35)),
        seasonal
            .planting(id: 62)
            .copyWith(
              illustration: GardenCropIllustration.carrot,
              placement: const GardenPlantingPlacement(
                x: .15,
                y: .7,
                endX: .85,
                endY: .7,
              ),
            ),
        seasonal.planting(id: 63),
      ],
    ),
  ],
);

class _GardenTransport extends FakeTransport {
  _GardenTransport(super.server);
  @override
  Future<Map<String, dynamic>> call({
    required String serverUrl,
    required String operation,
    Map<String, Object?> params = const {},
    String? token,
    bool allowLocalHttp = false,
  }) async {
    final value = await super.call(
      serverUrl: serverUrl,
      operation: operation,
      params: params,
      token: token,
      allowLocalHttp: allowLocalHttp,
    );
    if (operation != 'capabilities') return value;
    return {
      ...value,
      'recordContractVersions': [1, 2, 3, 4, 5, 6],
      'features': {
        ...Map<String, dynamic>.from(value['features'] as Map),
        'gardens': true,
      },
    };
  }
}

class _Router implements CryptoDomainRouter {
  int calls = 0;
  @override
  Future<Map<String, dynamic>> dispatch({
    required DeviceSession session,
    required String operation,
    required Map<String, Object?> params,
    required Set<String> protectedScopeIds,
  }) async {
    calls++;
    return {'encrypted': true};
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  test('point and row preserve exact bed coordinates through v4 document', () {
    final source = positionedGarden();
    final wire = _map(source.toJson());
    expect(wire['version'], 4);
    final restored = Garden.fromJson(wire);
    expect(restored.toJson(), wire);
    final plants = restored.seasons.single.plantings;
    expect(plants[0].placement!.isPoint, isTrue);
    expect(plants[0].placement!.endX, .2);
    expect(plants[1].placement!.isPoint, isFalse);
    expect(plants[1].placement!.toJson(), {
      'x': .15,
      'y': .7,
      'endX': .85,
      'endY': .7,
    });
    expect(plants[2].placement, isNull);
    expect(
      (wire['seasons'][0]['plantings'][2] as Map).containsKey('placement'),
      isTrue,
    );
    final resized = restored.copyWith(
      areas: [restored.areas.single.copyWith(width: .5)],
    );
    expect(resized.seasons.single.toJson(), restored.seasons.single.toJson());
  });

  test('existing v2 and v3 documents retain exact keys and encoded bytes', () {
    for (final source in [seasonal.richGarden(), sceneGarden()]) {
      final wire = jsonEncode(source.toJson());
      expect(wire.contains('placement'), isFalse);
      expect(jsonEncode(Garden.fromJson(_map(source.toJson())).toJson()), wire);
    }
    final legacy = Garden.fromJson(seasonal.legacyGarden());
    expect(legacy.documentVersion, 2);
    expect(legacy.toJson().containsKey('widthMeters'), isFalse);
  });

  test('recognized v4 remains v4 after clearing every placement', () {
    final source = Garden.fromJson(_map(positionedGarden().toJson()));
    final cleared = source.copyWith(
      seasons: [
        source.seasons.single.copyWith(
          plantings: source.seasons.single.plantings.map(
            (p) => p.copyWith(clearPlacement: true),
          ),
        ),
      ],
    );
    expect(cleared.documentVersion, 4);
    expect(Garden.fromJson(_map(cleared.toJson())).documentVersion, 4);
    expect(
      cleared.seasons.single.plantings.every((p) => p.placement == null),
      isTrue,
    );
    expect(GardenSnapshot(gardens: [cleared]).toJson()['version'], 4);
  });

  test(
    'undo base can retain the committed format without retaining placements',
    () {
      final old = sceneGarden();
      final positioned = positionedGarden();
      final undo = old.copyWith(
        minimumFormatVersion: positioned.documentVersion,
      );
      expect(undo.documentVersion, 4);
      expect(
        undo.seasons
            .expand((s) => s.plantings)
            .every((p) => p.placement == null),
        isTrue,
      );
      expect(undo.copyWith(minimumFormatVersion: 2).documentVersion, 4);
      expect(Garden.fromJson(_map(undo.toJson())).toJson(), undo.toJson());
      final unsavedClear = positioned.copyWith(seasons: []);
      expect(unsavedClear.documentVersion, 4);
      expect(
        () => old.copyWith(minimumFormatVersion: 5).validate(),
        throwsFormatException,
      );
    },
  );

  test('v4 rejects missing unknown or out of bed placement data', () {
    for (final alter in <void Function(Map<String, dynamic>)>[
      (p) => p.remove('endX'),
      (p) => p['extra'] = true,
      (p) => p['x'] = -.01,
      (p) => p['endY'] = 1.01,
      (p) => p['y'] = '.5',
      (p) => p['x'] = null,
    ]) {
      final wire = _map(positionedGarden().toJson());
      alter(
        wire['seasons'][0]['plantings'][0]['placement'] as Map<String, dynamic>,
      );
      expect(
        () => Garden.fromJson(wire),
        throwsA(anyOf(isA<FormatException>(), isA<TypeError>())),
      );
    }
    for (final value in [
      double.nan,
      double.infinity,
      double.negativeInfinity,
    ]) {
      expect(
        () => GardenPlantingPlacement(x: value, y: .5).validate(),
        throwsFormatException,
      );
    }
    final wire = _map(positionedGarden().toJson());
    (wire['seasons'][0]['plantings'][2] as Map).remove('placement');
    expect(() => Garden.fromJson(wire), throwsFormatException);
    final future = _map(positionedGarden().toJson())..['version'] = 5;
    expect(() => Garden.fromJson(future), throwsFormatException);
  });

  test(
    'v4 collection accepts older documents but v3 envelope cannot truncate v4',
    () {
      final v4 = positionedGarden();
      final v2 = Garden(
        id: '55555555-5555-4555-8555-555555555555',
        name: 'Old',
        createdAt: original.now,
        updatedAt: original.now,
      );
      final v3 = Garden(
        id: '66666666-6666-4666-8666-666666666666',
        name: 'Measured',
        widthMeters: 5,
        heightMeters: 4,
        createdAt: original.now,
        updatedAt: original.now,
      );
      final wire = _map(GardenSnapshot(gardens: [v2, v3, v4]).toJson());
      expect(
        GardenSnapshot.fromJson(wire).gardens.map((g) => g.documentVersion),
        [2, 3, 4],
      );
      wire['version'] = 3;
      expect(() => GardenSnapshot.fromJson(wire), throwsFormatException);
      final downgraded = _map(v4.toJson())..['version'] = 3;
      expect(() => Garden.fromJson(downgraded), throwsFormatException);
    },
  );

  test('harvest and planting edit retain point and row placements', () {
    final row = positionedGarden().seasons.single.plantings[1];
    final harvested = harvestGardenPlanting(row, DateTime(2028, 9, 10));
    expect(harvested.placement!.toJson(), row.placement!.toJson());
    expect(
      harvested.copyWith(notes: 'New observation').placement,
      same(row.placement),
    );
    expect(
      row
          .copyWith(placement: row.placement!.copyWith(y: .2, endY: .2))
          .placement!
          .y,
      .2,
    );
    expect(row.placement!.y, .7);
  });

  test(
    'real SQLite reopen preserves placements with local durable revisions',
    () async {
      final directory = await Directory.systemTemp.createTemp(
        'garden-placements-',
      );
      addTearDown(() => directory.delete(recursive: true));
      final file = File('${directory.path}/garden.db');
      var db = CollaborationDatabase(NativeDatabase(file));
      var repo = GardenRepository(GardenStorage(db));
      await repo.initialize();
      final source = positionedGarden();
      await repo.createGarden(
        name: source.name,
        widthMeters: source.widthMeters,
        heightMeters: source.heightMeters,
        areas: source.areas,
        seasons: source.seasons,
      );
      final expected = repo.snapshot.gardens.single.toJson();
      await repo.close();
      await db.close();
      db = CollaborationDatabase(NativeDatabase(file));
      repo = GardenRepository(GardenStorage(db));
      await repo.initialize();
      expect(repo.snapshot.gardens.single.toJson(), expected);
      expect(await db.rows('SELECT * FROM outbox'), isEmpty);
      await repo.close();
      await db.close();
    },
  );

  test(
    'JSON and encrypted backup restore preserve complete v4 with no server',
    () async {
      final source = await original.client(),
          jsonTarget = await original.client(),
          encryptedTarget = await original.client();
      final garden = positionedGarden();
      await source.garden.createGarden(
        name: garden.name,
        widthMeters: garden.widthMeters,
        heightMeters: garden.heightMeters,
        areas: garden.areas,
        seasons: garden.seasons,
      );
      final expected = source.garden.snapshot.gardens.single.toJson();
      await jsonTarget.personal.importBackup(
        await source.personal.exportBackup(),
      );
      expect(
        (await GardenStorage(jsonTarget.db).read()).gardens.single.toJson(),
        expected,
      );
      const password = 'Synthetic garden placement backup passphrase';
      final bytes = await source.backup.exportEncryptedBackup(password);
      final decoded = await source.backup.crypto.decrypt(bytes, password);
      validateBackupDocument(decoded);
      expect(decoded['gardens']['version'], 4);
      await encryptedTarget.backup.restoreEncryptedBackup(
        bytes,
        password,
        mode: BackupRestoreMode.replace,
        expectedPersonalRevision:
            (await encryptedTarget.storage.read()).revision,
      );
      expect(
        (await GardenStorage(
          encryptedTarget.db,
        ).read()).gardens.single.toJson(),
        expected,
      );
    },
  );

  test(
    'encrypted business projection retains v4 and old record contracts reject it',
    () {
      final raw = _map(positionedGarden().toJson());
      expect(sharedPayloadContractVersion('garden', raw), 6);
      expect(CryptoBusinessPayload.projection('content', 'garden', raw), raw);
      expect(
        () => validateSharedPayload(
          SharedRecordType.garden,
          raw,
          contractVersion: 5,
        ),
        throwsA(
          isA<CollaborationException>().having(
            (e) => e.code,
            'code',
            'client_upgrade_required',
          ),
        ),
      );
      final changed = _map(raw)..['notes'] = 'User edit';
      final merged =
          CryptoBusinessPayload.merge(raw, changed) as Map<String, dynamic>;
      expect(
        Garden.fromJson(merged).seasons.single.plantings[1].placement!.endX,
        .85,
      );
    },
  );

  test(
    'legacy queue refuses v4 atomically; protected local queue preserves v4 and blocks downgrade',
    () async {
      final db = CollaborationDatabase(NativeDatabase.memory());
      final shared = CollaborationRepository(
        db,
        _GardenTransport(FakeServer()),
        MemorySessionStore(),
        cryptoRouter: _Router(),
        contentRouteGuard: const SyntheticContentRouteGuard(),
      );
      addTearDown(shared.close);
      await shared.initialize();
      await shared.login(
        serverUrl: 'https://synthetic.invalid/',
        username: 'alice',
        password: 'synthetic',
      );
      final scope = await shared.createScope('Placement fixture');
      final partition = shared.state.session!.partition;
      final garden = positionedGarden();
      await expectLater(
        shared.saveGarden(scope, garden, isNew: true),
        throwsA(
          isA<CollaborationException>().having(
            (e) => e.code,
            'code',
            'client_upgrade_required',
          ),
        ),
      );
      expect(
        await db.rows('SELECT * FROM records WHERE id=?', [garden.id]),
        isEmpty,
      );
      expect(
        await db.rows('SELECT * FROM outbox WHERE record_id=?', [garden.id]),
        isEmpty,
      );
      await db.execute(
        "INSERT INTO crypto_scope_state(partition,scope_id,domain,state,floor) VALUES(?,?,'content','active',1)",
        [partition, scope],
      );
      await shared.saveGarden(scope, garden, isNew: true);
      final queued = (await db.rows(
        'SELECT request,wire_version FROM outbox WHERE record_id=?',
        [garden.id],
      )).single;
      expect(queued['wire_version'], 6);
      expect(
        (jsonDecode(queued['request'] as String) as Map)['payload'],
        garden.toJson(),
      );
      final current = (await SharedGardenStorage(
        shared,
        partition,
        scope,
      ).read()).gardens.single;
      final downgrade = sceneGarden().copyWith(revision: current.revision);
      await expectLater(
        shared.saveGarden(scope, downgrade),
        throwsA(
          isA<CollaborationException>().having(
            (e) => e.code,
            'code',
            'client_upgrade_required',
          ),
        ),
      );
      expect(
        await db.rows(
          'SELECT request,wire_version FROM outbox WHERE record_id=?',
          [garden.id],
        ),
        [queued],
      );
    },
  );

  test(
    'queued v4 never falls back to plaintext when crypto evidence disappears',
    () async {
      final db = CollaborationDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final session = DeviceSession(
        AccountSession(
          serverUrl: 'https://synthetic.invalid/',
          serverId: 'server',
          accountId: 'account',
          userId: 1,
          username: 'fixture',
          displayName: 'Fixture',
          deviceId: 'device',
          expiresAt: DateTime.utc(2099),
        ),
        'synthetic-token',
      );
      final params = <String, Object?>{
        'scopeId': 'target',
        'operation': {'type': 'garden', 'payload': positionedGarden().toJson()},
      };
      final router = _Router();
      Future<Map<String, dynamic>?> route() => routeProtectedCryptoDomain(
        database: db,
        session: session,
        operation: 'sync6.push',
        params: params,
        router: router,
        contentGuard: const SyntheticContentRouteGuard(),
        checkCurrent: () {},
      );
      await expectLater(
        route(),
        throwsA(
          isA<CollaborationException>().having(
            (e) => e.code,
            'code',
            'client_upgrade_required',
          ),
        ),
      );
      await db.execute(
        "INSERT INTO crypto_scope_state(partition,scope_id,domain,state,floor) VALUES(?,?,'content','active',1)",
        [session.profile.partition, 'other'],
      );
      await expectLater(
        route(),
        throwsA(
          isA<CollaborationException>().having(
            (e) => e.code,
            'code',
            'client_upgrade_required',
          ),
        ),
      );
      expect(router.calls, 0);
      await db.execute(
        "INSERT INTO crypto_scope_state(partition,scope_id,domain,state,floor) VALUES(?,?,'content','active',1)",
        [session.profile.partition, 'target'],
      );
      expect(await route(), {'encrypted': true});
      expect(router.calls, 1);
    },
  );
}
