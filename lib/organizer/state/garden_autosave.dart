import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';

import '../data/organizer_repository.dart' show OrganizerConflictException;
import '../domain/garden_models.dart';

/// A completed garden gesture is saved locally before the next write begins.
/// The writer must retain the captured workspace and return its exact commit.
class GardenAutosaveController extends ChangeNotifier {
  GardenAutosaveController({
    required Garden initial,
    required this.save,
    bool initialSaved = true,
    this.canWrite,
  }) : _garden = initial,
       _initial = initial,
       _saved = initialSaved ? initial : null;

  final Garden _initial;
  final Future<Garden> Function(Garden) save;
  final bool Function()? canWrite;
  Garden _garden;
  Garden? _saved;
  Garden? _inFlight;
  final List<Garden> _undo = [];
  final List<Garden> _redo = [];
  Future<void>? _drain;
  Object? _error;
  bool _conflict = false;
  bool _disposed = false;
  bool _saving = false;
  bool _hasExternal = false;
  Garden? _external;

  Garden get garden => _garden;
  Garden? get saved => _saved;
  bool get saving => _saving;
  Object? get error => _error;
  bool get conflict => _conflict;
  bool get hasPending => !_sameContent(_garden, _saved ?? _initial);
  bool get canUndo => !_disposed && _undo.isNotEmpty;
  bool get canRedo => !_disposed && _redo.isNotEmpty;

  /// Call once when a gesture ends, not for every pointer movement.
  void apply(Garden Function(Garden) change) {
    if (_disposed) return;
    final next = change(_garden);
    _checkIdentity(next);
    next.validate();
    if (_sameContent(next, _garden)) return;
    _remember(_undo, _garden);
    _redo.clear();
    _garden = _onSavedBase(next);
    notifyListeners();
    unawaited(flush());
  }

  void undo() {
    if (!canUndo) return;
    _remember(_redo, _garden);
    _garden = _onSavedBase(_undo.removeLast());
    notifyListeners();
    unawaited(flush());
  }

  void redo() {
    if (!canRedo) return;
    _remember(_undo, _garden);
    _garden = _onSavedBase(_redo.removeLast());
    notifyListeners();
    unawaited(flush());
  }

  /// Errors are retained in [error]. A failed save never retries implicitly.
  Future<void> flush() {
    if (_disposed || _error != null) return Future.value();
    if (_drain != null) return _drain!;
    if (!hasPending) return Future.value();
    final completed = Completer<void>();
    _drain = completed.future;
    unawaited(
      _run().whenComplete(() {
        _drain = null;
        completed.complete();
        // A listener can finish another gesture during the final notification.
        // It joined this drain; start it once the previous writer has exited.
        if (!_disposed && _error == null && hasPending) unawaited(flush());
      }),
    );
    return completed.future;
  }

  Future<void> retry() {
    if (_disposed || _conflict) return Future.value();
    _error = null;
    notifyListeners();
    return flush();
  }

  /// An own projection can arrive before the write future resolves. Defer that
  /// evidence until it can be matched to the writer's exact committed version.
  void acceptExternal(Garden? latest) {
    if (_disposed) return;
    if (latest == null && _saved == null) return;
    if (latest != null && _saved != null) {
      if (_sameVersion(latest, _saved!)) return;
      if (_sameIdentity(latest, _saved!) &&
          latest.revision < _saved!.revision) {
        return;
      }
    }
    if (_inFlight != null) {
      if (_hasExternal && _external == null) return;
      if (_external != null &&
          latest != null &&
          _sameIdentity(latest, _external!) &&
          latest.revision < _external!.revision) {
        return;
      }
      _hasExternal = true;
      _external = latest;
      return;
    }
    if (latest == null ||
        !_sameIdentity(latest, _initial) ||
        hasPending ||
        _saved == null ||
        latest.revision <= _saved!.revision ||
        _conflict) {
      _stopForConflict();
      return;
    }
    _garden = latest;
    _saved = latest;
    _undo.clear();
    _redo.clear();
    _error = null;
    notifyListeners();
  }

  Future<void> _run() async {
    try {
      while (!_disposed && _error == null && hasPending) {
        if (!(canWrite?.call() ?? true)) {
          _error = const GardenAutosaveUnavailableException();
          break;
        }
        final candidate = _onSavedBase(_garden);
        _inFlight = candidate;
        _saving = true;
        notifyListeners();
        if (_disposed) return;
        if (!(canWrite?.call() ?? true)) {
          _error = const GardenAutosaveUnavailableException();
          break;
        }
        final committed = await save(candidate);
        if (_disposed) return;
        if (!_sameIdentity(committed, candidate) ||
            !_sameContent(committed, candidate) ||
            (_saved != null && committed.revision <= _saved!.revision)) {
          _stopForConflict();
          break;
        }
        _saved = committed;
        _garden = _sameContent(_garden, candidate)
            ? committed
            : _onSavedBase(_garden);
        _inFlight = null;
        _saving = false;
        if (_hasExternal) {
          final latest = _external;
          _hasExternal = false;
          _external = null;
          acceptExternal(latest);
        }
        if (!_disposed) notifyListeners();
      }
    } catch (e) {
      if (!_disposed) {
        _error = e;
        _conflict = e is OrganizerConflictException;
        // A failed writer cannot authenticate a concurrent projection as its
        // own acknowledgement. Keep both the original base and local draft.
        if (_hasExternal) _conflict = true;
      }
    } finally {
      _inFlight = null;
      _saving = false;
      if (!_disposed) notifyListeners();
    }
  }

  void _stopForConflict() {
    _conflict = true;
    _error = const OrganizerConflictException(
      'Garden changed; keep the draft and review the latest version',
    );
    notifyListeners();
  }

  Garden _onSavedBase(Garden value) => value.copyWith(
    revision: (_saved ?? _initial).revision,
    updatedAt: (_saved ?? _initial).updatedAt,
    minimumFormatVersion: (_saved ?? _initial).documentVersion,
  );

  void _checkIdentity(Garden value) {
    if (!_sameIdentity(value, _initial)) {
      throw const OrganizerConflictException('Garden identity changed');
    }
  }

  static void _remember(List<Garden> history, Garden value) {
    history.add(value);
    if (history.length > 50) history.removeAt(0);
  }

  static bool _sameIdentity(Garden a, Garden b) =>
      a.id == b.id && a.createdAt == b.createdAt;

  static bool _sameVersion(Garden a, Garden b) =>
      a.revision == b.revision &&
      a.updatedAt == b.updatedAt &&
      _sameContent(a, b);

  static bool _sameContent(Garden a, Garden b) {
    Map<String, dynamic> content(Garden value) => value.toJson()
      ..remove('revision')
      ..remove('updatedAt');
    return jsonEncode(content(a)) == jsonEncode(content(b));
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}

class GardenAutosaveUnavailableException implements Exception {
  const GardenAutosaveUnavailableException();
}
