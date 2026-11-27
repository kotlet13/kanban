import 'package:flutter/material.dart';

import '../../../l10n/l10n.dart';
import '../../domain/garden_journey.dart';
import '../../domain/garden_models.dart';
import 'garden_calendar_date.dart';
import 'garden_crop_labels.dart';

String gardenCropEmoji(GardenCropIllustration crop) => switch (crop) {
  GardenCropIllustration.generic => '🌱',
  GardenCropIllustration.carrot => '🥕',
  GardenCropIllustration.tomato => '🍅',
  GardenCropIllustration.lettuce => '🥬',
  GardenCropIllustration.cabbage => '🥬',
  GardenCropIllustration.onion => '🧅',
  GardenCropIllustration.pepper => '🫑',
  GardenCropIllustration.pumpkin => '🎃',
  GardenCropIllustration.bean => '🫘',
};

typedef GardenFieldChange =
    void Function(String key, Garden Function(Garden)? change);
typedef GardenPlantingFieldChange =
    void Function(String key, GardenPlanting Function(GardenPlanting)? change);

/// Stateful text preserves the caret while an autosave emits a new revision.
class _LiveText extends StatefulWidget {
  const _LiveText({
    super.key,
    required this.value,
    required this.label,
    required this.enabled,
    required this.onChanged,
    this.maxLength = 200,
    this.multiline = false,
    this.numeric = false,
    this.required = false,
    this.validator,
  });
  final String value, label;
  final bool enabled, multiline, numeric, required;
  final int maxLength;
  final String? Function(String)? validator;
  final ValueChanged<String> onChanged;
  @override
  State<_LiveText> createState() => _LiveTextState();
}

class _LiveTextState extends State<_LiveText> {
  late final _text = TextEditingController(text: widget.value);
  String? _sent;
  @override
  void didUpdateWidget(covariant _LiveText oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != oldWidget.value &&
        widget.value != _sent &&
        widget.value != _text.text) {
      _text.value = TextEditingValue(
        text: widget.value,
        selection: TextSelection.collapsed(offset: widget.value.length),
      );
      _sent = null;
    }
  }

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: TextFormField(
      controller: _text,
      enabled: widget.enabled,
      decoration: InputDecoration(
        labelText: widget.label,
        alignLabelWithHint: widget.multiline,
      ),
      maxLength: widget.maxLength,
      minLines: widget.multiline ? 2 : 1,
      maxLines: widget.multiline ? 4 : 1,
      keyboardType: widget.numeric
          ? const TextInputType.numberWithOptions(decimal: true)
          : null,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      validator: widget.validator != null
          ? (v) => widget.validator!(v ?? '')
          : widget.required
          ? (v) => v!.trim().isEmpty ? context.l10n.gardenNameRequired : null
          : null,
      onChanged: (v) {
        _sent = v;
        widget.onChanged(v);
      },
    ),
  );
}

class GardenPlayGardenDetails extends StatelessWidget {
  const GardenPlayGardenDetails({
    super.key,
    required this.garden,
    required this.enabled,
    required this.onField,
  });
  final Garden garden;
  final bool enabled;
  final GardenFieldChange onField;
  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l.gardenPlayAutosaveDetails,
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(height: 12),
        _LiveText(
          key: const ValueKey('garden-name'),
          value: garden.name,
          label: l.gardenName,
          enabled: enabled,
          required: true,
          onChanged: (v) => onField(
            'name',
            v.trim().isEmpty ? null : (g) => g.copyWith(name: v.trim()),
          ),
        ),
        _GardenSizeFields(
          key: ValueKey('garden-size-${garden.id}'),
          garden: garden,
          enabled: enabled,
          onField: onField,
        ),
        _LiveText(
          key: const ValueKey('garden-notes'),
          value: garden.notes,
          label: l.organizerNotes,
          enabled: enabled,
          multiline: true,
          maxLength: 20000,
          onChanged: (v) => onField('notes', (g) => g.copyWith(notes: v)),
        ),
        Text(
          l.gardenPlaySavedHelp,
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(height: 8),
        Text(
          l.gardenPlayGeometryShared,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}

class _GardenSizeFields extends StatefulWidget {
  const _GardenSizeFields({
    super.key,
    required this.garden,
    required this.enabled,
    required this.onField,
  });
  final Garden garden;
  final bool enabled;
  final GardenFieldChange onField;
  @override
  State<_GardenSizeFields> createState() => _GardenSizeFieldsState();
}

class _GardenSizeFieldsState extends State<_GardenSizeFields> {
  late String _width = widget.garden.widthMeters?.toString() ?? '';
  late String _height = widget.garden.heightMeters?.toString() ?? '';
  bool _invalid = false;
  @override
  void didUpdateWidget(covariant _GardenSizeFields oldWidget) {
    super.didUpdateWidget(oldWidget);
    double? number(String value) => double.tryParse(value.replaceAll(',', '.'));
    if (widget.garden.widthMeters != oldWidget.garden.widthMeters &&
        number(_width) == oldWidget.garden.widthMeters) {
      _width = widget.garden.widthMeters?.toString() ?? '';
    }
    if (widget.garden.heightMeters != oldWidget.garden.heightMeters &&
        number(_height) == oldWidget.garden.heightMeters) {
      _height = widget.garden.heightMeters?.toString() ?? '';
    }
  }

  void _change() {
    final width = double.tryParse(_width.replaceAll(',', '.'));
    final height = double.tryParse(_height.replaceAll(',', '.'));
    final emptyLegacy =
        _width.isEmpty && _height.isEmpty && !widget.garden.hasPhysicalSize;
    final valid = [
      width,
      height,
    ].every((v) => v != null && v.isFinite && v >= .1 && v <= 10000);
    setState(() => _invalid = !valid && !emptyLegacy);
    widget.onField(
      'size',
      emptyLegacy
          ? (g) => g
          : !valid
          ? null
          : (g) => g.copyWith(widthMeters: width, heightMeters: height),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l.gardenPhysicalHelp,
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _LiveText(
                key: const ValueKey('garden-width-meters'),
                value: _width,
                label: '${l.gardenPhysicalWidth} (m)',
                numeric: true,
                enabled: widget.enabled,
                onChanged: (v) {
                  _width = v;
                  _change();
                },
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _LiveText(
                key: const ValueKey('garden-height-meters'),
                value: _height,
                label: '${l.gardenPhysicalHeight} (m)',
                numeric: true,
                enabled: widget.enabled,
                onChanged: (v) {
                  _height = v;
                  _change();
                },
              ),
            ),
          ],
        ),
        if (_invalid)
          Text(
            l.gardenPhysicalRequired,
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          ),
      ],
    );
  }
}

class GardenPlayAreaDetails extends StatefulWidget {
  const GardenPlayAreaDetails({
    super.key,
    required this.garden,
    required this.area,
    required this.enabled,
    required this.onField,
  });
  final Garden garden;
  final GardenArea area;
  final bool enabled;
  final GardenFieldChange onField;
  @override
  State<GardenPlayAreaDetails> createState() => _GardenPlayAreaDetailsState();
}

class _GardenPlayAreaDetailsState extends State<GardenPlayAreaDetails> {
  late final List<String> _numbers = _initialNumbers();
  late final List<String> _originalNumbers = [..._numbers];
  bool _invalid = false;
  List<double> get _factors => widget.garden.hasPhysicalSize
      ? [
          widget.garden.widthMeters!,
          widget.garden.heightMeters!,
          widget.garden.widthMeters!,
          widget.garden.heightMeters!,
        ]
      : [100, 100, 100, 100];
  List<double> get _geometry => [
    widget.area.x,
    widget.area.y,
    widget.area.width,
    widget.area.height,
  ];
  List<String> _initialNumbers() => [
    for (var i = 0; i < 4; i++) (_geometry[i] * _factors[i]).toStringAsFixed(2),
  ];
  @override
  void didUpdateWidget(covariant GardenPlayAreaDetails oldWidget) {
    super.didUpdateWidget(oldWidget);
    final oldGeometry = [
      oldWidget.area.x,
      oldWidget.area.y,
      oldWidget.area.width,
      oldWidget.area.height,
    ];
    for (var i = 0; i < 4; i++) {
      if (oldGeometry[i] == _geometry[i]) continue;
      final parsed = double.tryParse(_numbers[i].replaceAll(',', '.'));
      if (parsed != null &&
          (parsed / _factors[i] - _geometry[i]).abs() < 1e-10) {
        _originalNumbers[i] = _numbers[i];
      } else if (_numbers[i] == _originalNumbers[i]) {
        _numbers[i] = (_geometry[i] * _factors[i]).toStringAsFixed(2);
        _originalNumbers[i] = _numbers[i];
      }
    }
  }

  void _change() {
    final values = [
      for (var i = 0; i < 4; i++)
        _numbers[i] == _originalNumbers[i]
            ? _geometry[i]
            : (double.tryParse(_numbers[i].replaceAll(',', '.')) ??
                      double.nan) /
                  _factors[i],
    ];
    final valid =
        values.every((v) => v.isFinite && v >= 0 && v <= 1) &&
        values[2] > 0 &&
        values[3] > 0 &&
        values[0] + values[2] <= 1 &&
        values[1] + values[3] <= 1;
    setState(() => _invalid = !valid);
    widget.onField(
      'geometry:${widget.area.id}',
      !valid
          ? null
          : (g) => g.copyWith(
              areas: [
                for (final a in g.areas)
                  a.id == widget.area.id
                      ? a.copyWith(
                          x: values[0],
                          y: values[1],
                          width: values[2],
                          height: values[3],
                        )
                      : a,
              ],
            ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n, id = widget.area.id;
    final labels = [
      l.gardenPositionX,
      l.gardenPositionY,
      l.gardenWidth,
      l.gardenHeight,
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _LiveText(
          key: ValueKey('garden-area-label-$id'),
          value: widget.area.label,
          label: l.gardenAreaLabel,
          enabled: widget.enabled,
          required: true,
          onChanged: (v) => widget.onField(
            'area:$id',
            v.trim().isEmpty
                ? null
                : (g) => g.copyWith(
                    areas: [
                      for (final a in g.areas)
                        a.id == id ? a.copyWith(label: v.trim()) : a,
                    ],
                  ),
          ),
        ),
        for (var row = 0; row < 2; row++)
          Row(
            children: [
              for (var col = 0; col < 2; col++) ...[
                if (col > 0) const SizedBox(width: 12),
                Expanded(
                  child: _LiveText(
                    key: ValueKey('garden-area-number-${row * 2 + col}'),
                    value: _numbers[row * 2 + col],
                    label:
                        '${labels[row * 2 + col]} (${widget.garden.hasPhysicalSize ? 'm' : '%'})',
                    numeric: true,
                    enabled: widget.enabled,
                    onChanged: (v) {
                      _numbers[row * 2 + col] = v;
                      _change();
                    },
                  ),
                ),
              ],
            ],
          ),
        if (_invalid)
          Text(
            l.gardenGeometryError,
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          ),
      ],
    );
  }
}

class GardenPlayPlantingDetails extends StatelessWidget {
  const GardenPlayPlantingDetails({
    super.key,
    required this.planting,
    required this.enabled,
    required this.onChanged,
    required this.onField,
    required this.onDelete,
    required this.onHarvest,
  });
  final GardenPlanting planting;
  final bool enabled;
  final ValueChanged<GardenPlanting> onChanged;
  final GardenPlantingFieldChange onField;
  final VoidCallback onDelete, onHarvest;

  Future<void> _date(BuildContext context, int index) async {
    final dates = [planting.sowAt, planting.plantAt, planting.harvestAt];
    final day = await showDatePicker(
      context: context,
      initialDate: dates[index] ?? DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime(9999, 12, 31),
    );
    if (day == null || !context.mounted) return;
    final value = DateTime.utc(day.year, day.month, day.day);
    final next = switch (index) {
      0 => planting.copyWith(sowAt: value),
      1 => planting.copyWith(plantAt: value),
      _ => planting.copyWith(harvestAt: value),
    };
    try {
      next.validate();
      onChanged(next);
    } on FormatException {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.gardenPlantingDatesError)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n, p = planting;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _LiveText(
          key: ValueKey('garden-crop-${p.id}'),
          value: p.crop,
          label: l.gardenCrop,
          enabled: enabled,
          required: true,
          onChanged: (v) => onField(
            'crop:${p.id}',
            v.trim().isEmpty ? null : (p) => p.copyWith(crop: v.trim()),
          ),
        ),
        DropdownButtonFormField<GardenPlantingStatus>(
          key: ValueKey('garden-planting-status-${p.status}'),
          initialValue: p.status,
          isExpanded: true,
          decoration: InputDecoration(labelText: l.gardenPlantingStatus),
          items: [
            DropdownMenuItem(
              value: GardenPlantingStatus.planned,
              child: Text(l.gardenPlantingPlanned),
            ),
            DropdownMenuItem(
              value: GardenPlantingStatus.actual,
              child: Text(l.gardenPlantingActual),
            ),
          ],
          onChanged: enabled
              ? (v) => onChanged(
                  p.copyWith(
                    status: v,
                    harvested: v == GardenPlantingStatus.planned
                        ? false
                        : p.harvested,
                  ),
                )
              : null,
        ),
        const SizedBox(height: 12),
        _LiveText(
          value: p.variety,
          label: l.gardenVariety,
          enabled: enabled,
          onChanged: (v) =>
              onField('variety:${p.id}', (p) => p.copyWith(variety: v.trim())),
        ),
        _LiveText(
          value: p.family,
          label: l.gardenFamily,
          enabled: enabled,
          onChanged: (v) =>
              onField('family:${p.id}', (p) => p.copyWith(family: v.trim())),
        ),
        Text(l.gardenFamilyHelp, style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: 12),
        for (var i = 0; i < 3; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: enabled ? () => _date(context, i) : null,
                    icon: const Icon(Icons.calendar_today_outlined, size: 18),
                    label: Text(
                      '${[l.gardenSowDate, l.gardenPlantDate, l.gardenHarvestDate][i]}: ${[p.sowAt, p.plantAt, p.harvestAt][i] == null ? l.gardenChooseDate : gardenCalendarDate(context, [p.sowAt, p.plantAt, p.harvestAt][i]!)}',
                    ),
                  ),
                ),
                if ([p.sowAt, p.plantAt, p.harvestAt][i] != null &&
                    enabled &&
                    !(i == 2 && p.harvested))
                  IconButton(
                    tooltip: l.delete,
                    onPressed: () => onChanged(
                      p.copyWith(
                        clearSowAt: i == 0,
                        clearPlantAt: i == 1,
                        clearHarvestAt: i == 2,
                      ),
                    ),
                    icon: const Icon(Icons.close),
                  ),
              ],
            ),
          ),
        DropdownButtonFormField<GardenCropIllustration>(
          key: ValueKey('garden-illustration-${p.illustration}'),
          initialValue: p.illustration,
          isExpanded: true,
          decoration: InputDecoration(labelText: l.gardenIllustration),
          items: [
            for (final crop in GardenCropIllustration.values)
              DropdownMenuItem(
                value: crop,
                child: Text(
                  '${gardenCropEmoji(crop)} ${gardenCropLabel(context, crop)}',
                ),
              ),
          ],
          onChanged: enabled
              ? (v) => onChanged(p.copyWith(illustration: v))
              : null,
        ),
        const SizedBox(height: 12),
        _LiveText(
          value: p.spacingCm?.toString() ?? '',
          label: '${l.gardenPlantSpacing} (cm)',
          validator: (v) {
            final n = double.tryParse(v.replaceAll(',', '.'));
            return v.trim().isEmpty ||
                    (n != null && n.isFinite && n >= 1 && n <= 1000)
                ? null
                : l.gardenPlantSpacingError;
          },
          enabled: enabled,
          numeric: true,
          onChanged: (v) {
            final n = double.tryParse(v.replaceAll(',', '.'));
            onField(
              'spacing:${p.id}',
              v.trim().isEmpty
                  ? (p) => p.copyWith(clearSpacing: true)
                  : n != null && n.isFinite && n >= 1 && n <= 1000
                  ? (p) => p.copyWith(spacingCm: n)
                  : null,
            );
          },
        ),
        _LiveText(
          value: '${p.visualGrowthDays}',
          label: l.gardenVisualGrowthDays,
          validator: (v) {
            final n = int.tryParse(v);
            return n != null && n >= 1 && n <= 730
                ? null
                : l.gardenVisualGrowthError;
          },
          enabled: enabled,
          numeric: true,
          onChanged: (v) {
            final n = int.tryParse(v);
            onField(
              'growth:${p.id}',
              n != null && n >= 1 && n <= 730
                  ? (p) => p.copyWith(visualGrowthDays: n)
                  : null,
            );
          },
        ),
        Text(
          l.gardenVisualGrowthHelp,
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(height: 12),
        _LiveText(
          value: p.notes,
          label: l.organizerNotes,
          enabled: enabled,
          multiline: true,
          maxLength: 20000,
          onChanged: (v) =>
              onField('planting-notes:${p.id}', (p) => p.copyWith(notes: v)),
        ),
        if (enabled)
          Wrap(
            spacing: 8,
            children: [
              if (p.status == GardenPlantingStatus.actual)
                FilledButton.tonalIcon(
                  onPressed: onHarvest,
                  icon: Icon(
                    p.harvested ? Icons.undo : Icons.shopping_basket_outlined,
                  ),
                  label: Text(
                    p.harvested ? l.gardenHarvestUndo : l.gardenHarvestAction,
                  ),
                ),
              TextButton.icon(
                onPressed: onDelete,
                icon: const Icon(Icons.delete_outline),
                label: Text(l.delete),
              ),
            ],
          ),
      ],
    );
  }
}

class GardenPlayJournal extends StatelessWidget {
  const GardenPlayJournal({super.key, required this.garden});
  final Garden garden;
  @override
  Widget build(BuildContext context) {
    final l = context.l10n, j = GardenJourney(garden);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l.gardenPlayCollection,
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 12),
        for (final milestone in [
          (l.gardenPlayFirstBed, j.hasBed, Icons.crop_square),
          (l.gardenPlayFirstPlant, j.hasPlanting, Icons.eco_outlined),
          (
            l.gardenPlayFirstHarvest,
            j.hasHarvest,
            Icons.shopping_basket_outlined,
          ),
          (l.gardenPlayVariety, j.hasVariety, Icons.local_florist_outlined),
        ])
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(
              milestone.$3,
              color: milestone.$2
                  ? Theme.of(context).colorScheme.primary
                  : Theme.of(context).colorScheme.outline,
            ),
            title: Text(milestone.$1),
            subtitle: Text(
              milestone.$2
                  ? l.gardenPlayAchievementUnlocked
                  : l.gardenPlayAchievementLocked,
            ),
            trailing: milestone.$2
                ? const Icon(Icons.check_circle_outline)
                : const Icon(Icons.lock_outline),
          ),
        Text(
          l.gardenPlayAppearance,
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(height: 16),
        if (j.crops.isEmpty)
          Text(l.gardenPlayCollectionEmpty)
        else
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final crop in j.crops)
                Chip(
                  avatar: const Icon(Icons.spa_outlined, size: 18),
                  label: Text(crop),
                ),
            ],
          ),
      ],
    );
  }
}

class GardenPlaySeasonNotes extends StatelessWidget {
  const GardenPlaySeasonNotes({
    super.key,
    required this.year,
    required this.notes,
    required this.enabled,
    required this.onChanged,
  });
  final int year;
  final String notes;
  final bool enabled;
  final ValueChanged<String> onChanged;
  @override
  Widget build(BuildContext context) => _LiveText(
    key: ValueKey('garden-season-notes-$year'),
    value: notes,
    label: context.l10n.gardenSeasonNotes,
    enabled: enabled,
    multiline: true,
    maxLength: 20000,
    onChanged: onChanged,
  );
}
