import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../l10n/l10n.dart';
import '../../data/e2ee/account_directory_v2.dart'
    show CryptoDirectoryException;
import '../../data/e2ee/crypto_sync_repository.dart'
    show CryptoAuthorityPending;
import '../../data/organizer_repository.dart'
    show newLocalId, OrganizerConflictException;
import '../../domain/garden_journey.dart';
import '../../domain/garden_planting_edits.dart';
import '../../domain/garden_models.dart';
import '../../domain/garden_scene.dart';
import '../../state/collaboration_provider.dart';
import '../../state/garden_autosave.dart';
import '../../state/garden_provider.dart';
import '../../state/local_spaces_provider.dart';
import '../../state/shared_record_access.dart';
import '../shared/content_actions_menu.dart';
import '../shared/content_moderation.dart';
import '../shared/sharing_errors.dart';
import 'garden_bed_detail.dart';
import 'garden_crop_labels.dart';
import 'garden_play_details.dart';
import 'garden_playground.dart';

part 'garden_editor_panels.dart';

/// The garden itself is the editor. A completed action writes locally, while
/// optional details stay in a panel on this same screen. Merely opening writes
/// nothing, including opening an empty new garden.
class GardenEditor extends ConsumerStatefulWidget {
  const GardenEditor({
    super.key,
    this.garden,
    this.reportScopeId,
    this.startInScene = true,
  });
  final Garden? garden;
  final String? reportScopeId;
  // Retained for callers from older releases; the new editor has one view.
  final bool startInScene;
  @override
  ConsumerState<GardenEditor> createState() => _GardenEditorState();
}

enum _Panel { none, garden, area, planting, beds, journal, seasons }

class _GardenEditorState extends ConsumerState<GardenEditor> {
  GardenAutosaveController? _autosave;
  late final String _workspaceKey;
  String? _partition, _deviceId, _sharedIdentity;
  bool _identityLost = false;
  bool _recordDeleted = false;
  int? _storageGeneration;
  bool _persisted = false, _allowPop = false, _leaving = false;
  String? _selectedAreaId, _selectedPlantingId;
  late int _year;
  GardenPlaygroundTool _tool = GardenPlaygroundTool.explore;
  GardenCropIllustration _crop = GardenCropIllustration.carrot;
  GardenPlantingStatus _plantingStatus = GardenPlantingStatus.planned;
  _Panel _panel = _Panel.none;
  Timer? _textTimer, _momentTimer;
  String? _moment;
  Set<String> _earned = {};
  final _seasonYear = TextEditingController();
  final _pendingFields = <String, Garden Function(Garden)>{};
  final _invalidFields = <String>{};
  String? _localError;
  Garden get _garden => _autosave!.garden;
  GardenArea? get _area =>
      _garden.areas.where((a) => a.id == _selectedAreaId).firstOrNull;
  GardenPlanting? get _planting => _garden
      .seasonForYear(_year)
      ?.plantings
      .where((p) => p.id == _selectedPlantingId)
      .firstOrNull;
  SharedScope? get _scope {
    final state = ref.read(collaborationProvider).valueOrNull;
    return state?.scopes
        .where(
          (s) =>
              _workspaceKey == 'shared:${state.session?.partition}:${s.id}' &&
              s.kind == SharedScopeKind.household,
        )
        .firstOrNull;
  }

  bool get _canRead {
    if (_identityLost || _recordDeleted) return false;
    final repository = ref.exists(gardenRepositoryProvider)
        ? ref.read(gardenRepositoryProvider).valueOrNull
        : null;
    if (_storageGeneration != null &&
        repository != null &&
        repository.storage.identityGeneration != _storageGeneration) {
      return false;
    }
    final snapshot = ref.read(gardenProvider).valueOrNull;
    if (snapshot != null && snapshot.workspaceKey != _workspaceKey) {
      return false;
    }
    if (_workspaceKey.startsWith('shared:')) {
      final state = ref.read(collaborationProvider).valueOrNull;
      return state?.localAccessAllowed == true &&
          state?.session?.partition == _partition &&
          state?.session?.deviceId == _deviceId &&
          (_sharedIdentity == null ||
              ref
                      .read(collaborationRepositoryProvider)
                      .valueOrNull
                      ?.backgroundSyncIdentity ==
                  _sharedIdentity) &&
          _scope?.canRead == true &&
          _scope?.deleted == false;
    }
    if (_workspaceKey == 'local') return true;
    final local = ref.read(localSpacesProvider).valueOrNull;
    return local?.spaces.any(
          (s) => s.id == _workspaceKey && s.binding == null,
        ) ==
        true;
  }

  bool get _canEdit {
    if (!mounted || !_canRead) return false;
    if (_workspaceKey.startsWith('shared:')) {
      final state = ref.read(collaborationProvider).valueOrNull;
      return !_persisted
          ? _scope?.canEdit == true && _scope?.canRead == true
          : canEditSharedRecord(state, _scope?.id, 'garden', _garden.id);
    }
    if (_workspaceKey == 'local') return true;
    return ref
            .read(localSpacesProvider)
            .valueOrNull
            ?.spaces
            .where((s) => s.id == _workspaceKey)
            .firstOrNull
            ?.archived ==
        false;
  }

  @override
  void initState() {
    super.initState();
    _workspaceKey =
        ref.read(gardenProvider).valueOrNull?.workspaceKey ?? 'local';
    final session = ref.read(collaborationProvider).valueOrNull?.session;
    _partition = session?.partition;
    _deviceId = session?.deviceId;
    if (_workspaceKey.startsWith('shared:') &&
        ref.exists(collaborationRepositoryProvider)) {
      _sharedIdentity = ref
          .read(collaborationRepositoryProvider)
          .valueOrNull
          ?.backgroundSyncIdentity;
    }
    if (ref.exists(gardenRepositoryProvider)) {
      _storageGeneration = ref
          .read(gardenRepositoryProvider)
          .valueOrNull
          ?.storage
          .identityGeneration;
    }
    _persisted = widget.garden != null;
    _year =
        (widget.garden?.seasons.map((s) => s.year).toList()?..sort())
            ?.lastOrNull ??
        DateTime.now().year;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_autosave != null) return;
    final now = DateTime.now().toUtc();
    _startAutosave(
      widget.garden ??
          Garden(
            id: newLocalId(),
            name: context.l10n.gardenPlayDefaultName,
            createdAt: now,
            updatedAt: now,
          ),
    );
  }

  void _startAutosave(Garden initial) {
    _autosave?.removeListener(_changed);
    _autosave?.dispose();
    _earned = _milestones(initial);
    _autosave = GardenAutosaveController(
      initial: initial,
      initialSaved: _persisted,
      canWrite: () => _canEdit,
      save: (draft) async {
        if (!_canEdit) {
          throw const OrganizerConflictException('Garden access changed');
        }
        final scope = _scope;
        if (scope != null &&
            !await showSharedContentPolicy(
              context,
              scopeId: scope.id,
              allowOfflineDraft: true,
            )) {
          throw const CollaborationException('policy_acceptance_required');
        }
        if (!_canEdit) {
          throw const OrganizerConflictException('Garden access changed');
        }
        final saved = await ref
            .read(gardenProvider.notifier)
            .saveDraft(
              draft,
              isNew: !_persisted,
              expectedWorkspaceKey: _workspaceKey,
            );
        _persisted = true;
        return saved;
      },
    )..addListener(_changed);
  }

  void _rebuild(VoidCallback change) => setState(change);

  Set<String> _milestones(Garden garden) {
    final journey = GardenJourney(garden);
    return {
      if (journey.hasBed) 'bed',
      if (journey.hasPlanting) 'plant',
      if (journey.hasHarvest) 'harvest',
      if (journey.hasVariety) 'variety',
    };
  }

  void _flash(String message) {
    _momentTimer?.cancel();
    setState(() => _moment = message);
    _momentTimer = Timer(const Duration(milliseconds: 1400), () {
      if (mounted) setState(() => _moment = null);
    });
  }

  void _changed() {
    if (!mounted) return;
    final next = _milestones(_garden), added = next.difference(_earned);
    _earned = next;
    if (added.isNotEmpty && _canRead) {
      final l = context.l10n;
      _flash(switch (added.last) {
        'bed' => l.gardenPlayFirstBed,
        'plant' => l.gardenPlayFirstPlant,
        'harvest' => l.gardenPlayFirstHarvest,
        _ => l.gardenPlayVariety,
      });
    } else {
      setState(() {});
    }
  }

  @override
  void dispose() {
    _textTimer?.cancel();
    _momentTimer?.cancel();
    _seasonYear.dispose();
    _autosave?.removeListener(_changed);
    _autosave?.dispose();
    super.dispose();
  }

  bool _apply(Garden Function(Garden) change) {
    if (!_canEdit) return false;
    try {
      _localError = null;
      _autosave!.apply(change);
      return true;
    } on FormatException {
      setState(() => _localError = context.l10n.gardenGeometryError);
    } on OrganizerConflictException {
      setState(() => _localError = context.l10n.gardenPlayConflict);
    }
    return false;
  }

  void _field(String key, Garden Function(Garden)? change) {
    _textTimer?.cancel();
    if (change == null) {
      _invalidFields.add(key);
      _pendingFields.remove(key);
    } else {
      _invalidFields.remove(key);
      _pendingFields[key] = change;
    }
    setState(() {});
    _textTimer = Timer(const Duration(milliseconds: 350), _flushFields);
  }

  bool _flushFields() {
    _textTimer?.cancel();
    if (_pendingFields.isEmpty) return true;
    if (!_canEdit) return false;
    final changes = Map<String, Garden Function(Garden)>.from(_pendingFields);
    try {
      _autosave!.apply((garden) {
        for (final change in changes.values) {
          garden = change(garden);
        }
        return garden;
      });
      for (final entry in changes.entries) {
        if (identical(_pendingFields[entry.key], entry.value)) {
          _pendingFields.remove(entry.key);
        }
      }
      return true;
    } on FormatException {
      setState(() => _localError = context.l10n.gardenGeometryError);
      return false;
    } on OrganizerConflictException {
      setState(() => _localError = context.l10n.gardenPlayConflict);
      return false;
    }
  }

  bool _finishFields() {
    final saved = _flushFields();
    if (!saved || _invalidFields.isNotEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.gardenPlayInvalidField)),
      );
      return false;
    }
    return true;
  }

  void _selectYear(int year) {
    if (!_finishFields()) return;
    setState(() {
      _year = year;
      _selectedPlantingId = null;
      _plantingStatus = GardenPlantingStatus.planned;
      _panel = _Panel.none;
    });
  }

  Future<bool> _confirmDiscard() async =>
      await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(context.l10n.gardenUnsavedTitle),
          content: Text(context.l10n.gardenPlayDiscardBody),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text(context.l10n.gardenKeepEditing),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text(context.l10n.gardenDiscard),
            ),
          ],
        ),
      ) ==
      true;

  Future<void> _leave() async {
    if (_leaving) return;
    _leaving = true;
    _flushFields();
    await _autosave!.flush();
    if (!mounted) return;
    if ((_autosave!.hasPending ||
            _pendingFields.isNotEmpty ||
            _invalidFields.isNotEmpty) &&
        !await _confirmDiscard()) {
      _leaving = false;
      return;
    }
    if (!mounted) return;
    setState(() => _allowPop = true);
    Navigator.pop(context);
  }

  void _show(_Panel panel) {
    if (!_finishFields()) return;
    setState(() {
      _panel = panel;
      _tool = GardenPlaygroundTool.explore;
    });
  }

  void _selectArea(GardenArea? area) {
    if (!_finishFields()) return;
    setState(() {
      _selectedAreaId = area?.id;
      _selectedPlantingId = null;
      if (_panel == _Panel.planting || _panel == _Panel.area) {
        _panel = _Panel.none;
      }
    });
  }

  void _selectPlanting(GardenPlanting planting) {
    if (!_finishFields()) return;
    setState(() {
      _selectedAreaId = planting.areaId;
      _selectedPlantingId = planting.id;
    });
  }

  void _draw(Rect rect) {
    if (_garden.areas.length >= 1000 || !_canEdit) return;
    final area = GardenArea(
      id: newLocalId(),
      label: context.l10n.gardenDefaultArea(_garden.areas.length + 1),
      x: rect.left,
      y: rect.top,
      width: rect.width,
      height: rect.height,
    );
    _apply((g) => g.copyWith(areas: [...g.areas, area]));
    setState(() {
      _selectedAreaId = area.id;
      _selectedPlantingId = null;
      _tool = GardenPlaygroundTool.explore;
    });
  }

  void _duplicateArea(GardenArea source) {
    if (!_finishFields() || !_canEdit || _garden.areas.length >= 1000) return;
    final id = newLocalId();
    final copy = GardenArea(
      id: id,
      label: '${source.label} (${context.l10n.gardenPlayCopySuffix})'.substring(
        0,
        math.min(
          200,
          '${source.label} (${context.l10n.gardenPlayCopySuffix})'.length,
        ),
      ),
      x: math.min(1 - source.width, source.x + .04),
      y: math.min(1 - source.height, source.y + .04),
      width: source.width,
      height: source.height,
      kind: source.kind,
    );
    _apply(
      (g) => g.copyWith(
        areas: [...g.areas, copy],
        seasons: [
          for (final season in g.seasons)
            season.year != _year
                ? season
                : season.copyWith(
                    plantings: [
                      ...season.plantings,
                      for (final p in season.plantings.where(
                        (p) => p.areaId == source.id,
                      ))
                        GardenPlanting(
                          id: newLocalId(),
                          areaId: id,
                          crop: p.crop,
                          variety: p.variety,
                          family: p.family,
                          notes: p.notes,
                          illustration: p.illustration,
                          spacingCm: p.spacingCm,
                          visualGrowthDays: p.visualGrowthDays,
                          placement: p.placement,
                        ),
                    ],
                  ),
        ],
      ),
    );
    setState(() {
      _selectedAreaId = id;
      _selectedPlantingId = null;
      _panel = _Panel.none;
    });
  }

  void _changeArea(GardenArea area) => _apply(
    (g) => g.copyWith(
      areas: [for (final old in g.areas) old.id == area.id ? area : old],
    ),
  );

  Garden _replacePlanting(
    Garden garden,
    GardenPlanting planting, {
    int? year,
  }) => garden.copyWith(
    seasons: [
      for (final season in garden.seasons)
        season.year != (year ?? _year)
            ? season
            : season.copyWith(
                plantings: [
                  for (final old in season.plantings)
                    old.id == planting.id ? planting : old,
                ],
              ),
    ],
  );

  void _plant(GardenArea area, GardenPlantingPlacement placement) {
    if (area.archived || area.kind != GardenAreaKind.bed || !_canEdit) return;
    final planting = GardenPlanting(
      id: newLocalId(),
      areaId: area.id,
      crop: gardenCropLabel(context, _crop),
      illustration: _crop,
      placement: placement,
      status: _plantingStatus,
      plantAt: _plantingStatus == GardenPlantingStatus.actual
          ? gardenDay(DateTime.now())
          : null,
    );
    final before = _earned.length;
    final accepted = _apply((g) {
      final season = g.seasonForYear(_year) ?? GardenSeason(year: _year);
      return g.copyWith(
        seasons: [
          ...g.seasons.where((s) => s.year != _year),
          season.copyWith(plantings: [...season.plantings, planting]),
        ],
      );
    });
    if (!accepted) return;
    if (_earned.length == before) _flash(context.l10n.gardenPlayAdded);
    setState(() {
      _selectedAreaId = area.id;
      _selectedPlantingId = planting.id;
    });
  }

  void _harvest(GardenPlanting planting) {
    try {
      final next = planting.harvested
          ? planting.copyWith(harvested: false)
          : harvestGardenPlanting(planting, DateTime.now());
      final before = _earned.length;
      if (_apply((g) => _replacePlanting(g, next)) &&
          next.harvested &&
          _earned.length == before) {
        _flash(context.l10n.gardenPlayHarvestRecorded);
      }
    } on FormatException {
      setState(() => _localError = context.l10n.gardenHarvestError);
    }
  }

  void _removeArea(GardenArea area) {
    _apply((g) {
      final used = g.seasons.any(
        (s) => s.plantings.any((p) => p.areaId == area.id),
      );
      return g.copyWith(
        areas: [
          for (final a in g.areas)
            if (a.id != area.id) a else if (used) a.copyWith(archived: true),
        ],
      );
    });
    setState(() {
      _selectedAreaId = null;
      _selectedPlantingId = null;
      _panel = _Panel.none;
    });
  }

  void _removePlanting(GardenPlanting planting) {
    _apply(
      (g) => g.copyWith(
        seasons: [
          for (final s in g.seasons)
            s.year != _year
                ? s
                : s.copyWith(
                    plantings: s.plantings.where((p) => p.id != planting.id),
                  ),
        ],
      ),
    );
    setState(() {
      _selectedPlantingId = null;
      _panel = _Panel.none;
    });
  }

  void _addYear() {
    if (!_finishFields()) return;
    var year = math.max(DateTime.now().year, _year);
    while (_garden.seasonForYear(year) != null && year < 9999) {
      year++;
    }
    if (_garden.seasonForYear(year) != null || _garden.seasons.length >= 500) {
      return;
    }
    _apply(
      (g) => g.copyWith(
        seasons: [
          ...g.seasons,
          GardenSeason(year: year),
        ],
      ),
    );
    setState(() {
      _year = year;
      _selectedPlantingId = null;
      _plantingStatus = GardenPlantingStatus.planned;
    });
  }

  void _addCustomYear() {
    if (!_finishFields()) return;
    final year = int.tryParse(_seasonYear.text);
    if (year == null ||
        year < 1900 ||
        year > 9999 ||
        _garden.seasonForYear(year) != null) {
      setState(() => _localError = context.l10n.gardenSeasonYearError);
      return;
    }
    _apply(
      (g) => g.copyWith(
        seasons: [
          ...g.seasons,
          GardenSeason(year: year),
        ],
      ),
    );
    _seasonYear.clear();
    _selectYear(year);
  }

  Future<void> _deleteSeason(int year) async {
    if (!_finishFields()) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(context.l10n.gardenDeleteSeason),
        content: Text(context.l10n.gardenDeleteSeasonBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(context.l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(context.l10n.delete),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted || !_canEdit) return;
    _apply((g) => g.copyWith(seasons: g.seasons.where((s) => s.year != year)));
    if (_year == year) {
      setState(() {
        _year =
            (_garden.seasons.map((s) => s.year).toList()..sort()).lastOrNull ??
            DateTime.now().year;
        _selectedPlantingId = null;
      });
    }
  }

  void _copyYear(int sourceYear) {
    final source = _garden.seasonForYear(sourceYear);
    if (source == null || sourceYear == _year) return;
    final active = _garden.areas
        .where((a) => !a.archived)
        .map((a) => a.id)
        .toSet();
    _apply((g) {
      final season = g.seasonForYear(_year) ?? GardenSeason(year: _year);
      return g.copyWith(
        seasons: [
          ...g.seasons.where((s) => s.year != _year),
          season.copyWith(
            plantings: [
              ...season.plantings,
              for (final p in source.plantings.where(
                (p) => active.contains(p.areaId),
              ))
                GardenPlanting(
                  id: newLocalId(),
                  areaId: p.areaId,
                  crop: p.crop,
                  variety: p.variety,
                  family: p.family,
                  illustration: p.illustration,
                  spacingCm: p.spacingCm,
                  visualGrowthDays: p.visualGrowthDays,
                  placement: p.placement,
                ),
            ],
          ),
        ],
      );
    });
  }

  String? get _errorText {
    if (_localError != null) return _localError;
    final error = _autosave!.error;
    if (error == null) return null;
    if (_autosave!.conflict) return context.l10n.gardenPlayConflict;
    if (error is CollaborationException ||
        error is CryptoDirectoryException ||
        error is CryptoAuthorityPending ||
        error is FormatException) {
      return sharingErrorMessage(context, error);
    }
    return context.l10n.gardenSaveError;
  }

  Future<void> _reload() async {
    if ((_autosave!.hasPending ||
            _pendingFields.isNotEmpty ||
            _invalidFields.isNotEmpty) &&
        !await _confirmDiscard()) {
      return;
    }
    if (!mounted || !_canRead) return;
    final latest = ref
        .read(gardenProvider)
        .valueOrNull
        ?.gardens
        .where((g) => g.id == _garden.id)
        .firstOrNull;
    if (latest == null) return;
    _pendingFields.clear();
    _invalidFields.clear();
    _textTimer?.cancel();
    _persisted = true;
    setState(() {
      _startAutosave(latest);
      _panel = _Panel.none;
      _selectedPlantingId = null;
      _localError = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(gardenProvider);
    ref.watch(collaborationProvider);
    ref.watch(localSpacesProvider);
    ref.listen(collaborationProvider, (previous, next) {
      if (_workspaceKey.startsWith('shared:') &&
          next is AsyncData<CollaborationState> &&
          !_canRead) {
        setState(() => _identityLost = true);
      }
    });
    ref.listen(gardenProvider, (previous, next) {
      if (next is AsyncData<GardenSnapshot> &&
          next.value.workspaceKey != _workspaceKey) {
        setState(() => _identityLost = true);
        return;
      }
      if (next is AsyncData<GardenSnapshot> &&
          next.value.workspaceKey == _workspaceKey &&
          _autosave != null) {
        _flushFields();
        final latest = next.value.gardens
            .where((g) => g.id == _garden.id)
            .firstOrNull;
        if (_persisted &&
            (latest == null || latest.createdAt != _garden.createdAt)) {
          setState(() => _recordDeleted = true);
        }
        _autosave!.acceptExternal(latest);
      }
    });
    final l = context.l10n, read = _canRead;
    final journey = GardenJourney(_garden);
    return PopScope(
      canPop: _allowPop,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) unawaited(_leave());
      },
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            tooltip: MaterialLocalizations.of(context).backButtonTooltip,
            onPressed: _leave,
            icon: const Icon(Icons.arrow_back),
          ),
          title: Text(
            read ? _garden.name : l.gardenTitle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          actions: read
              ? [
                  IconButton(
                    key: const ValueKey('garden-journey'),
                    tooltip: l.gardenPlayCollection,
                    onPressed: () => _show(_Panel.journal),
                    icon: Badge(
                      backgroundColor: Theme.of(
                        context,
                      ).colorScheme.primaryContainer,
                      textColor: Theme.of(
                        context,
                      ).colorScheme.onPrimaryContainer,
                      label: Text('${journey.earned}'),
                      child: const Icon(Icons.emoji_events_outlined),
                    ),
                  ),
                  IconButton(
                    key: const ValueKey('garden-details'),
                    tooltip: l.gardenDetails,
                    onPressed: () => _show(_Panel.garden),
                    icon: const Icon(Icons.tune),
                  ),
                  if (widget.reportScopeId != null && _persisted)
                    SharedContentActionsMenu(
                      scopeId: widget.reportScopeId!,
                      targetId: _garden.id,
                    ),
                ]
              : null,
        ),
        body: !read
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text(l.gardenPlayUnavailable),
                ),
              )
            : SafeArea(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final compact = constraints.maxHeight < 440;
                    return Column(
                      children: [
                        _seasonBar(),
                        if (_errorText != null)
                          ConstrainedBox(
                            constraints: BoxConstraints(
                              maxHeight: compact ? 100 : 160,
                            ),
                            child: SingleChildScrollView(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                ),
                                child: Column(
                                  children: [
                                    Text(
                                      _errorText!,
                                      style: TextStyle(
                                        color: Theme.of(
                                          context,
                                        ).colorScheme.error,
                                      ),
                                    ),
                                    Wrap(
                                      alignment: WrapAlignment.center,
                                      children: [
                                        if (_autosave!.error != null &&
                                            !_autosave!.conflict &&
                                            _canEdit)
                                          TextButton(
                                            onPressed: _autosave!.retry,
                                            child: Text(l.gardenPlayRetry),
                                          ),
                                        if (_autosave!.conflict)
                                          TextButton(
                                            onPressed: _reload,
                                            child: Text(l.gardenPlayReload),
                                          ),
                                        if (_autosave!.conflict)
                                          TextButton(
                                            onPressed: () => Clipboard.setData(
                                              ClipboardData(
                                                text:
                                                    const JsonEncoder.withIndent(
                                                      '  ',
                                                    ).convert(_garden.toJson()),
                                              ),
                                            ),
                                            child: Text(l.desktopCopy),
                                          ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        Expanded(
                          child: Stack(
                            children: [
                              Positioned.fill(
                                child: GardenPlayground(
                                  garden: _garden,
                                  year: _year,
                                  tool: _tool,
                                  canEdit: _canEdit,
                                  selectedAreaId: _selectedAreaId,
                                  selectedPlantingId: _selectedPlantingId,
                                  decorationLevel: journey.decorationLevel,
                                  onSelectArea: _selectArea,
                                  onSelectPlanting: _selectPlanting,
                                  onDrawBed: _draw,
                                  onChangeArea: _changeArea,
                                  onPlant: _plant,
                                  onChangePlanting: (p) =>
                                      _apply((g) => _replacePlanting(g, p)),
                                ),
                              ),
                              Positioned(
                                top: 12,
                                left: 16,
                                right: 16,
                                child: IgnorePointer(
                                  child: AnimatedSwitcher(
                                    duration:
                                        MediaQuery.disableAnimationsOf(context)
                                        ? Duration.zero
                                        : const Duration(milliseconds: 220),
                                    transitionBuilder: (child, animation) =>
                                        ScaleTransition(
                                          scale: animation,
                                          child: FadeTransition(
                                            opacity: animation,
                                            child: child,
                                          ),
                                        ),
                                    child: _moment == null
                                        ? const SizedBox.shrink()
                                        : Center(
                                            key: ValueKey(_moment),
                                            child: Material(
                                              color: Theme.of(
                                                context,
                                              ).colorScheme.primaryContainer,
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                              elevation: 2,
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 16,
                                                      vertical: 10,
                                                    ),
                                                child: Semantics(
                                                  liveRegion: true,
                                                  child: Text(
                                                    '🌱 $_moment',
                                                    textAlign: TextAlign.center,
                                                    style: TextStyle(
                                                      color: Theme.of(context)
                                                          .colorScheme
                                                          .onPrimaryContainer,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (_panel == _Panel.none) ...[
                          if (_tool == GardenPlaygroundTool.plant && _canEdit)
                            _palette()
                          else
                            _contextBar(),
                          if (_tool == GardenPlaygroundTool.drawBed && !compact)
                            TextButton(
                              onPressed: _canEdit
                                  ? () => _draw(
                                      const Rect.fromLTWH(.1, .1, .3, .25),
                                    )
                                  : null,
                              child: Text(l.gardenPlayAddBed),
                            ),
                        ] else
                          ConstrainedBox(
                            constraints: BoxConstraints(
                              maxHeight:
                                  constraints.maxHeight * (compact ? .40 : .43),
                            ),
                            child: Material(
                              color: Theme.of(
                                context,
                              ).colorScheme.surfaceContainerLow,
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Align(
                                    alignment: Alignment.centerRight,
                                    child: TextButton.icon(
                                      onPressed: () => _show(_Panel.none),
                                      icon: const Icon(
                                        Icons.keyboard_arrow_down,
                                      ),
                                      label: Text(l.gardenPlayDone),
                                    ),
                                  ),
                                  Flexible(
                                    child: SingleChildScrollView(
                                      padding: const EdgeInsets.fromLTRB(
                                        16,
                                        0,
                                        16,
                                        12,
                                      ),
                                      child: _panelContents(),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        if (!compact || _panel == _Panel.none) _toolbar(),
                        _status(),
                      ],
                    );
                  },
                ),
              ),
      ),
    );
  }
}
