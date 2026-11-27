import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kanban/l10n/app_localizations.dart';
import 'package:kanban/organizer/domain/garden_models.dart';
import 'package:kanban/organizer/presentation/garden/garden_playground.dart';
import 'package:kanban/organizer/presentation/garden/garden_scene_view.dart';

String _id(int value) =>
    'eeeeeeee-eeee-4eee-8eee-${value.toString().padLeft(12, '0')}';

Garden _garden() => Garden(
  id: _id(1),
  name: 'Vrt',
  widthMeters: 10,
  heightMeters: 10,
  createdAt: DateTime.utc(2026),
  updatedAt: DateTime.utc(2026),
  areas: [
    GardenArea(
      id: _id(2),
      label: 'Greda',
      x: .1,
      y: .1,
      width: .45,
      height: .4,
    ),
  ],
  seasons: [
    GardenSeason(
      year: 2026,
      plantings: [
        GardenPlanting(
          id: _id(3),
          areaId: _id(2),
          crop: 'Korenje',
          illustration: GardenCropIllustration.carrot,
          placement: const GardenPlantingPlacement(
            x: .2,
            y: .75,
            endX: .7,
            endY: .75,
          ),
        ),
      ],
    ),
  ],
);

class _Host extends StatefulWidget {
  const _Host({
    super.key,
    this.initialTool = GardenPlaygroundTool.explore,
    this.initialArea,
    this.initialPlanting,
    this.canEdit = true,
  });
  final GardenPlaygroundTool initialTool;
  final String? initialArea, initialPlanting;
  final bool canEdit;
  @override
  State<_Host> createState() => _HostState();
}

class _HostState extends State<_Host> {
  late GardenPlaygroundTool tool = widget.initialTool;
  late String? area = widget.initialArea, planting = widget.initialPlanting;
  late bool canEdit = widget.canEdit;
  Garden garden = _garden();
  final draws = <Rect>[],
      changes = <GardenArea>[],
      plants = <GardenPlantingPlacement>[],
      plantChanges = <GardenPlanting>[];
  int selections = 0;
  void updateGarden(Garden value) => setState(() => garden = value);
  void revoke() => setState(() => canEdit = false);
  int get writes =>
      draws.length + changes.length + plants.length + plantChanges.length;
  @override
  Widget build(BuildContext context) => Scaffold(
    body: GardenPlayground(
      garden: garden,
      year: 2026,
      tool: tool,
      canEdit: canEdit,
      selectedAreaId: area,
      selectedPlantingId: planting,
      decorationLevel: 2,
      today: DateTime.utc(2026, 6),
      onSelectArea: (value) => setState(() {
        selections++;
        area = value?.id;
        planting = null;
      }),
      onSelectPlanting: (value) => setState(() {
        selections++;
        area = value.areaId;
        planting = value.id;
      }),
      onDrawBed: draws.add,
      onChangeArea: (value) => setState(() {
        changes.add(value);
        garden = garden.copyWith(areas: [value]);
      }),
      onPlant: (_, value) => plants.add(value),
      onChangePlanting: (value) => setState(() {
        plantChanges.add(value);
        garden = garden.copyWith(
          seasons: [
            GardenSeason(year: 2026, plantings: [value]),
          ],
        );
      }),
    ),
  );
}

Future<_HostState> _host(
  WidgetTester tester, {
  GardenPlaygroundTool tool = GardenPlaygroundTool.explore,
  bool selected = false,
  bool selectedPlant = false,
  bool canEdit = true,
  double width = 390,
  double textScale = 1,
  Brightness brightness = Brightness.light,
}) async {
  tester.view.physicalSize = Size(width, 700);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  final key = GlobalKey<_HostState>();
  await tester.pumpWidget(
    MaterialApp(
      locale: const Locale('sl'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.green,
          brightness: brightness,
        ),
      ),
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(
          context,
        ).copyWith(textScaler: TextScaler.linear(textScale)),
        child: child!,
      ),
      home: _Host(
        key: key,
        initialTool: tool,
        initialArea: selected || selectedPlant ? _id(2) : null,
        initialPlanting: selectedPlant ? _id(3) : null,
        canEdit: canEdit,
      ),
    ),
  );
  await tester.pumpAndSettle();
  return key.currentState!;
}

GardenScenePainter _painter(WidgetTester tester) =>
    tester
            .widget<CustomPaint>(
              find.byKey(const ValueKey('garden-playground-paint')),
            )
            .painter!
        as GardenScenePainter;
Offset _at(WidgetTester tester, double x, double y) {
  final rect = _painter(tester).plot;
  final origin = tester.getTopLeft(
    find.byKey(const ValueKey('garden-playground-input')),
  );
  return origin +
      Offset(rect.left + x * rect.width, rect.top + y * rect.height);
}

Offset _plantAt(WidgetTester tester, double x, double y) {
  final plot = _painter(tester).plot, a = _painter(tester).garden.areas.first;
  final bed = Rect.fromLTWH(
    plot.left + a.x * plot.width,
    plot.top + a.y * plot.height,
    a.width * plot.width,
    a.height * plot.height,
  );
  final rect = gardenPlantingSceneRect(bed);
  return tester.getTopLeft(
        find.byKey(const ValueKey('garden-playground-input')),
      ) +
      Offset(rect.left + x * rect.width, rect.top + y * rect.height);
}

void main() {
  testWidgets('draw commits one bounded bed after lift, not during movement', (
    tester,
  ) async {
    final state = await _host(tester, tool: GardenPlaygroundTool.drawBed);
    final gesture = await tester.startGesture(_at(tester, .6, .55));
    await gesture.moveTo(_at(tester, 1.1, 1.1));
    await tester.pump();
    expect(state.writes, 0);
    await gesture.up();
    await tester.pump();
    expect(state.draws, hasLength(1));
    expect(state.draws.single.left, closeTo(.6, .001));
    expect(state.draws.single.right, 1);
    expect(state.draws.single.bottom, 1);
    expect(tester.takeException(), isNull);
  });

  testWidgets('cancelled drawing and tap in draw mode never create a bed', (
    tester,
  ) async {
    final state = await _host(tester, tool: GardenPlaygroundTool.drawBed);
    final gesture = await tester.startGesture(_at(tester, .6, .55));
    await gesture.moveTo(_at(tester, .9, .85));
    await gesture.cancel();
    await tester.tapAt(_at(tester, .7, .6));
    await tester.pump();
    expect(state.writes, 0);
  });

  for (final tool in GardenPlaygroundTool.values) {
    testWidgets(
      'pinch interrupts ${tool.name} and never writes on remaining finger lift',
      (tester) async {
        final state = await _host(tester, tool: tool, selected: true);
        final center = _at(tester, .3, .28);
        final first = await tester.startGesture(
          center - const Offset(12, 0),
          pointer: 1,
        );
        await first.moveBy(const Offset(0, 14));
        final second = await tester.startGesture(
          center + const Offset(12, 0),
          pointer: 2,
        );
        await first.moveTo(center - const Offset(50, 0));
        await second.moveTo(center + const Offset(50, 0));
        await tester.pump();
        await second.up();
        await first.moveBy(const Offset(20, 20));
        await first.up();
        await tester.pump();
        expect(state.writes, 0);
        final transform = tester.widget<Transform>(
          find.byKey(const ValueKey('garden-playground-transform')),
        );
        expect(transform.transform.getMaxScaleOnAxis(), greaterThan(1));
      },
    );
  }

  testWidgets('selected bed drag moves once and clamps its entire bounds', (
    tester,
  ) async {
    final state = await _host(tester, selected: true);
    final gesture = await tester.startGesture(_at(tester, .3, .23));
    await gesture.moveTo(_at(tester, 1.2, 1.2));
    await tester.pump();
    expect(state.writes, 0);
    await gesture.up();
    await tester.pump();
    expect(state.changes, hasLength(1));
    expect(state.changes.single.x, closeTo(.55, .001));
    expect(state.changes.single.y, closeTo(.6, .001));
    expect(state.changes.single.width, .45);
    expect(state.changes.single.height, .4);
    state.garden.validate();
  });

  testWidgets(
    'selected bed corner resizes once with positive geometry at edge',
    (tester) async {
      final state = await _host(tester, selected: true);
      final gesture = await tester.startGesture(_at(tester, .55, .5));
      await gesture.moveTo(_at(tester, .88, .76));
      await tester.pump();
      expect(state.writes, 0);
      await gesture.up();
      await tester.pump();
      expect(state.changes, hasLength(1));
      expect(state.changes.single.width, closeTo(.78, .001));
      expect(state.changes.single.height, closeTo(.66, .001));
      state.garden.validate();
    },
  );

  testWidgets('plant tap persists point while dragged row retains both ends', (
    tester,
  ) async {
    final state = await _host(tester, tool: GardenPlaygroundTool.plant);
    await tester.tapAt(_plantAt(tester, .3, .4));
    await tester.pump();
    expect(state.plants, hasLength(1));
    expect(state.plants.first.x, closeTo(.3, .001));
    expect(state.plants.first.y, closeTo(.4, .001));
    expect(state.plants.first.isPoint, isTrue);
    final row = await tester.startGesture(_plantAt(tester, .1, .2));
    await row.moveTo(_plantAt(tester, .9, .2));
    await tester.pump();
    expect(state.plants, hasLength(1));
    await row.up();
    await tester.pump();
    expect(state.plants, hasLength(2));
    expect(state.plants.last.x, closeTo(.1, .001));
    expect(state.plants.last.endX, closeTo(.9, .001));
    expect(state.plants.last.endY, closeTo(.2, .001));
  });

  testWidgets(
    'dragging selected planted row clamps endpoints without changing length',
    (tester) async {
      final state = await _host(tester, selectedPlant: true);
      final row = await tester.startGesture(_plantAt(tester, .45, .75));
      await row.moveBy(const Offset(500, 500));
      await tester.pump();
      expect(state.writes, 0);
      await row.up();
      await tester.pump();
      expect(state.plantChanges, hasLength(1));
      final p = state.plantChanges.single.placement!;
      expect(p.endX, closeTo(1, .001));
      expect(p.y, closeTo(1, .001));
      expect(p.endX - p.x, closeTo(.5, .001));
      expect(p.endY - p.y, 0);
      state.garden.validate();
    },
  );

  testWidgets('read only retains selection and zoom but ignores edit tools', (
    tester,
  ) async {
    final state = await _host(
      tester,
      tool: GardenPlaygroundTool.plant,
      canEdit: false,
    );
    await tester.tapAt(_at(tester, .3, .23));
    await tester.pump();
    expect(state.selections, 1);
    await tester.dragFrom(_at(tester, .3, .23), const Offset(50, 70));
    await tester.tap(find.byKey(const ValueKey('garden-playground-zoom-in')));
    await tester.pump();
    expect(state.writes, 0);
    expect(
      tester
          .widget<Transform>(
            find.byKey(const ValueKey('garden-playground-transform')),
          )
          .transform
          .getMaxScaleOnAxis(),
      greaterThan(1),
    );
  });

  testWidgets(
    'new document or revoked edit access cancels an in-flight gesture',
    (tester) async {
      final state = await _host(tester, selected: true);
      final first = await tester.startGesture(_at(tester, .3, .23));
      await first.moveBy(const Offset(35, 35));
      state.updateGarden(state.garden.copyWith(name: 'Nova različica'));
      await tester.pump();
      await first.up();
      expect(state.writes, 0);
      final second = await tester.startGesture(_at(tester, .3, .23));
      await second.moveBy(const Offset(40, 40));
      state.revoke();
      await tester.pump();
      await second.up();
      expect(state.writes, 0);
    },
  );

  for (final width in [320.0, 390.0, 1280.0]) {
    testWidgets(
      'scene at $width supports keyboard selection and no overflow at large text',
      (tester) async {
        final state = await _host(
          tester,
          width: width,
          textScale: 2,
          brightness: Brightness.dark,
        );
        await tester.sendKeyEvent(LogicalKeyboardKey.tab);
        await tester.sendKeyEvent(LogicalKeyboardKey.enter);
        await tester.pump();
        expect(state.area, _id(2));
        expect(state.writes, 0);
        expect(tester.takeException(), isNull);
      },
    );
  }

  test(
    'row scene points follow stored endpoints, bound icon count, and preserve legacy input',
    () {
      final garden = _garden(), area = _garden().areas.first;
      final planting = garden.seasons.single.plantings.single;
      const bed = Rect.fromLTWH(10, 20, 400, 300);
      final surface = gardenPlantingSceneRect(bed);
      final points = gardenPlantingScenePoints(garden, area, planting, bed);
      expect(points.first.dx, closeTo(surface.left + .2 * surface.width, .001));
      expect(points.last.dx, closeTo(surface.left + .7 * surface.width, .001));
      expect(
        points.first.dy,
        closeTo(surface.top + .75 * surface.height, .001),
      );
      expect(points.length, inInclusiveRange(2, 40));
      expect(
        gardenPlantingScenePoints(
          garden,
          area,
          planting.copyWith(clearPlacement: true),
          bed,
        ),
        isEmpty,
      );
    },
  );
}
