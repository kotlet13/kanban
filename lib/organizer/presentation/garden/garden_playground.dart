import 'dart:math' as math;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../l10n/l10n.dart';
import '../../domain/garden_models.dart';
import '../../domain/garden_scene.dart';
import 'garden_scene_view.dart';

enum GardenPlaygroundTool { explore, drawBed, plant }

/// One camera and one pointer stream for viewing and direct manipulation.
/// A second finger always cancels the pending edit and takes over the camera.
/// Previews stay here; a completed gesture emits at most one durable change.
class GardenPlayground extends StatefulWidget {
  const GardenPlayground({
    super.key,
    required this.garden,
    required this.year,
    required this.tool,
    required this.canEdit,
    required this.onSelectArea,
    required this.onSelectPlanting,
    required this.onDrawBed,
    required this.onChangeArea,
    required this.onPlant,
    required this.onChangePlanting,
    this.selectedAreaId,
    this.selectedPlantingId,
    this.today,
    this.decorationLevel = 0,
  });

  final Garden garden;
  final int? year;
  final GardenPlaygroundTool tool;
  final bool canEdit;
  final String? selectedAreaId, selectedPlantingId;
  final DateTime? today;
  final int decorationLevel;
  final ValueChanged<GardenArea?> onSelectArea;
  final ValueChanged<GardenPlanting> onSelectPlanting;
  final ValueChanged<Rect> onDrawBed;
  final ValueChanged<GardenArea> onChangeArea;
  final void Function(GardenArea, GardenPlantingPlacement) onPlant;
  final ValueChanged<GardenPlanting> onChangePlanting;

  @override
  State<GardenPlayground> createState() => _GardenPlaygroundState();
}

enum _GestureKind { select, pan, draw, moveArea, resize, plant, movePlanting }

class _GardenPlaygroundState extends State<GardenPlayground> {
  final _pointers = <int, Offset>{};
  Rect _plot = Rect.zero;
  Size _viewport = Size.zero;
  double _scale = 1;
  Offset _translation = Offset.zero;
  double _pinchScale = 1, _pinchDistance = 1;
  Offset _pinchFocal = Offset.zero, _pinchTranslation = Offset.zero;
  bool _multiple = false, _moved = false;
  _GestureKind? _kind;
  Offset? _start, _startScreen;
  Offset _startTranslation = Offset.zero;
  GardenArea? _originalArea, _previewArea;
  GardenPlanting? _originalPlanting, _previewPlanting;
  GardenPlantingPlacement? _plantingPlacement;
  Rect? _drawing;
  int? _corner;
  String? _focusAreaId;

  @override
  void didUpdateWidget(covariant GardenPlayground oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Never finish an old gesture against a newer document, season or authority.
    if (oldWidget.garden != widget.garden ||
        oldWidget.year != widget.year ||
        oldWidget.canEdit != widget.canEdit ||
        oldWidget.tool != widget.tool) {
      _clearEdit();
      if (_pointers.isNotEmpty) _multiple = true;
    }
    if (oldWidget.garden.id != widget.garden.id) {
      _scale = 1;
      _translation = Offset.zero;
    }
  }

  List<GardenArea> get _areas =>
      widget.garden.areas.where((area) => !area.archived).toList();

  Offset _scene(Offset screen) => (screen - _translation) / _scale;

  Offset _normalized(Offset scene, {bool clamp = true}) {
    final x = (scene.dx - _plot.left) / _plot.width;
    final y = (scene.dy - _plot.top) / _plot.height;
    return Offset(clamp ? x.clamp(0, 1) : x, clamp ? y.clamp(0, 1) : y);
  }

  Rect _areaRect(GardenArea area) => Rect.fromLTWH(
    _plot.left + area.x * _plot.width,
    _plot.top + area.y * _plot.height,
    area.width * _plot.width,
    area.height * _plot.height,
  );

  GardenArea? _areaAt(Offset scene) => _areas.reversed
      .where((area) => _areaRect(area).contains(scene))
      .firstOrNull;

  GardenPlanting? _plantingAt(GardenArea area, Offset scene) {
    final rect = gardenPlantingSceneRect(_areaRect(area));
    GardenPlanting? closest;
    var distance = 22 / _scale;
    for (final planting in gardenVisiblePlantings(
      widget.garden,
      widget.year,
      area.id,
    ).reversed) {
      final placement = planting.placement;
      if (placement == null) continue;
      final start = Offset(
        rect.left + placement.x * rect.width,
        rect.top + placement.y * rect.height,
      );
      final end = Offset(
        rect.left + placement.endX * rect.width,
        rect.top + placement.endY * rect.height,
      );
      final delta = end - start;
      final t = delta.distanceSquared == 0
          ? 0.0
          : (((scene - start).dx * delta.dx + (scene - start).dy * delta.dy) /
                    delta.distanceSquared)
                .clamp(0.0, 1.0);
      final candidate = (scene - (start + delta * t)).distance;
      if (candidate <= distance) {
        distance = candidate;
        closest = planting;
      }
    }
    return closest;
  }

  Offset _inBed(GardenArea area, Offset scene) {
    final rect = gardenPlantingSceneRect(_areaRect(area));
    return Offset(
      ((scene.dx - rect.left) / rect.width).clamp(0.0, 1.0),
      ((scene.dy - rect.top) / rect.height).clamp(0.0, 1.0),
    );
  }

  int? _handleAt(GardenArea area, Offset scene) {
    final rect = _areaRect(area);
    final corners = [
      rect.topLeft,
      rect.topRight,
      rect.bottomLeft,
      rect.bottomRight,
    ];
    int? result;
    var distance = 22 / _scale;
    for (var i = 0; i < corners.length; i++) {
      final candidate = (scene - corners[i]).distance;
      if (candidate <= distance) {
        result = i;
        distance = candidate;
      }
    }
    return result;
  }

  void _clearEdit() {
    _kind = null;
    _start = _startScreen = null;
    _drawing = null;
    _previewArea = _originalArea = null;
    _previewPlanting = _originalPlanting = null;
    _plantingPlacement = null;
    _corner = null;
    _moved = false;
  }

  Offset _boundTranslation(Offset translation, double scale) => Offset(
    translation.dx.clamp(-_viewport.width * (scale - 1), 0.0),
    translation.dy.clamp(-_viewport.height * (scale - 1), 0.0),
  );

  void _startPinch() {
    _clearEdit();
    _multiple = true;
    final points = _pointers.values.take(2).toList();
    _pinchDistance = math.max(1, (points[1] - points[0]).distance);
    _pinchFocal = (points[0] + points[1]) / 2;
    _pinchScale = _scale;
    _pinchTranslation = _translation;
  }

  void _down(PointerDownEvent event) {
    if (event.buttons != kPrimaryButton &&
        event.kind == PointerDeviceKind.mouse) {
      return;
    }
    _pointers[event.pointer] = event.localPosition;
    if (_pointers.length > 1) {
      setState(_startPinch);
      return;
    }
    _multiple = false;
    _startScreen = event.localPosition;
    _startTranslation = _translation;
    final scene = _scene(event.localPosition);
    _start = _normalized(scene);
    _kind = _GestureKind.pan;
    _originalArea = _areaAt(scene);
    if (widget.canEdit && widget.tool == GardenPlaygroundTool.drawBed) {
      if (_plot.contains(scene)) {
        _kind = _GestureKind.draw;
        _drawing = Rect.fromPoints(_start!, _start!);
      }
    } else if (widget.canEdit && widget.tool == GardenPlaygroundTool.plant) {
      if (_originalArea != null &&
          _originalArea!.kind == GardenAreaKind.bed &&
          widget.year != null) {
        _kind = _GestureKind.plant;
        final p = _inBed(_originalArea!, scene);
        _plantingPlacement = GardenPlantingPlacement(x: p.dx, y: p.dy);
      }
    } else {
      final selected = _areas
          .where((a) => a.id == widget.selectedAreaId)
          .firstOrNull;
      _corner = widget.canEdit && selected != null
          ? _handleAt(selected, scene)
          : null;
      if (_corner != null) {
        _kind = _GestureKind.resize;
        _originalArea = selected;
        _previewArea = selected;
      } else if (_originalArea != null) {
        _originalPlanting = _plantingAt(_originalArea!, scene);
        if (widget.canEdit &&
            _originalPlanting?.id == widget.selectedPlantingId &&
            _originalPlanting != null) {
          _kind = _GestureKind.movePlanting;
          _previewPlanting = _originalPlanting;
        } else if (widget.canEdit &&
            _originalPlanting == null &&
            _originalArea!.id == widget.selectedAreaId) {
          _kind = _GestureKind.moveArea;
          _previewArea = _originalArea;
        } else {
          _kind = _GestureKind.select;
        }
      }
    }
    setState(() {});
  }

  void _move(PointerMoveEvent event) {
    if (!_pointers.containsKey(event.pointer)) return;
    _pointers[event.pointer] = event.localPosition;
    if (_pointers.length > 1) {
      final points = _pointers.values.take(2).toList();
      final distance = math.max(1, (points[1] - points[0]).distance);
      final focal = (points[0] + points[1]) / 2;
      final scale = (_pinchScale * distance / _pinchDistance).clamp(1.0, 5.0);
      setState(() {
        _scale = scale;
        _translation = _boundTranslation(
          focal - (_pinchFocal - _pinchTranslation) * (scale / _pinchScale),
          scale,
        );
      });
      return;
    }
    if (_multiple || _startScreen == null || _start == null) return;
    _moved |= (event.localPosition - _startScreen!).distance > 6;
    if (!_moved) return;
    final scene = _scene(event.localPosition), point = _normalized(scene);
    setState(() {
      switch (_kind) {
        case _GestureKind.draw:
          _drawing = Rect.fromPoints(_start!, point);
        case _GestureKind.moveArea:
          final area = _originalArea!;
          final delta = point - _start!;
          _previewArea = area.copyWith(
            x: (area.x + delta.dx).clamp(0.0, 1.0 - area.width),
            y: (area.y + delta.dy).clamp(0.0, 1.0 - area.height),
          );
        case _GestureKind.resize:
          _previewArea = _resize(_originalArea!, point, _corner!);
        case _GestureKind.plant:
          final start = _plantingPlacement!;
          final end = _inBed(_originalArea!, scene);
          _plantingPlacement = GardenPlantingPlacement(
            x: start.x,
            y: start.y,
            endX: end.dx,
            endY: end.dy,
          );
        case _GestureKind.movePlanting:
          final area = _originalArea!;
          final rect = gardenPlantingSceneRect(_areaRect(area));
          final delta = (event.localPosition - _startScreen!) / _scale;
          final p = _originalPlanting!.placement!;
          final dx = (delta.dx / rect.width).clamp(
            -math.min(p.x, p.endX),
            1 - math.max(p.x, p.endX),
          );
          final dy = (delta.dy / rect.height).clamp(
            -math.min(p.y, p.endY),
            1 - math.max(p.y, p.endY),
          );
          _previewPlanting = _originalPlanting!.copyWith(
            placement: GardenPlantingPlacement(
              x: p.x + dx,
              y: p.y + dy,
              endX: p.endX + dx,
              endY: p.endY + dy,
            ),
          );
        case _GestureKind.select:
        case _GestureKind.pan:
          _translation = _boundTranslation(
            _startTranslation + event.localPosition - _startScreen!,
            _scale,
          );
        case null:
          break;
      }
    });
  }

  GardenArea _resize(GardenArea area, Offset point, int corner) {
    var left = area.x, top = area.y;
    var right = area.x + area.width, bottom = area.y + area.height;
    if (corner == 0 || corner == 2) {
      left = point.dx.clamp(0.0, right - math.min(.01, right));
    } else {
      right = point.dx.clamp(left + math.min(.01, 1 - left), 1.0);
    }
    if (corner == 0 || corner == 1) {
      top = point.dy.clamp(0.0, bottom - math.min(.01, bottom));
    } else {
      bottom = point.dy.clamp(top + math.min(.01, 1 - top), 1.0);
    }
    return area.copyWith(
      x: left,
      y: top,
      width: right - left,
      height: bottom - top,
    );
  }

  void _up(PointerUpEvent event) {
    if (!_pointers.containsKey(event.pointer)) return;
    _pointers.remove(event.pointer);
    if (_multiple) {
      if (_pointers.length >= 2) _startPinch();
      if (_pointers.isEmpty) {
        setState(() {
          _multiple = false;
          _clearEdit();
        });
      }
      return;
    }
    final kind = _kind, area = _originalArea, planting = _originalPlanting;
    final changedArea = _previewArea, changedPlanting = _previewPlanting;
    final placement = _plantingPlacement, drawing = _drawing, moved = _moved;
    setState(_clearEdit);
    if (!moved && kind != _GestureKind.plant && kind != _GestureKind.draw) {
      if (planting != null) {
        widget.onSelectPlanting(planting);
      } else {
        widget.onSelectArea(area);
      }
      return;
    }
    if (!widget.canEdit) return;
    switch (kind) {
      case _GestureKind.draw:
        if (drawing != null &&
            drawing.width >= .015 &&
            drawing.height >= .015) {
          widget.onDrawBed(drawing);
        }
      case _GestureKind.moveArea:
      case _GestureKind.resize:
        if (changedArea != null &&
            area != null &&
            (changedArea.x != area.x ||
                changedArea.y != area.y ||
                changedArea.width != area.width ||
                changedArea.height != area.height)) {
          widget.onChangeArea(changedArea);
        }
      case _GestureKind.plant:
        if (area != null && placement != null) widget.onPlant(area, placement);
      case _GestureKind.movePlanting:
        final before = planting?.placement, after = changedPlanting?.placement;
        if (changedPlanting != null &&
            before != null &&
            after != null &&
            (before.x != after.x ||
                before.y != after.y ||
                before.endX != after.endX ||
                before.endY != after.endY)) {
          widget.onChangePlanting(changedPlanting);
        }
      default:
        break;
    }
  }

  void _cancel(PointerCancelEvent event) {
    _pointers.remove(event.pointer);
    setState(() {
      _clearEdit();
      _multiple = _pointers.isNotEmpty;
    });
  }

  void _zoom(double factor, [Offset? focal]) {
    if (_pointers.isNotEmpty) return;
    final center = focal ?? _viewport.center(Offset.zero);
    final next = (_scale * factor).clamp(1.0, 5.0);
    setState(() {
      _translation = _boundTranslation(
        center - (center - _translation) * (next / _scale),
        next,
      );
      _scale = next;
    });
  }

  Garden get _preview => widget.garden.copyWith(
    areas: [
      for (final area in widget.garden.areas)
        area.id == _previewArea?.id ? _previewArea! : area,
    ],
    seasons: [
      for (final season in widget.garden.seasons)
        season.year != widget.year || _previewPlanting == null
            ? season
            : season.copyWith(
                plantings: [
                  for (final p in season.plantings)
                    p.id == _previewPlanting!.id ? _previewPlanting! : p,
                ],
              ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final l = context.l10n, colors = Theme.of(context).colorScheme;
    return Shortcuts(
      shortcuts: const {
        SingleActivator(LogicalKeyboardKey.equal, control: true): _ZoomIntent(
          1.25,
        ),
        SingleActivator(LogicalKeyboardKey.equal, meta: true): _ZoomIntent(
          1.25,
        ),
        SingleActivator(LogicalKeyboardKey.minus, control: true): _ZoomIntent(
          .8,
        ),
        SingleActivator(LogicalKeyboardKey.minus, meta: true): _ZoomIntent(.8),
      },
      child: Actions(
        actions: {
          _ZoomIntent: CallbackAction<_ZoomIntent>(
            onInvoke: (intent) {
              _zoom(intent.factor);
              return null;
            },
          ),
        },
        child: Focus(
          skipTraversal: true,
          child: LayoutBuilder(
            builder: (context, constraints) {
              _viewport = constraints.biggest;
              final ratio = widget.garden.hasPhysicalSize
                  ? widget.garden.widthMeters! / widget.garden.heightMeters!
                  : 4 / 3;
              final width = math.min(
                math.max(1.0, _viewport.width - 32),
                math.max(1.0, _viewport.height - 44) * ratio,
              );
              _plot = Rect.fromCenter(
                center: _viewport.center(Offset.zero),
                width: width,
                height: width / ratio,
              );
              final transform = Matrix4.identity()
                ..translateByDouble(_translation.dx, _translation.dy, 0, 1)
                ..scaleByDouble(_scale, _scale, _scale, 1);
              final preview = _preview;
              return ClipRect(
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: ColoredBox(
                        color: Theme.of(context).brightness == Brightness.dark
                            ? const Color(0xff203c2c)
                            : const Color(0xffe5edce),
                      ),
                    ),
                    Positioned.fill(
                      child: Listener(
                        key: const ValueKey('garden-playground-input'),
                        behavior: HitTestBehavior.opaque,
                        onPointerDown: _down,
                        onPointerMove: _move,
                        onPointerUp: _up,
                        onPointerCancel: _cancel,
                        onPointerSignal: (event) {
                          if (event is PointerScrollEvent) {
                            GestureBinding.instance.pointerSignalResolver
                                .register(
                                  event,
                                  (_) => _zoom(
                                    math.exp(-event.scrollDelta.dy / 500),
                                    event.localPosition,
                                  ),
                                );
                          }
                        },
                        child: MouseRegion(
                          cursor:
                              widget.canEdit &&
                                  widget.tool != GardenPlaygroundTool.explore
                              ? SystemMouseCursors.precise
                              : SystemMouseCursors.grab,
                          child: Transform(
                            key: const ValueKey('garden-playground-transform'),
                            transform: transform,
                            child: CustomPaint(
                              key: const ValueKey('garden-playground-paint'),
                              painter: GardenScenePainter(
                                garden: preview,
                                year: widget.year,
                                today: widget.today ?? DateTime.now(),
                                plot: _plot,
                                emptyLabel: l.gardenEmptyBed,
                                dark:
                                    Theme.of(context).brightness ==
                                    Brightness.dark,
                                direction: Directionality.of(context),
                                labelStyle:
                                    Theme.of(context).textTheme.bodySmall ??
                                    const TextStyle(),
                                decorationLevel: widget.decorationLevel,
                              ),
                              foregroundPainter: _PlaygroundOverlayPainter(
                                garden: preview,
                                year: widget.year,
                                plot: _plot,
                                areaId: widget.selectedAreaId ?? _focusAreaId,
                                plantingId: widget.selectedPlantingId,
                                drawing: _drawing,
                                placement: _plantingPlacement,
                                placementAreaId: _originalArea?.id,
                                handles:
                                    widget.canEdit &&
                                    widget.tool == GardenPlaygroundTool.explore,
                                scale: _scale,
                                color: colors.primary,
                              ),
                              child: Stack(
                                children: [
                                  for (final area in _areas)
                                    Positioned.fromRect(
                                      rect: _areaRect(area),
                                      child: FocusableActionDetector(
                                        onShowFocusHighlight: (focused) =>
                                            setState(
                                              () => _focusAreaId = focused
                                                  ? area.id
                                                  : null,
                                            ),
                                        shortcuts: const {
                                          SingleActivator(
                                            LogicalKeyboardKey.enter,
                                          ): ActivateIntent(),
                                          SingleActivator(
                                            LogicalKeyboardKey.space,
                                          ): ActivateIntent(),
                                        },
                                        actions: {
                                          ActivateIntent:
                                              CallbackAction<ActivateIntent>(
                                                onInvoke: (_) {
                                                  widget.onSelectArea(area);
                                                  return null;
                                                },
                                              ),
                                        },
                                        child: Semantics(
                                          key: ValueKey(
                                            'garden-playground-bed-${area.id}',
                                          ),
                                          button: true,
                                          selected:
                                              area.id == widget.selectedAreaId,
                                          label:
                                              '${area.label}, ${gardenVisiblePlantings(widget.garden, widget.year, area.id).map((p) => p.crop).join(', ')}',
                                          onTap: () =>
                                              widget.onSelectArea(area),
                                          child: const SizedBox.expand(),
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      right: 10,
                      bottom: 10,
                      child: Material(
                        color: colors.surface,
                        elevation: 2,
                        borderRadius: BorderRadius.circular(24),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              key: const ValueKey('garden-playground-zoom-out'),
                              tooltip: l.gardenZoomOut,
                              onPressed: () => _zoom(.8),
                              icon: const Icon(Icons.remove),
                            ),
                            IconButton(
                              key: const ValueKey('garden-playground-zoom-in'),
                              tooltip: l.gardenZoomIn,
                              onPressed: () => _zoom(1.25),
                              icon: const Icon(Icons.add),
                            ),
                            IconButton(
                              key: const ValueKey('garden-playground-reset'),
                              tooltip: l.gardenResetView,
                              onPressed: () => setState(() {
                                if (_pointers.isEmpty) {
                                  _scale = 1;
                                  _translation = Offset.zero;
                                }
                              }),
                              icon: const Icon(Icons.fit_screen),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _ZoomIntent extends Intent {
  const _ZoomIntent(this.factor);
  final double factor;
}

class _PlaygroundOverlayPainter extends CustomPainter {
  _PlaygroundOverlayPainter({
    required this.garden,
    required this.year,
    required this.plot,
    required this.areaId,
    required this.plantingId,
    required this.drawing,
    required this.placement,
    required this.placementAreaId,
    required this.handles,
    required this.scale,
    required this.color,
  });
  final Garden garden;
  final int? year;
  final Rect plot;
  final String? areaId, plantingId, placementAreaId;
  final Rect? drawing;
  final GardenPlantingPlacement? placement;
  final bool handles;
  final double scale;
  final Color color;

  Rect _rect(GardenArea area) => Rect.fromLTWH(
    plot.left + area.x * plot.width,
    plot.top + area.y * plot.height,
    area.width * plot.width,
    area.height * plot.height,
  );

  void _line(
    Canvas canvas,
    GardenArea area,
    GardenPlantingPlacement p, {
    bool selected = false,
  }) {
    final rect = gardenPlantingSceneRect(_rect(area));
    final start = Offset(
      rect.left + p.x * rect.width,
      rect.top + p.y * rect.height,
    );
    final end = Offset(
      rect.left + p.endX * rect.width,
      rect.top + p.endY * rect.height,
    );
    canvas.drawLine(
      start,
      end,
      Paint()
        ..color = color.withValues(alpha: .6)
        ..strokeWidth = (selected ? 5 : 3) / scale
        ..strokeCap = StrokeCap.round,
    );
    for (final point in [start, if (start != end) end]) {
      canvas.drawCircle(
        point,
        (selected ? 10 : 7) / scale,
        Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2 / scale,
      );
    }
  }

  @override
  void paint(Canvas canvas, Size size) {
    if (drawing case final Rect drawing) {
      final rect = Rect.fromLTWH(
        plot.left + drawing.left * plot.width,
        plot.top + drawing.top * plot.height,
        drawing.width * plot.width,
        drawing.height * plot.height,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, const Radius.circular(8)),
        Paint()..color = color.withValues(alpha: .18),
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, const Radius.circular(8)),
        Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2 / scale,
      );
    }
    for (final area in garden.areas.where((a) => !a.archived)) {
      if (area.id == areaId) {
        final rect = _rect(area);
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            rect.inflate(3 / scale),
            const Radius.circular(12),
          ),
          Paint()
            ..color = color
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2 / scale,
        );
        if (handles && plantingId == null) {
          for (final corner in [
            rect.topLeft,
            rect.topRight,
            rect.bottomLeft,
            rect.bottomRight,
          ]) {
            canvas.drawCircle(corner, 7 / scale, Paint()..color = color);
          }
        }
      }
      if (area.id == placementAreaId && placement != null) {
        _line(canvas, area, placement!);
      }
      for (final p in gardenVisiblePlantings(garden, year, area.id)) {
        if (p.id == plantingId && p.placement != null) {
          _line(canvas, area, p.placement!, selected: true);
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant _PlaygroundOverlayPainter oldDelegate) => true;
}
