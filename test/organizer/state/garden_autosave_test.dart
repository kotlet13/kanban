import 'dart:async';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kanban/organizer/data/collaboration_database.dart';
import 'package:kanban/organizer/data/collaboration_repository.dart';
import 'package:kanban/organizer/data/device_session_store.dart';
import 'package:kanban/organizer/data/e2ee/crypto_domain_router.dart';
import 'package:kanban/organizer/data/garden_repository.dart';
import 'package:kanban/organizer/data/garden_storage.dart';
import 'package:kanban/organizer/data/organizer_repository.dart';
import 'package:kanban/organizer/domain/collaboration_models.dart';
import 'package:kanban/organizer/domain/garden_models.dart';
import 'package:kanban/organizer/state/garden_autosave.dart';

import '../data/collaboration_repository_test.dart'
    show FakeServer, FakeTransport, MemorySessionStore;
import '../support/synthetic_content_route_guard.dart';

class LegacyGardenRouter implements CryptoDomainRouter {
  @override
  Future<Map<String, dynamic>> dispatch({
    required DeviceSession session,
    required String operation,
    required Map<String, Object?> params,
    required Set<String> protectedScopeIds,
  }) async => throw StateError('Protected transport was not expected');
}

class GardenTransport extends FakeTransport {
  GardenTransport(super.server);

  @override
  Future<Map<String, dynamic>> call({
    required String serverUrl,
    required String operation,
    Map<String, Object?> params = const {},
    String? token,
    bool allowLocalHttp = false,
  }) async {
    if (operation == 'scopes.members') {
      return {
        'members': [
          {
            'accountId': server.accountIds[server.tokens[token]],
            'userId': 1,
            'username': 'alice',
            'displayName': 'Alice',
            'role': 'owner',
            'active': true,
          },
        ],
      };
    }
    final result = await super.call(
      serverUrl: serverUrl,
      operation: operation,
      params: params,
      token: token,
      allowLocalHttp: allowLocalHttp,
    );
    if (operation != 'capabilities') return result;
    return {
      ...result,
      'recordContractVersions': [1, 2, 3, 4, 5, 6],
      'features': {
        ...Map<String, dynamic>.from(result['features'] as Map),
        'gardens': true,
      },
    };
  }
}

Garden initialGarden() => Garden(
  id: '10000000-0000-4000-8000-000000000001',
  name: 'Synthetic garden',
  createdAt: DateTime.utc(2026, 11, 13),
  updatedAt: DateTime.utc(2026, 11, 13),
);

class PendingSave {
  PendingSave(this.input);
  final Garden input;
  final result = Completer<Garden>();
  Garden get committed => input.copyWith(
    revision: input.revision + 1,
    updatedAt: input.updatedAt.add(const Duration(seconds: 1)),
  );
  void complete() => result.complete(committed);
}

class ControlledWriter {
  final calls = <PendingSave>[];
  Future<Garden> call(Garden value) {
    final request = PendingSave(value);
    calls.add(request);
    return request.result.future;
  }
}

class HookGardenStorage extends GardenStorage {
  HookGardenStorage(super.database);
  void Function()? afterWrite;

  @override
  Future<void> write(
    GardenSnapshot snapshot, {
    required int expectedRevision,
    bool allSpaces = false,
    String? expectedWorkspaceKey,
    int? expectedIdentityGeneration,
  }) async {
    await super.write(
      snapshot,
      expectedRevision: expectedRevision,
      allSpaces: allSpaces,
      expectedWorkspaceKey: expectedWorkspaceKey,
      expectedIdentityGeneration: expectedIdentityGeneration,
    );
    final hook = afterWrite;
    afterWrite = null;
    hook?.call();
  }
}

Future<void> nextTurn() => Future<void>.delayed(Duration.zero);

Garden gardenWithUnpositionedCrop() => initialGarden().copyWith(
  widthMeters: 8,
  heightMeters: 10,
  areas: const [
    GardenArea(
      id: '10000000-0000-4000-8000-000000000002',
      label: 'Bed',
      x: .1,
      y: .1,
      width: .5,
      height: .5,
    ),
  ],
  seasons: [
    GardenSeason(
      year: 2026,
      plantings: const [
        GardenPlanting(
          id: '10000000-0000-4000-8000-000000000003',
          areaId: '10000000-0000-4000-8000-000000000002',
          crop: 'Carrots',
        ),
      ],
    ),
  ],
);

Garden positionCrop(Garden garden) => garden.copyWith(
  seasons: [
    garden.seasons.single.copyWith(
      plantings: [
        garden.seasons.single.plantings.single.copyWith(
          placement: const GardenPlantingPlacement(x: .2, y: .4),
        ),
      ],
    ),
  ],
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'gestures serialize and coalesce edits made during a local write',
    () async {
      final writer = ControlledWriter();
      final editor = GardenAutosaveController(
        initial: initialGarden(),
        save: writer.call,
      );
      addTearDown(editor.dispose);
      editor.apply((g) => g.copyWith(notes: 'First gesture'));
      editor.apply((g) => g.copyWith(notes: 'Second gesture'));
      editor.apply((g) => g.copyWith(name: 'New name'));
      final done = editor.flush();
      expect(writer.calls, hasLength(1));
      writer.calls.first.complete();
      await nextTurn();
      expect(writer.calls, hasLength(2));
      expect(writer.calls.last.input.revision, 1);
      expect(writer.calls.last.input.notes, 'Second gesture');
      expect(writer.calls.last.input.name, 'New name');
      writer.calls.last.complete();
      await done;
      expect(editor.saved!.revision, 2);
      expect(editor.hasPending, isFalse);
      await editor.flush();
      expect(writer.calls, hasLength(2));
    },
  );

  test(
    'own projection before save completion does not conflict with next edit',
    () async {
      final writer = ControlledWriter();
      final editor = GardenAutosaveController(
        initial: initialGarden(),
        save: writer.call,
      );
      addTearDown(editor.dispose);
      editor.apply((g) => g.copyWith(notes: 'First'));
      editor.apply((g) => g.copyWith(notes: 'Second'));
      editor.acceptExternal(writer.calls.first.committed);
      expect(editor.conflict, isFalse);
      final done = editor.flush();
      writer.calls.first.complete();
      await nextTurn();
      expect(writer.calls, hasLength(2));
      editor.acceptExternal(writer.calls.last.committed);
      writer.calls.last.complete();
      await done;
      expect(editor.error, isNull);
      expect(editor.garden.notes, 'Second');
      expect(editor.saved!.revision, 2);
    },
  );

  test(
    'foreign version during save preserves the unsaved gesture and stops',
    () async {
      final writer = ControlledWriter();
      final editor = GardenAutosaveController(
        initial: initialGarden(),
        save: writer.call,
      );
      addTearDown(editor.dispose);
      editor.apply((g) => g.copyWith(notes: 'First'));
      editor.apply((g) => g.copyWith(notes: 'My pending gesture'));
      final done = editor.flush();
      editor.acceptExternal(
        writer.calls.first.committed.copyWith(
          notes: 'Another member',
          revision: 2,
        ),
      );
      writer.calls.first.complete();
      await done;
      expect(editor.conflict, isTrue);
      expect(editor.garden.notes, 'My pending gesture');
      expect(editor.saved!.notes, 'First');
      expect(editor.saved!.revision, 1);
      await editor.retry();
      expect(writer.calls, hasLength(1));
    },
  );

  test(
    'pristine remote refresh accepts content and retires old undo history',
    () async {
      final editor = GardenAutosaveController(
        initial: initialGarden(),
        save: (g) async => g.copyWith(revision: g.revision + 1),
      );
      addTearDown(editor.dispose);
      editor.apply((g) => g.copyWith(notes: 'Mine'));
      await editor.flush();
      expect(editor.canUndo, isTrue);
      editor.acceptExternal(
        editor.saved!.copyWith(notes: 'Newer', revision: 2),
      );
      expect(editor.garden.notes, 'Newer');
      expect(editor.canUndo, isFalse);
      expect(editor.error, isNull);
    },
  );

  test(
    'write failure keeps the latest draft and needs explicit retry',
    () async {
      final writer = ControlledWriter();
      final editor = GardenAutosaveController(
        initial: initialGarden(),
        save: writer.call,
      );
      addTearDown(editor.dispose);
      editor.apply((g) => g.copyWith(notes: 'First'));
      final failed = editor.flush();
      writer.calls.first.result.completeError(
        StateError('Synthetic disk failure'),
      );
      await failed;
      editor.apply((g) => g.copyWith(notes: 'Still retained'));
      await editor.flush();
      expect(writer.calls, hasLength(1));
      expect(editor.hasPending, isTrue);
      expect(editor.saved!.revision, 0);
      final retry = editor.retry();
      expect(writer.calls, hasLength(2));
      expect(writer.calls.last.input.notes, 'Still retained');
      expect(writer.calls.last.input.revision, 0);
      writer.calls.last.complete();
      await retry;
      expect(editor.error, isNull);
      expect(editor.hasPending, isFalse);
    },
  );

  test(
    'undo and redo write new revisions instead of restoring stale metadata',
    () async {
      final calls = <Garden>[];
      final editor = GardenAutosaveController(
        initial: initialGarden(),
        save: (g) async {
          calls.add(g);
          return g.copyWith(revision: g.revision + 1);
        },
      );
      addTearDown(editor.dispose);
      editor.apply((g) => g.copyWith(notes: 'A gesture'));
      await editor.flush();
      editor.undo();
      await editor.flush();
      editor.redo();
      await editor.flush();
      expect(calls.map((g) => g.revision), [0, 1, 2]);
      expect(calls.map((g) => g.notes), ['A gesture', '', 'A gesture']);
      expect(editor.saved!.revision, 3);
    },
  );

  test(
    'undo while a write is active commits a compensating local change',
    () async {
      final writer = ControlledWriter();
      final editor = GardenAutosaveController(
        initial: initialGarden(),
        save: writer.call,
      );
      addTearDown(editor.dispose);
      editor.apply((g) => g.copyWith(notes: 'Moved'));
      editor.undo();
      final done = editor.flush();
      writer.calls.first.complete();
      await nextTurn();
      expect(writer.calls, hasLength(2));
      expect(writer.calls.last.input.revision, 1);
      expect(writer.calls.last.input.notes, '');
      writer.calls.last.complete();
      await done;
      expect(editor.hasPending, isFalse);
      expect(editor.saved!.notes, '');
    },
  );

  test(
    'new untouched garden stays transient until the first actual gesture',
    () async {
      final calls = <Garden>[];
      final editor = GardenAutosaveController(
        initial: initialGarden(),
        initialSaved: false,
        save: (g) async {
          calls.add(g);
          return g;
        },
      );
      addTearDown(editor.dispose);
      editor.acceptExternal(null);
      await editor.flush();
      expect(calls, isEmpty);
      expect(editor.saved, isNull);
      editor.apply((g) => g);
      expect(calls, isEmpty);
      editor.apply((g) => g.copyWith(notes: 'First planting'));
      await editor.flush();
      expect(calls, hasLength(1));
      expect(editor.saved!.id, initialGarden().id);
      expect(editor.error, isNull);
    },
  );

  test(
    'dispose prevents completion notifications and queued follow-up writes',
    () async {
      final writer = ControlledWriter();
      final editor = GardenAutosaveController(
        initial: initialGarden(),
        save: writer.call,
      );
      var notifications = 0;
      editor.addListener(() => notifications++);
      editor.apply((g) => g.copyWith(notes: 'First'));
      editor.apply((g) => g.copyWith(notes: 'Pending'));
      final done = editor.flush();
      editor.dispose();
      final before = notifications;
      writer.calls.first.complete();
      await done;
      expect(notifications, before);
      expect(writer.calls, hasLength(1));
    },
  );

  test(
    'lost write access blocks the next gesture without discarding it',
    () async {
      var allowed = true;
      final writer = ControlledWriter();
      final editor = GardenAutosaveController(
        initial: initialGarden(),
        save: writer.call,
        canWrite: () => allowed,
      );
      addTearDown(editor.dispose);
      editor.apply((g) => g.copyWith(notes: 'First'));
      editor.apply((g) => g.copyWith(notes: 'Pending'));
      final done = editor.flush();
      allowed = false;
      writer.calls.first.complete();
      await done;
      expect(editor.error, isA<GardenAutosaveUnavailableException>());
      expect(editor.garden.notes, 'Pending');
      expect(writer.calls, hasLength(1));
      allowed = true;
      final retry = editor.retry();
      writer.calls.last.complete();
      await retry;
      expect(writer.calls, hasLength(2));
      expect(editor.saved!.notes, 'Pending');
    },
  );

  test(
    'external deletion cannot recreate a saved garden through autosave',
    () async {
      final writer = ControlledWriter();
      final editor = GardenAutosaveController(
        initial: initialGarden(),
        save: writer.call,
      );
      addTearDown(editor.dispose);
      editor.acceptExternal(null);
      editor.apply((g) => g.copyWith(notes: 'Retained draft'));
      await editor.retry();
      expect(editor.conflict, isTrue);
      expect(editor.garden.notes, 'Retained draft');
      expect(writer.calls, isEmpty);
    },
  );

  test(
    'SQLite autosave keeps the draft UUID, owns echoes and rejects stale edits',
    () async {
      final db = CollaborationDatabase(NativeDatabase.memory());
      final storage = GardenStorage(db);
      final repository = GardenRepository(storage);
      await repository.initialize();
      var created = false;
      final editor = GardenAutosaveController(
        initial: initialGarden(),
        initialSaved: false,
        save: (g) async {
          final committed = await repository.saveDraft(
            g,
            isNew: !created,
            expectedWorkspaceKey: 'local',
          );
          created = true;
          return committed;
        },
      );
      final subscription = repository.changes.listen((snapshot) {
        editor.acceptExternal(snapshot.gardens.firstOrNull);
      });
      addTearDown(() async {
        editor.dispose();
        await subscription.cancel();
        await repository.close();
        await db.close();
      });
      editor.apply((g) => g.copyWith(notes: 'Created by gesture'));
      await editor.flush();
      expect(editor.error, isNull);
      final first = editor.saved!;
      expect(first.id, initialGarden().id);
      expect((await storage.read()).gardens.single.toJson(), first.toJson());
      editor.apply((g) => g.copyWith(notes: 'Second gesture'));
      await editor.flush();
      expect(editor.error, isNull);
      expect(editor.saved!.revision, greaterThan(first.revision));
      await expectLater(
        repository.saveDraft(first.copyWith(notes: 'Stale overwrite')),
        throwsA(isA<OrganizerConflictException>()),
      );
      expect((await storage.read()).gardens.single.notes, 'Second gesture');
      expect(await db.rows('SELECT * FROM outbox'), isEmpty);
    },
  );

  test(
    'SQLite save result stays its exact commit when a competing writer queues',
    () async {
      final db = CollaborationDatabase(NativeDatabase.memory());
      final storage = HookGardenStorage(db);
      final repository = GardenRepository(storage);
      final other = GardenRepository(GardenStorage(db));
      await repository.initialize();
      await other.initialize();
      addTearDown(() async {
        await repository.close();
        await other.close();
        await db.close();
      });
      final first = await repository.saveDraft(initialGarden(), isNew: true);
      Future<void>? competing;
      storage.afterWrite = () {
        competing = Zone.root.run(() async {
          await other.reload();
          final current = other.snapshot.gardens.single;
          await other.saveDraft(current.copyWith(notes: 'Competing change'));
        });
      };
      final own = await repository.saveDraft(
        first.copyWith(notes: 'Own commit'),
      );
      await competing;
      expect(own.notes, 'Own commit');
      expect(own.revision, first.revision + 1);
      final latest = (await storage.read()).gardens.single;
      expect(latest.notes, 'Competing change');
      expect(latest.revision, own.revision + 1);
      await expectLater(
        repository.saveDraft(own, expectedWorkspaceKey: 'another-workspace'),
        throwsA(isA<OrganizerConflictException>()),
      );
      expect((await storage.read()).gardens.single.toJson(), latest.toJson());
    },
  );

  test(
    'shared SQLite autosave captures exact commits and refuses a changed account',
    () async {
      final db = CollaborationDatabase(NativeDatabase.memory());
      final shared = CollaborationRepository(
        db,
        GardenTransport(FakeServer()),
        MemorySessionStore(),
        ownsDatabase: false,
        contentRouteGuard: const SyntheticContentRouteGuard(),
        cryptoRouter: LegacyGardenRouter(),
      );
      await shared.initialize();
      await shared.login(
        serverUrl: 'https://synthetic.invalid/',
        username: 'alice',
        password: 'synthetic',
      );
      final scope = await shared.createScope('Synthetic garden household');
      final storage = SharedGardenStorage(
        shared,
        shared.state.session!.partition,
        scope,
      );
      final repository = GardenRepository(storage);
      await repository.initialize();
      var created = false;
      final editor = GardenAutosaveController(
        initial: initialGarden(),
        initialSaved: false,
        save: (garden) async {
          final result = await repository.saveDraft(
            garden,
            isNew: !created,
            expectedWorkspaceKey: storage.workspaceKey,
          );
          created = true;
          return result;
        },
      );
      final projectionErrors = <Object>[];
      final subscription = repository.changes.listen(
        (snapshot) => editor.acceptExternal(snapshot.gardens.firstOrNull),
        onError: (Object error) => projectionErrors.add(error),
      );
      addTearDown(() async {
        editor.dispose();
        await subscription.cancel();
        await repository.close();
        await shared.close();
        await db.close();
      });
      editor.apply((garden) => garden.copyWith(notes: 'Shared first gesture'));
      await editor.flush();
      expect(editor.error, isNull);
      final first = editor.saved!;
      editor.apply((garden) => garden.copyWith(notes: 'Shared second gesture'));
      await editor.flush();
      expect(editor.error, isNull);
      expect(editor.saved!.revision, greaterThan(first.revision));
      expect(
        (await storage.read()).gardens.single.toJson(),
        editor.saved!.toJson(),
      );
      final before = await db.rows('SELECT * FROM outbox');
      expect(before, isNotEmpty);
      await shared.signOut();
      editor.apply(
        (garden) => garden.copyWith(notes: 'Retained after signout'),
      );
      await editor.flush();
      expect(editor.error, isNotNull);
      expect(editor.garden.notes, 'Retained after signout');
      expect(await db.rows('SELECT * FROM outbox'), before);
      expect(projectionErrors, everyElement(isA<CollaborationException>()));
    },
  );

  test(
    'gesture from completion listener starts after the previous drain exits',
    () async {
      final writer = ControlledWriter();
      final editor = GardenAutosaveController(
        initial: initialGarden(),
        save: writer.call,
      );
      addTearDown(editor.dispose);
      var completedNotifications = 0;
      editor.addListener(() {
        if (!editor.saving &&
            !editor.hasPending &&
            editor.saved!.revision == 1) {
          completedNotifications++;
          if (completedNotifications == 2) {
            editor.apply((g) => g.copyWith(notes: 'Completion gesture'));
          }
        }
      });
      editor.apply((g) => g.copyWith(notes: 'First'));
      writer.calls.first.complete();
      await editor.flush();
      await nextTurn();
      expect(writer.calls, hasLength(2));
      expect(writer.calls.last.input.revision, 1);
      expect(writer.calls.last.input.notes, 'Completion gesture');
      writer.calls.last.complete();
      await editor.flush();
      expect(editor.hasPending, isFalse);
    },
  );

  test(
    'SQLite undo and redo retain format four after the first placement commit',
    () async {
      final db = CollaborationDatabase(NativeDatabase.memory());
      final storage = GardenStorage(db);
      final repository = GardenRepository(storage);
      await repository.initialize();
      final initial = await repository.saveDraft(
        gardenWithUnpositionedCrop(),
        isNew: true,
      );
      expect(initial.documentVersion, 3);
      final editor = GardenAutosaveController(
        initial: initial,
        save: (garden) => repository.saveDraft(garden),
      );
      addTearDown(() async {
        editor.dispose();
        await repository.close();
        await db.close();
      });
      editor.apply(positionCrop);
      await editor.flush();
      expect(editor.error, isNull);
      expect(editor.saved!.documentVersion, 4);
      editor.undo();
      await editor.flush();
      expect(editor.error, isNull);
      final undone = (await storage.read()).gardens.single;
      expect(undone.documentVersion, 4);
      expect(undone.seasons.single.plantings.single.placement, isNull);
      expect(undone.revision, initial.revision + 2);
      editor.redo();
      await editor.flush();
      final redone = (await storage.read()).gardens.single;
      expect(editor.error, isNull);
      expect(redone.documentVersion, 4);
      expect(redone.seasons.single.plantings.single.placement!.x, .2);
      expect(redone.revision, initial.revision + 3);
      expect(editor.hasPending, isFalse);
    },
  );

  test(
    'SQLite undo during the first placement save retains format four on acknowledgement',
    () async {
      final db = CollaborationDatabase(NativeDatabase.memory());
      final storage = GardenStorage(db);
      final repository = GardenRepository(storage);
      await repository.initialize();
      final initial = await repository.saveDraft(
        gardenWithUnpositionedCrop(),
        isNew: true,
      );
      final firstCommitted = Completer<void>();
      final releaseAcknowledgement = Completer<void>();
      var writes = 0;
      final editor = GardenAutosaveController(
        initial: initial,
        save: (garden) async {
          writes++;
          final committed = await repository.saveDraft(garden);
          if (writes == 1) {
            firstCommitted.complete();
            await releaseAcknowledgement.future;
          }
          return committed;
        },
      );
      final subscription = repository.changes.listen(
        (snapshot) => editor.acceptExternal(snapshot.gardens.single),
      );
      addTearDown(() async {
        editor.dispose();
        await subscription.cancel();
        await repository.close();
        await db.close();
      });
      editor.apply(positionCrop);
      await firstCommitted.future;
      editor.undo();
      releaseAcknowledgement.complete();
      await editor.flush();
      expect(editor.error, isNull);
      expect(writes, 2);
      final saved = (await storage.read()).gardens.single;
      expect(saved.documentVersion, 4);
      expect(saved.seasons.single.plantings.single.placement, isNull);
      expect(saved.revision, initial.revision + 2);
      expect(editor.garden.toJson(), saved.toJson());
      expect(editor.hasPending, isFalse);
    },
  );
}
