import 'dart:convert';

import '../data/organizer_repository.dart' show OrganizerConflictException;
import 'garden_models.dart';

/// Applies a details control's changes without replacing independent edits
/// completed while that control (for example a date picker) was open.
/// This does not advance a garden revision or resolve a repository conflict.
GardenPlanting mergeGardenPlantingEdit({
  required GardenPlanting base,
  required GardenPlanting edited,
  required GardenPlanting current,
}) {
  if (base.id != edited.id ||
      base.id != current.id ||
      base.areaId != edited.areaId ||
      base.areaId != current.areaId) {
    throw const OrganizerConflictException('Planting identity changed');
  }
  base.validate();
  edited.validate();
  current.validate();
  final before = base.toJson(scene: true, positioned: true);
  final desired = edited.toJson(scene: true, positioned: true);
  final latest = current.toJson(scene: true, positioned: true);
  final merged = Map<String, dynamic>.from(latest);
  var changed = false;
  for (final group in const [
    ['crop'],
    ['variety'],
    ['family'],
    ['notes'],
    ['status', 'harvested', 'sowAt', 'plantAt', 'harvestAt'],
    ['spacingCm'],
    ['illustration'],
    ['visualGrowthDays'],
    ['placement'],
  ]) {
    String values(Map<String, Object?> data) =>
        jsonEncode([for (final field in group) data[field]]);
    final originalValue = values(before);
    final desiredValue = values(desired);
    if (originalValue == desiredValue) continue;
    final currentValue = values(latest);
    if (currentValue != originalValue && currentValue != desiredValue) {
      throw const OrganizerConflictException('Planting fields changed');
    }
    for (final field in group) {
      merged[field] = desired[field];
    }
    changed = true;
  }
  return changed
      ? GardenPlanting.fromJson(merged, scene: true, positioned: true)
      : current;
}
