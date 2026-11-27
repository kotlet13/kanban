import 'package:flutter_test/flutter_test.dart';
import 'package:kanban/organizer/domain/garden_journey.dart';
import 'package:kanban/organizer/domain/garden_models.dart';

String id(int n) => 'abcdabcd-abcd-4abc-8abc-${n.toString().padLeft(12, '0')}';
Garden garden(List<GardenPlanting> plantings) => Garden(
  id: id(1),
  name: 'Synthetic',
  createdAt: DateTime.utc(2026),
  updatedAt: DateTime.utc(2026),
  areas: [
    GardenArea(id: id(2), label: 'Bed', x: .1, y: .1, width: .3, height: .3),
  ],
  seasons: [GardenSeason(year: 2026, plantings: plantings)],
);
void main() {
  test(
    'plans and illustrations do not award an actual planting or collection',
    () {
      final journey = GardenJourney(
        garden([
          GardenPlanting(
            id: id(3),
            areaId: id(2),
            crop: 'Carrot',
            illustration: GardenCropIllustration.carrot,
          ),
        ]),
      );
      expect(journey.earned, 1);
      expect(journey.crops, isEmpty);
      expect(journey.decorationLevel, 0);
    },
  );
  test(
    'recorded harvest and distinct normalized crops earn bounded decoration',
    () {
      final journey = GardenJourney(
        garden([
          GardenPlanting(
            id: id(3),
            areaId: id(2),
            crop: 'Carrot',
            status: GardenPlantingStatus.actual,
          ),
          GardenPlanting(
            id: id(4),
            areaId: id(2),
            crop: ' carrot ',
            status: GardenPlantingStatus.actual,
          ),
          GardenPlanting(
            id: id(5),
            areaId: id(2),
            crop: 'Lettuce',
            status: GardenPlantingStatus.actual,
            harvested: true,
            harvestAt: DateTime.utc(2026, 6, 1),
          ),
          GardenPlanting(
            id: id(6),
            areaId: id(2),
            crop: 'Onion',
            status: GardenPlantingStatus.actual,
          ),
        ]),
      );
      expect(journey.crops, ['Carrot', 'Lettuce', 'Onion']);
      expect(journey.earned, 4);
      expect(journey.decorationLevel, 3);
    },
  );
  test(
    'archived beds retain earned history and a date alone is not harvest',
    () {
      final value = garden([
        GardenPlanting(
          id: id(3),
          areaId: id(2),
          crop: 'Carrot',
          status: GardenPlantingStatus.actual,
          harvestAt: DateTime.utc(2026, 6, 1),
        ),
      ]);
      final journey = GardenJourney(
        value.copyWith(areas: [value.areas.single.copyWith(archived: true)]),
      );
      expect(journey.hasBed, isTrue);
      expect(journey.hasPlanting, isTrue);
      expect(journey.hasHarvest, isFalse);
      expect(journey.decorationLevel, 1);
    },
  );
}
