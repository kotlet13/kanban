import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kanban/l10n/app_localizations.dart';
import 'package:kanban/organizer/data/collaboration_database.dart';
import 'package:kanban/organizer/data/garden_repository.dart';
import 'package:kanban/organizer/data/garden_storage.dart';
import 'package:kanban/organizer/domain/garden_models.dart';
import 'package:kanban/organizer/presentation/garden/garden_editor.dart';
import 'package:kanban/organizer/presentation/garden/garden_play_details.dart';
import 'package:kanban/organizer/presentation/garden/garden_playground.dart';
import 'package:kanban/organizer/state/collaboration_provider.dart';
import 'package:kanban/organizer/state/garden_provider.dart';
import 'package:kanban/organizer/state/local_spaces_provider.dart';

String _id(int value) =>
    'a1111111-1111-4111-8111-${value.toString().padLeft(12, '0')}';
const _householdId = 'garden-editor-test-household';
const _capture = ValueKey('garden-editor-capture');

Garden _seed() => Garden(
  id: _id(1),
  name: 'Zelenjavni vrt',
  notes: 'Vzorčni vrt za lokalni preizkus.',
  widthMeters: 8,
  heightMeters: 10,
  createdAt: DateTime.utc(2026, 1),
  updatedAt: DateTime.utc(2026, 1),
  areas: [
    for (var i = 0; i < 4; i++)
      GardenArea(
        id: _id(10 + i),
        label: ['Ob ograji', 'Pod jablano', 'Sončna greda', 'Mala greda'][i],
        x: i.isEven ? .08 : .55,
        y: i < 2 ? .08 : .56,
        width: .37,
        height: .34,
      ),
  ],
  seasons: [
    GardenSeason(year: 2025),
    GardenSeason(
      year: 2026,
      plantings: [
        for (var i = 0; i < 4; i++)
          GardenPlanting(
            id: _id(20 + i),
            areaId: _id(10 + i),
            crop: ['Korenje', 'Solata', 'Paradižnik', 'Fižol'][i],
            illustration: [
              GardenCropIllustration.carrot,
              GardenCropIllustration.lettuce,
              GardenCropIllustration.tomato,
              GardenCropIllustration.bean,
            ][i],
            status: GardenPlantingStatus.actual,
            plantAt: DateTime.utc(2026, 3, 1),
            placement: const GardenPlantingPlacement(
              x: .2,
              y: .6,
              endX: .8,
              endY: .6,
            ),
          ),
      ],
    ),
  ],
);

class _LocalOnly extends CollaborationController {
  @override
  Future<CollaborationState> build() async => CollaborationState();
}

class _Spaces extends LocalSpacesController {
  _Spaces(this.household);
  final bool household;
  LocalSpacesState _value({bool archived = false}) => LocalSpacesState(
    selectedSpaceId: household ? _householdId : 'local',
    spaces: [
      if (household)
        LocalSpace(
          id: _householdId,
          kind: LocalSpaceKind.household,
          name: 'Preizkusni dom',
          archived: archived,
        ),
    ],
  );
  @override
  Future<LocalSpacesState> build() async => _value();
  void archive() => state = AsyncData(_value(archived: true));
}

class _ObservedStorage extends GardenStorage {
  _ObservedStorage(super.database);
  int writes = 0;
  bool failNext = false;
  Completer<void>? holdNext;
  @override
  Future<void> write(
    GardenSnapshot snapshot, {
    required int expectedRevision,
    bool allSpaces = false,
    String? expectedWorkspaceKey,
    int? expectedIdentityGeneration,
  }) async {
    writes++;
    if (failNext) {
      failNext = false;
      throw const FileSystemException('Synthetic garden disk failure');
    }
    final hold = holdNext;
    holdNext = null;
    if (hold != null) await hold.future;
    return super.write(
      snapshot,
      expectedRevision: expectedRevision,
      allSpaces: allSpaces,
      expectedWorkspaceKey: expectedWorkspaceKey,
      expectedIdentityGeneration: expectedIdentityGeneration,
    );
  }
}

class _Fixture {
  _Fixture(this.directory, this.database, this.storage, this.repo, this.spaces);
  final Directory directory;
  final CollaborationDatabase database;
  final _ObservedStorage storage;
  final GardenRepository repo;
  final _Spaces spaces;
  bool closed = false;
  Future<void> close() async {
    if (closed) return;
    closed = true;
    await repo.close();
    await database.close();
  }
}

Future<_Fixture> _fixture(
  WidgetTester tester, {
  bool seeded = false,
  bool household = false,
}) async {
  final result = (await tester.runAsync(() async {
    final directory = await Directory.systemTemp.createTemp(
      'garden-play-editor-',
    );
    final db = CollaborationDatabase(
      NativeDatabase(File('${directory.path}/garden.sqlite')),
    );
    if (household) {
      const space = LocalSpace(
        id: _householdId,
        kind: LocalSpaceKind.household,
        name: 'Preizkusni dom',
      );
      await db.execute('INSERT INTO local_spaces(id,data) VALUES(?,?)', [
        space.id,
        jsonEncode(space.toJson()),
      ]);
      db.activateLocalWorkspace(space.id);
    }
    final storage = _ObservedStorage(db);
    final actual = GardenRepository(storage);
    await actual.initialize();
    if (seeded) {
      await actual.saveDraft(
        _seed(),
        isNew: true,
        expectedWorkspaceKey: storage.workspaceKey,
      );
    }
    storage.writes = 0;
    return _Fixture(directory, db, storage, actual, _Spaces(household));
  }))!;
  addTearDown(() async {
    await result.close();
    await result.directory.delete(recursive: true);
  });
  return result;
}

Future<void> _host(
  WidgetTester tester,
  _Fixture fixture, {
  bool existing = false,
  double width = 390,
  double height = 844,
  double textScale = 1,
  bool disableAnimations = false,
  Brightness brightness = Brightness.light,
}) async {
  tester.view.physicalSize = Size(width, height);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        gardenRepositoryProvider.overrideWith((ref) async => fixture.repo),
        collaborationProvider.overrideWith(_LocalOnly.new),
        localSpacesProvider.overrideWith(() => fixture.spaces),
      ],
      child: MaterialApp(
        locale: const Locale('sl'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: ThemeData(
          fontFamily: 'Roboto',
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.blue,
            brightness: brightness,
          ),
        ),
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: TextScaler.linear(textScale),
            disableAnimations: disableAnimations,
          ),
          child: RepaintBoundary(key: _capture, child: child!),
        ),
        home: Consumer(
          builder: (context, ref, _) {
            ref.watch(gardenProvider);
            ref.watch(collaborationProvider);
            ref.watch(localSpacesProvider);
            return Scaffold(
              body: Center(
                child: FilledButton(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (_) => GardenEditor(
                        garden: existing
                            ? fixture.repo.snapshot.gardens.single
                            : null,
                      ),
                    ),
                  ),
                  child: const Text('Open test garden'),
                ),
              ),
            );
          },
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  await tester.tap(find.text('Open test garden'));
  await tester.pumpAndSettle();
}

GardenPlayground _play(WidgetTester tester) =>
    tester.widget<GardenPlayground>(find.byType(GardenPlayground));
Finder _textField(String key) => find.descendant(
  of: find.byKey(ValueKey(key)),
  matching: find.byType(TextFormField),
);
Future<void> _mutate(
  WidgetTester tester,
  _Fixture fixture,
  void Function() action,
) async {
  await tester.runAsync(() async {
    action();
    await fixture.repo.reload();
  });
  await tester.pumpAndSettle();
}

Future<GardenSnapshot> _stored(WidgetTester tester, _Fixture fixture) async =>
    (await tester.runAsync(fixture.storage.read))!;

Future<void> _captureImage(WidgetTester tester, String name) async {
  await tester.runAsync(() async {
    final boundary = tester.renderObject<RenderRepaintBoundary>(
      find.byKey(_capture),
    );
    final image = await boundary.toImage(pixelRatio: 1);
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    final dir = Directory('build/qa/garden-concept-20261113');
    await dir.create(recursive: true);
    await File(
      '${dir.path}/$name.png',
    ).writeAsBytes(data!.buffer.asUint8List());
    image.dispose();
  });
}

bool _fontsLoaded = false;
Future<void> _loadFonts(WidgetTester tester) async {
  if (_fontsLoaded) return;
  await tester.runAsync(() async {
    final sdk = Platform.resolvedExecutable.split('/bin/cache/').first;
    for (final font in [
      ('Roboto', 'Roboto-Regular.ttf'),
      ('MaterialIcons', 'MaterialIcons-Regular.otf'),
    ]) {
      final data = await File(
        '$sdk/bin/cache/artifacts/material_fonts/${font.$2}',
      ).readAsBytes();
      await (FontLoader(
        font.$1,
      )..addFont(Future.value(ByteData.sublistView(data)))).load();
    }
  });
  _fontsLoaded = true;
}

void main() {
  testWidgets(
    'opening and inspecting existing or empty garden never persists anything',
    (tester) async {
      final fixture = await _fixture(tester, seeded: true);
      final before = (await _stored(tester, fixture)).toJson();
      await _host(tester, fixture, existing: true);
      await tester.tap(find.byKey(const ValueKey('garden-details')));
      await tester.pumpAndSettle();
      expect(fixture.storage.writes, 0);
      expect((await _stored(tester, fixture)).toJson(), before);
      await tester.tap(find.byIcon(Icons.arrow_back));
      await tester.pumpAndSettle();
      await _host(tester, fixture);
      expect(fixture.storage.writes, 0);
      expect(_play(tester).garden.areas, isEmpty);
      await tester.tap(find.byIcon(Icons.arrow_back));
      await tester.pumpAndSettle();
      expect((await _stored(tester, fixture)).toJson(), before);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'completed draw auto saves and survives actual SQLite connection reopen',
    (tester) async {
      final fixture = await _fixture(tester);
      await _host(tester, fixture);
      final draftId = _play(tester).garden.id;
      await _mutate(
        tester,
        fixture,
        () => _play(tester).onDrawBed(const Rect.fromLTWH(.12, .15, .4, .3)),
      );
      final saved = (await _stored(tester, fixture)).gardens.single;
      expect(saved.id, draftId);
      expect(saved.areas.single.x, .12);
      expect(saved.areas.single.width, .4);
      expect(fixture.storage.writes, 1);
      expect(find.byType(GardenEditor), findsOneWidget);
      expect(find.byKey(const ValueKey('garden-save')), findsNothing);
      await tester.pumpWidget(const SizedBox.shrink());
      final reopened = await tester.runAsync(() async {
        await fixture.close();
        final db = CollaborationDatabase(
          NativeDatabase(File('${fixture.directory.path}/garden.sqlite')),
        );
        try {
          return (await GardenStorage(db).read()).gardens.single;
        } finally {
          await db.close();
        }
      });
      expect(reopened!.toJson(), saved.toJson());
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'quick planned point and actual row retain positions status and dates through autosave',
    (tester) async {
      final fixture = await _fixture(tester, seeded: true);
      await _host(tester, fixture, existing: true);
      await tester.tap(find.byKey(const ValueKey('garden-play-tool-plant')));
      await tester.pumpAndSettle();
      await _mutate(
        tester,
        fixture,
        () => _play(tester).onPlant(
          _play(tester).garden.areas.first,
          const GardenPlantingPlacement(x: .35, y: .3),
        ),
      );
      var saved = (await _stored(tester, fixture)).gardens.single;
      final planned = saved.seasonForYear(2026)!.plantings.last;
      expect(planned.status, GardenPlantingStatus.planned);
      expect(planned.plantAt, isNull);
      expect(planned.placement!.x, .35);
      expect(planned.placement!.isPoint, isTrue);
      final selector = tester.widget<DropdownButton<GardenPlantingStatus>>(
        find.byKey(const ValueKey('garden-quick-status')),
      );
      selector.onChanged!(GardenPlantingStatus.actual);
      await tester.pump();
      await _mutate(
        tester,
        fixture,
        () => _play(tester).onPlant(
          _play(tester).garden.areas.first,
          const GardenPlantingPlacement(x: .1, y: .2, endX: .9, endY: .2),
        ),
      );
      saved = (await _stored(tester, fixture)).gardens.single;
      final actual = saved.seasonForYear(2026)!.plantings.last;
      expect(actual.status, GardenPlantingStatus.actual);
      final today = DateTime.now();
      expect(actual.plantAt, DateTime.utc(today.year, today.month, today.day));
      expect(actual.placement!.toJson(), {
        'x': .1,
        'y': .2,
        'endX': .9,
        'endY': .2,
      });
      expect(saved.documentVersion, 4);
      expect(fixture.storage.writes, 2);
      expect(find.byType(GardenEditor), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'undo and redo persist whole completed actions with the same garden identity',
    (tester) async {
      final fixture = await _fixture(tester);
      await _host(tester, fixture);
      await _mutate(
        tester,
        fixture,
        () => _play(tester).onDrawBed(const Rect.fromLTWH(.1, .1, .3, .3)),
      );
      final id = _play(tester).garden.id,
          bedId = _play(tester).garden.areas.single.id;
      await tester.runAsync(() async {
        await tester.tap(find.byKey(const ValueKey('garden-undo')));
        await fixture.repo.reload();
      });
      await tester.pumpAndSettle();
      var saved = (await _stored(tester, fixture)).gardens.single;
      expect(saved.id, id);
      expect(saved.areas, isEmpty);
      await tester.runAsync(() async {
        await tester.tap(find.byKey(const ValueKey('garden-redo')));
        await fixture.repo.reload();
      });
      await tester.pumpAndSettle();
      saved = (await _stored(tester, fixture)).gardens.single;
      expect(saved.id, id);
      expect(saved.areas.single.id, bedId);
      expect(fixture.storage.writes, 3);
    },
  );

  testWidgets(
    'changing season keeps the scene mounted and does not save a viewing choice',
    (tester) async {
      final fixture = await _fixture(tester, seeded: true);
      await _host(tester, fixture, existing: true);
      final sceneState = tester.state(find.byType(GardenPlayground));
      final selector = tester.widget<DropdownButton<int>>(
        find.byKey(const ValueKey('garden-scene-season')),
      );
      selector.onChanged!(2025);
      await tester.pumpAndSettle();
      expect(_play(tester).year, 2025);
      expect(tester.state(find.byType(GardenPlayground)), same(sceneState));
      expect(fixture.storage.writes, 0);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'archiving local household preserves reading and denies captured edit callbacks',
    (tester) async {
      final fixture = await _fixture(tester, seeded: true, household: true);
      await _host(tester, fixture, existing: true);
      final before = (await _stored(tester, fixture)).toJson();
      final stale = _play(tester).onDrawBed;
      await tester.runAsync(() async {
        final space = LocalSpace(
          id: _householdId,
          kind: LocalSpaceKind.household,
          name: 'Preizkusni dom',
          archived: true,
        );
        await fixture.database.execute(
          'UPDATE local_spaces SET data=? WHERE id=?',
          [jsonEncode(space.toJson()), _householdId],
        );
      });
      fixture.spaces.archive();
      await tester.pumpAndSettle();
      expect(_play(tester).canEdit, isFalse);
      stale(const Rect.fromLTWH(.1, .1, .2, .2));
      await tester.pumpAndSettle();
      expect(fixture.storage.writes, 0);
      expect((await _stored(tester, fixture)).toJson(), before);
      expect(find.text('Zelenjavni vrt'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'disk failure retains scene and new draft for one explicit successful retry',
    (tester) async {
      final fixture = await _fixture(tester);
      await _host(tester, fixture);
      fixture.storage.failNext = true;
      await _mutate(
        tester,
        fixture,
        () => _play(tester).onDrawBed(const Rect.fromLTWH(.15, .2, .3, .4)),
      );
      expect((await _stored(tester, fixture)).gardens, isEmpty);
      expect(_play(tester).garden.areas, hasLength(1));
      expect(find.byType(GardenEditor), findsOneWidget);
      final l = AppLocalizations.of(tester.element(find.byType(GardenEditor)))!;
      expect(find.text(l.gardenSaveError), findsOneWidget);
      expect(fixture.storage.writes, 1);
      await tester.runAsync(() async {
        await tester.tap(find.text(l.gardenPlayRetry));
        await fixture.repo.reload();
      });
      await tester.pumpAndSettle();
      expect(fixture.storage.writes, 2);
      expect(
        (await _stored(tester, fixture)).gardens.single.areas.single.height,
        closeTo(.4, .000001),
      );
      expect(find.text(l.gardenSaveError), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'edge: pending crop and notes merge with immediate status and illustration actions',
    (tester) async {
      final fixture = await _fixture(tester, seeded: true);
      await _host(tester, fixture, existing: true);
      final planting = _play(
        tester,
      ).garden.seasonForYear(2026)!.plantings.first;
      _play(tester).onSelectPlanting(planting);
      await tester.pump();
      final l = AppLocalizations.of(tester.element(find.byType(GardenEditor)))!;
      await tester.tap(find.byTooltip(l.gardenPlayDetails));
      await tester.pumpAndSettle();
      final cropField = _textField('garden-crop-${planting.id}');
      await tester.enterText(cropField, 'Zgodnje korenje');
      final notes = find.byWidgetPredicate(
        (widget) =>
            widget is TextField &&
            widget.decoration?.labelText == l.organizerNotes,
      );
      await tester.ensureVisible(notes);
      await tester.enterText(notes, 'Vpis tik pred spremembo stanja');
      await tester.pump();
      expect(fixture.storage.writes, 0);
      final status = tester
          .widget<DropdownButtonFormField<GardenPlantingStatus>>(
            find.byType(DropdownButtonFormField<GardenPlantingStatus>),
          );
      await _mutate(
        tester,
        fixture,
        () => status.onChanged!(GardenPlantingStatus.planned),
      );
      // Flushing pending text can start one save before the control change.
      // Await the successor queued by that save's acknowledgement as well.
      await tester.runAsync(fixture.repo.reload);
      await tester.pumpAndSettle();
      var saved = (await _stored(
        tester,
        fixture,
      )).gardens.single.seasonForYear(2026)!.plantings.first;
      expect(saved.crop, 'Zgodnje korenje');
      expect(saved.notes, 'Vpis tik pred spremembo stanja');
      expect(saved.status, GardenPlantingStatus.planned);
      expect(saved.placement!.toJson(), planting.placement!.toJson());
      final illustration = tester
          .widget<DropdownButtonFormField<GardenCropIllustration>>(
            find.byType(DropdownButtonFormField<GardenCropIllustration>),
          );
      await tester.enterText(notes, 'Drugi vpis tik pred ilustracijo');
      await tester.pump();
      await _mutate(
        tester,
        fixture,
        () => illustration.onChanged!(GardenCropIllustration.onion),
      );
      await tester.runAsync(fixture.repo.reload);
      await tester.pumpAndSettle();
      saved = (await _stored(
        tester,
        fixture,
      )).gardens.single.seasonForYear(2026)!.plantings.first;
      expect(saved.notes, 'Drugi vpis tik pred ilustracijo');
      expect(saved.crop, 'Zgodnje korenje');
      expect(saved.illustration, GardenCropIllustration.onion);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'edge: invalid name and size block panel close until repair or explicit discard',
    (tester) async {
      final fixture = await _fixture(tester, seeded: true);
      await _host(tester, fixture, existing: true);
      final l = AppLocalizations.of(tester.element(find.byType(GardenEditor)))!;
      await tester.tap(find.byKey(const ValueKey('garden-details')));
      await tester.pumpAndSettle();
      await tester.enterText(_textField('garden-name'), '');
      await tester.tap(find.text(l.gardenPlayDone));
      await tester.pump();
      expect(find.byType(GardenPlayGardenDetails), findsOneWidget);
      expect(fixture.storage.writes, 0);
      await tester.enterText(_textField('garden-width-meters'), '0');
      await tester.enterText(_textField('garden-name'), 'Kuhinjski vrt');
      await tester.runAsync(() async {
        await tester.tap(find.text(l.gardenPlayDone));
        await fixture.repo.reload();
      });
      await tester.pumpAndSettle();
      expect(find.byType(GardenPlayGardenDetails), findsOneWidget);
      expect((await _stored(tester, fixture)).gardens.single.widthMeters, 8);
      await tester.enterText(_textField('garden-width-meters'), '8,5');
      await tester.runAsync(() async {
        await tester.tap(find.text(l.gardenPlayDone));
        await fixture.repo.reload();
      });
      await tester.pumpAndSettle();
      expect(find.byType(GardenPlayGardenDetails), findsNothing);
      final repaired = (await _stored(tester, fixture)).gardens.single;
      expect(repaired.name, 'Kuhinjski vrt');
      expect(repaired.widthMeters, 8.5);
      await tester.tap(find.byKey(const ValueKey('garden-details')));
      await tester.pumpAndSettle();
      await tester.enterText(_textField('garden-name'), '');
      await tester.tap(find.byIcon(Icons.arrow_back));
      await tester.pumpAndSettle();
      expect(find.byType(AlertDialog), findsOneWidget);
      await tester.tap(find.text(l.gardenDiscard));
      await tester.pumpAndSettle();
      expect(find.byType(GardenEditor), findsNothing);
      expect(
        (await _stored(tester, fixture)).gardens.single.toJson(),
        repaired.toJson(),
      );
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'edge: external deletion hides content and rejects late captured mutation',
    (tester) async {
      final fixture = await _fixture(tester, seeded: true);
      await _host(tester, fixture, existing: true);
      final staleDraw = _play(tester).onDrawBed;
      final l = AppLocalizations.of(tester.element(find.byType(GardenEditor)))!;
      await tester.runAsync(() async {
        await fixture.repo.deleteGarden(fixture.repo.snapshot.gardens.single);
        await fixture.repo.reload();
      });
      await tester.pumpAndSettle();
      expect(find.byType(GardenPlayground), findsNothing);
      expect(find.text(l.gardenPlayUnavailable), findsOneWidget);
      expect(find.text('Zelenjavni vrt'), findsNothing);
      final writes = fixture.storage.writes;
      staleDraw(const Rect.fromLTWH(.1, .1, .3, .3));
      await tester.pumpAndSettle();
      expect(fixture.storage.writes, writes);
      expect((await _stored(tester, fixture)).gardens, isEmpty);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'edge: external update holds exact failed draft and never overwrites newer record',
    (tester) async {
      final fixture = await _fixture(tester, seeded: true);
      await _host(tester, fixture, existing: true);
      fixture.storage.failNext = true;
      await _mutate(
        tester,
        fixture,
        () => _play(tester).onDrawBed(const Rect.fromLTWH(.4, .4, .1, .1)),
      );
      final draft = _play(tester).garden.toJson();
      await tester.runAsync(() async {
        await fixture.repo.updateGarden(
          fixture.repo.snapshot.gardens.single.copyWith(
            notes: 'Sprememba iz drugega urejevalnika',
          ),
        );
        await fixture.repo.reload();
      });
      await tester.pumpAndSettle();
      final l = AppLocalizations.of(tester.element(find.byType(GardenEditor)))!;
      expect(find.text(l.gardenPlayConflict), findsOneWidget);
      expect(_play(tester).garden.toJson(), draft);
      expect(find.text(l.gardenPlayRetry), findsNothing);
      final latest = (await _stored(tester, fixture)).gardens.single;
      expect(latest.notes, 'Sprememba iz drugega urejevalnika');
      expect(latest.areas, hasLength(4));
      expect(fixture.storage.writes, 2);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'edge: custom year copies existing positioned rows as new plans without changing history',
    (tester) async {
      final fixture = await _fixture(tester, seeded: true);
      await _host(tester, fixture, existing: true);
      final before = _play(tester).garden.seasonForYear(2026)!;
      final l = AppLocalizations.of(tester.element(find.byType(GardenEditor)))!;
      await tester.tap(find.byTooltip(l.gardenHistory));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byKey(const ValueKey('garden-season-year')),
        '2031',
      );
      await tester.runAsync(() async {
        await tester.tap(find.byKey(const ValueKey('garden-add-custom-year')));
        await fixture.repo.reload();
      });
      await tester.pumpAndSettle();
      expect(_play(tester).year, 2031);
      await tester.tap(find.byTooltip(l.gardenHistory));
      await tester.pumpAndSettle();
      final source = find.widgetWithText(ListTile, '2026');
      final copy = find.descendant(
        of: source,
        matching: find.byTooltip(l.gardenPlayCopySeason),
      );
      await tester.ensureVisible(copy);
      await tester.runAsync(() async {
        await tester.tap(copy);
        await fixture.repo.reload();
      });
      await tester.pumpAndSettle();
      final saved = (await _stored(tester, fixture)).gardens.single;
      expect(
        saved.seasonForYear(2026)!.toJson(scene: true, positioned: true),
        before.toJson(scene: true, positioned: true),
      );
      final copies = saved.seasonForYear(2031)!.plantings;
      expect(copies.length, before.plantings.length);
      for (var i = 0; i < copies.length; i++) {
        expect(copies[i].id, isNot(before.plantings[i].id));
        expect(
          copies[i].placement!.toJson(),
          before.plantings[i].placement!.toJson(),
        );
        expect(copies[i].status, GardenPlantingStatus.planned);
        expect(copies[i].sowAt, isNull);
        expect(copies[i].plantAt, isNull);
        expect(copies[i].harvestAt, isNull);
        expect(copies[i].harvested, isFalse);
      }
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'edge: actual planting and harvest earn scenery while plans do not',
    (tester) async {
      final fixture = await _fixture(tester);
      await _host(tester, fixture);
      await _mutate(
        tester,
        fixture,
        () => _play(tester).onDrawBed(const Rect.fromLTWH(.1, .1, .4, .4)),
      );
      await tester.tap(find.byKey(const ValueKey('garden-play-tool-plant')));
      await tester.pumpAndSettle();
      await _mutate(
        tester,
        fixture,
        () => _play(tester).onPlant(
          _play(tester).garden.areas.single,
          const GardenPlantingPlacement(x: .2, y: .2),
        ),
      );
      expect(_play(tester).decorationLevel, 0);
      final status = tester.widget<DropdownButton<GardenPlantingStatus>>(
        find.byKey(const ValueKey('garden-quick-status')),
      );
      status.onChanged!(GardenPlantingStatus.actual);
      await tester.pump();
      await _mutate(
        tester,
        fixture,
        () => _play(tester).onPlant(
          _play(tester).garden.areas.single,
          const GardenPlantingPlacement(x: .7, y: .7),
        ),
      );
      expect(_play(tester).decorationLevel, 1);
      final actual = _play(tester).garden.seasons.single.plantings.last;
      await tester.tap(find.byKey(const ValueKey('garden-play-tool-explore')));
      await tester.pumpAndSettle();
      await tester.runAsync(() async {
        await tester.tap(find.byKey(ValueKey('garden-harvest-${actual.id}')));
        await fixture.repo.reload();
      });
      await tester.pumpAndSettle();
      expect(_play(tester).decorationLevel, 2);
      final saved = (await _stored(
        tester,
        fixture,
      )).gardens.single.seasons.single.plantings;
      expect(saved.first.status, GardenPlantingStatus.planned);
      expect(saved.first.harvested, isFalse);
      expect(saved.last.harvested, isTrue);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'edge: invalid numeric edit survives an earlier local save acknowledgement',
    (tester) async {
      final fixture = await _fixture(tester, seeded: true);
      await _host(tester, fixture, existing: true);
      final l = AppLocalizations.of(tester.element(find.byType(GardenEditor)))!;
      final hold = Completer<void>();
      fixture.storage.holdNext = hold;
      addTearDown(() {
        if (!hold.isCompleted) hold.complete();
      });
      await tester.tap(find.byKey(const ValueKey('garden-details')));
      await tester.pumpAndSettle();
      await tester.enterText(_textField('garden-width-meters'), '9');
      await tester.runAsync(() async {
        await tester.tap(find.text(l.gardenPlayDone));
        await Future<void>.delayed(Duration.zero);
      });
      await tester.pumpAndSettle();
      expect(fixture.storage.writes, 1);
      await tester.tap(find.byKey(const ValueKey('garden-details')));
      await tester.pumpAndSettle();
      await tester.enterText(_textField('garden-width-meters'), '0');
      await tester.pump();
      await tester.runAsync(() async {
        hold.complete();
        await fixture.repo.reload();
      });
      await tester.pumpAndSettle();
      expect(
        tester
            .widget<TextFormField>(_textField('garden-width-meters'))
            .controller!
            .text,
        '0',
      );
      expect((await _stored(tester, fixture)).gardens.single.widthMeters, 9);
      await tester.tap(find.text(l.gardenPlayDone));
      await tester.pump();
      expect(find.byType(GardenPlayGardenDetails), findsOneWidget);
      await tester.enterText(_textField('garden-width-meters'), '11');
      await tester.runAsync(() async {
        await tester.tap(find.text(l.gardenPlayDone));
        await fixture.repo.reload();
      });
      await tester.pumpAndSettle();
      expect((await _stored(tester, fixture)).gardens.single.widthMeters, 11);
      expect(find.byType(GardenPlayGardenDetails), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'feedback: planting acknowledgement fades away and respects reduced motion',
    (tester) async {
      final fixture = await _fixture(tester, seeded: true);
      await _loadFonts(tester);
      final oldShadows = debugDisableShadows;
      debugDisableShadows = false;
      try {
        await _host(tester, fixture, existing: true);
        final l = AppLocalizations.of(
          tester.element(find.byType(GardenEditor)),
        )!;
        await tester.tap(find.byKey(const ValueKey('garden-play-tool-plant')));
        await tester.pumpAndSettle();
        await tester.runAsync(() async {
          _play(tester).onPlant(
            _play(tester).garden.areas.first,
            const GardenPlantingPlacement(x: .2, y: .25, endX: .8, endY: .25),
          );
          await fixture.repo.reload();
        });
        await tester.pump();
        final feedback = find.text('🌱 ${l.gardenPlayAdded}');
        expect(feedback, findsOneWidget);
        final switcher = find.ancestor(
          of: feedback,
          matching: find.byType(AnimatedSwitcher),
        );
        expect(
          tester.widget<AnimatedSwitcher>(switcher).duration,
          const Duration(milliseconds: 220),
        );
        await tester.pump(const Duration(milliseconds: 230));
        await _captureImage(tester, 'garden-editor-final-390');
        // Real SQLite actions own a real-zone timer; let that timer expire before
        // pumping Flutter's animation frames in the widget test clock.
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 1550)),
        );
        await tester.pumpAndSettle();
        expect(feedback, findsNothing);
        expect(fixture.storage.writes, 1);

        tester.view.physicalSize = const Size(1280, 900);
        await tester.pumpAndSettle();
        await tester.tap(
          find.byKey(const ValueKey('garden-play-tool-explore')),
        );
        await tester.pumpAndSettle();
        _play(tester).onSelectArea(_play(tester).garden.areas.first);
        await tester.pump();
        await tester.tap(find.byTooltip(l.gardenPlayDetails));
        await tester.pumpAndSettle();
        expect(find.byType(GardenPlayAreaDetails), findsOneWidget);
        await _captureImage(tester, 'garden-editor-final-1280');
        expect(tester.takeException(), isNull);

        await tester.pumpWidget(const SizedBox.shrink());
        await _host(tester, fixture, existing: true, disableAnimations: true);
        await tester.tap(find.byKey(const ValueKey('garden-play-tool-plant')));
        await tester.pumpAndSettle();
        await tester.runAsync(() async {
          _play(tester).onPlant(
            _play(tester).garden.areas.last,
            const GardenPlantingPlacement(x: .5, y: .2),
          );
          await fixture.repo.reload();
        });
        await tester.pump();
        expect(feedback, findsOneWidget);
        expect(
          tester
              .widget<AnimatedSwitcher>(
                find.ancestor(
                  of: feedback,
                  matching: find.byType(AnimatedSwitcher),
                ),
              )
              .duration,
          Duration.zero,
        );
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 1550)),
        );
        await tester.pumpAndSettle();
        expect(feedback, findsNothing);
        expect(
          (await _stored(
            tester,
            fixture,
          )).gardens.single.seasonForYear(2026)!.plantings,
          hasLength(6),
        );
        expect(fixture.storage.writes, 2);
        expect(tester.takeException(), isNull);
      } finally {
        // Restore before Flutter checks painting invariants; tearDown is later.
        debugDisableShadows = oldShadows;
      }
    },
  );

  for (final size in [(320.0, 680.0), (390.0, 844.0), (1280.0, 820.0)]) {
    testWidgets(
      'same screen overview and planting palette fit ${size.$1} with real SQL data',
      (tester) async {
        final fixture = await _fixture(tester, seeded: true);
        if (size.$1 != 320) await _loadFonts(tester);
        await _host(
          tester,
          fixture,
          existing: true,
          width: size.$1,
          height: size.$2,
          textScale: size.$1 == 320 ? 1.5 : 1,
        );
        expect(tester.takeException(), isNull);
        if (size.$1 != 320) {
          await _captureImage(tester, 'garden-editor-${size.$1.toInt()}');
        }
        await tester.tap(find.byKey(const ValueKey('garden-play-tool-plant')));
        await tester.pumpAndSettle();
        expect(find.byType(GardenPlayground), findsOneWidget);
        expect(tester.takeException(), isNull);
        await tester.tap(find.byKey(const ValueKey('garden-details')));
        await tester.pumpAndSettle();
        expect(find.byType(GardenPlayground), findsOneWidget);
        expect(tester.takeException(), isNull);
        expect(fixture.storage.writes, 0);
      },
    );
  }
}
