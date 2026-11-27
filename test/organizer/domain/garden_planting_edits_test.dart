import 'package:flutter_test/flutter_test.dart';
import 'package:kanban/organizer/data/organizer_repository.dart';
import 'package:kanban/organizer/domain/garden_models.dart';
import 'package:kanban/organizer/domain/garden_planting_edits.dart';

const basePlanting = GardenPlanting(
  id: '10000000-0000-4000-8000-000000000001',
  areaId: '10000000-0000-4000-8000-000000000002',
  crop: 'Carrots',
);

void main() {
  test(
    'status control preserves pending notes and independently moved placement',
    () {
      final current = basePlanting.copyWith(
        notes: 'Typed before choosing status',
        placement: const GardenPlantingPlacement(x: .2, y: .4, endX: .8),
      );
      final result = mergeGardenPlantingEdit(
        base: basePlanting,
        edited: basePlanting.copyWith(status: GardenPlantingStatus.actual),
        current: current,
      );
      expect(result.status, GardenPlantingStatus.actual);
      expect(result.notes, current.notes);
      expect(result.placement!.toJson(), current.placement!.toJson());
    },
  );

  test(
    'date and harvest group rejects divergent changes without partial merge',
    () {
      final base = basePlanting.copyWith(
        status: GardenPlantingStatus.actual,
        plantAt: DateTime.utc(2026, 4, 1),
      );
      final current = base.copyWith(
        harvested: true,
        harvestAt: DateTime.utc(2026, 7, 1),
        notes: 'Retained current note',
      );
      final before = current.toJson(scene: true, positioned: true);
      expect(
        () => mergeGardenPlantingEdit(
          base: base,
          edited: base.copyWith(
            plantAt: DateTime.utc(2026, 4, 3),
            crop: 'New crop',
          ),
          current: current,
        ),
        throwsA(isA<OrganizerConflictException>()),
      );
      expect(current.toJson(scene: true, positioned: true), before);
    },
  );

  test(
    'an already applied desired date group preserves other current fields',
    () {
      final desired = basePlanting.copyWith(
        status: GardenPlantingStatus.actual,
        plantAt: DateTime.utc(2026, 4, 1),
      );
      final result = mergeGardenPlantingEdit(
        base: basePlanting,
        edited: desired,
        current: desired.copyWith(notes: 'Another edit', variety: 'Nantes'),
      );
      expect(result.plantAt, desired.plantAt);
      expect(result.status, GardenPlantingStatus.actual);
      expect(result.notes, 'Another edit');
      expect(result.variety, 'Nantes');
    },
  );

  test(
    'placement is atomic and an unchanged control returns current intact',
    () {
      final current = basePlanting.copyWith(
        placement: const GardenPlantingPlacement(x: .1, y: .2),
      );
      expect(
        () => mergeGardenPlantingEdit(
          base: basePlanting,
          edited: basePlanting.copyWith(
            placement: const GardenPlantingPlacement(x: .7, y: .8),
          ),
          current: current,
        ),
        throwsA(isA<OrganizerConflictException>()),
      );
      expect(
        mergeGardenPlantingEdit(
          base: basePlanting,
          edited: basePlanting,
          current: current,
        ),
        same(current),
      );
    },
  );

  test('a details callback cannot retarget a planting or another bed', () {
    const other = GardenPlanting(
      id: '10000000-0000-4000-8000-000000000004',
      areaId: '10000000-0000-4000-8000-000000000002',
      crop: 'Carrots',
    );
    const moved = GardenPlanting(
      id: '10000000-0000-4000-8000-000000000001',
      areaId: '10000000-0000-4000-8000-000000000005',
      crop: 'Carrots',
    );
    for (final args in [
      (basePlanting, other, basePlanting),
      (basePlanting, moved, basePlanting),
      (basePlanting, basePlanting, other),
      (basePlanting, basePlanting, moved),
    ]) {
      expect(
        () => mergeGardenPlantingEdit(
          base: args.$1,
          edited: args.$2,
          current: args.$3,
        ),
        throwsA(isA<OrganizerConflictException>()),
      );
    }
  });
}
