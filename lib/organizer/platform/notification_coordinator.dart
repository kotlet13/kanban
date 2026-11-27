import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/l10n.dart';
import '../state/collaboration_provider.dart';
import '../state/organizer_provider.dart';
import '../state/reminder_snooze_provider.dart';
import '../state/notification_local_spaces_provider.dart';
import '../state/local_spaces_provider.dart';
import '../state/local_notification_preferences_provider.dart';
import 'local_notification_scheduler.dart';
import 'notification_providers.dart';
import 'reminder_notice_copy.dart';

/// Capture nullable collaboration authority before iterating local snapshots or
/// awaiting plans. Local scheduling does not require a collaboration session.
class _NotificationAuthority {
  const _NotificationAuthority({
    this.session,
    this.canMaterializePrivate = false,
    this.privateRecordIds = const {},
    this.preferences = const {},
  });

  factory _NotificationAuthority.capture(CollaborationState? shared) {
    if (shared == null) return const _NotificationAuthority();
    final privateScope = shared.privateSync.scopeId;
    return _NotificationAuthority(
      session: shared.session,
      canMaterializePrivate:
          supportsFinancePlanningContract(shared.financeContractVersion) &&
          shared.localAccessAllowed &&
          privateScope != null &&
          shared.financePolicyForScope(privateScope).canWrite &&
          shared.financeSnapshotComplete[privateScope] == true,
      privateRecordIds: Set.unmodifiable(shared.privateRecordIds.values),
      preferences: Map.unmodifiable(shared.notificationPreferences),
    );
  }

  final AccountSession? session;
  final bool canMaterializePrivate;
  final Set<String> privateRecordIds;
  final Map<String, SharedNotificationPreferences> preferences;
  String get identity => '${session?.partition}:${session?.deviceId}';
}

/// Watches committed data, not network requests. Platform errors stay visible
/// in notification settings and never prevent the personal workspace loading.
class LocalNotificationCoordinator extends ConsumerStatefulWidget {
  const LocalNotificationCoordinator({super.key, required this.child});
  final Widget child;
  @override
  ConsumerState<LocalNotificationCoordinator> createState() =>
      _LocalNotificationCoordinatorState();
}

class _LocalNotificationCoordinatorState
    extends ConsumerState<LocalNotificationCoordinator>
    with WidgetsBindingObserver {
  Future<void>? _initializing;
  bool _ready = false;
  int _generation = 0;
  Timer? _timer;
  String? _locale;
  final _financeMaterializedKeys = <String>{};
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _timer = Timer.periodic(const Duration(minutes: 1), (_) => _reconcile());
    WidgetsBinding.instance.addPostFrameCallback((_) => _start());
  }

  Future<void> _storageFailure(
    Object error,
    StackTrace stack,
    int generation,
  ) async {
    if (!mounted || generation != _generation) return;
    try {
      final adapter = await ref.read(localNotificationAdapterProvider.future);
      if (mounted && generation == _generation) await adapter.cancelAll();
    } catch (_) {
      // The original storage failure remains visible even if OS cancellation
      // cannot be confirmed.
    }
    if (mounted && generation == _generation) {
      ref.read(localNotificationDeviceStatusProvider.notifier).state =
          AsyncError(error, stack);
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _reconcile();
  }

  Future<void> _start() => _initializing ??= _initialize();
  Future<void> _initialize() async {
    try {
      final adapter = await ref.read(localNotificationAdapterProvider.future);
      if (!mounted) return;
      _ready = true;
      ref.read(localNotificationDeviceStatusProvider.notifier).state =
          AsyncData(adapter.status);
      await _reconcile();
    } catch (error, stack) {
      _initializing = null;
      if (mounted) {
        ref.read(localNotificationDeviceStatusProvider.notifier).state =
            AsyncError(error, stack);
      }
    }
  }

  Future<void> _reconcile() async {
    final generation = ++_generation;
    if (!_ready || !mounted) return;
    final sharedState = ref.read(collaborationProvider);
    // Wait for the cached SQLite identity before removing shared alarms.
    if (sharedState.isLoading) return;
    final snapshotsState = ref.read(notificationLocalSnapshotsProvider);
    if (snapshotsState.isLoading) return;
    final snapshots = snapshotsState.asData?.value;
    final authority = _NotificationAuthority.capture(sharedState.valueOrNull);
    final session = authority.session;
    final identity = authority.identity;
    final settingsState = ref.read(localNotificationPreferencesProvider);
    final settings = settingsState.valueOrNull;
    if (settings == null || snapshots == null) {
      if (snapshotsState.hasError && !snapshotsState.isLoading) {
        await _storageFailure(
          snapshotsState.error!,
          snapshotsState.stackTrace ?? StackTrace.current,
          generation,
        );
      } else if (settingsState.hasError && !settingsState.isLoading) {
        await _storageFailure(
          settingsState.error!,
          settingsState.stackTrace ?? StackTrace.current,
          generation,
        );
      }
      return;
    }
    final clock = ref.read(organizerClockProvider)().toLocal();
    for (final snapshot in snapshots) {
      final private = snapshot.workspaceKey.startsWith('private:');
      final localId = private ? 'local' : snapshot.workspaceKey;
      final financeKey =
          '${snapshot.workspaceKey}:${clock.year}-${clock.month}:${snapshot.financeRecurrenceRules.map((r) => '${r.id}:${r.revision}:${r.active}').join(',')}';
      final canMaterialize = !private || authority.canMaterializePrivate;
      final localRules = snapshot.financeRecurrenceRules
          .where(
            (r) =>
                r.active &&
                (!private || !authority.privateRecordIds.contains(r.id)),
          )
          .map((r) => r.id)
          .toSet();
      if ((canMaterialize || localRules.isNotEmpty) &&
          snapshot.financeRecurrenceRules.any((r) => r.active) &&
          !_financeMaterializedKeys.contains(financeKey)) {
        _financeMaterializedKeys.add(financeKey);
        try {
          await ref.read(localSpacesProvider.future);
          await ref
              .read(localSpacesProvider.notifier)
              .materializeFinanceOccurrences(
                localId,
                expectedWorkspaceKey: snapshot.workspaceKey,
                ruleIds: canMaterialize ? null : localRules,
              );
        } catch (error, stack) {
          _financeMaterializedKeys.remove(financeKey);
          if (mounted) {
            ref.read(localNotificationDeviceStatusProvider.notifier).state =
                AsyncError(error, stack);
          }
        }
        if (!mounted || generation != _generation) return;
      }
    }
    final l = context.l10n;
    List<ReminderPlan> plans;
    try {
      plans = await ref.read(effectiveReminderPlansProvider.future);
    } catch (error, stack) {
      await _storageFailure(error, stack, generation);
      return;
    }
    if (!mounted || generation != _generation) return;
    SharedNotificationSettings localSettings(ReminderPlan plan) {
      final snapshot = snapshots
          .where(
            (s) =>
                (s.workspaceKey.startsWith('private:')
                    ? 'local'
                    : s.workspaceKey) ==
                plan.target.localWorkspaceId,
          )
          .firstOrNull;
      return settings.resolve(
        snapshot?.workspaceKey ?? plan.target.localWorkspaceId,
        notificationProject(plan.target, snapshot),
      );
    }

    final requests = [
      for (final plan in plans)
        if (plan.target.isPersonal
            ? localSettings(plan).push
            : session != null &&
                  plan.target.scopeId != null &&
                  plan.target.matches(session) &&
                  settings
                      .resolve(
                        sharedDeviceNotificationWorkspace(
                          session.partition,
                          plan.target.scopeId!,
                        ),
                      )
                      .push &&
                  (authority.preferences[plan.target.scopeId]
                          ?.forCategory('reminders')
                          .push ??
                      true))
          LocalNotificationRequest(
            plan: plan,
            title: ReminderNoticeCopy(
              l.localeName,
            ).title(ReminderNoticeCopy.kindForPlan(plan)),
            body: ReminderNoticeCopy(l.localeName).body,
            languageCode: l.localeName,
            sound: plan.target.isPersonal
                ? localSettings(plan).sound
                : authority.preferences[plan.target.scopeId]
                          ?.forCategory('reminders')
                          .sound ??
                      true,
          ),
    ];
    try {
      final adapter = await ref.read(localNotificationAdapterProvider.future);
      if (!mounted || generation != _generation) return;
      final current = ref.read(collaborationProvider);
      if (current.isLoading ||
          '${current.valueOrNull?.session?.partition}:${current.valueOrNull?.session?.deviceId}' !=
              identity) {
        return;
      }
      final status = await adapter.reconcile(requests);
      if (mounted && generation == _generation) {
        ref.read(localNotificationDeviceStatusProvider.notifier).state =
            AsyncData(status);
      }
    } catch (error, stack) {
      if (mounted) {
        ref.read(localNotificationDeviceStatusProvider.notifier).state =
            AsyncError(error, stack);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(localNotificationAdapterProvider, (_, next) {
      _ready = next.hasValue;
      if (_ready) _reconcile();
    });
    ref.listen(notificationLocalSnapshotsProvider, (_, _) => _reconcile());
    ref.listen(collaborationProvider, (_, _) => _reconcile());
    ref.listen(effectiveReminderPlansProvider, (_, next) {
      if (next.hasValue) _reconcile();
    });
    ref.listen(
      localNotificationPreferencesProvider,
      (_, _) => _ready ? _reconcile() : _start(),
    );
    final locale = Localizations.localeOf(context).toLanguageTag();
    if (_locale != locale) {
      _locale = locale;
      WidgetsBinding.instance.addPostFrameCallback((_) => _reconcile());
    }
    ref.watch(localNotificationPreferencesProvider);
    return widget.child;
  }
}
