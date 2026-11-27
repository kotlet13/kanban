import '../diagnostics/notification_open_timing.dart';
import 'e2ee/crypto_active_outbox.dart';
import '../domain/payment_completion_diagnostics.dart';
import '../domain/sharing_refresh_state.dart';
import 'e2ee/crypto_migration_idea_draft_recovery.dart';
import 'e2ee/crypto_legacy_upload_drain.dart';
import 'dart:async';
import 'collaboration_sync_status.dart';
import 'collaboration_account_changes.dart';
import 'collaboration_pending_sync_selection.dart';
import 'collaboration_sync_diagnostics.dart';
import 'account_work_coordinator.dart';
import 'authority_reuse_controller.dart';
export 'collaboration_sync_status.dart';
import 'dart:convert';
import 'dart:typed_data';
import 'package:cryptography/cryptography.dart' show Sha256;
import 'dart:math';
import 'package:sodium/sodium.dart' show SodiumInit;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'e2ee/account_crypto_repository.dart';
import 'e2ee/account_crypto_store.dart';
import 'e2ee/account_crypto_v2_workflow.dart';
import 'e2ee/account_directory_repository.dart';
import 'e2ee/account_directory_v2.dart';
import 'e2ee/crypto_identity_store.dart';
import 'e2ee/crypto_invitation_display.dart';
import 'e2ee/crypto_capability_discovery.dart';
import 'e2ee/crypto_codec.dart';
import 'e2ee/crypto_domain_router.dart';
import 'e2ee/crypto_business_router.dart';
import 'e2ee/crypto_business_json.dart';
import 'e2ee/crypto_sync_repository.dart' show CryptoAuthorityPending;
import '../domain/collaboration_models.dart';
import '../domain/collaboration_content_selection.dart';
import '../domain/shared_record_permissions.dart';
import '../domain/shared_record_merge.dart';
import '../domain/organizer_models.dart';
import '../domain/local_space_models.dart';
import '../domain/linked_payment_models.dart';
import '../domain/garden_models.dart';
import '../domain/idea_models.dart';
import '../domain/spreadsheet_models.dart';
import '../domain/attachment_models.dart';
import 'idea_storage.dart';
import 'idea_repository.dart' show verifyIdeaAsset;
import '../domain/project_sharing_models.dart';
import '../domain/shared_payload_validation.dart';
import '../domain/shared_finance_validation.dart';
import '../domain/shared_dates.dart';
import '../domain/inbox_retention.dart';
import '../domain/pending_sync_diagnostic.dart';
import 'collaboration_database.dart';
import 'collaboration_transport.dart';
import 'device_session_store.dart';
import 'pending_invitation_store.dart';
import 'remote_push_store.dart';
import 'account_deletion_store.dart';
import 'account_deletion_preview.dart';
import 'sqlite_organizer_storage.dart';
import 'portable_backup_document.dart';
import 'organizer_storage.dart';
import 'garden_storage.dart';
import 'linked_payments_repository.dart';
import 'organizer_repository.dart' show OrganizerConflictException;

part 'collaboration_moderation.dart';
part 'collaboration_organization_access.dart';
part 'collaboration_project_sharing.dart';
part 'collaboration_linked_payments.dart';
part 'collaboration_local_space_publication.dart';
part 'collaboration_garden_actions.dart';
part 'collaboration_idea_actions.dart';
part 'collaboration_document_actions.dart';
part 'collaboration_account_actions.dart';
part 'collaboration_scope_lifecycle.dart';
part 'collaboration_email_invitations.dart';
part 'collaboration_session_renewal.dart';
part 'collaboration_record_actions.dart';
part 'collaboration_record_merge.dart';
part 'collaboration_person_actions.dart';
part 'collaboration_task_cost_actions.dart';
part 'collaboration_sync_actions.dart';
part 'collaboration_pending_diagnostics.dart';
part 'collaboration_access_review.dart';
part 'collaboration_accepted_scope.dart';
part 'collaboration_event_actions.dart';
part 'collaboration_notification_actions.dart';
part 'collaboration_notification_sync.dart';
part 'collaboration_notification_routing.dart';
part 'collaboration_finance_actions.dart';
part 'collaboration_finance_account_choices.dart';
part 'collaboration_finance_sync.dart';
part 'collaboration_remote_push_actions.dart';
part 'collaboration_remote_push_routing.dart';
part 'collaboration_remote_push_cleanup.dart';
part 'collaboration_private_actions.dart';
part 'collaboration_account_recovery.dart';
part 'collaboration_backup_actions.dart';
part 'collaboration_account_deletion.dart';

class CollaborationRepository {
  /// Key setup is exposed only on the explicitly enabled preview server. This
  /// does not redirect legacy sync or mark any existing scope encrypted.
  Future<AccountCryptoWorkflow?> accountCryptoPreview() async {
    if (kIsWeb) return null;
    final session = _session;
    if (session == null || _closed) return null;
    final epoch = _epoch;
    final capabilities = await CryptoCapabilityDiscovery.read(
      transport: transport,
      session: session,
    );
    _checkEpoch(epoch);
    if (capabilities['serverId'] != session.profile.serverId) {
      throw const CollaborationException('server_identity_changed');
    }
    final versions =
        capabilities['cryptoTransportVersions'] as List? ?? const [];
    if (!versions.contains(1) && !versions.contains(2)) {
      return null;
    }
    final sodium = await SodiumInit.init();
    _checkEpoch(epoch);
    if (versions.contains(2)) {
      return AccountCryptoV2Workflow(
        AccountDirectoryRepository(
          reducer: AccountDirectoryV2(CryptoCodec(sodium)),
          session: session,
          transport: transport,
          store: CryptoIdentityStore(
            database,
            const SecureAccountCryptoStore(),
            session.profile.partition,
          ),
          isCurrent: () =>
              !_closed && _epoch == epoch && identical(_session, session),
          authorityReuse: authorityReuse,
        ),
      );
    }
    return AccountCryptoRepository(
      crypto: CryptoCodec(sodium),
      session: session,
      transport: transport,
      store: const SecureAccountCryptoStore(),
      isCurrent: () =>
          !_closed && _epoch == epoch && identical(_session, session),
    );
  }

  CollaborationRepository(
    this.database,
    CollaborationTransport transport,
    this.sessionStore, {
    DateTime Function()? clock,
    this.pushStore,
    CryptoDomainRouter? cryptoRouter,
    this.contentRouteGuard,
    this.ownsDatabase = true,
    this.deletionStore = const SecureAccountDeletionStore(),
    this.invitationStore = const SecurePendingInvitationStore(),
    this.syncDiagnostics,
    AccountWorkCoordinator? accountWork,
    AuthorityReuseController? authorityReuse,
  }) : clock = clock ?? DateTime.now,
       _rawTransport = transport,
       accountWork = accountWork ?? AccountWorkCoordinator(clock: clock),
       authorityReuse = authorityReuse ?? AuthorityReuseController(),
       _cryptoRouterOverride = cryptoRouter;
  final CollaborationDatabase database;
  final CollaborationTransport _rawTransport;
  final AccountWorkCoordinator accountWork;
  final AuthorityReuseController authorityReuse;
  Set<String> _authorityDependencyScopes(Set<String> scopeIds) {
    final affected = {...scopeIds};
    var expanded = true;
    while (expanded) {
      expanded = false;
      for (final scope in state.scopes) {
        final parent = scope.parentSpaceId;
        if (parent == null) continue;
        if (affected.contains(scope.id) && affected.add(parent)) {
          expanded = true;
        }
        if (affected.contains(parent) && affected.add(scope.id)) {
          expanded = true;
        }
      }
    }
    return affected;
  }

  late final CollaborationTransport transport =
      CoordinatedCollaborationTransport(
        inner: _rawTransport,
        coordinator: accountWork,
        ownerFor: _accountWorkOwner,
        onFailure: (_, params, error) {
          // Local document context changes never revoke account authority.
          if (error is! CollaborationApiException) return;
          if (const {
            'device_revoked',
            'auth_required',
            'session_expired',
            'invalid_credentials',
            'server_identity_changed',
          }.contains(error.code)) {
            authorityReuse.invalidate();
          } else if (const {
            'permission_revoked',
            'access_revoked',
            'scope_deleted',
            'scope_membership_required',
            'scope_read_forbidden',
            'scope_write_forbidden',
            'scope_missing',
            'crypto_scope_head_changed',
          }.contains(error.code)) {
            final scope = params['scopeId'];
            if (scope is String) {
              authorityReuse.invalidateScopes(
                _authorityDependencyScopes({scope}),
              );
            } else {
              authorityReuse.invalidate();
            }
          }
        },
      );
  final DeviceSessionStore sessionStore;
  final RemotePushStore? pushStore;
  final CollaborationSyncDiagnostics? syncDiagnostics;
  final CryptoDomainRouter? _cryptoRouterOverride;
  CryptoDomainRouter? _productionCryptoRouter;
  CryptoDomainRouter get cryptoRouter =>
      _cryptoRouterOverride ??
      (_productionCryptoRouter ??= CryptoBusinessRouter(
        database: database,
        accountFor: _businessCryptoAccount,
      ));
  Future<AccountCryptoV2Workflow> connectedCryptoAccount() =>
      _businessCryptoAccount(_requireSession());
  Future<AccountCryptoV2Workflow>? _businessCryptoWorkflow;
  DeviceSession? _businessCryptoWorkflowSession;
  int? _businessCryptoWorkflowEpoch;

  Future<AccountCryptoV2Workflow> _businessCryptoAccount(
    DeviceSession session,
  ) async {
    if (kIsWeb) {
      throw const CryptoAuthorityPending('crypto_native_vault_required');
    }
    final epoch = _epoch;
    _checkEpoch(epoch);
    final ready = await database.rows(
      "SELECT 1 FROM crypto_identity_secrets WHERE partition=? AND device_id=? AND phase='ready'",
      [session.profile.partition, session.profile.deviceId],
    );
    _checkEpoch(epoch);
    if (ready.isEmpty) {
      throw const CollaborationException('crypto_reconciliation_required');
    }
    if (!identical(_businessCryptoWorkflowSession, session) ||
        _businessCryptoWorkflowEpoch != epoch) {
      _businessCryptoWorkflowSession = session;
      _businessCryptoWorkflowEpoch = epoch;
      _businessCryptoWorkflow = () async {
        final sodium = await SodiumInit.init();
        _checkEpoch(epoch);
        if (!identical(_session, session)) {
          throw const CryptoAuthorityPending('crypto_stale_identity');
        }
        return AccountCryptoV2Workflow(
          AccountDirectoryRepository(
            reducer: AccountDirectoryV2(CryptoCodec(sodium)),
            session: session,
            transport: transport,
            store: CryptoIdentityStore(
              database,
              const SecureAccountCryptoStore(),
              session.profile.partition,
            ),
            isCurrent: () =>
                !_closed && _epoch == epoch && identical(_session, session),
            authorityReuse: authorityReuse,
          ),
        );
      }();
    }
    final pending = _businessCryptoWorkflow!;
    try {
      final workflow = await pending;
      _checkEpoch(epoch);
      if (!identical(_session, session)) {
        throw const CryptoAuthorityPending('crypto_stale_identity');
      }
      return workflow;
    } catch (_) {
      if (identical(_businessCryptoWorkflow, pending)) {
        _businessCryptoWorkflow = null;
        _businessCryptoWorkflowSession = null;
        _businessCryptoWorkflowEpoch = null;
      }
      rethrow;
    }
  }

  final ContentRouteGuard? contentRouteGuard;
  final bool ownsDatabase;
  final AccountDeletionStore deletionStore;
  final PendingInvitationStore invitationStore;
  final DateTime Function() clock;
  final _events = StreamController<CollaborationState>.broadcast();
  Stream<CollaborationState> get changes => _events.stream;
  final _syncCompletions =
      StreamController<CollaborationSyncCompletion>.broadcast();
  Stream<CollaborationSyncCompletion> get syncCompletions =>
      _syncCompletions.stream;
  final _syncStarts = StreamController<CollaborationSyncStart>.broadcast(
    sync: true,
  );
  Stream<CollaborationSyncStart> get syncStarts => _syncStarts.stream;
  int _syncCompletionSequence = 0;
  int _verifiedSyncCompletionSequence = 0;
  int? _fullAttemptEpoch;
  CollaborationSyncCompletion? lastSyncCompletion;
  DateTime? _automaticSyncRetryAt;
  String? _automaticSyncRetryIdentity;
  String? get backgroundSyncIdentity => _session == null
      ? null
      : '$_epoch:${_session!.profile.partition}:${_session!.profile.deviceId}';

  Future<void>? _localRefreshRunning;
  bool _localRefreshAll = false;
  final _localRefreshScopes = <String>{};
  final _scopeProjectionSignatures = <String, String>{};
  final _scopeProjectionData = <String, SharedScopeData>{};
  CollaborationState? _publishedContentState;

  Future<void>? _coordinatorRunning;
  String? _coordinatorIdentity;
  bool _coordinatorDemand = false, _coordinatorManual = false;
  int _accessReviewEpoch = -1;
  CollaborationAccessReview? _lastAccessReview;
  Future<CollaborationAccessReview>? _accessReviewRunning;
  Future<CollaborationAccessReview>? _accessReviewManual;
  int _parentFinanceRecoveryEpoch = -1;
  final _parentFinanceRecoveryAttempts = <String, String>{};
  bool _coordinatorProbePhase = false, _lastErrorWasProbe = false;

  Future<CollaborationSyncWork> syncWork() async {
    final identity = backgroundSyncIdentity;
    final partition = _session?.profile.partition;
    if (partition == null) {
      return const CollaborationSyncWork('', unresolved: false);
    }
    final rows = await database.rows(
      "SELECT 'record' AS kind,op_id AS id,sequence,state FROM outbox WHERE partition=? "
      "UNION ALL SELECT 'finance',op_id,sequence,state FROM finance_outbox WHERE partition=? "
      "UNION ALL SELECT 'command',id,sequence,state FROM commands WHERE partition=? "
      "UNION ALL SELECT 'crypto',request_id,sequence,state FROM crypto_outbox WHERE partition=? AND ${cryptoActiveOutboxPredicate()} AND state IN ('pending','blocked') "
      "UNION ALL SELECT 'payment',id,rowid,state FROM linked_payment_intents WHERE "
      "(json_extract(data,'\$.partition')=? OR json_extract(data,'\$.partition') IS NULL) "
      "AND state IN ('pending','waiting_source_publication','quarantine','complete','local_only') "
      "ORDER BY kind,id,sequence,state",
      [partition, partition, partition, partition, partition],
    );
    if (identity != backgroundSyncIdentity) {
      throw const CollaborationException('session_changed');
    }
    // Retained complete/local-only payment intents trigger once on transitions,
    // but are not permanently urgent. resumePending remains canonical delivery.
    return CollaborationSyncWork(
      jsonEncode(rows),
      unresolved: rows.any(
        (row) =>
            row['kind'] != 'payment' ||
            !const {'complete', 'local_only'}.contains(row['state']),
      ),
    );
  }

  CollaborationState state = CollaborationState();
  DeviceSession? _storedSession;
  DeviceSession? get _session => _storedSession;
  set _session(DeviceSession? value) {
    final previousAuthority = _currentNetworkAuthority;
    _storedSession = value;
    if (previousAuthority != _currentNetworkAuthority) {
      authorityReuse.invalidate();
    }
    accountWork.cancelStale();
  }

  Object? _networkAuthority, _anonymousAuthority;
  AccountWorkOwner? _networkOwner, _anonymousOwner;

  Object? get _currentNetworkAuthority {
    final current = _session;
    if (current == null) return null;
    final p = current.profile;
    // Sliding renewal/display updates keep the same bearer authority. A true
    // account/device/server/token/epoch transition invalidates queued work.
    return (
      _epoch,
      p.serverUrl,
      p.serverId,
      p.accountId,
      p.deviceId,
      current.token,
      p.allowLocalHttp,
    );
  }

  AccountWorkOwner _accountWorkOwner(
    String serverUrl,
    String? token,
    String operation,
    bool allowLocalHttp,
  ) {
    final base = normalizeCollaborationServer(
      serverUrl,
      allowLocalHttp: allowLocalHttp,
    );
    final epoch = _epoch;
    final current = _session;
    if (token != null &&
        current != null &&
        token == current.token &&
        base == current.profile.serverUrl) {
      final authority = _currentNetworkAuthority!;
      if (_networkAuthority != authority) {
        _networkAuthority = authority;
        _networkOwner = AccountWorkOwner(
          serverUrl: base,
          identity: Object(),
          isCurrent: () =>
              !_closed &&
              _sessionInvalidReason == null &&
              _currentNetworkAuthority == authority,
        );
      }
      return _networkOwner!;
    }
    // Captured old-bearer cleanup is intentionally allowed after local logout
    // or failed enrollment. It cannot use the current account's credentials or
    // authorize any operation beyond these existing explicit cleanup routes.
    if (token != null &&
        const {'auth.revoke', 'push.unregister'}.contains(operation)) {
      return AccountWorkOwner(
        serverUrl: base,
        identity: Object(),
        isCurrent: () => !_closed && _epoch == epoch,
      );
    }
    if (token != null) throw const CollaborationException('session_changed');
    final authority = (epoch, base, _currentNetworkAuthority);
    if (_anonymousAuthority != authority) {
      _anonymousAuthority = authority;
      _anonymousOwner = AccountWorkOwner(
        serverUrl: base,
        identity: Object(),
        isCurrent: () =>
            !_closed && (_epoch, base, _currentNetworkAuthority) == authority,
      );
    }
    return _anonymousOwner!;
  }

  Future<void> _secureQueue = Future.value();
  Future<void> _deletionQueue = Future.value();
  Completer<void>? _syncDone, _pushSyncDone;
  Future<void> _pushSecureQueue = Future.value();
  bool _pushSyncing = false, _pushRestored = false;
  RemotePushIntent? _pushIntent;
  RemotePushRegistrationState _remotePushState =
      const RemotePushRegistrationState();
  int _epoch = 0;
  int? _sharingRefreshEpoch;
  String? _sharingRefreshCursor;
  SharingRefreshState _sharingRefresh = const SharingRefreshState();
  String? _sessionInvalidReason;
  DateTime? _pushStateCheckedAt;
  int _recordContractVersion = 1;
  int _financeContractVersion = 1;
  int _accountDeletionPolicyVersion = 1;
  bool _sessionRenewalSupported = false;
  Future<void>? _sessionRenewal;
  int? _sessionRenewalEpoch;
  bool _scopeAccessChangesSupported = false;
  bool _organizationsSupported = false,
      _householdPeopleSupported = false,
      _projectArchivingSupported = false;
  bool _scopeDeletionSupported = false, _scopeArchivingSupported = false;
  bool _moderationSupported = false;
  bool? _moderationAccepted;
  int? _moderationVerifiedEpoch;
  SharedContentPolicy? _sharedContentPolicy;
  bool _inboxSupported = false;
  bool _taskReminderRecipientsSupported = false;
  bool _emailInvitationsSupported = false;
  bool _scopedInvitationsSupported = false;
  bool _usernameInvitationsSupported = false;
  bool _recipientSearchSupported = false;
  bool _invitationDeclineSupported = false;
  bool _invitationResendSupported = false;
  bool _spaceProjectMembershipSupported = false;
  bool _accountDeletionSupported = false;
  bool _privateSyncSupported = false;
  bool _emailVerificationSupported = false, _passwordResetSupported = false;
  bool _passwordChangeSupported = false;
  bool _financeSupported = false;
  bool _organizationFinanceSupported = false;
  final _financeChoicePreparations =
      <
        ({
          int epoch,
          String scope,
          bool refreshPolicy,
          int financeGeneration,
          int authorityGeneration,
        }),
        Future<void>
      >{};

  String get _financeNamespace => _financeContractVersion >= 3
      ? 'finance4'
      : _financeContractVersion >= 2
      ? 'finance2'
      : 'finance';
  bool _externalPushSupported = false, _smtpSupported = false;
  String? _pushProjectId;
  int _pushDisplayVersion = 1;
  bool _closed = false;
  bool _syncing = false;
  int? _syncEpoch, _fullSyncEpoch;
  DateTime? _lastSyncAttemptAt, _lastSuccessfulSyncAt;
  DateTime? _previousSuccessfulSyncAt;
  String? _loadedSyncHistoryKey;
  DateTime? _lastChangeCheckAttemptAt, _lastSuccessfulChangeCheckAt;
  bool _changeCheckRequiresRefresh = false;
  bool _financeStatusRequiresRefresh = false;
  CollaborationException? _lastError;
  final _syncFailures = <SyncFailureDetails>[];
  SyncTransferEvidence? _syncTransfer;
  final _heldObservations = <String, (String, HeldCommandDiagnostic)>{};

  void _receivedSyncPage(
    int epoch, {
    required bool finance,
    required int records,
  }) {
    if (_closed ||
        epoch != _epoch ||
        _session == null ||
        _syncTransfer == null ||
        !_syncing ||
        _syncEpoch != epoch) {
      return;
    }
    _syncTransfer = _syncTransfer!.received(finance: finance, records: records);
  }

  Object? _lastCapturedSyncFailureError;
  String? _lastCapturedSyncFailureScopeId;

  void _captureSyncFailure(
    Object error, {
    required int epoch,
    required SyncFailureStage stage,
    String? scopeId,
    HeldSyncDiagnostics? heldDiagnostics,
  }) {
    try {
      if (_closed || epoch != _epoch || _session == null) return;
      if (identical(error, _lastCapturedSyncFailureError) &&
          (scopeId == null || scopeId == _lastCapturedSyncFailureScopeId)) {
        return;
      }
      _lastCapturedSyncFailureError = error;
      _lastCapturedSyncFailureScopeId = scopeId;
      final reason = error is CryptoAuthorityPending
          ? (syncFailureSafeReasons.contains(error.reason)
                ? error.reason
                : 'crypto_pending')
          : error is CryptoDirectoryException
          ? error.code
          : error is CollaborationException
          ? error.code
          : 'unknown';
      final safeReason = safeSyncFailureReason(reason);
      // Preserve the first precise context through existing cleanup catches.
      // A canonical const error in another scope is a separate local failure.
      _syncFailures.removeWhere(
        (item) =>
            item.stage == stage &&
            item.scopeId == scopeId &&
            item.reason == safeReason,
      );
      _syncFailures.add(
        SyncFailureDetails(
          stage: stage,
          occurredAt: clock().toUtc(),
          reason: safeReason,
          heldDiagnostics: heldDiagnostics,
          completionDiagnostics: error is CryptoAuthorityPending
              ? error.completionDiagnostics
              : null,
          scopeId: scopeId,
        ),
      );
      if (_syncFailures.length > 20) _syncFailures.removeAt(0);
    } catch (_) {
      // Optional diagnostics must never replace a sync error or prevent cleanup.
    }
  }

  final _leaseOwner = newSharedId();
  final _heldReceiptFailures = <SyncFailureDetails>[];
  Object? _heldReceiptError;
  bool _heldReceiptProgress = false;
  bool _heldRefreshFollowupNeeded = false;
  final _visibleTaskRefreshes = <String, Future<NotificationOpenResult>>{};

  void _resetSyncEvidence() {
    _syncTransfer = null;
    _heldObservations.clear();
    _heldReceiptFailures.clear();
    _heldReceiptError = null;
    _heldReceiptProgress = false;
    _verifiedSyncCompletionSequence = 0;
    _syncFailures.clear();
    _lastCapturedSyncFailureError = null;
    _lastCapturedSyncFailureScopeId = null;
    authorityReuse.invalidate();
    _lastErrorWasProbe = false;
    _moderationVerifiedEpoch = null;
    _moderationAccepted = null;
    _sharedContentPolicy = null;
    _lastSyncAttemptAt = null;
    _lastSuccessfulSyncAt = null;
    _previousSuccessfulSyncAt = null;
    _loadedSyncHistoryKey = null;
    _lastChangeCheckAttemptAt = null;
    _lastSuccessfulChangeCheckAt = null;
    _changeCheckRequiresRefresh = false;
    _financeStatusRequiresRefresh = false;
    _fullSyncEpoch = null;
  }

  Future<void> initialize() async {
    await database.rows('SELECT name FROM local_meta LIMIT 1');
    _session = await sessionStore.read();
    if (_session != null &&
        (await database.rows('SELECT value FROM local_meta WHERE name=?', [
          'deleted_account:${_session!.profile.partition}',
        ])).isNotEmpty) {
      _session = null;
      await sessionStore.clear();
    }
    if (_session != null && pushStore != null) {
      final cleanup = await pushStore!.readCleanups();
      if (cleanup.any((c) => c.matches(_session!.profile))) {
        // Cleanup committed before a crash during secure session deletion.
        _session = null;
        await sessionStore.clear();
      }
    }
    if (_session != null) {
      normalizeCollaborationServer(
        _session!.profile.serverUrl,
        allowLocalHttp: _session!.profile.allowLocalHttp,
      );
      await _saveAccount(_session!.profile);
      await _loadCapabilities(_session!.profile.partition);
      await _restoreRemotePush(_epoch);
      final invalid = await database.rows(
        'SELECT value FROM local_meta WHERE name=?',
        [
          'invalid_session:${_session!.profile.partition}:${_session!.profile.deviceId}',
        ],
      );
      if (invalid.isNotEmpty) {
        _sessionInvalidReason = invalid.first['value'] as String;
      }
      if (_sessionInvalidReason != null) {
        _remotePushState = RemotePushRegistrationState(
          identity: remotePushIdentity,
          status: RemotePushRegistrationStatus.blocked,
          errorCode: _sessionInvalidReason,
        );
      }
      if (!_session!.profile.expiresAt.isAfter(clock())) {
        _lastError = const CollaborationException('auth_required');
      }
      // Authentication expiry does not revoke previously downloaded content.
      if (_sessionInvalidReason != 'device_revoked') {
        database.activatePersonal(_session!.profile);
      }
    }
    await refreshLocal();
  }

  /// Projection reads coalesce without touching the serial mutation queue. A
  /// fresh invalidation during a read is retained for the following pass.
  Future<void> refreshLocal({Set<String>? scopeIds}) {
    if (scopeIds == null) {
      _localRefreshAll = true;
    } else {
      _localRefreshScopes.addAll(scopeIds);
    }
    final running = _localRefreshRunning;
    if (running != null) return running;
    final done = Completer<void>();
    _localRefreshRunning = done.future;
    () async {
      try {
        do {
          final selected = _localRefreshAll
              ? null
              : Set<String>.of(_localRefreshScopes);
          _localRefreshAll = false;
          _localRefreshScopes.clear();
          await _refreshLocal(scopeIds: selected);
        } while (!_closed &&
            (_localRefreshAll || _localRefreshScopes.isNotEmpty));
        done.complete();
      } catch (error, stack) {
        done.completeError(error, stack);
      } finally {
        _localRefreshRunning = null;
      }
    }();
    return done.future;
  }

  Future<void> _refreshLocal({Set<String>? scopeIds}) async {
    final epoch = _epoch, profile = _session?.profile;
    if (_closed) return;
    if (profile != null) {
      await _restoreSuccessfulSyncHistory(profile, epoch);
      if (epoch != _epoch || _closed) return;
    }
    if (profile != null &&
        (await database.rows('SELECT value FROM local_meta WHERE name=?', [
          'deleted_account:${profile.partition}',
        ])).isNotEmpty) {
      if (epoch != _epoch || _closed) {
        return;
      }
      _session = null;
      final endedEpoch = ++_epoch;
      _resetSyncEvidence();
      if (database.personalProfile?.partition == profile.partition) {
        database.activatePersonal(null);
      }
      await _secure(endedEpoch, () async {
        final stored = await sessionStore.read();
        if (stored?.profile.partition == profile.partition) {
          await sessionStore.clear();
        }
      });
      await _refreshLocal();
      return;
    }
    if (profile == null) {
      final selection = await database.rows(
        'SELECT value FROM local_meta WHERE name=?',
        ['all_spaces_selected:local'],
      );
      if (epoch != _epoch || _closed) return;
      state = CollaborationState(
        syncFailures: _syncFailures,
        syncTransfer: _syncTransfer,
        lastError: _lastError,
        allSpacesSelected: selection.firstOrNull?['value'] == '1',
      );
    } else {
      final deletionPending = (await database.rows(
        'SELECT value FROM local_meta WHERE name=?',
        ['deletion_pending:${profile.partition}'],
      )).isNotEmpty;
      if (deletionPending &&
          database.personalProfile?.partition == profile.partition) {
        database.activatePersonal(null);
      }
      final sharingPending = await database.rows(
        'SELECT name FROM local_meta WHERE name LIKE ?',
        ['project_sharing_pending:${profile.partition}:%'],
      );
      final scopes = await database.rows(
        "SELECT s.id,s.data,s.blocked,EXISTS(SELECT 1 FROM local_meta m WHERE m.name='scope_reconciliation:'||s.partition||':'||s.id) AS reconciliation_pending FROM scopes s WHERE s.partition=? ORDER BY s.id",
        [profile.partition],
      );
      final storedScopes = {
        for (final row in scopes)
          row['id'] as String: SharedScope.fromJson({
            ..._map(row['data']),
            'blocked':
                row['blocked'] == 1 || row['reconciliation_pending'] == 1,
          }),
      };
      final parsedScopes = [
        for (final scope in storedScopes.values)
          scope.resolveCachedParent(storedScopes[scope.parentSpaceId]),
      ];
      final data = <String, SharedScopeData>{};
      final members = <String, List<SharedMember>>{};
      final financePolicies = <String, SharedFinancePolicy>{};
      final financeComplete = <String, bool>{};
      final financeSequences = <String, int>{};
      final financeAccountChoices =
          <String, List<SharedFinanceAccountChoice>>{};
      for (final scope in parsedScopes) {
        if (scope.canRead && !scope.deleted) {
          final prior = state.session?.partition == profile.partition
              ? state.data[scope.id]
              : null;
          data[scope.id] =
              prior != null && scopeIds != null && !scopeIds.contains(scope.id)
              ? prior
              : await _scopeData(profile.partition, scope.id);
          financePolicies[scope.id] = await _cachedFinancePolicy(
            profile.partition,
            scope.id,
          );
          final projection = (await database.rows(
            'SELECT finance_complete,finance_cursor FROM scopes WHERE partition=? AND id=?',
            [profile.partition, scope.id],
          )).single;
          financeComplete[scope.id] = projection['finance_complete'] == 1;
          financeSequences[scope.id] = projection['finance_cursor'] as int;
          financeAccountChoices[scope.id] = await _cachedFinanceAccountChoices(
            profile.partition,
            scope.id,
          );
          members[scope.id] =
              (await database.rows(
                    'SELECT data FROM members WHERE partition=? AND scope_id=?',
                    [profile.partition, scope.id],
                  ))
                  .map((r) => SharedMember.fromJson(_map(r['data'])))
                  .where((member) => member.role != SharedRole.viewer)
                  .toList();
        }
      }
      await _expireReadInbox(profile.partition, epoch);
      final inbox =
          (await database.rows(
                'SELECT data FROM inbox WHERE partition=? ORDER BY id DESC',
                [profile.partition],
              ))
              .map((r) => SharedInboxEntry.fromJson(_map(r['data'])))
              .where(
                (e) => parsedScopes.any((s) => s.id == e.scopeId && s.canRead),
              )
              .toList();
      final notificationPreferences = <String, SharedNotificationPreferences>{};
      for (final row in await database.rows(
        'SELECT scope_id,data FROM notification_preferences WHERE partition=?',
        [profile.partition],
      )) {
        final scopeId = row['scope_id'] as String;
        if (parsedScopes.any((s) => s.id == scopeId && !s.revoked)) {
          notificationPreferences[scopeId] = SharedNotificationPreferences(
            scopeId: scopeId,
            categories: _map(row['data']).map(
              (k, v) => MapEntry(
                k,
                SharedNotificationSettings.fromJson(v as Map<String, dynamic>),
              ),
            ),
          );
        }
      }
      final reminderCommandStates = <String, String>{};
      for (final command in await database.rows(
        "SELECT entity_key,state FROM commands WHERE partition=? AND entity_key LIKE 'reminder:%'",
        [profile.partition],
      )) {
        final id = (command['entity_key'] as String).substring(
          'reminder:'.length,
        );
        // Older local snapshots predate syncState. Never describe their queued
        // or rejected operation as a confirmed server schedule after restore.
        if (command['state'] == 'pending') {
          reminderCommandStates[id] = 'queued';
        } else if (!reminderCommandStates.containsKey(id)) {
          reminderCommandStates[id] = 'blocked';
        }
      }
      final reminders =
          (await database.rows(
                'SELECT data FROM scheduled_reminders WHERE partition=?',
                [profile.partition],
              ))
              .map((r) {
                final value = _map(r['data']);
                return SharedScheduledReminder.fromJson({
                  ...value,
                  if (value['syncState'] == null &&
                      reminderCommandStates[value['id']] != null)
                    'syncState': reminderCommandStates[value['id']],
                });
              })
              .where(
                (e) => parsedScopes.any(
                  (s) => s.id == e.scopeId && !s.revoked && !s.archived,
                ),
              )
              .toList();
      final commands =
          (await database.rows(
                'SELECT COUNT(*) AS count FROM commands WHERE partition=?',
                [profile.partition],
              )).first['count']
              as int;
      final blockedCommands =
          (await database.rows(
                "SELECT COUNT(*) AS count FROM commands c WHERE c.partition=? AND (c.state='blocked' OR (c.state='pending' AND EXISTS(SELECT 1 FROM local_meta m WHERE m.name='scope_reconciliation:'||c.partition||':'||json_extract(c.params,'\$.scopeId'))))",
                [profile.partition],
              )).first['count']
              as int;
      final outbox = await database.rows(
        'SELECT COUNT(*) AS count FROM outbox WHERE partition=?',
        [profile.partition],
      );
      final blocked = await database.rows(
        "SELECT COUNT(*) AS count FROM outbox o WHERE o.partition=? AND (o.state='blocked' OR (o.state='pending' AND EXISTS(SELECT 1 FROM local_meta m WHERE m.name='scope_reconciliation:'||o.partition||':'||o.scope_id)))",
        [profile.partition],
      );
      final conflicts = await database.rows(
        'SELECT c.*,r.payload AS candidate FROM conflicts c JOIN records r ON r.partition=c.partition AND r.scope_id=c.scope_id AND r.id=c.record_id WHERE c.partition=?',
        [profile.partition],
      );
      final financeQueue = await database.rows(
        "SELECT f.state,EXISTS(SELECT 1 FROM local_meta m WHERE m.name='scope_reconciliation:'||f.partition||':'||f.scope_id) AS reconciliation_pending FROM finance_outbox f WHERE f.partition=?",
        [profile.partition],
      );
      final financeConflicts = <SharedFinanceConflict>[];
      for (final row in await database.rows(
        'SELECT c.*,r.payload AS candidate FROM finance_conflicts c JOIN finance_records r ON r.partition=c.partition AND r.scope_id=c.scope_id AND r.id=c.record_id WHERE c.partition=?',
        [profile.partition],
      )) {
        if (financePolicies[row['scope_id']]?.canRead != true) continue;
        final remote = row['remote'] == null ? null : _map(row['remote']);
        financeConflicts.add(
          SharedFinanceConflict(
            id: row['id'] as String,
            scopeId: row['scope_id'] as String,
            recordId: row['record_id'] as String,
            recordType: SharedFinanceRecordType.values.byName(
              row['type'] as String,
            ),
            reason: row['reason'] as String,
            remoteDeleted: remote?['deleted'] == true,
            localPayload: row['candidate'] == null
                ? null
                : _map(row['candidate']),
            remotePayload: remote?['payload'] as Map<String, dynamic>?,
          ),
        );
      }
      inbox.removeWhere(
        (e) =>
            e.category == 'finance' &&
            financePolicies[e.scopeId]?.canRead != true,
      );
      reminders.removeWhere(
        (e) =>
            isFinancialRecordType(e.targetType) &&
            financePolicies[e.scopeId]?.canRead != true,
      );
      if (epoch != _epoch || _closed) return;
      final selectedSpace = await database.rows(
        'SELECT value FROM local_meta WHERE name=?',
        ['selected_space:${profile.partition}'],
      );
      final allSpaces = await database.rows(
        'SELECT value FROM local_meta WHERE name=?',
        ['all_spaces_selected:${profile.partition}'],
      );
      final privateState = await _privateSyncState(profile);
      final runtimePrivateIds = <String, String>{};
      if (!deletionPending) {
        for (final row in await database.rows(
          'SELECT r.id FROM records r JOIN personal_workspaces w ON w.partition=r.partition AND w.scope_id=r.scope_id WHERE r.partition=? AND w.enabled=1 UNION SELECT f.id FROM finance_records f JOIN personal_workspaces w ON w.partition=f.partition AND w.scope_id=f.scope_id WHERE f.partition=? AND w.enabled=1',
          [profile.partition, profile.partition],
        )) {
          runtimePrivateIds[row['id'] as String] = row['id'] as String;
        }
        for (final row in await database.rows(
          'SELECT id,remote_id FROM personal_record_map WHERE workspace=?',
          ['private:${profile.partition}'],
        )) {
          runtimePrivateIds[row['remote_id'] as String] = row['id'] as String;
        }
      }
      if (epoch != _epoch || _closed) return;
      final localEvidence = await _readSyncStatusLocalEvidence(
        profile.partition,
      );
      if (epoch != _epoch || _closed) return;
      _financeStatusRequiresRefresh =
          _financeSupported &&
          parsedScopes.any(
            (scope) =>
                scope.canRead &&
                !scope.revoked &&
                !scope.deleted &&
                (scope.kind != SharedScopeKind.personal ||
                    privateState.enabled && !privateState.paused) &&
                financePolicies[scope.id]?.canRead == true &&
                financeComplete[scope.id] != true,
          );
      state = CollaborationState(
        syncFailures: _syncFailures,
        syncTransfer: _syncTransfer,
        sharingRefresh: _sharingRefreshEpoch == epoch
            ? _sharingRefresh
            : const SharingRefreshState(),
        allSpacesSelected: allSpaces.firstOrNull?['value'] == '1',
        selectedSpaceId:
            selectedSpace.isEmpty || selectedSpace.first['value'] == ''
            ? null
            : selectedSpace.first['value'] as String,
        session: profile,
        moderationSupported: _moderationSupported,
        sharedContentPolicy: _sharedContentPolicy,
        remotePushRegistration: _remotePushState,
        sessionInvalid: _sessionInvalidReason != null || deletionPending,
        localAccessAllowed:
            !deletionPending && _sessionInvalidReason != 'device_revoked',
        deletionPending: deletionPending,
        privateSync: privateState,
        privateRecordIds: runtimePrivateIds,
        pushProjectId: _pushProjectId,
        financePolicies: financePolicies,
        financeSnapshotComplete: financeComplete,
        financeSnapshotSequences: financeSequences,
        financeConflicts: financeConflicts,
        financePendingCount: financeQueue.length,
        financeBlockedCount: financeQueue
            .where(
              (e) =>
                  e['state'] == 'blocked' ||
                  e['state'] == 'pending' && e['reconciliation_pending'] == 1,
            )
            .length,
        sessionRenewalSupported: _sessionRenewalSupported,
        organizationsSupported: _organizationsSupported,
        householdPeopleSupported: _householdPeopleSupported,
        projectArchivingSupported: _projectArchivingSupported,
        scopeDeletionSupported: _scopeDeletionSupported,
        scopeArchivingSupported: _scopeArchivingSupported,
        inboxSupported: _inboxSupported,
        taskReminderRecipientsSupported: _taskReminderRecipientsSupported,
        financeSupported: _financeSupported,
        organizationFinanceSupported: _organizationFinanceSupported,
        financeAccountChoices: financeAccountChoices,
        financeContractVersion: _financeContractVersion,
        recordContractVersion: _recordContractVersion,
        emailVerificationSupported: _emailVerificationSupported,
        resetSupported: _passwordResetSupported,
        passwordChangeSupported: _passwordChangeSupported,
        externalPushSupported: _externalPushSupported,
        smtpSupported: _smtpSupported,
        emailInvitationsSupported: _emailInvitationsSupported,
        scopedInvitationsSupported: _scopedInvitationsSupported,
        usernameInvitationsSupported: _usernameInvitationsSupported,
        recipientSearchSupported: _recipientSearchSupported,
        invitationDeclineSupported: _invitationDeclineSupported,
        invitationResendSupported: _invitationResendSupported,
        spaceProjectMembershipSupported: _spaceProjectMembershipSupported,
        members: members,
        scopes: parsedScopes,
        projectSharingPendingScopeIds: sharingPending.map(
          (row) => (row['name'] as String).substring(
            'project_sharing_pending:${profile.partition}:'.length,
          ),
        ),
        data: data,
        pendingCount:
            (outbox.first['count'] as int) + commands + financeQueue.length,
        inbox: inbox,
        notificationPreferences: notificationPreferences,
        scheduledReminders: reminders,
        blockedCount: (blocked.first['count'] as int) + blockedCommands,
        isSyncing:
            (_syncing && _syncEpoch == _epoch) || _fullSyncEpoch == _epoch,
        lastSyncAttemptAt: _lastSyncAttemptAt,
        lastSuccessfulSyncAt: _lastSuccessfulSyncAt,
        previousSuccessfulSyncAt: _previousSuccessfulSyncAt,
        lastChangeCheckAttemptAt: _lastChangeCheckAttemptAt,
        lastSuccessfulChangeCheckAt: _lastSuccessfulChangeCheckAt,
        hasUnresolvedSyncWork: localEvidence.unresolved,
        pendingSyncCommandCount: localEvidence.pending,
        blockedSyncCommandCount: localEvidence.blocked,
        syncRequiresRefresh:
            _changeCheckRequiresRefresh ||
            localEvidence.reconciliation ||
            _financeStatusRequiresRefresh,
        lastError: _lastError,
        autoMergeNotices: [
          for (final row in await database.rows(
            'SELECT name,value FROM local_meta WHERE name LIKE ? ORDER BY name LIMIT 32',
            ['record_auto_merge_notice:${profile.partition}:%'],
          ))
            CollaborationAutoMergeNotice(
              key: row['name'] as String,
              scopeId: _map(row['value'])['scopeId'] as String,
              recordId: _map(row['value'])['recordId'] as String,
              type: _map(row['value'])['type'] as String,
              at: _map(row['value'])['at'] as String,
            ),
        ],
        conflicts: conflicts
            .where((r) => data.containsKey(r['scope_id']))
            .map(
              (r) => SharedConflict(
                id: r['id'] as String,
                scopeId: r['scope_id'] as String,
                recordId: r['record_id'] as String,
                recordType: SharedRecordType.values.byName(r['type'] as String),
                reason: r['reason'] as String,
                createdByAccountId: r['remote'] == null
                    ? null
                    : _map(r['remote'])['createdByAccountId'] as String?,
                remoteUpdatedByAccountId: r['remote'] == null
                    ? null
                    : _map(r['remote'])['updatedByAccountId'] as String?,
                remoteDeleted:
                    r['remote'] != null && _map(r['remote'])['deleted'] == true,
                localPayload: r['candidate'] == null
                    ? null
                    : _map(r['candidate']),
                remotePayload: r['remote'] == null
                    ? null
                    : _map(r['remote'])['payload'] as Map<String, dynamic>?,
              ),
            ),
      );
    }
    if (epoch == _epoch && !_closed) {
      _events.add(state);
      final domains = changedCollaborationContentDomains(
        _publishedContentState,
        state,
      );
      _publishedContentState = state;
      if (domains.isNotEmpty) database.personalChanged(domains: domains);
    }
  }

  String _syncHistoryKey(AccountSession profile) =>
      'sync_success_history:${profile.partition}:${Uri.encodeComponent(profile.deviceId)}';

  Future<void> _restoreSuccessfulSyncHistory(
    AccountSession profile,
    int epoch,
  ) async {
    final key = _syncHistoryKey(profile);
    if (_loadedSyncHistoryKey == key) return;
    try {
      final rows = await database.rows(
        'SELECT value FROM local_meta WHERE name=?',
        [key],
      );
      if (epoch != _epoch || _closed) return;
      _loadedSyncHistoryKey = key;
      _previousSuccessfulSyncAt = null;
      if (rows.isEmpty) return;
      final value = _map(rows.single['value']);
      if (value['version'] != 1 ||
          value['partition'] != profile.partition ||
          value['deviceId'] != profile.deviceId) {
        return;
      }
      final raw = value['at'];
      if (raw is! String || !raw.endsWith('Z')) return;
      final at = DateTime.tryParse(raw);
      if (at == null ||
          !at.isAfter(DateTime.utc(2000)) ||
          at.isAfter(clock().toUtc())) {
        return;
      }
      _previousSuccessfulSyncAt = at;
    } catch (_) {
      // Missing/corrupt history or a failed optional read means unknown. Avoid
      // repeated display reads in this session; never block access or sync.
      if (epoch == _epoch && !_closed) {
        _loadedSyncHistoryKey = key;
        _previousSuccessfulSyncAt = null;
      }
    }
  }

  Future<void> _rememberSuccessfulSync(
    int epoch,
    DateTime at,
    CollaborationSyncWork work,
    Object? error,
  ) async {
    if (error != null || work.unresolved || epoch != _epoch || _closed) return;
    final profile = _session?.profile;
    if (profile == null ||
        state.sessionInvalid ||
        state.deletionPending ||
        state.conflicts.isNotEmpty ||
        state.financeConflicts.isNotEmpty ||
        _financeStatusRequiresRefresh) {
      return;
    }
    // Do not use the pending account cursor acknowledgement as a content debt:
    // this callback precedes that acknowledgement. Actual local debts still veto.
    try {
      final local = await _readSyncStatusLocalEvidence(profile.partition);
      if (local.unresolved || local.reconciliation) return;
      await database.transaction(() async {
        _checkEpoch(epoch);
        await database.execute(
          'INSERT OR REPLACE INTO local_meta(name,value) VALUES(?,?)',
          [
            _syncHistoryKey(profile),
            jsonEncode({
              'version': 1,
              'partition': profile.partition,
              'deviceId': profile.deviceId,
              'at': at.toUtc().toIso8601String(),
            }),
          ],
        );
        _checkEpoch(epoch);
      });
    } catch (_) {
      // Optional display bookkeeping cannot change the verified sync outcome.
      // The atomic row retains the previous complete history on write failure.
    }
  }

  Future<
    ({
      bool unresolved,
      bool business,
      bool reconciliation,
      int pending,
      int blocked,
    })
  >
  _readSyncStatusLocalEvidence(
    String partition, {
    bool includeHeldReceiptRefresh = true,
  }) async {
    // Aggregate metadata only: never serialize queues or retained terminal history.
    final extraWork = await database.rows(
      "SELECT EXISTS(SELECT 1 FROM crypto_outbox WHERE partition=? AND ${cryptoActiveOutboxPredicate()} AND state IN ('pending','blocked')) "
      "OR EXISTS(SELECT 1 FROM linked_payment_intents WHERE "
      "(json_extract(data,'\$.partition')=? OR json_extract(data,'\$.partition') IS NULL) "
      "AND state IN ('pending','waiting_source_publication','quarantine')) AS unresolved, "
      "(SELECT COUNT(*) FROM crypto_outbox WHERE partition=? AND ${cryptoActiveOutboxPredicate()} AND state='pending') + "
      "(SELECT COUNT(*) FROM linked_payment_intents WHERE "
      "(json_extract(data,'\$.partition')=? OR json_extract(data,'\$.partition') IS NULL) "
      "AND state IN ('pending','waiting_source_publication')) AS pending, "
      "(SELECT COUNT(*) FROM crypto_outbox WHERE partition=? AND ${cryptoActiveOutboxPredicate()} AND state='blocked') + "
      "(SELECT COUNT(*) FROM linked_payment_intents WHERE "
      "(json_extract(data,'\$.partition')=? OR json_extract(data,'\$.partition') IS NULL) "
      "AND state='quarantine') AS blocked, "
      "EXISTS(SELECT 1 FROM outbox WHERE partition=?) OR "
      "EXISTS(SELECT 1 FROM finance_outbox WHERE partition=?) OR "
      "EXISTS(SELECT 1 FROM commands WHERE partition=?) AS business",
      [
        partition,
        partition,
        partition,
        partition,
        partition,
        partition,
        partition,
        partition,
        partition,
      ],
    );
    final prefix = 'scope_reconciliation:$partition:';
    final reconciliation = await database.rows(
      'SELECT 1 FROM local_meta WHERE substr(name,1,length(?))=? OR (? AND name=?) LIMIT 1',
      [
        prefix,
        prefix,
        includeHeldReceiptRefresh ? 1 : 0,
        'held_receipt_refresh_v1:$partition',
      ],
    );
    return (
      unresolved: extraWork.single['unresolved'] == 1,
      business: extraWork.single['business'] == 1,
      reconciliation: reconciliation.isNotEmpty,
      pending: extraWork.single['pending'] as int,
      blocked: extraWork.single['blocked'] as int,
    );
  }

  Future<void> _publishChangeCheckEvidence(int epoch) async {
    _checkEpoch(epoch);
    final profile = _session!.profile;
    final localEvidence = await _readSyncStatusLocalEvidence(profile.partition);
    _checkEpoch(epoch);
    if (state.session?.partition != profile.partition ||
        state.session?.deviceId != profile.deviceId) {
      return;
    }
    state = CollaborationState.withChangeCheckEvidence(
      state,
      lastChangeCheckAttemptAt: _lastChangeCheckAttemptAt,
      lastSuccessfulChangeCheckAt: _lastSuccessfulChangeCheckAt,
      lastError: _lastError,
      syncFailures: _syncFailures,
      syncTransfer: _syncTransfer,
      hasUnresolvedSyncWork: localEvidence.unresolved,
      pendingSyncCommandCount: localEvidence.pending,
      blockedSyncCommandCount: localEvidence.blocked,
      syncRequiresRefresh:
          _changeCheckRequiresRefresh ||
          localEvidence.reconciliation ||
          _financeStatusRequiresRefresh,
    );
    _events.add(state);
  }

  Future<SharedScope?> _storedScope(String partition, String id) async {
    final rows = await database.rows(
      'SELECT data FROM scopes WHERE partition=? AND id=?',
      [partition, id],
    );
    return rows.isEmpty
        ? null
        : await database.resolveCachedParent(
            partition,
            SharedScope.fromJson(
              CollaborationRepository._map(rows.single['data']),
            ),
          );
  }

  Future<SharedScopeData> _scopeData(String partition, String scopeId) async {
    final complete = (await database.rows(
      'SELECT data,finance_complete FROM scopes WHERE partition=? AND id=?',
      [partition, scopeId],
    )).firstOrNull;
    if (complete == null) return SharedScopeData();
    final scope = await database.resolveCachedParent(
      partition,
      SharedScope.fromJson(_map(complete['data'])),
    );
    if (!scope.canRead || scope.deleted) return SharedScopeData();
    final rows = await database.rows(
      'SELECT * FROM records WHERE partition=? AND scope_id=? AND deleted=0 ORDER BY id',
      [partition, scopeId],
    );
    final policy = await _cachedFinancePolicy(partition, scopeId);
    final financial = complete['finance_complete'] == 1 && policy.canRead
        ? await database.rows(
            "SELECT r.*,EXISTS(SELECT 1 FROM finance_outbox o WHERE o.partition=r.partition AND o.scope_id=r.scope_id AND o.record_id=r.id AND o.state!='pending') AS rejected FROM finance_records r WHERE partition=? AND scope_id=? ORDER BY id",
            [partition, scopeId],
          )
        : <Map<String, dynamic>>[];
    final creations = await database.rows(
      "SELECT 'content' AS domain,record_id,request FROM outbox WHERE partition=? AND scope_id=? AND json_extract(request,'\$.expectedRevision')=0 "
      "UNION ALL SELECT 'finance',record_id,request FROM finance_outbox WHERE partition=? AND scope_id=? AND json_extract(request,'\$.expectedRevision')=0",
      [partition, scopeId, partition, scopeId],
    );
    final creators = <String, String?>{};
    for (final domain in ['content', 'finance']) {
      for (final row in domain == 'content' ? rows : financial) {
        final remote = row['remote'] == null ? null : _map(row['remote']);
        String? creator = remote?['createdByAccountId'] as String?;
        if (creator == null &&
            remote == null &&
            row['server_revision'] == 0 &&
            _session?.profile.partition == partition) {
          for (final creation in creations.where(
            (c) => c['domain'] == domain && c['record_id'] == row['id'],
          )) {
            final intent = _map(creation['request']);
            if ((intent['recordId'] ?? intent['id']) == row['id'] &&
                intent['type'] == row['type'] &&
                intent['expectedRevision'] == 0 &&
                intent['deleted'] == false) {
              creator = _session!.profile.accountId;
            }
          }
        }
        creators['$domain:${row['id']}'] = creator;
      }
    }
    final signature = jsonEncode([
      rows,
      complete,
      policy.toJson(),
      financial,
      creations,
    ]);
    final key = '$partition:$scopeId';
    final cached = _scopeProjectionData[key];
    if (cached != null && _scopeProjectionSignatures[key] == signature) {
      return cached;
    }
    final projects = <LocalProject>[],
        tasks = <LocalTask>[],
        lists = <LocalShoppingList>[],
        items = <LocalShoppingItem>[];
    final people = <HouseholdPerson>[];
    final gardens = <Garden>[];
    final ideas = <IdeaBoard>[];
    final personalFinanceEntries = <FinanceEntry>[];
    final events = <SharedEvent>[];
    for (final r in rows) {
      final json = {
        ...normalizeSharedPayloadDates(_map(r['payload'])),
        'id': r['id'],
        'revision': r['local_revision'],
        'createdByAccountId': r['remote'] == null
            ? null
            : _map(r['remote'])['createdByAccountId'],
        'updatedByAccountId': r['remote'] == null
            ? null
            : _map(r['remote'])['updatedByAccountId'],
      };
      switch (SharedRecordType.values.byName(r['type'] as String)) {
        case SharedRecordType.idea:
          ideas.add(
            IdeaBoard.fromJson({
              ..._map(r['payload']),
              'revision': r['local_revision'],
            }),
          );
        case SharedRecordType.garden:
          gardens.add(
            Garden.fromJson({
              ..._map(r['payload']),
              'revision': r['local_revision'],
            }),
          );
        case SharedRecordType.householdPerson:
          people.add(HouseholdPerson.fromJson(json));
        case SharedRecordType.event:
          events.add(SharedEvent.fromJson(json));
        case SharedRecordType.project:
          projects.add(LocalProject.fromJson(json));
        case SharedRecordType.task:
          tasks.add(LocalTask.fromJson(json));
        case SharedRecordType.shoppingList:
          lists.add(LocalShoppingList.fromJson(json));
        case SharedRecordType.shoppingItem:
          items.add(LocalShoppingItem.fromJson(json));
      }
    }
    final financeAccounts = <SharedFinanceAccount>[],
        financeEntries = <SharedFinanceEntry>[],
        financeTransfers = <SharedFinanceTransfer>[];
    final financeRecurrenceRules = <FinanceRecurrenceRule>[];
    if (complete['finance_complete'] == 1 && policy.canRead) {
      for (final row in financial) {
        final remote = row['remote'] == null ? null : _map(row['remote']);
        final useCanonical = row['rejected'] == 1;
        if (useCanonical && (remote == null || remote['deleted'] == true)) {
          continue;
        }
        if (!useCanonical && row['deleted'] == 1) continue;
        final visiblePayload = useCanonical
            ? remote!['payload'] as Map<String, dynamic>
            : _map(row['payload']);
        final json = {
          ...visiblePayload,
          'id': row['id'],
          'revision': row['local_revision'],
          'createdByAccountId': remote?['createdByAccountId'],
          'updatedByAccountId': remote?['updatedByAccountId'],
        };
        switch (SharedFinanceRecordType.values.byName(row['type'] as String)) {
          case SharedFinanceRecordType.personalFinanceAccount:
            break;
          case SharedFinanceRecordType.financeRecurrenceRule:
            financeRecurrenceRules.add(FinanceRecurrenceRule.fromJson(json));
          case SharedFinanceRecordType.personalFinanceEntry:
            personalFinanceEntries.add(FinanceEntry.fromJson(json));
          case SharedFinanceRecordType.financeAccount:
            financeAccounts.add(SharedFinanceAccount.fromJson(json));
          case SharedFinanceRecordType.financeEntry:
            financeEntries.add(SharedFinanceEntry.fromJson(json));
          case SharedFinanceRecordType.financeTransfer:
            financeTransfers.add(SharedFinanceTransfer.fromJson(json));
        }
      }
    }
    final liveAccounts = {for (final a in financeAccounts) a.id: a.currency};
    financeEntries.removeWhere(
      (e) => e.accountScopeId == null
          ? liveAccounts[e.accountId] != e.currency
          : scope.kind != SharedScopeKind.project ||
                e.accountScopeId != scope.parentSpaceId,
    );
    financeTransfers.removeWhere(
      (e) =>
          liveAccounts[e.fromAccountId] != e.currency ||
          liveAccounts[e.toAccountId] != e.currency,
    );
    final result = SharedScopeData(
      recordCreators: creators,
      ideas: ideas,
      gardens: gardens,
      people: people,
      personalFinanceEntries: personalFinanceEntries,
      financeAccounts: financeAccounts,
      financeRecurrenceRules: financeRecurrenceRules,
      financeEntries: financeEntries,
      financeTransfers: financeTransfers,
      events: events,
      projects: projects,
      tasks: tasks,
      shoppingLists: lists,
      shoppingItems: items,
    );
    _scopeProjectionSignatures[key] = signature;
    _scopeProjectionData[key] = result;
    return result;
  }

  Future<void> invalidateAccountChangesCursor() async {
    final session = _requireSession(), epoch = _epoch;
    authorityReuse.invalidate();
    await database.transaction(() async {
      _checkEpoch(epoch);
      final suffix = '${session.profile.partition}:${session.profile.deviceId}';
      await database.execute('DELETE FROM local_meta WHERE name=?', [
        'account_changes_v1:$suffix',
      ]);
      await database.execute(
        "INSERT INTO local_meta(name,value) VALUES(?,'1') ON CONFLICT(name) DO UPDATE SET value=CAST(value AS INTEGER)+1",
        ['account_changes_generation_v1:$suffix'],
      );
    });
  }

  Future<void> acknowledgeAutoMergeNotice(String key, String at) async {
    final session = _requireSession(), epoch = _epoch;
    if (!key.startsWith(
      'record_auto_merge_notice:${session.profile.partition}:',
    )) {
      throw const CollaborationException('session_changed');
    }
    await database.transaction(() async {
      _checkEpoch(epoch);
      await database.execute(
        "DELETE FROM local_meta WHERE name=? AND json_extract(value,'\$.at')=?",
        [key, at],
      );
    });
    await refreshLocal(scopeIds: const {});
  }

  Future<void> close() async {
    if (_closed) return;
    authorityReuse.invalidate();
    _closed = true;
    ++_epoch;
    transport.close();
    await _secureQueue;
    await _pushSecureQueue;
    await _syncDone?.future;
    await _pushSyncDone?.future;
    try {
      await _coordinatorRunning;
    } catch (_) {
      /* caller retains failure */
    }
    try {
      await _localRefreshRunning;
    } catch (_) {
      /* caller retains failure */
    }
    if (ownsDatabase) await database.close();
    await _events.close();
    await _syncCompletions.close();
    await _syncStarts.close();
  }

  static Map<String, dynamic> _map(Object? value) =>
      jsonDecode(value as String) as Map<String, dynamic>;
}

String newSharedId() {
  final random = Random.secure();
  final bytes = List.generate(16, (_) => random.nextInt(256));
  bytes[6] = (bytes[6] & 15) | 64;
  bytes[8] = (bytes[8] & 63) | 128;
  final hex = bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
  return '${hex.substring(0, 8)}-${hex.substring(8, 12)}-${hex.substring(12, 16)}-${hex.substring(16, 20)}-${hex.substring(20)}';
}
