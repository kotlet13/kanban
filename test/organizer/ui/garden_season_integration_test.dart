import 'dart:io';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kanban/l10n/app_localizations.dart';
import 'package:kanban/organizer/data/collaboration_database.dart';
import 'package:kanban/organizer/data/garden_repository.dart';
import 'package:kanban/organizer/data/garden_storage.dart';
import 'package:kanban/organizer/domain/garden_models.dart';
import 'package:kanban/organizer/presentation/garden/garden_page.dart';
import 'package:kanban/organizer/presentation/garden/garden_playground.dart';
import 'package:kanban/organizer/state/garden_provider.dart';

const areaA = GardenArea(
  id: '22222222-2222-4222-8222-222222222222',
  label: 'Greda A',
  x: .1,
  y: .2,
  width: .3,
  height: .2,
);
const areaB = GardenArea(
  id: '44444444-4444-4444-8444-444444444444',
  label: 'Greda B',
  x: .6,
  y: .2,
  width: .3,
  height: .2,
);

class GardenSqlFixture {
  GardenSqlFixture(this.directory);
  final Directory directory;
  late CollaborationDatabase db;
  late GardenRepository repo;
  Future<void> open() async {
    db = CollaborationDatabase(
      NativeDatabase(File('${directory.path}/garden.sqlite')),
    );
    repo = GardenRepository(GardenStorage(db));
    await repo.initialize();
  }

  Future<void> close() async {
    await repo.close();
    await db.close();
  }
}

Future<GardenSqlFixture> fixture(WidgetTester tester) async {
  final fixture = (await tester.runAsync(() async {
    final fixture = GardenSqlFixture(
      await Directory.systemTemp.createTemp('garden-ui-integration-'),
    );
    await fixture.open();
    return fixture;
  }))!;
  addTearDown(() async {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.runAsync(() async {
      await fixture.close();
      await fixture.directory.delete(recursive: true);
    });
  });
  return fixture;
}

Future<void> host(WidgetTester tester, GardenRepository repo) async {
  tester.view.physicalSize = const Size(1280, 1100);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [gardenRepositoryProvider.overrideWith((ref) async => repo)],
      child: MaterialApp(
        locale: const Locale('sl'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const Scaffold(
          body: SingleChildScrollView(
            padding: EdgeInsets.all(20),
            child: GardenPage(),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> tap(
  WidgetTester tester,
  GardenRepository repo,
  Finder finder,
) async {
  await tester.ensureVisible(finder);
  await tester.runAsync(() async {
    await tester.tap(finder);
    await repo.reload();
  });
  await tester.pumpAndSettle();
}

Finder field(String key) => find.descendant(
  of: find.byKey(ValueKey(key)),
  matching: find.byType(TextFormField),
);

Garden draft(WidgetTester tester) =>
    tester.widget<GardenPlayground>(find.byType(GardenPlayground)).garden;

Future<void> selectYear(
  WidgetTester tester,
  GardenRepository repo,
  int year,
) async {
  await tap(tester, repo, find.byKey(const ValueKey('garden-scene-season')));
  await tap(tester, repo, find.text('Sezona $year').last);
}

Future<void> selectArea(
  WidgetTester tester,
  GardenRepository repo,
  String label,
) async {
  await tap(tester, repo, find.byKey(const ValueKey('garden-scene-beds')));
  await tap(tester, repo, find.widgetWithText(ListTile, label));
}

Future<void> openSaved(WidgetTester tester, GardenRepository repo) async => tap(
  tester,
  repo,
  find.byKey(ValueKey('garden-${repo.snapshot.gardens.single.id}')),
);

Future<void> seed(
  WidgetTester tester,
  GardenRepository repo, {
  List<GardenArea> areas = const [areaA, areaB],
}) async {
  await tester.runAsync(
    () => repo.createGarden(
      name: 'Moj vrt',
      areas: areas,
      seasons: [
        GardenSeason(
          year: 2026,
          notes: 'Prvotno 2026',
          plantings: [
            GardenPlanting(
              id: '33333333-3333-4333-8333-333333333333',
              areaId: areaA.id,
              crop: 'Paradižnik',
              family: 'Solanaceae',
              status: GardenPlantingStatus.actual,
            ),
          ],
        ),
        GardenSeason(year: 2027, notes: 'Prvotno 2027'),
      ],
    ),
  );
}

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  // Direct drawing, point/row planting, undo and new-garden reopen are exercised
  // by garden_play_editor_20261113_test.dart with the real SQLite repository.
  // These retained integration cases cover season-specific data and legacy geometry.
  testWidgets(
    'season notes autosave to their original year across bed and year switches and SQLite reopen',
    (tester) async {
      final f = await fixture(tester);
      await seed(tester, f.repo);
      final before = f.repo.snapshot.toJson();
      await host(tester, f.repo);
      await openSaved(tester, f.repo);
      await selectArea(tester, f.repo, areaA.label);
      expect(f.repo.snapshot.toJson(), before);
      await tester.enterText(
        find.byKey(const ValueKey('garden-season-notes-2027')),
        'Urejeno 2027',
      );
      await selectArea(tester, f.repo, areaB.label);
      expect(find.text('Urejeno 2027'), findsOneWidget);
      expect(
        f.repo.snapshot.gardens.single.seasonForYear(2027)!.notes,
        'Urejeno 2027',
      );
      await selectYear(tester, f.repo, 2026);
      await selectArea(tester, f.repo, areaA.label);
      expect(find.text('Prvotno 2026'), findsOneWidget);
      await tester.enterText(
        find.byKey(const ValueKey('garden-season-notes-2026')),
        'Urejeno 2026',
      );
      await selectYear(tester, f.repo, 2027);
      await selectArea(tester, f.repo, areaB.label);
      expect(find.text('Urejeno 2027'), findsOneWidget);
      final expected = f.repo.snapshot.gardens.single.toJson();
      expect(
        f.repo.snapshot.gardens.single.seasonForYear(2026)!.notes,
        'Urejeno 2026',
      );
      expect(
        f.repo.snapshot.gardens.single
            .seasonForYear(2026)!
            .plantings
            .single
            .crop,
        'Paradižnik',
      );
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.runAsync(() async {
        await f.close();
        await f.open();
      });
      expect(f.repo.snapshot.gardens.single.toJson(), expected);
      expect(
        await tester.runAsync(() => f.db.rows('SELECT * FROM outbox')),
        isEmpty,
      );
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'archived bed retains actual history and is excluded from explicit season copy',
    (tester) async {
      final f = await fixture(tester);
      await seed(tester, f.repo);
      await host(tester, f.repo);
      await openSaved(tester, f.repo);
      await selectArea(tester, f.repo, areaA.label);
      await tap(tester, f.repo, find.text('Upokoji gredo'));
      expect(f.repo.snapshot.gardens.single.areas.first.archived, isTrue);
      await tap(tester, f.repo, find.byIcon(Icons.history));
      await tester.enterText(
        find.byKey(const ValueKey('garden-season-year')),
        '2028',
      );
      await tap(
        tester,
        f.repo,
        find.byKey(const ValueKey('garden-add-custom-year')),
      );
      await tap(tester, f.repo, find.byIcon(Icons.history));
      final source = find.widgetWithText(ListTile, '2026');
      await tap(
        tester,
        f.repo,
        find.descendant(of: source, matching: find.byIcon(Icons.copy_outlined)),
      );
      expect(draft(tester).seasonForYear(2028)!.plantings, isEmpty);
      expect(
        f.repo.snapshot.gardens.single
            .seasonForYear(2026)!
            .plantings
            .single
            .crop,
        'Paradižnik',
      );
      await selectArea(tester, f.repo, areaA.label);
      expect(
        find.byKey(ValueKey('garden-history-${areaA.id}-2026')),
        findsOneWidget,
      );
      await tap(tester, f.repo, find.text('Obnovi gredo'));
      final saved = f.repo.snapshot.gardens.single;
      expect(saved.areas.first.archived, isFalse);
      expect(saved.areas.first.id, areaA.id);
      expect(saved.seasonForYear(2026)!.plantings.single.crop, 'Paradižnik');
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'inline rename preserves a legacy sub-one-percent area ID and exact geometry',
    (tester) async {
      final f = await fixture(tester);
      final tiny = areaA.copyWith(
        x: .12345678,
        y: .23456789,
        width: .0004,
        height: .0006,
      );
      await tester.runAsync(
        () => f.repo.createGarden(name: 'Stara skica', areas: [tiny]),
      );
      await host(tester, f.repo);
      await openSaved(tester, f.repo);
      await selectArea(tester, f.repo, tiny.label);
      await tester.enterText(
        field('garden-area-label-${tiny.id}'),
        'Preimenovana stara greda',
      );
      await tap(tester, f.repo, find.text('Končano'));
      final saved = f.repo.snapshot.gardens.single.areas.single;
      expect(
        (saved.id, saved.x, saved.y, saved.width, saved.height),
        (tiny.id, tiny.x, tiny.y, tiny.width, tiny.height),
      );
      expect(saved.label, 'Preimenovana stara greda');
      expect(tester.takeException(), isNull);
    },
  );
}
