import 'dart:async';
import 'dart:collection';
import 'dart:convert';

import 'notification_timing_sink_stub.dart'
    if (dart.library.io) 'notification_timing_sink_native.dart'
    as sink;

/// Local, opt-in timing only. No identifiers, payloads, URLs or error text.
/// Enable only in a diagnostic build with JIVIE_NOTIFICATION_TIMING=true.
enum NotificationTimingStage {
  open,
  activateWorkspace,
  resolveTarget,
  inboxOpen,
  verifiedContent,
  readProjection,
  readKeys,
  pullRecords,
  checkpoint,
  observeScope,
  refreshLocal,
  transport,
  httpAttempt,
  ratePause,
  taskFrame,
}

class NotificationOpenTiming {
  static const enabled = bool.fromEnvironment('JIVIE_NOTIFICATION_TIMING');
  static const eventLimit = 4096;
  static final _clock = Stopwatch()..start();
  static final _zoneTrace = Object(), _zoneSpan = Object();
  static final _events = ListQueue<Map<String, Object>>();
  static int _nextTrace = 0, _nextSpan = 0, _dropped = 0;
  static final _started = DateTime.now().toUtc().toIso8601String();
  static NotificationOpenTiming? get current =>
      enabled ? Zone.current[_zoneTrace] as NotificationOpenTiming? : null;

  NotificationOpenTiming._(this.id);
  final int id;
  bool _frameRecorded = false;
  Timer? _flushTimer;

  // Unknown operation names are deliberately not persisted.
  static const _operations = {
    'capabilities',
    'inbox.open',
    'inbox.sync',
    'scopes.list',
    'scopes.members',
    'crypto2.inbox.open',
    'crypto2.inbox.sync',
    'crypto2.inbox.list',
    'crypto2.records.pull',
    'crypto2.records.batch',
    'crypto2.receipt.get',
    'crypto2.domain.checkpoint',
    'crypto2.domain.inventory',
    'crypto2.scope.headGet',
    'crypto2.scope.deletionHead',
    'crypto2.scope.deletionDirectory',
    'crypto2.scope.lifecycle.list',
    'crypto2.scope.lifecycle.baseline',
    'crypto2.scope.lifecycle.observation.put',
    'crypto2.directory.read',
    'crypto2.directory.status',
    'crypto2.scopes.catalog',
    'crypto2.account.directory',
    'crypto2.account.entries',
    'crypto2.account.protectionCatalog',
    'crypto2.account.scopeObservations',
    'crypto2.authority.snapshot',
    'crypto2.scope.memberLabels',
    'account.changes',
    'crypto2.account.headGet',
    'crypto2.account.events',
    'crypto2.account.status',
  };

  static void _add(Map<String, Object> event) {
    if (!enabled) return;
    if (_events.length == eventLimit) {
      _events.removeFirst();
      _dropped++;
    }
    _events.add({'us': _clock.elapsedMicroseconds, ...event});
  }

  static Future<T> open<T>(
    Future<T> Function() action, {
    required bool syncActive,
  }) {
    if (!enabled) return action();
    final trace = NotificationOpenTiming._(++_nextTrace);
    _add({'kind': 'tap', 'trace': trace.id, 'syncActive': syncActive});
    // Persist a start marker even if the awaited action never returns.
    persist();
    trace._flushTimer = Timer.periodic(const Duration(seconds: 2), (timer) {
      if (timer.tick >= 30) timer.cancel();
      persist();
    });
    return runZoned(() async {
      try {
        return await measure(NotificationTimingStage.open, action);
      } finally {
        persist();
      }
    }, zoneValues: {_zoneTrace: trace});
  }

  static Future<T> measure<T>(
    NotificationTimingStage stage,
    Future<T> Function() action, {
    String? operation,
  }) {
    if (!enabled) return action();
    final span = ++_nextSpan;
    final trace = current?.id ?? 0;
    final parent = Zone.current[_zoneSpan] as int? ?? 0;
    _add({
      'kind': 'begin',
      'stage': stage.name,
      'trace': trace,
      'span': span,
      'parent': parent,
      if (operation != null)
        'operation': _operations.contains(operation) ? operation : 'other',
    });
    return runZoned(() async {
      var succeeded = false;
      try {
        final result = await action();
        succeeded = true;
        return result;
      } finally {
        _add({
          'kind': 'end',
          'stage': stage.name,
          'trace': trace,
          'span': span,
          'parent': parent,
          'succeeded': succeeded,
        });
      }
    }, zoneValues: {_zoneSpan: span});
  }

  /// Called after the first Flutter frame containing the actual target task.
  /// This is not a hardware display/animation-completion timestamp.
  void taskFrame({required bool syncActive}) {
    if (!enabled || _frameRecorded) return;
    _frameRecorded = true;
    _flushTimer?.cancel();
    _add({
      'kind': 'frame',
      'stage': NotificationTimingStage.taskFrame.name,
      'trace': id,
      'syncActive': syncActive,
    });
    persist();
  }

  static Map<String, Object> snapshot() => {
    'version': 1,
    'enabled': enabled,
    'processStartedUtc': _started,
    'droppedEvents': _dropped,
    'events': _events.map((e) => Map<String, Object>.from(e)).toList(),
  };

  static void persist() {
    if (!enabled) return;
    // Sink failures are diagnostic failures, never application failures.
    unawaited(sink.writeTiming(jsonEncode(snapshot())));
  }
}
