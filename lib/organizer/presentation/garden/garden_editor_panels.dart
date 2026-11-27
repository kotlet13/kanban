part of 'garden_editor.dart';

/// Contextual controls stay on the garden route; they never own persistence.
extension _GardenEditorPanels on _GardenEditorState {
  Widget _seasonBar() {
    final l = context.l10n;
    final years = {_year, ..._garden.seasons.map((s) => s.year)}.toList()
      ..sort((a, b) => b.compareTo(a));
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: DropdownButton<int>(
              key: const ValueKey('garden-scene-season'),
              value: _year,
              isExpanded: true,
              underline: const SizedBox.shrink(),
              items: [
                for (final year in years)
                  DropdownMenuItem(
                    value: year,
                    child: Text('${l.gardenSeason} $year'),
                  ),
              ],
              onChanged: (year) {
                if (year != null) _selectYear(year);
              },
            ),
          ),
          if (_canEdit)
            IconButton(
              key: const ValueKey('garden-new-season'),
              tooltip: l.gardenPlayNewSeason,
              onPressed: _addYear,
              icon: const Icon(Icons.add),
            ),
          IconButton(
            key: const ValueKey('garden-scene-beds'),
            tooltip: l.gardenSceneBeds,
            onPressed: () => _show(_Panel.beds),
            icon: const Icon(Icons.list_alt_outlined),
          ),
          IconButton(
            tooltip: l.gardenHistory,
            onPressed: () => _show(_Panel.seasons),
            icon: const Icon(Icons.history),
          ),
        ],
      ),
    );
  }

  Widget _contextBar() {
    final l = context.l10n, area = _area, planting = _planting;
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 4, 12, 0),
      child: Row(
        children: [
          Expanded(
            child: Text(
              planting?.crop ??
                  area?.label ??
                  (_tool == GardenPlaygroundTool.drawBed
                      ? l.gardenPlayDrawHint
                      : l.gardenPlayExploreHint),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (area != null && _canEdit && !area.archived) ...[
            if (planting == null)
              TextButton.icon(
                onPressed: () => _rebuild(() {
                  _tool = GardenPlaygroundTool.plant;
                  _panel = _Panel.none;
                }),
                icon: const Icon(Icons.eco_outlined),
                label: Text(l.gardenPlayPlant),
              ),
            if (planting != null &&
                planting.status == GardenPlantingStatus.actual)
              IconButton(
                key: ValueKey('garden-harvest-${planting.id}'),
                tooltip: planting.harvested
                    ? l.gardenHarvestUndo
                    : l.gardenHarvestAction,
                onPressed: () => _harvest(planting),
                icon: Icon(
                  planting.harvested
                      ? Icons.undo
                      : Icons.shopping_basket_outlined,
                ),
              ),
          ],
          if (area != null)
            IconButton(
              tooltip: l.gardenPlayDetails,
              onPressed: () =>
                  _show(planting == null ? _Panel.area : _Panel.planting),
              icon: const Icon(Icons.tune),
            ),
        ],
      ),
    );
  }

  Widget _palette() {
    final l = context.l10n;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            children: [
              for (final crop in GardenCropIllustration.values)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    key: ValueKey('garden-palette-${crop.name}'),
                    selected: _crop == crop,
                    avatar: Text(gardenCropEmoji(crop)),
                    label: Text(gardenCropLabel(context, crop)),
                    onSelected: _canEdit
                        ? (_) => _rebuild(() => _crop = crop)
                        : null,
                  ),
                ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            children: [
              Expanded(
                child: DropdownButton<GardenPlantingStatus>(
                  key: const ValueKey('garden-quick-status'),
                  value: _plantingStatus,
                  isExpanded: true,
                  items: [
                    DropdownMenuItem(
                      value: GardenPlantingStatus.planned,
                      child: Text(l.gardenPlayPlan),
                    ),
                    DropdownMenuItem(
                      value: GardenPlantingStatus.actual,
                      child: Text(l.gardenPlayPlantedToday),
                    ),
                  ],
                  onChanged: _canEdit
                      ? (v) => _rebuild(() => _plantingStatus = v!)
                      : null,
                ),
              ),
              if (_area != null && !_area!.archived)
                IconButton(
                  key: const ValueKey('garden-plant-center'),
                  tooltip: l.gardenPlayPlantHere,
                  onPressed: _canEdit
                      ? () => _plant(
                          _area!,
                          const GardenPlantingPlacement(x: .5, y: .5),
                        )
                      : null,
                  icon: const Icon(Icons.add_circle_outline),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _toolbar() {
    final l = context.l10n;
    Widget tool(GardenPlaygroundTool value, IconData icon, String label) =>
        Expanded(
          child: Semantics(
            selected: _tool == value,
            child: TextButton(
              key: ValueKey('garden-play-tool-${value.name}'),
              onPressed: value == GardenPlaygroundTool.explore || _canEdit
                  ? () {
                      if (!_finishFields()) return;
                      _rebuild(() {
                        _tool = value;
                        _panel = _Panel.none;
                      });
                    }
                  : null,
              style: TextButton.styleFrom(
                backgroundColor: _tool == value
                    ? Theme.of(context).colorScheme.secondaryContainer
                    : null,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon),
                  Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
                ],
              ),
            ),
          ),
        );
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 4, 8, 2),
      child: Row(
        children: [
          tool(
            GardenPlaygroundTool.explore,
            Icons.pan_tool_alt_outlined,
            l.gardenPlayExplore,
          ),
          tool(
            GardenPlaygroundTool.drawBed,
            Icons.crop_square,
            l.gardenPlayDraw,
          ),
          tool(
            GardenPlaygroundTool.plant,
            Icons.eco_outlined,
            l.gardenPlayPlant,
          ),
          IconButton(
            key: const ValueKey('garden-undo'),
            tooltip: l.gardenUndo,
            onPressed: _canEdit && _autosave!.canUndo
                ? () {
                    _flushFields();
                    _autosave!.undo();
                  }
                : null,
            icon: const Icon(Icons.undo),
          ),
          IconButton(
            key: const ValueKey('garden-redo'),
            tooltip: l.gardenPlayRedo,
            onPressed: _canEdit && _autosave!.canRedo ? _autosave!.redo : null,
            icon: const Icon(Icons.redo),
          ),
        ],
      ),
    );
  }

  Widget _status() {
    final l = context.l10n;
    final pending =
        _autosave!.hasPending ||
        _pendingFields.isNotEmpty ||
        _invalidFields.isNotEmpty;
    final text = _autosave!.error != null || _invalidFields.isNotEmpty
        ? l.gardenPlayPending
        : _autosave!.saving || pending
        ? l.gardenPlaySaving
        : _autosave!.saved == null
        ? l.gardenPlayUntouched
        : l.gardenPlaySaved;
    return Semantics(
      liveRegion: true,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 2, 16, 8),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ),
    );
  }

  Widget _panelContents() {
    final l = context.l10n;
    final editingYear = _year;
    switch (_panel) {
      case _Panel.garden:
        return GardenPlayGardenDetails(
          garden: _garden,
          enabled: _canEdit,
          onField: _field,
        );
      case _Panel.area:
        final area = _area;
        if (area == null) return const SizedBox.shrink();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            GardenPlayAreaDetails(
              key: ValueKey('area-details-${area.id}'),
              garden: _garden,
              area: area,
              enabled: _canEdit && !area.archived,
              onField: _field,
            ),
            GardenBedDetail(
              garden: _garden,
              year: _year,
              area: area,
              readOnly: !_canEdit || area.archived,
              showSeasonNotes: false,
              onAdd: () => _rebuild(() {
                _tool = GardenPlaygroundTool.plant;
                _panel = _Panel.none;
              }),
              onEdit: (p) {
                _selectedPlantingId = p.id;
                _show(_Panel.planting);
              },
              onDelete: _removePlanting,
              onHarvest: _harvest,
              onNotes: (notes) => _field(
                'season-notes:$editingYear',
                (g) => g.copyWith(
                  seasons: [
                    for (final season in g.seasons)
                      season.year == editingYear
                          ? season.copyWith(notes: notes)
                          : season,
                  ],
                ),
              ),
            ),
            if (_garden.seasonForYear(editingYear) case final season?)
              GardenPlaySeasonNotes(
                year: editingYear,
                notes: season.notes,
                enabled: _canEdit && !area.archived,
                onChanged: (notes) => _field(
                  'season-notes:$editingYear',
                  (g) => g.copyWith(
                    seasons: [
                      for (final s in g.seasons)
                        s.year == editingYear ? s.copyWith(notes: notes) : s,
                    ],
                  ),
                ),
              ),
            if (_canEdit && !area.archived)
              TextButton.icon(
                key: const ValueKey('garden-duplicate-bed'),
                onPressed: () => _duplicateArea(area),
                icon: const Icon(Icons.copy_outlined),
                label: Text(l.gardenPlayDuplicate),
              ),
            if (_canEdit)
              TextButton.icon(
                onPressed: () => area.archived
                    ? _changeArea(area.copyWith(archived: false))
                    : _removeArea(area),
                icon: Icon(
                  area.archived
                      ? Icons.unarchive_outlined
                      : Icons.archive_outlined,
                ),
                label: Text(
                  area.archived ? l.gardenRestoreArea : l.gardenArchiveArea,
                ),
              ),
          ],
        );
      case _Panel.planting:
        final planting = _planting;
        if (planting == null) return const SizedBox.shrink();
        return GardenPlayPlantingDetails(
          key: ValueKey('planting-details-${planting.id}'),
          planting: planting,
          enabled: _canEdit && _area?.archived == false,
          onChanged: (p) {
            if (!_finishFields()) return;
            _apply((g) {
              final current = g
                  .seasonForYear(editingYear)
                  ?.plantings
                  .where((v) => v.id == planting.id)
                  .firstOrNull;
              if (current == null) {
                throw const OrganizerConflictException('Planting changed');
              }
              return _replacePlanting(
                g,
                mergeGardenPlantingEdit(
                  base: planting,
                  edited: p,
                  current: current,
                ),
                year: editingYear,
              );
            });
          },
          onDelete: () => _removePlanting(planting),
          onHarvest: () => _harvest(planting),
          onField: (key, change) => _field(
            key,
            change == null
                ? null
                : (g) {
                    final current = g
                        .seasonForYear(editingYear)
                        ?.plantings
                        .where((p) => p.id == planting.id)
                        .firstOrNull;
                    return current == null
                        ? g
                        : _replacePlanting(
                            g,
                            change(current),
                            year: editingYear,
                          );
                  },
          ),
        );
      case _Panel.beds:
        return Column(
          children: [
            if (_canEdit)
              TextButton.icon(
                key: const ValueKey('garden-add-area'),
                onPressed: () => _draw(const Rect.fromLTWH(.1, .1, .3, .25)),
                icon: const Icon(Icons.add),
                label: Text(l.gardenPlayAddBed),
              ),
            for (final area in _garden.areas)
              ListTile(
                leading: Icon(
                  area.archived ? Icons.inventory_2_outlined : Icons.grass,
                ),
                title: Text(area.label),
                subtitle: area.archived ? Text(l.gardenArchivedArea) : null,
                onTap: () {
                  _selectedAreaId = area.id;
                  _selectedPlantingId = null;
                  _show(_Panel.area);
                },
              ),
          ],
        );
      case _Panel.journal:
        return GardenPlayJournal(garden: _garden);
      case _Panel.seasons:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l.gardenPlayGeometryShared,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            if (_canEdit)
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      key: const ValueKey('garden-season-year'),
                      controller: _seasonYear,
                      keyboardType: TextInputType.number,
                      maxLength: 4,
                      decoration: InputDecoration(
                        labelText: l.gardenPlayCustomYear,
                      ),
                      onSubmitted: (_) => _addCustomYear(),
                    ),
                  ),
                  IconButton(
                    key: const ValueKey('garden-add-custom-year'),
                    tooltip: l.gardenPlayNewSeason,
                    onPressed: _addCustomYear,
                    icon: const Icon(Icons.add),
                  ),
                ],
              ),
            for (final season
                in (_garden.seasons.toList()
                  ..sort((a, b) => b.year.compareTo(a.year))))
              ListTile(
                title: Text('${season.year}'),
                subtitle: Text(
                  '${l.gardenPlayPlantCount}: ${season.plantings.length}',
                ),
                selected: season.year == _year,
                onTap: () => _selectYear(season.year),
                trailing: _canEdit
                    ? Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (season.year != _year)
                            IconButton(
                              tooltip: l.gardenPlayCopySeason,
                              onPressed: () => _copyYear(season.year),
                              icon: const Icon(Icons.copy_outlined),
                            ),
                          IconButton(
                            tooltip: l.gardenDeleteSeasonAction,
                            onPressed: () => _deleteSeason(season.year),
                            icon: const Icon(Icons.delete_outline),
                          ),
                        ],
                      )
                    : null,
              ),
          ],
        );
      case _Panel.none:
        return const SizedBox.shrink();
    }
  }
}
