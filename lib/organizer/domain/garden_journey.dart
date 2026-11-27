import 'garden_models.dart';

/// Milestones are derived from recorded work, never from time spent in the UI.
/// Plans and decorative illustration choices do not earn a planting milestone.
class GardenJourney {
  GardenJourney(Garden garden) {
    hasBed = garden.areas.any((a) => a.kind == GardenAreaKind.bed);
    final actual = garden.seasons
        .expand((s) => s.plantings)
        .where((p) => p.status == GardenPlantingStatus.actual)
        .toList();
    hasPlanting = actual.isNotEmpty;
    hasHarvest = actual.any((p) => p.harvested);
    final names = <String, String>{};
    for (final planting in actual) {
      final name = planting.crop.trim();
      names.putIfAbsent(name.toLowerCase(), () => name);
    }
    crops = List.unmodifiable(names.values.toList()..sort());
  }
  late final bool hasBed, hasPlanting, hasHarvest;
  late final List<String> crops;
  bool get hasVariety => crops.length >= 3;
  int get earned =>
      [hasBed, hasPlanting, hasHarvest, hasVariety].where((v) => v).length;
  int get decorationLevel => hasVariety
      ? 3
      : hasHarvest
      ? 2
      : hasPlanting
      ? 1
      : 0;
}
