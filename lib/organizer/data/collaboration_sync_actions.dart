part of 'collaboration_repository.dart';

/// Leased idempotent delivery, incremental pulls, conflicts and recovery export.
extension CollaborationSyncActions on CollaborationRepository {
  Future<HeldSyncDiagnostics?> _heldDiagnostics(
    String partition,
    int epoch,
  ) async {
    try {
      return await database.transaction(() async {
        final count = await database.rows(
          "SELECT COUNT(*) AS n FROM crypto_outbox WHERE partition=? AND ${cryptoActiveOutboxPredicate()} AND state='blocked'",
          [partition],
        );
        final rows = await database.rows(
          "SELECT request_id,request_hash,operation,SUBSTR(response,1,4096) AS response FROM crypto_outbox WHERE partition=? AND ${cryptoActiveOutboxPredicate()} AND state='blocked' ORDER BY sequence LIMIT 20",
          [partition],
        );
        _checkEpoch(epoch);
        return HeldSyncDiagnostics(
          remaining: count.single['n'] as int,
          samples: [for (final row in rows) _heldSample(row)],
        );
      });
    } catch (_) {
      // Diagnostic read failure cannot affect the transaction or success guards.
      return null;
    }
  }

  HeldCommandDiagnostic _heldSample(Map<String, dynamic> row) {
    final found = _heldObservations[row['request_id']];
    final observation = found?.$1 == row['request_hash'] ? found?.$2 : null;
    String? retained;
    try {
      final value = jsonDecode(row['response'] as String);
      if (value is Map) {
        final code = value['code'] ?? value['reason'];
        if (code is String) retained = safeSyncFailureReason(code);
      }
    } catch (_) {
      /* Optional malformed historical evidence stays unreported. */
    }
    return HeldCommandDiagnostic(
      operation: safeHeldOperation(row['operation'] as String),
      receipt: observation?.receipt ?? HeldReceiptResult.notChecked,
      resume: observation?.resume ?? HeldResumeResult.notAttempted,
      currentReason: observation?.currentReason,
      retainedReason: retained,
    );
  }

  /// Explicit retry checks exact receipts and current operation-specific
  /// authority. A receipt alone never establishes a verified projection.
  Future<bool> _recheckHeldSyncReceipts(
    DeviceSession session,
    int epoch,
  ) async {
    final p = session.profile.partition;
    _heldReceiptProgress = false;
    if (_syncing) await _syncDone?.future;
    _checkEpoch(epoch);
    _syncFailures.removeWhere(_heldReceiptFailures.contains);
    _heldReceiptFailures.clear();
    if (identical(_lastError, _heldReceiptError)) _lastError = null;
    _heldReceiptError = null;
    if (_lastErrorWasProbe) {
      _lastError = null;
      _lastErrorWasProbe = false;
      _syncFailures.removeWhere(
        (f) =>
            f.stage == SyncFailureStage.accountCheck ||
            f.stage == SyncFailureStage.accessReview,
      );
    }
    final inventory = await database.rows(
      "SELECT request_id,operation,LENGTH(CAST(signed_body AS BLOB))+COALESCE(LENGTH(CAST(response AS BLOB)),0) AS bytes FROM crypto_outbox WHERE partition=? AND ${cryptoActiveOutboxPredicate()} AND state='blocked' ORDER BY sequence LIMIT 65",
      [p],
    );
    final quarantine = await database.rows(
      "SELECT 1 FROM linked_payment_intents WHERE (json_extract(data,'\$.partition')=? OR json_extract(data,'\$.partition') IS NULL) AND state='quarantine' LIMIT 1",
      [p],
    );
    _checkEpoch(epoch);
    if (inventory.isEmpty && quarantine.isEmpty) return false;
    if (_syncing) await _syncDone?.future;
    _checkEpoch(epoch);
    _coordinatorProbePhase = false;
    _syncing = true;
    _syncEpoch = epoch;
    final done = _syncDone = Completer<void>();
    var leaseClaimed = false;
    final reasons = <String>{
      if (quarantine.isNotEmpty) 'crypto_payment_quarantined',
    };
    try {
      leaseClaimed = await _claimLease(p);
      if (!leaseClaimed) return false;
      _checkEpoch(epoch);
      _lastSyncAttemptAt = clock().toUtc();
      await refreshLocal(scopeIds: const {});
      Future<void> current() async {
        _checkEpoch(epoch);
        await _renewLease(p);
        _checkEpoch(epoch);
      }

      final withinLimit =
          inventory.length <= 64 &&
          inventory.fold<int>(0, (n, r) => n + (r['bytes'] as int)) <= 1048576;
      final router = cryptoRouter;
      var rejected = <String>{};
      if (!withinLimit) {
        reasons.add('crypto_held_sync_inventory_limit');
      } else if (inventory.isNotEmpty) {
        if (router is CryptoHeldCommandDiagnostics) {
          rejected = await (router as CryptoHeldCommandDiagnostics)
              .resumeHeldCommandsObserved(
                session: session,
                requestIds: {
                  for (final r in inventory) r['request_id'] as String,
                },
                checkCurrent: current,
                observe: (id, hash, detail) {
                  if (!_closed &&
                      epoch == _epoch &&
                      inventory.any((r) => r['request_id'] == id)) {
                    _heldObservations[id] = (hash, detail);
                  }
                },
              );
          await current();
        } else if (router is CryptoHeldCommandResume) {
          rejected = await (router as CryptoHeldCommandResume)
              .resumeHeldCommands(
                session: session,
                requestIds: {
                  for (final r in inventory) r['request_id'] as String,
                },
                checkCurrent: current,
              );
          await current();
        } else if (router is CryptoTerminalReceiptReconciliation) {
          rejected = await (router as CryptoTerminalReceiptReconciliation)
              .reconcileTerminalReceipts(
                session: session,
                requestIds: {
                  for (final r in inventory) r['request_id'] as String,
                },
                checkCurrent: current,
              );
          await current();
        }
        for (final item in inventory) {
          final rows = await database.rows(
            'SELECT state,response FROM crypto_outbox WHERE partition=? AND request_id=? AND ${cryptoActiveOutboxPredicate()}',
            [p, item['request_id']],
          );
          _checkEpoch(epoch);
          if (rows.isEmpty) {
            final retired = await database.rows(
              'SELECT 1 FROM crypto_outbox WHERE partition=? AND request_id=? AND NOT (${cryptoActiveOutboxPredicate()})',
              [p, item['request_id']],
            );
            _checkEpoch(epoch);
            if (retired.length != 1) {
              throw const CollaborationException('invalid_response');
            }
            // A verified newer checkpoint may satisfy this derived assertion;
            // original signed evidence remains retained. Require full refresh.
            _heldReceiptProgress = true;
            continue;
          }
          if (rows.length != 1) {
            throw const CollaborationException('invalid_response');
          }
          final row = rows.single;
          if (rejected.contains(item['request_id']) ||
              row['state'] == 'rejected') {
            reasons.add('crypto_command_rejected');
          } else if (row['state'] == 'applied') {
            _heldReceiptProgress = true;
          } else if (row['state'] == 'blocked' || row['state'] == 'pending') {
            reasons.add('crypto_command_receipt_pending');
            // Retained local diagnostics explain the original guard, never
            // promote an untrusted value to authority or export arbitrary text.
            try {
              final response = jsonDecode(row['response'] as String) as Map;
              for (final key in const ['code', 'reason']) {
                final code = response[key];
                if (code is String && syncFailureSafeReasons.contains(code)) {
                  reasons.add(code);
                  if (item['operation'] == 'crypto2.domain.checkpoint' &&
                      const {
                        'scope_rotation_required',
                        'scope_reauthorization_required',
                      }.contains(code)) {
                    // Trigger one normal full pass to publish/verify a current
                    // checkpoint. This marker supplies no authority; the domain
                    // workflow proves strict supersession or keeps work held.
                    await current();
                    await database.transaction(() async {
                      _checkEpoch(epoch);
                      await _validLease(p);
                      await database.execute(
                        'INSERT OR IGNORE INTO local_meta(name,value) VALUES(?,?)',
                        [
                          'held_receipt_refresh_v1:$p',
                          'checkpoint-review:${newSharedId()}',
                        ],
                      );
                    });
                  }
                  break;
                }
              }
            } on FormatException {
              // Keep malformed retained evidence and the finite fallback.
            } on TypeError {
              // Keep malformed retained evidence and the finite fallback.
            }
          }
        }
      }
      if (quarantine.isNotEmpty) reasons.add('crypto_payment_quarantined');
      final heldDetails =
          (reasons.contains('crypto_command_receipt_pending') ||
              reasons.contains('crypto_command_rejected') ||
              reasons.contains('crypto_held_sync_inventory_limit'))
          ? await _heldDiagnostics(p, epoch)
          : null;
      _checkEpoch(epoch);
      for (final reason in reasons.take(20)) {
        final error = CollaborationException(reason);
        _captureSyncFailure(
          error,
          epoch: epoch,
          stage: SyncFailureStage.preflight,
          heldDiagnostics:
              const {
                'crypto_command_receipt_pending',
                'crypto_command_rejected',
                'crypto_held_sync_inventory_limit',
              }.contains(reason)
              ? heldDetails
              : null,
        );
        _heldReceiptFailures.add(_syncFailures.last);
        _heldReceiptError ??= error;
        _lastError ??= error;
      }
      _lastErrorWasProbe = false;
      return true;
    } finally {
      try {
        if (leaseClaimed) {
          await database.execute(
            'DELETE FROM sync_leases WHERE partition=? AND owner=?',
            [p, _leaseOwner],
          );
        }
      } finally {
        _syncing = false;
        _syncEpoch = null;
        done.complete();
        await refreshLocal(scopeIds: const {});
      }
    }
  }

  Future<bool> _claimLease(String partition) => database.transaction(() async {
    final now = clock().millisecondsSinceEpoch;
    final leases = await database.rows(
      'SELECT * FROM sync_leases WHERE partition=?',
      [partition],
    );
    if (leases.isNotEmpty &&
        leases.first['owner'] != _leaseOwner &&
        (leases.first['expires_at'] as int) > now) {
      return false;
    }
    await database.execute(
      'INSERT INTO sync_leases(partition,owner,expires_at) VALUES(?,?,?) ON CONFLICT(partition) DO UPDATE SET owner=excluded.owner,expires_at=excluded.expires_at',
      [partition, _leaseOwner, now + 60000],
    );
    return true;
  });
  Future<void> _validLease(String partition) async {
    final lease = await database.rows(
      'SELECT owner,expires_at FROM sync_leases WHERE partition=?',
      [partition],
    );
    if (lease.isEmpty ||
        lease.first['owner'] != _leaseOwner ||
        (lease.first['expires_at'] as int) <= clock().millisecondsSinceEpoch) {
      throw const CollaborationException('sync_lease_lost');
    }
  }

  Future<void> _renewLease(String partition) => database.transaction(() async {
    await _validLease(partition);
    await database.execute(
      'UPDATE sync_leases SET expires_at=? WHERE partition=? AND owner=?',
      [clock().millisecondsSinceEpoch + 60000, partition, _leaseOwner],
    );
  });

  Future<void> _prepareCryptoProjectionCursors(
    DeviceSession session,
    int epoch,
    List<SharedScope> scopes,
  ) async {
    final router = cryptoRouter;
    if (router is! CryptoProjectionCursorTransition) return;
    final transition = router as CryptoProjectionCursorTransition;
    final partition = session.profile.partition;
    for (final scope in scopes) {
      // Ordinary cursors and crypto_received.sequence have separate namespaces.
      // Keep records and immutable pending work while replaying the verified
      // encrypted projection once. The two domain checkpoints commit together.
      final keys = [
        for (final domain in const ['content', 'finance'])
          'crypto_projection_cursor_v1:$partition:${scope.id}:$domain',
      ];
      final prior = await database.rows(
        'SELECT name FROM local_meta WHERE name IN (?,?)',
        keys,
      );
      _checkEpoch(epoch);
      if (prior.length == keys.length) continue;
      final origin = await transition.verifyProjectionCursorOrigin(
        session: session,
        scopeId: scope.id,
      );
      _checkEpoch(epoch);
      if (origin == null) continue;
      await database.transaction(() async {
        _checkEpoch(epoch);
        await _validLease(partition);
        for (var index = 0; index < keys.length; index++) {
          final exists = await database.rows(
            'SELECT 1 FROM local_meta WHERE name=?',
            [keys[index]],
          );
          if (exists.isNotEmpty) continue;
          if (origin == CryptoProjectionCursorOrigin.legacyMigration) {
            await database.execute(
              index == 0
                  ? 'UPDATE scopes SET cursor=0 WHERE partition=? AND id=?'
                  : 'UPDATE scopes SET finance_cursor=0,finance_access_revision=0,finance_complete=0 WHERE partition=? AND id=?',
              [partition, scope.id],
            );
          }
          await database.execute(
            'INSERT INTO local_meta(name,value) VALUES(?,?)',
            [keys[index], origin.name],
          );
        }
        _checkEpoch(epoch);
      });
    }
  }

  /// One account coordinator. Demand arriving during a run survives for one
  /// next pass. Existing operation queues and nested payment delivery stay serial.
  Future<void> syncNow({bool resumePayments = true, bool manual = false}) {
    if (!resumePayments) {
      return _performSync(resumePayments: false, manual: manual);
    }
    final running = _coordinatorRunning;
    if (running != null && _coordinatorIdentity != backgroundSyncIdentity) {
      final epoch = _epoch;
      // A new account waits for the old worker to release its resources, but
      // must neither inherit its result nor lose its own synchronization demand.
      return () async {
        try {
          await running;
        } catch (_) {
          // The old caller retains the failure under its original identity.
        }
        _checkEpoch(epoch);
        await syncNow(resumePayments: resumePayments, manual: manual);
      }();
    }
    _coordinatorDemand = true;
    _coordinatorManual = _coordinatorManual || manual;
    if (running != null) return running;
    final done = Completer<void>();
    _coordinatorRunning = done.future;
    final identity = _coordinatorIdentity = backgroundSyncIdentity;
    () async {
      try {
        while (_coordinatorDemand &&
            !_closed &&
            identity == backgroundSyncIdentity) {
          _coordinatorDemand = false;
          final explicit = _coordinatorManual;
          _coordinatorManual = false;
          await _coordinateSync(manual: explicit);
        }
        done.complete();
      } catch (error, stack) {
        done.completeError(error, stack);
      } finally {
        _coordinatorDemand = false;
        _coordinatorManual = false;
        _coordinatorRunning = null;
        _coordinatorIdentity = null;
      }
    }();
    return done.future;
  }

  Future<void> _coordinateSync({required bool manual}) async {
    return withAccountWorkJob(
      transport,
      AccountWorkKind.sync,
      () => _coordinateSyncJob(manual: manual),
      priority: manual
          ? AccountWorkPriority.interactive
          : AccountWorkPriority.background,
    );
  }

  Future<void> _coordinateSyncJob({required bool manual}) async {
    final epoch = _epoch;
    _heldObservations.clear();
    _syncTransfer = SyncTransferEvidence(startedAt: clock().toUtc());
    _lastCapturedSyncFailureError = null;
    _lastCapturedSyncFailureScopeId = null;
    try {
      _heldRefreshFollowupNeeded = false;
      await _coordinateSyncPass(manual: manual);
      // A newly proved checkpoint replacement can advance the generation while
      // this full pass runs. One explicit follow-up verifies that exact new debt;
      // repeated concurrent transitions remain visible, never an unbounded loop.
      if (manual && _heldRefreshFollowupNeeded) {
        _heldRefreshFollowupNeeded = false;
        _checkEpoch(epoch);
        await _coordinateSyncPass(manual: true);
      }
      _heldRefreshFollowupNeeded = false;
    } catch (error) {
      if (!_closed && epoch == _epoch) {
        _captureSyncFailure(
          error,
          epoch: epoch,
          stage: _coordinatorProbePhase
              ? SyncFailureStage.accountCheck
              : SyncFailureStage.preflight,
        );
        // A failed delivery is not evidence of changed access. Keep the last
        // verified state through an outage/backoff without clearing the error,
        // advancing the cursor or admitting any new authority. Unknown or
        // malformed failures still retire evidence; explicit denials also
        // invalidate in the transport before reaching this boundary.
        if (!isCollaborationAvailabilityFailure(error)) {
          authorityReuse.invalidate();
        }
        _lastErrorWasProbe = _coordinatorProbePhase;
        _lastError = error is CollaborationException
            ? error
            : const CollaborationException('invalid_response');
        if (error is CollaborationApiException &&
            error.code == 'rate_limited') {
          final retry = error.details['retryAfter'];
          if (retry is int && retry >= 1 && retry <= 86400) {
            _automaticSyncRetryAt = clock().toUtc().add(
              Duration(seconds: retry),
            );
            _automaticSyncRetryIdentity = backgroundSyncIdentity;
          }
        }
        await refreshLocal(scopeIds: const {});
      }
      rethrow;
    }
  }

  Future<void> _coordinateSyncPass({required bool manual}) async {
    _coordinatorProbePhase = true;
    final session = _session, epoch = _epoch;
    if (session == null || _closed) return;
    var authorityGeneration = authorityReuse.generation;
    var authorityProbeCurrent = true;
    void retireAuthority({bool disable = true, Set<String>? scopes}) {
      authorityProbeCurrent =
          authorityProbeCurrent &&
          authorityReuse.generation == authorityGeneration;
      if (scopes == null) {
        authorityReuse.invalidate(disable: disable);
      } else {
        authorityReuse.invalidateScopes(scopes);
      }
      authorityGeneration = authorityReuse.generation;
    }

    if (!manual &&
        _automaticSyncRetryIdentity == backgroundSyncIdentity &&
        _automaticSyncRetryAt != null &&
        clock().toUtc().isBefore(_automaticSyncRetryAt!)) {
      return;
    }
    if (_accessReviewEpoch != epoch) {
      try {
        await _reviewAllAccess(session, epoch);
      } catch (error) {
        _captureSyncFailure(
          error,
          epoch: epoch,
          stage: SyncFailureStage.accessReview,
        );
        rethrow;
      }
      _checkEpoch(epoch);
      authorityGeneration = authorityReuse.generation;
    }
    final selectionReasons = <CollaborationSyncDiagnosticKind>{};
    void selectionReason(CollaborationSyncDiagnosticKind reason) {
      if (selectionReasons.add(reason)) syncDiagnostics?.record(reason);
    }

    final p = session.profile.partition;
    final caps = await database.rows(
      'SELECT value FROM local_meta WHERE name=?',
      ['capabilities:$p'],
    );
    _checkEpoch(epoch);
    final supported =
        caps.isNotEmpty &&
        (CollaborationRepository._map(
                      caps.single['value'],
                    )['accountChangeVersions']
                    as List? ??
                const [])
            .contains(1);
    // An older server retains its established verified recovery path.
    if (!supported) {
      _sharingRefresh = const SharingRefreshState();
      _sharingRefreshEpoch = epoch;
      _sharingRefreshCursor = null;
      retireAuthority();
      selectionReason(CollaborationSyncDiagnosticKind.selectionLegacyServer);
      _coordinatorProbePhase = false;
      return _performSync(resumePayments: true, manual: manual);
    }
    final key = 'account_changes_v1:$p:${session.profile.deviceId}';
    final generationKey =
        'account_changes_generation_v1:$p:${session.profile.deviceId}';
    final snapshot = await database.rows(
      'SELECT name,value FROM local_meta WHERE name IN (?,?)',
      [key, generationKey],
    );
    final saved = snapshot.where((r) => r['name'] == key).toList();
    if (saved.isEmpty) {
      retireAuthority();
      selectionReason(CollaborationSyncDiagnosticKind.selectionMissingCursor);
    }
    final generation =
        snapshot
            .where((r) => r['name'] == generationKey)
            .firstOrNull?['value'] ??
        '0';
    Map<String, dynamic> reply;
    syncDiagnostics?.record(CollaborationSyncDiagnosticKind.probe);
    _lastChangeCheckAttemptAt = clock().toUtc();
    try {
      reply = await _callSession(session, epoch, 'account.changes', {
        'cursor': saved.firstOrNull?['value'],
      });
    } on CollaborationApiException catch (error) {
      if (const {
        'unsupported_operation',
        'account_changes_unavailable',
      }.contains(error.code)) {
        retireAuthority();
        await _negotiate(session, epoch);
        final current = await database.rows(
          'SELECT value FROM local_meta WHERE name=?',
          ['capabilities:$p'],
        );
        if (current.isNotEmpty &&
            !(CollaborationRepository._map(
                          current.single['value'],
                        )['accountChangeVersions']
                        as List? ??
                    const [])
                .contains(1)) {
          selectionReason(
            CollaborationSyncDiagnosticKind.selectionLegacyServer,
          );
          _sharingRefresh = const SharingRefreshState();
          _sharingRefreshEpoch = epoch;
          _sharingRefreshCursor = null;
          _coordinatorProbePhase = false;
          return _performSync(resumePayments: true, manual: manual);
        }
        rethrow;
      }
      if (error.code != 'invalid_cursor' || saved.isEmpty) rethrow;
      retireAuthority();
      selectionReason(CollaborationSyncDiagnosticKind.selectionRejectedCursor);
      // Signing-key rotation / journal replacement is an explicit verified full
      // recovery. Keep the old durable cursor until that recovery succeeds.
      reply = await _callSession(session, epoch, 'account.changes', {
        'cursor': null,
      });
    }
    _checkEpoch(epoch);
    final changes = CollaborationAccountChanges.parse(
      reply,
      serverId: session.profile.serverId,
      accountId: session.profile.accountId,
      deviceId: session.profile.deviceId,
    );
    if (changes.scopes.keys.any((id) => !isSharedUuid(id))) {
      throw const CollaborationException('invalid_response');
    }
    // Inspect only the already parsed, untrusted hints. These enums explain
    // selection; existing verification and durable cursor acknowledgement own
    // correctness. In particular, older stamp algorithms legitimately cause a
    // conservative access refresh without invalidating the signed cursor.
    if (changes.reset) {
      selectionReason(CollaborationSyncDiagnosticKind.selectionReset);
    }
    if (changes.accountDomains.contains('access')) {
      selectionReason(CollaborationSyncDiagnosticKind.selectionAccountAccess);
    }
    if (changes.accountDomains.contains('metadata')) {
      selectionReason(CollaborationSyncDiagnosticKind.selectionAccountMetadata);
    }
    for (final domains in changes.scopes.values) {
      if (domains.contains('access')) {
        selectionReason(CollaborationSyncDiagnosticKind.selectionScopeAccess);
      }
      if (domains.contains('content')) {
        selectionReason(CollaborationSyncDiagnosticKind.selectionContentHint);
      }
      if (domains.contains('finance')) {
        selectionReason(CollaborationSyncDiagnosticKind.selectionFinanceHint);
      }
      if (domains.contains('documents')) {
        selectionReason(CollaborationSyncDiagnosticKind.selectionDocumentsHint);
      }
    }
    var verifiedDirectory = false;
    if (changes.semanticDirectoryHint && !changes.access) {
      final router = cryptoRouter;
      if (router is! CryptoAccountDirectoryChanges) {
        changes.accountDomains.add('access');
        syncDiagnostics?.record(
          CollaborationSyncDiagnosticKind.legacyDirectoryHint,
        );
      } else {
        try {
          final semanticChanged =
              await (router as CryptoAccountDirectoryChanges)
                  .refreshAccountDirectory(session: session);
          _checkEpoch(epoch);
          verifiedDirectory = true;
          if (semanticChanged) changes.accountDomains.add('access');
          syncDiagnostics?.record(
            semanticChanged
                ? CollaborationSyncDiagnosticKind.verifiedDirectoryChanged
                : CollaborationSyncDiagnosticKind.verifiedJournalOnly,
          );
        } catch (_) {
          syncDiagnostics?.record(
            CollaborationSyncDiagnosticKind.directoryVerificationFailed,
          );
          rethrow;
        }
      }
    } else if (changes.accountDomains.contains('directory')) {
      syncDiagnostics?.record(
        changes.semanticDirectoryHint
            ? CollaborationSyncDiagnosticKind.directoryCoveredByAccess
            : CollaborationSyncDiagnosticKind.legacyDirectoryHint,
      );
    }
    final knownScopes = {
      for (final scope in state.scopes.where((s) => !s.revoked)) scope.id,
    };
    if (changes.scopes.keys.any((id) => !knownScopes.contains(id))) {
      selectionReason(CollaborationSyncDiagnosticKind.selectionUnknownScope);
      changes.accountDomains.add('access');
    }
    // Hints only retire material. Each later consumer still verifies signatures,
    // pins and its exact proof; a hint cannot install new authority.
    final accountAuthorityChanged =
        changes.reset ||
        changes.accountDomains.any(const {'access', 'metadata'}.contains) ||
        (changes.accountDomains.contains('directory') &&
            !changes.semanticDirectoryHint);
    if (accountAuthorityChanged) {
      retireAuthority(disable: false);
    } else {
      final affected = {
        for (final entry in changes.scopes.entries)
          if (entry.value.contains('access')) entry.key,
      };
      // A parent's authority can be a child's dependency. Retire the known
      // connected tree while preserving independent spaces' verified material.
      if (affected.isNotEmpty) {
        retireAuthority(scopes: _authorityDependencyScopes(affected));
      }
    }
    // Display generations are hints only. Existing reads still verify authority.
    // Do not amplify a repeated failed pass with the same returned cursor.
    if (_sharingRefreshEpoch != epoch) {
      _sharingRefreshEpoch = epoch;
      _sharingRefreshCursor = null;
      _sharingRefresh = const SharingRefreshState();
    }
    if (_sharingRefreshCursor != changes.cursor) {
      _sharingRefreshCursor = changes.cursor;
      _sharingRefresh = _sharingRefresh.next(
        all: accountAuthorityChanged,
        invitationChange: changes.accountDomains.contains('invitations'),
        affectedScopes: _authorityDependencyScopes({
          for (final e in changes.scopes.entries)
            if (e.value.contains('access')) e.key,
        }),
      );
    }
    if (authorityProbeCurrent) {
      authorityReuse.allowIfCurrent(authorityGeneration);
    }
    final local = await database.rows(
      "SELECT scope_id,'content' AS domain FROM outbox WHERE partition=? AND state='pending' "
      "UNION SELECT scope_id,'finance' FROM finance_outbox WHERE partition=? AND state='pending' "
      "UNION SELECT json_extract(params,'\$.scopeId'),'commands' FROM commands WHERE partition=? AND state='pending'",
      [p, p, p],
    );
    _checkEpoch(epoch);
    for (final row in local) {
      selectionReason(switch (row['domain']) {
        'content' => CollaborationSyncDiagnosticKind.selectionLocalContent,
        'finance' => CollaborationSyncDiagnosticKind.selectionLocalFinance,
        _ => CollaborationSyncDiagnosticKind.selectionLocalCommands,
      });
      final scope = row['scope_id'];
      if (scope is String) changes.include(scope, row['domain'] as String);
      if (row['domain'] == 'commands') changes.accountDomains.add('inbox');
    }
    // Durable local repair debt is a selection hint, never an access grant.
    // Successful ordinary finance reads consume it; failures retain it.
    final financeReview = await database.rows(
      'SELECT value FROM local_meta WHERE name=? || value',
      ['finance_access_review:$p:'],
    );
    for (final row in financeReview) {
      final id = row['value'] as String;
      if (state.scopes.any(
        (s) => s.id == id && s.canRead && !s.deleted && !s.revoked,
      )) {
        changes.include(id, 'finance');
        selectionReason(CollaborationSyncDiagnosticKind.selectionLocalFinance);
      }
    }
    final heldRecheck =
        manual && await _recheckHeldSyncReceipts(session, epoch);
    _checkEpoch(epoch);
    // A receipt settles transport only. A genuine transition gets one normal
    // full verified refresh before any full-success timestamp can advance.
    final heldReceiptProgress = heldRecheck && _heldReceiptProgress;
    final pendingSelection = await CollaborationPendingSyncSelection.read(
      database: database,
      session: session,
      scopes: state.scopes,
      sharedUploadsAllowed: _sharedUploadsAllowed,
    );
    _checkEpoch(epoch);
    if (pendingSelection.scopes.isNotEmpty) {
      selectionReason(CollaborationSyncDiagnosticKind.selectionPendingCrypto);
    }
    for (final scope in pendingSelection.scopes.entries) {
      for (final domain in scope.value) {
        changes.include(scope.key, domain);
      }
    }
    final paymentKey = 'coordinator_payments_v1:$p:${session.profile.deviceId}';
    final payments = await database.rows(
      "SELECT id,state,data FROM linked_payment_intents WHERE (json_extract(data,'\$.partition')=? OR json_extract(data,'\$.partition') IS NULL) "
      "AND state IN ('pending','waiting_source_publication','complete','local_only') ORDER BY id",
      [p],
    );
    final savedPayments = await database.rows(
      'SELECT value FROM local_meta WHERE name=?',
      [paymentKey],
    );
    final paymentSignature = jsonEncode(payments);
    final paymentWork =
        payments.any(
          (r) => const {
            'pending',
            'waiting_source_publication',
          }.contains(r['state']),
        ) ||
        (payments.isNotEmpty &&
            savedPayments.firstOrNull?['value'] != paymentSignature);
    final recoveryFallback = paymentWork
        ? CollaborationRecoveryFallback.payments
        : pendingSelection.fallback;
    final heldRefresh = await database.rows(
      'SELECT value FROM local_meta WHERE name=?',
      ['held_receipt_refresh_v1:$p'],
    );
    _checkEpoch(epoch);
    final recoveryWork =
        recoveryFallback != null || (manual && heldRefresh.isNotEmpty);
    if (await _includeIncompleteParentFinanceRecovery(
      session,
      epoch,
      changes,
      manual: manual,
    )) {
      selectionReason(
        CollaborationSyncDiagnosticKind.selectionParentFinanceDependency,
      );
    }
    _checkEpoch(epoch);
    _lastSuccessfulChangeCheckAt = clock().toUtc();
    _changeCheckRequiresRefresh =
        changes.requiresSync ||
        local.isNotEmpty ||
        recoveryWork ||
        heldReceiptProgress;
    if (!changes.requiresSync &&
        local.isEmpty &&
        !recoveryWork &&
        !heldReceiptProgress) {
      syncDiagnostics?.record(CollaborationSyncDiagnosticKind.unchanged);
      if (_lastErrorWasProbe && !heldRecheck) {
        _lastErrorWasProbe = false;
        _lastError = null;
        _lastCapturedSyncFailureError = null;
        _lastCapturedSyncFailureScopeId = null;
        _syncFailures.removeWhere(
          (failure) =>
              failure.stage == SyncFailureStage.accountCheck ||
              failure.stage == SyncFailureStage.accessReview,
        );
      }
      if (verifiedDirectory && !heldRecheck) {
        await _acknowledgeAccountChanges(
          epoch: epoch,
          key: key,
          generationKey: generationKey,
          generation: generation,
          cursor: changes.cursor,
        );
      }
      _checkEpoch(epoch);
      if (!identical(state.sharingRefresh, _sharingRefresh)) {
        await refreshLocal(scopeIds: const {});
      } else {
        await _publishChangeCheckEvidence(epoch);
      }
      return;
    }

    // Parent financial accounts are a dependency only for affected finance.
    for (final scope in state.scopes) {
      if (changes.finance(scope.id) && scope.parentSpaceId != null) {
        selectionReason(
          CollaborationSyncDiagnosticKind.selectionParentFinanceDependency,
        );
        changes.include(scope.parentSpaceId!, 'finance');
      }
    }
    final previous = lastSyncCompletion?.sequence;
    final previousSuccessfulSyncAt = _lastSuccessfulSyncAt;
    syncDiagnostics?.record(
      recoveryWork
          ? CollaborationSyncDiagnosticKind.recoveryFallback
          : CollaborationSyncDiagnosticKind.selectedHints,
      scopeCount: changes.scopes.length,
      recoveryFallback: recoveryFallback,
    );
    _coordinatorProbePhase = false;
    var clearedHeldRefresh = false;
    try {
      await _performSync(
        resumePayments: true,
        manual: manual,
        changes: recoveryWork || heldReceiptProgress ? null : changes,
        retainedFailures: List.of(_heldReceiptFailures),
      );
      _checkEpoch(epoch);
      final completion = lastSyncCompletion;
      if (completion == null ||
          completion.sequence == previous ||
          completion.error != null) {
        await refreshLocal(scopeIds: const {});
        return;
      }
      await _acknowledgeAccountChanges(
        epoch: epoch,
        key: key,
        generationKey: generationKey,
        generation: generation,
        cursor: changes.cursor,
        paymentKey: paymentWork ? paymentKey : null,
        paymentSignature: paymentSignature,
      );
      _checkEpoch(epoch);
      _changeCheckRequiresRefresh = false;
      await refreshLocal(scopeIds: const {});
      if ((recoveryWork || heldReceiptProgress) &&
          heldRefresh.isNotEmpty &&
          _verifiedSyncCompletionSequence == completion.sequence &&
          completion.error == null) {
        // Final projection refresh, completion bookkeeping and cursor commit all
        // succeeded. Clear only the exact progress generation this full pass saw.
        await database.transaction(() async {
          _checkEpoch(epoch);
          await database.execute(
            'DELETE FROM local_meta WHERE name=? AND value=?',
            ['held_receipt_refresh_v1:$p', heldRefresh.single['value']],
          );
          _checkEpoch(epoch);
          final remaining = await database.rows(
            'SELECT value FROM local_meta WHERE name=?',
            ['held_receipt_refresh_v1:$p'],
          );
          clearedHeldRefresh = remaining.isEmpty;
          if (!clearedHeldRefresh) {
            _lastSuccessfulSyncAt = previousSuccessfulSyncAt;
            _heldRefreshFollowupNeeded = manual;
          }
        });
        if (clearedHeldRefresh) {
          await _publishChangeCheckEvidence(epoch);
          await _rememberSuccessfulSync(
            epoch,
            completion.at,
            completion.work,
            null,
          );
        } else {
          await refreshLocal(scopeIds: const {});
        }
      }
    } catch (_) {
      if (!_closed && epoch == _epoch) {
        _lastSuccessfulSyncAt = previousSuccessfulSyncAt;
        if (clearedHeldRefresh && heldRefresh.isNotEmpty) {
          await database.transaction(() async {
            _checkEpoch(epoch);
            await database.execute(
              'INSERT OR IGNORE INTO local_meta(name,value) VALUES(?,?)',
              ['held_receipt_refresh_v1:$p', heldRefresh.single['value']],
            );
          });
        }
      }
      rethrow;
    }
  }

  // Both callers have completed their selected verified durable work: either
  // only the own directory journal, or a successful ordinary sync completion.
  // Never acknowledge a later server snapshot or override an invalidation.
  Future<void> _acknowledgeAccountChanges({
    required int epoch,
    required String key,
    required String generationKey,
    required Object generation,
    required String cursor,
    String? paymentKey,
    String? paymentSignature,
  }) async {
    var acknowledged = false;
    await database.transaction(() async {
      _checkEpoch(epoch);
      final current = await database.rows(
        'SELECT value FROM local_meta WHERE name=?',
        [generationKey],
      );
      if ((current.firstOrNull?['value'] ?? '0') != generation) {
        _coordinatorDemand = true;
        return;
      }
      await database.execute(
        'INSERT INTO local_meta(name,value) VALUES(?,?) ON CONFLICT(name) DO UPDATE SET value=excluded.value',
        [key, cursor],
      );
      if (paymentKey != null) {
        await database.execute(
          'INSERT INTO local_meta(name,value) VALUES(?,?) ON CONFLICT(name) DO UPDATE SET value=excluded.value',
          [paymentKey, paymentSignature],
        );
      }
      acknowledged = true;
    });
    syncDiagnostics?.record(
      acknowledged
          ? CollaborationSyncDiagnosticKind.cursorAcknowledged
          : CollaborationSyncDiagnosticKind.cursorInvalidated,
    );
  }

  Future<void> _performSync({
    required bool resumePayments,
    required bool manual,
    CollaborationAccountChanges? changes,
    List<SyncFailureDetails> retainedFailures = const [],
  }) {
    final session = _session, epoch = _epoch;
    if (session == null) {
      return _syncNow(
        resumePayments: resumePayments,
        manual: manual,
        changes: changes,
        retainedFailures: retainedFailures,
      );
    }
    return CryptoCapabilityDiscovery.withSync(
      () => ShoppingUploadSyncPass.run(
        session,
        () => _syncNow(
          resumePayments: resumePayments,
          manual: manual,
          changes: changes,
          retainedFailures: retainedFailures,
        ),
      ),
      transport: transport,
      session: session,
      isCurrent: () =>
          !_closed &&
          _epoch == epoch &&
          identical(_session, session) &&
          _sessionInvalidReason == null,
    );
  }

  Future<void> _syncNow({
    required bool resumePayments,
    required bool manual,
    CollaborationAccountChanges? changes,
    List<SyncFailureDetails> retainedFailures = const [],
  }) async {
    if (_syncing ||
        _session == null ||
        _closed ||
        (resumePayments &&
            (_fullSyncEpoch == _epoch || _fullAttemptEpoch == _epoch)) ||
        (!manual &&
            _automaticSyncRetryIdentity == backgroundSyncIdentity &&
            _automaticSyncRetryAt != null &&
            clock().toUtc().isBefore(_automaticSyncRetryAt!))) {
      return;
    }
    final completionIdentity = backgroundSyncIdentity!;
    final completionSequence = resumePayments ? ++_syncCompletionSequence : 0;
    if (resumePayments) {
      _syncStarts.add(
        CollaborationSyncStart(completionSequence, completionIdentity),
      );
    }
    _lastSyncAttemptAt = clock().toUtc();
    if (_sessionInvalidReason != null) {
      _lastError = CollaborationException(_sessionInvalidReason!);
      _captureSyncFailure(
        _lastError!,
        epoch: _epoch,
        stage: SyncFailureStage.preflight,
      );
      await refreshLocal(
        scopeIds: changes == null || changes.access
            ? null
            : changes.scopes.keys.toSet(),
      );
      if (resumePayments && completionIdentity == backgroundSyncIdentity) {
        final work = await syncWork();
        if (!_closed &&
            completionIdentity == backgroundSyncIdentity &&
            completionSequence > (lastSyncCompletion?.sequence ?? 0)) {
          lastSyncCompletion = CollaborationSyncCompletion(
            sequence: completionSequence,
            identity: completionIdentity,
            at: clock().toUtc(),
            work: work,
            error: _lastError,
          );
          _syncCompletions.add(lastSyncCompletion!);
        }
      }
      return;
    }
    final session = _requireSession(),
        epoch = _epoch,
        partition = _session!.profile.partition;
    _syncing = true;
    _syncEpoch = epoch;
    if (!resumePayments || _syncTransfer == null) {
      _syncTransfer = SyncTransferEvidence(startedAt: clock().toUtc());
    }
    if (resumePayments) {
      _fullSyncEpoch = epoch;
      _fullAttemptEpoch = epoch;
    }
    final done = _syncDone = Completer<void>();
    var leaseClaimed = false, completed = false;
    var failureStage = SyncFailureStage.preflight;
    String? failureScopeId;
    void capture(Object error) => _captureSyncFailure(
      error,
      epoch: epoch,
      stage: failureStage,
      scopeId: failureScopeId,
    );
    final previousFullSuccess = _lastSuccessfulSyncAt;
    try {
      _lastError = null;
      _lastErrorWasProbe = false;
      try {
        leaseClaimed = await _claimLease(partition);
        if (!leaseClaimed) return;
        _checkEpoch(epoch);
        // Clear only work this transfer retries. A cheap probe or a selected
        // unrelated domain cannot resolve an older scoped failure.
        if (changes == null || changes.reset) {
          _syncFailures.clear();
        } else {
          _syncFailures.removeWhere((failure) {
            final scope = failure.scopeId;
            if (scope == null) return true;
            return switch (failure.stage) {
              SyncFailureStage.upload ||
              SyncFailureStage.download => changes.content(scope),
              SyncFailureStage.financePolicy ||
              SyncFailureStage.financeUpload ||
              SyncFailureStage.financeDownload ||
              SyncFailureStage.linkedPayments => changes.finance(scope),
              SyncFailureStage.notifications =>
                changes.inbox || changes.notificationConfiguration,
              SyncFailureStage.recordPolicy =>
                changes.access || changes.scopes.containsKey(scope),
              _ => false,
            };
          });
        }
        _lastCapturedSyncFailureError = null;
        _lastCapturedSyncFailureScopeId = null;
        await refreshLocal(
          scopeIds: changes == null || changes.access
              ? null
              : changes.scopes.keys.toSet(),
        );
        await _negotiate(session, epoch);
        // Authentication preflight belongs to the sync transaction: a failed or
        // lost renewal must stop this attempt instead of being mistaken for a
        // terms endpoint outage and immediately retried by the next API read.
        await _renewDeviceSessionIfNeeded(session, epoch);
        if (_moderationSupported) {
          failureStage = SyncFailureStage.moderation;
          try {
            await _refreshModerationStatus(session, epoch);
          } on CollaborationException catch (error) {
            _checkEpoch(epoch);
            capture(error);
            if (_sessionInvalidReason != null) rethrow;
            // Terms service failure defers shared uploads, while personal sync and
            // authorized downloads continue independently.
            _moderationAccepted = null;
            _moderationVerifiedEpoch = null;
            _sharedContentPolicy = null;
            _lastError = error;
          }
        }
        failureStage = SyncFailureStage.preflight;
        await _retryRemotePushCleanups(epoch);
        await _syncRemotePushRegistration(session, epoch);
        late List<SharedScope> scopes;
        failureStage = SyncFailureStage.metadata;
        Future<void> readMetadata() async {
          final reply = changes == null || changes.access
              ? await _callSession(session, epoch, 'scopes.list', {
                  if (_privateSyncSupported) 'includePersonal': true,
                  if (_scopeAccessChangesSupported)
                    'includeAccessChanges': true,
                  if (_organizationsSupported) 'includeOrganizations': true,
                  if (_projectArchivingSupported) 'includeArchived': true,
                })
              : <String, dynamic>{
                  'scopes': [
                    for (final scope in state.scopes.where((s) => !s.revoked))
                      scope.toJson(),
                  ],
                  'revokedScopeIds': <String>[],
                  'deletedScopeIds': <String>[],
                };
          final revokedIds = _scopeAccessChangesSupported
              ? (reply['revokedScopeIds'] as List).cast<String>().toSet()
              : <String>{};
          final deletedIds = _scopeDeletionSupported
              ? (reply['deletedScopeIds'] as List? ?? const [])
                    .cast<String>()
                    .toSet()
              : <String>{};
          revokedIds.addAll(deletedIds);
          if (revokedIds.any((id) => !isSharedUuid(id))) {
            throw const CollaborationException('invalid_response');
          }
          scopes = (reply['scopes'] as List)
              .map((r) => SharedScope.fromJson(r as Map<String, dynamic>))
              .toList();
          final cryptoPendingIds =
              (reply['pendingCryptoScopeIds'] as List? ?? const [])
                  .cast<String>()
                  .toSet();
          if (cryptoPendingIds.any((id) => !isSharedUuid(id))) {
            throw const CollaborationException('invalid_response');
          }
          for (final scope in scopes.where(
            (s) => s.retiredReader && !cryptoPendingIds.contains(s.id),
          )) {
            revokedIds.add(scope.id);
          }
          scopes.removeWhere(
            (s) => s.retiredReader && revokedIds.contains(s.id),
          );
          await _reconcileTerminalTaskConflicts(session, epoch);
          await database.transaction(() async {
            _checkEpoch(epoch);
            await _validLease(partition);
            final old = await database.rows(
              'SELECT data FROM scopes WHERE partition=?',
              [partition],
            );
            for (final row in old) {
              final scope = SharedScope.fromJson(
                CollaborationRepository._map(row['data']),
              );
              if (revokedIds.contains(scope.id) &&
                  !scopes.any((r) => r.id == scope.id)) {
                await _upsertScope(
                  partition,
                  SharedScope.fromJson({
                    ...scope.toJson(),
                    'revoked': true,
                    'deleted': deletedIds.contains(scope.id) || scope.deleted,
                  }),
                );
                await database.execute('DELETE FROM local_meta WHERE name=?', [
                  'scope_reconciliation:$partition:${scope.id}',
                ]);
              } else if (!scopes.any((r) => r.id == scope.id) &&
                  !scope.revoked) {
                // A missing row is not proof of revoked membership: a restored or
                // incomplete server must not silently lock the only local copy.
                _captureSyncFailure(
                  const CollaborationException(
                    'crypto_reconciliation_required',
                  ),
                  epoch: epoch,
                  stage: SyncFailureStage.metadata,
                  scopeId: scope.id,
                );
                _lastError ??= const CollaborationException(
                  'crypto_reconciliation_required',
                );
                await database.execute(
                  'INSERT INTO local_meta(name,value) VALUES(?,?) ON CONFLICT(name) DO UPDATE SET value=excluded.value',
                  ['scope_reconciliation:$partition:${scope.id}', 'missing'],
                );
              }
            }
            for (final scope in scopes) {
              if (!cryptoPendingIds.contains(scope.id)) {
                _syncFailures.removeWhere(
                  (failure) =>
                      failure.stage == SyncFailureStage.metadata &&
                      failure.scopeId == scope.id &&
                      failure.reason == 'crypto_reconciliation_required',
                );
              }
              await _upsertScope(partition, scope);
              if (!cryptoPendingIds.contains(scope.id)) {
                await database.execute('DELETE FROM local_meta WHERE name=?', [
                  'scope_reconciliation:$partition:${scope.id}',
                ]);
              }
            }
            for (final id in cryptoPendingIds) {
              await database.execute(
                'INSERT INTO local_meta(name,value) VALUES(?,?) ON CONFLICT(name) DO UPDATE SET value=excluded.value',
                ['scope_reconciliation:$partition:$id', 'crypto_pending'],
              );
            }
          });
          if (cryptoPendingIds.isNotEmpty &&
              (changes == null ||
                  changes.access ||
                  cryptoPendingIds.any(changes.scopes.containsKey))) {
            _lastError ??= const CollaborationException(
              'crypto_reconciliation_required',
            );
            for (final pendingId in cryptoPendingIds.where(
              (id) =>
                  changes == null ||
                  changes.access ||
                  changes.scopes.containsKey(id),
            )) {
              _captureSyncFailure(
                const CollaborationException('crypto_reconciliation_required'),
                epoch: epoch,
                stage: SyncFailureStage.metadata,
                scopeId: pendingId,
              );
            }
          }
          // Pending discovery preserves the local view/immutable queues while
          // independent scopes continue. It is not authenticated revocation.
          scopes.removeWhere((scope) => cryptoPendingIds.contains(scope.id));
          if (_recordContractVersion >= 2) {
            final allMembers =
                changes == null ||
                changes.reset ||
                changes.accountDomains.any(
                  const {'access', 'metadata'}.contains,
                ) ||
                (!changes.semanticDirectoryHint &&
                    changes.accountDomains.contains('directory'));
            final changedMembers = changes == null
                ? <String>{}
                : _authorityDependencyScopes({
                    for (final e in changes.scopes.entries)
                      if (e.value.contains('access')) e.key,
                  });
            for (final scope in scopes) {
              // Content/finance changes and unrelated scope access do not
              // change this directory. Parent dependencies are included above.
              if (!allMembers && !changedMembers.contains(scope.id)) continue;
              if (!await _privateScopeAllowed(partition, scope)) continue;
              await _renewLease(partition);
              try {
                if (changes?.access == true) {
                  // A real access hint must not reuse the older 60s label cache.
                  await _invalidateMemberDirectory(partition, scope.id);
                }
                _syncFailures.removeWhere(
                  (failure) =>
                      failure.stage == SyncFailureStage.metadata &&
                      failure.scopeId == scope.id,
                );
                await _loadMembers(session, epoch, scope.id, syncLease: true);
              } on CryptoAuthorityPending catch (error) {
                _checkEpoch(epoch);
                _captureSyncFailure(
                  error,
                  epoch: epoch,
                  stage: SyncFailureStage.metadata,
                  scopeId: scope.id,
                );
                // One scope awaiting keys/identity must not starve independent scopes.
                // Cached labels remain display-only and grant no upload authority.
                _lastError ??= const CollaborationException(
                  'crypto_reconciliation_required',
                );
              } on CollaborationApiException catch (error) {
                _captureSyncFailure(
                  error,
                  epoch: epoch,
                  stage: SyncFailureStage.metadata,
                  scopeId: scope.id,
                );
                if (!const {
                  'crypto_scope_head_missing',
                  'crypto_migration_required',
                  'crypto_device_keys_pending',
                }.contains(error.code)) {
                  rethrow;
                }
                _checkEpoch(epoch);
                _lastError ??= const CollaborationException(
                  'crypto_reconciliation_required',
                );
              }
            }
          }
        }

        late List<SharedScope> contentScopes, financeScopes;
        Future<void> readMetadataAndPrepareCursors() async {
          await readMetadata();
          contentScopes = scopes
              .where((s) => changes == null || changes.content(s.id))
              .toList();
          financeScopes = scopes
              .where((s) => changes == null || changes.finance(s.id))
              .toList();
          syncDiagnostics?.record(
            CollaborationSyncDiagnosticKind.selectedWork,
            scopeCount: {...contentScopes, ...financeScopes}.length,
            contentScopeCount: contentScopes.length,
            financeScopeCount: financeScopes.length,
          );
          await _prepareCryptoProjectionCursors(
            session,
            epoch,
            {...contentScopes, ...financeScopes}.toList(),
          );
        }

        final metadataReader = cryptoRouter;
        if (metadataReader is CryptoVerifiedReadGroupContext) {
          await (metadataReader as CryptoVerifiedReadGroupContext)
              .withVerifiedReads(
                session: session,
                read: readMetadataAndPrepareCursors,
              );
        } else {
          await readMetadataAndPrepareCursors();
        }
        if (_financeSupported) {
          failureStage = SyncFailureStage.financePolicy;
          await _pushFinanceDependencies(session, epoch, financeScopes);
        }
        failureStage = SyncFailureStage.upload;
        // Push first, retaining dirty candidates when subsequent pulls arrive.
        while (true) {
          _checkEpoch(epoch);
          await _renewLease(partition);
          final pending = await database.rows(
            r"SELECT o.* FROM outbox o LEFT JOIN personal_workspaces w ON w.partition=o.partition AND w.scope_id=o.scope_id WHERE o.partition=? AND o.state='pending' AND NOT EXISTS(SELECT 1 FROM local_meta m WHERE m.name='scope_reconciliation:'||o.partition||':'||o.scope_id) AND (?=1 OR EXISTS(SELECT 1 FROM scopes m WHERE m.partition=o.partition AND m.id=o.scope_id AND json_extract(m.data,'$.kind')='personal')) AND EXISTS(SELECT 1 FROM scopes s WHERE s.partition=o.partition AND s.id=o.scope_id AND COALESCE(json_extract(s.data,'$.archived'),0)=0) AND (w.id IS NULL OR (w.enabled=1 AND w.paused=0)) AND NOT(json_extract(o.request,'$.type')='project' AND json_extract(o.request,'$.deleted')=1 AND EXISTS(SELECT 1 FROM finance_records f JOIN finance_outbox q ON q.partition=f.partition AND q.scope_id=f.scope_id AND q.record_id=f.id WHERE f.partition=o.partition AND f.scope_id=o.scope_id AND (json_extract(f.remote,'$.payload.projectId')=o.record_id OR json_extract(q.request,'$.payload.projectId')=o.record_id))) ORDER BY o.sequence LIMIT 1",
            [partition, _sharedUploadsAllowed ? 1 : 0],
          );
          if (pending.isEmpty) break;
          final op = pending.first, scopeId = op['scope_id'] as String;
          failureScopeId = scopeId;
          final pairKey = 'task_cost_pair:$partition:${op['op_id']}';
          final pairs = await database.rows(
            'SELECT value FROM local_meta WHERE name=?',
            [pairKey],
          );
          Map<String, dynamic>? financeOp;
          int? financeGeneration;
          if (pairs.isNotEmpty) {
            final partner = await database.rows(
              'SELECT * FROM finance_outbox WHERE partition=? AND scope_id=? AND op_id=?',
              [partition, scopeId, pairs.single['value']],
            );
            if (partner.isEmpty) {
              throw const CollaborationException('invalid_response');
            }
            financeOp = partner.single;
            if (financeOp['state'] != 'pending') {
              await database.execute(
                "UPDATE outbox SET state='blocked' WHERE partition=? AND op_id=?",
                [partition, op['op_id']],
              );
              continue;
            }
            financeGeneration = await _financeAccessGeneration(
              partition,
              scopeId,
            );
          }
          final financePair = financeOp;
          try {
            if ((op['wire_version'] as int) > _recordContractVersion) {
              throw const CollaborationException('client_upgrade_required');
            }
            if (financePair != null &&
                (_recordContractVersion < 3 ||
                    _financeContractVersion < 2 ||
                    (financePair['wire_version'] as int? ?? 1) >
                        _financeContractVersion)) {
              throw const CollaborationException('unsupported_version');
            }
            if (financePair != null) {
              await _pushFinancePredecessors(
                session,
                epoch,
                scopeId,
                financePair['record_id'] as String,
                financePair['sequence'] as int,
              );
              financeGeneration = await _financeAccessGeneration(
                partition,
                scopeId,
              );
            }
            final ideaRequest = CollaborationRepository._map(op['request']);
            if (ideaRequest['type'] == 'idea' &&
                ideaRequest['payload'] != null &&
                ideaRequest['deleted'] != true) {
              await _uploadIdeaAssets(
                session,
                epoch,
                scopeId,
                IdeaBoard.fromJson(
                  Map<String, dynamic>.from(ideaRequest['payload'] as Map),
                ),
              );
            }
            final applied = await _callSession(
              session,
              epoch,
              financePair != null
                  ? (_recordContractVersion >= 6
                        ? 'sync6.pushTaskWithCost'
                        : _recordContractVersion >= 5
                        ? 'sync5.pushTaskWithCost'
                        : _recordContractVersion >= 4
                        ? 'sync4.pushTaskWithCost'
                        : 'sync3.pushTaskWithCost')
                  : (_recordContractVersion >= 6
                        ? 'sync6.push'
                        : _recordContractVersion >= 5
                        ? 'sync5.push'
                        : _recordContractVersion >= 4
                        ? 'sync4.push'
                        : _recordContractVersion >= 3
                        ? 'sync3.push'
                        : (op['wire_version'] == 2
                              ? 'sync2.push'
                              : 'sync.push')),
              {
                'scopeId': scopeId,
                if (_recordContractVersion >= 3)
                  'operationContractVersion': op['wire_version'],
                'operation': CollaborationRepository._map(op['request']),
                if (financePair != null)
                  'financeOperation': CollaborationRepository._map(
                    financePair['request'],
                  ),
                if (financePair != null)
                  'financeOperationContractVersion':
                      financePair['wire_version'] ?? 2,
              },
            );
            final canonical = _canonical(
              applied['record'],
              personal: await _isPersonalScope(partition, scopeId),
            );
            if (applied['status'] != 'applied' ||
                canonical['id'] != op['record_id']) {
              throw const CollaborationException('invalid_response');
            }
            final financeCanonical = financePair == null
                ? null
                : _financeCanonical(
                    (applied['finance'] as Map<String, dynamic>)['record'],
                  );
            if (financeCanonical != null &&
                financeCanonical['id'] != financePair!['record_id']) {
              throw const CollaborationException('invalid_response');
            }
            await database.transaction(() async {
              _checkEpoch(epoch);
              await _validLease(partition);
              _checkEpoch(epoch);
              await database.execute(
                'DELETE FROM outbox WHERE op_id=? AND partition=?',
                [op['op_id'], partition],
              );
              await database.execute('DELETE FROM local_meta WHERE name=?', [
                'idea_op_base:$partition:${op['op_id']}',
              ]);
              await database.execute('DELETE FROM local_meta WHERE name=?', [
                'record_op_base:$partition:${op['op_id']}',
              ]);
              if (financePair != null) {
                if (financeGeneration !=
                        await _financeAccessGeneration(partition, scopeId) ||
                    !(await _cachedFinancePolicy(
                      partition,
                      scopeId,
                    )).canWrite) {
                  throw const CollaborationException('finance_forbidden');
                }
                await database.execute(
                  'DELETE FROM finance_outbox WHERE partition=? AND op_id=?',
                  [partition, financePair['op_id']],
                );
                await database.execute('DELETE FROM local_meta WHERE name=?', [
                  pairKey,
                ]);
                await _applyFinanceRemote(
                  partition,
                  scopeId,
                  financeCanonical!,
                );
              }
              await _applyRemote(
                partition,
                scopeId,
                canonical,
                acknowledgedOperation: CollaborationRepository._map(
                  op['request'],
                ),
              );
              if (applied['scope'] is Map<String, dynamic>) {
                final updatedScope = SharedScope.fromJson(
                  applied['scope'] as Map<String, dynamic>,
                );
                if (updatedScope.id != scopeId) {
                  throw const CollaborationException('invalid_response');
                }
                await _upsertScope(partition, updatedScope);
              }
            });
          } on CollaborationApiException catch (error) {
            _checkEpoch(epoch);
            if ((financePair != null &&
                    !const {
                      'policy_acceptance_required',
                      'moderation_upgrade_required',
                      'finance_forbidden',
                      'permission_revoked',
                      'auth_required',
                      'device_revoked',
                      'rate_limited',
                      'feature_disabled',
                    }.contains(error.code)) ||
                error.code == 'conflict' ||
                const {
                  'parent_missing',
                  'live_children',
                  'validation_error',
                  'invalid_payload',
                  'created_at_immutable',
                  'record_deleted',
                  'client_upgrade_required',
                  'assignee_not_member',
                  'invalid_date_range',
                  'person_missing',
                  'person_archived',
                  'project_archived',
                  'task_cost_change_requires_finance',
                }.contains(error.code)) {
              final canonical = error.details['serverRecord'] == null
                  ? null
                  : _canonical(
                      error.details['serverRecord'],
                      personal: await _isPersonalScope(partition, scopeId),
                    );
              if (error.code == 'conflict' &&
                  canonical != null &&
                  await _rebaseIdeaConflict(
                    partition,
                    scopeId,
                    op,
                    canonical,
                    epoch,
                  )) {
                continue;
              }
              if (error.code != 'conflict') capture(error);
              await database.transaction(() async {
                _checkEpoch(epoch);
                await _validLease(partition);
                _checkEpoch(epoch);
                if (financePair != null) {
                  await database.execute(
                    "UPDATE finance_outbox SET state='conflict' WHERE partition=? AND scope_id=? AND record_id=?",
                    [partition, scopeId, financePair['record_id']],
                  );
                  final financial = error.details['financeRecord'];
                  await database.execute(
                    'INSERT OR REPLACE INTO finance_conflicts(id,partition,scope_id,record_id,type,reason,remote) VALUES(?,?,?,?,?,?,?)',
                    [
                      financePair['op_id'],
                      partition,
                      scopeId,
                      financePair['record_id'],
                      CollaborationRepository._map(
                        financePair['request'],
                      )['type'],
                      error.code,
                      financial == null
                          ? null
                          : jsonEncode(_financeCanonical(financial)),
                    ],
                  );
                }
                await _persistRecordConflict(
                  partition,
                  scopeId,
                  op,
                  canonical?['deleted'] == true ? 'record_deleted' : error.code,
                  canonical,
                );
              });
            } else if (financePair != null &&
                error.code == 'finance_forbidden') {
              capture(error);
              await database.transaction(() async {
                _checkEpoch(epoch);
                await _storeFinancePolicy(
                  partition,
                  scopeId,
                  const SharedFinancePolicy(),
                );
                await database.execute(
                  "UPDATE finance_outbox SET state='blocked' WHERE partition=? AND op_id=?",
                  [partition, financePair['op_id']],
                );
                await database.execute(
                  "UPDATE outbox SET state='blocked' WHERE partition=? AND op_id=?",
                  [partition, op['op_id']],
                );
              });
            } else if ((error.code == 'permission_revoked' ||
                error.code == 'scope_deleted')) {
              capture(error);
              await _blockScope(partition, scopeId, epoch);
            } else {
              rethrow;
            }
          }
        }
        failureStage = SyncFailureStage.download;
        failureScopeId = null;
        for (final scope in contentScopes) {
          failureScopeId = scope.id;
          if (!await _privateScopeAllowed(partition, scope)) continue;
          var more = true;
          while (more) {
            _checkEpoch(epoch);
            await _renewLease(partition);
            final rows = await database.rows(
              'SELECT cursor FROM scopes WHERE partition=? AND id=?',
              [partition, scope.id],
            );
            final cursor = rows.first['cursor'] as int;
            try {
              final pulled = await _callSession(
                session,
                epoch,
                _recordContractVersion >= 6
                    ? 'sync6.pull'
                    : _recordContractVersion >= 5
                    ? 'sync5.pull'
                    : _recordContractVersion >= 4
                    ? 'sync4.pull'
                    : _recordContractVersion >= 3
                    ? 'sync3.pull'
                    : (_recordContractVersion >= 2
                          ? 'sync2.pull'
                          : 'sync.pull'),
                {'scopeId': scope.id, 'cursor': cursor, 'limit': 100},
              );
              final next = readInt(pulled, 'cursor');
              more = pulled['hasMore'] == true;
              if (next < cursor || (more && next == cursor)) {
                throw const CollaborationException('invalid_response');
              }
              final canonical = (pulled['records'] as List)
                  .map(
                    (r) => _canonical(
                      r,
                      personal: scope.kind == SharedScopeKind.personal,
                    ),
                  )
                  .toList();
              await database.transaction(() async {
                _checkEpoch(epoch);
                await _validLease(partition);
                _checkEpoch(epoch);
                for (final record in canonical) {
                  await _applyRemote(partition, scope.id, record);
                }
                await database.execute(
                  'UPDATE scopes SET cursor=? WHERE partition=? AND id=?',
                  [next, partition, scope.id],
                );
              });
              _receivedSyncPage(
                epoch,
                finance: false,
                records: canonical.length,
              );
            } on CryptoAuthorityPending catch (error) {
              _checkEpoch(epoch);
              capture(error);
              _lastError ??= const CollaborationException(
                'crypto_reconciliation_required',
              );
              more = false;
            } on CollaborationApiException catch (error) {
              if (const {
                'crypto_scope_head_missing',
                'crypto_migration_required',
                'crypto_device_keys_pending',
              }.contains(error.code)) {
                _checkEpoch(epoch);
                capture(error);
                _lastError ??= const CollaborationException(
                  'crypto_reconciliation_required',
                );
                more = false;
              } else if ((error.code == 'permission_revoked' ||
                  error.code == 'scope_deleted')) {
                await _blockScope(partition, scope.id, epoch);
                more = false;
              } else {
                rethrow;
              }
            }
          }
        }
        failureScopeId = null;
        await _mergeVerifiedRecordConflicts(session, epoch);
        if (_recordContractVersion >= 5) {
          for (final scope in contentScopes) {
            failureScopeId = scope.id;
            if (!await _privateScopeAllowed(partition, scope)) continue;
            for (final row in await database.rows(
              "SELECT payload FROM records WHERE partition=? AND scope_id=? AND type='idea' AND deleted=0",
              [partition, scope.id],
            )) {
              await downloadIdeaAssets(
                scope.id,
                IdeaBoard.fromJson(
                  CollaborationRepository._map(row['payload']),
                ),
              );
            }
            for (final row in await database.rows(
              "SELECT remote FROM conflicts WHERE partition=? AND scope_id=? AND type='idea' AND remote IS NOT NULL",
              [partition, scope.id],
            )) {
              final canonical = CollaborationRepository._map(row['remote']);
              if (canonical['deleted'] == true ||
                  canonical['payload'] == null) {
                continue;
              }
              await downloadIdeaAssets(
                scope.id,
                IdeaBoard.fromJson(
                  Map<String, dynamic>.from(canonical['payload'] as Map),
                ),
              );
            }
          }
        }
        failureScopeId = null;
        if (_financeSupported) {
          failureStage = SyncFailureStage.financePolicy;
          final dependencies = cryptoRouter;
          if (changes != null &&
              dependencies is CryptoTaskDerivationDependencies) {
            for (final scope in contentScopes.where(
              (s) => !financeScopes.any((f) => f.id == s.id),
            )) {
              if (!await _privateScopeAllowed(partition, scope)) continue;
              await _renewLease(partition);
              if (await (dependencies as CryptoTaskDerivationDependencies)
                  .needsFinanceForTaskDerivations(
                    session: session,
                    scopeId: scope.id,
                  )) {
                financeScopes.add(scope);
                changes.include(scope.id, 'finance');
              }
            }
          }
          await _syncFinance(
            session,
            epoch,
            financeScopes,
            availableScopes: scopes,
            changes: changes,
          );
        }
        failureStage = SyncFailureStage.notifications;
        failureScopeId = null;
        var notificationCommandAttempted = false;
        if (_inboxSupported && (changes == null || changes.inbox)) {
          await _syncInbox(session, epoch);
          notificationCommandAttempted = await _syncCommands(session, epoch);
          if (notificationCommandAttempted) {
            await _syncInbox(session, epoch);
          }
        }
        if (_inboxSupported &&
            (changes == null ||
                changes.notificationConfiguration ||
                notificationCommandAttempted)) {
          await _syncNotificationConfiguration(session, epoch, scopes);
        }
        failureStage = SyncFailureStage.recordPolicy;
        final upgrade = cryptoRouter;
        if (upgrade is CryptoRecordPolicyUpgrade) {
          for (final scope in scopes.where(
            (s) =>
                changes == null ||
                changes.access ||
                changes.scopes.containsKey(s.id),
          )) {
            failureScopeId = scope.id;
            if (!await _privateScopeAllowed(partition, scope)) continue;
            try {
              await _renewLease(partition);
              await (upgrade as CryptoRecordPolicyUpgrade).ensureRecordPolicy(
                session: session,
                scopeId: scope.id,
              );
            } on CryptoAuthorityPending catch (error) {
              _checkEpoch(epoch);
              // A non-owner waits for the owner without blocking content or
              // losing its verified domain checkpoints/immutable pending work.
              if (!const {
                'crypto_record_policy_owner_pending',
                'crypto_record_policy_existing_scope_upgrade_pending',
              }.contains(error.reason)) {
                capture(error);
                _lastError ??= const CollaborationException(
                  'crypto_reconciliation_required',
                );
              }
            }
          }
        }
        failureScopeId = null;
        failureStage = SyncFailureStage.moderation;
        _checkEpoch(epoch);
        if (!_sharedUploadsAllowed &&
            (await database.rows(
              "SELECT 1 FROM outbox o JOIN scopes s ON s.partition=o.partition AND s.id=o.scope_id WHERE o.partition=? AND json_extract(s.data,'\$.kind')!='personal' UNION ALL SELECT 1 FROM finance_outbox o JOIN scopes s ON s.partition=o.partition AND s.id=o.scope_id WHERE o.partition=? AND json_extract(s.data,'\$.kind')!='personal' UNION ALL SELECT 1 FROM commands c JOIN scopes s ON s.partition=c.partition AND s.id=json_extract(c.params,'\$.scopeId') WHERE c.partition=? AND c.operation='reminders.put' AND json_extract(s.data,'\$.kind')!='personal' UNION ALL SELECT 1 FROM linked_payment_intents i JOIN scopes s ON s.partition=json_extract(i.data,'\$.partition') AND s.id=json_extract(i.data,'\$.source.space.id') WHERE s.partition=? AND i.state='pending' AND json_extract(i.data,'\$.operation')!='finance3.paymentProject' AND json_extract(s.data,'\$.kind')!='personal' LIMIT 1",
              [partition, partition, partition, partition],
            )).isNotEmpty) {
          final policyError = CollaborationException(
            _moderationSupported
                ? 'policy_acceptance_required'
                : 'moderation_upgrade_required',
          );
          capture(policyError);
          _lastError ??= CollaborationException(
            _moderationSupported
                ? 'policy_acceptance_required'
                : 'moderation_upgrade_required',
          );
        }
        if (retainedFailures.isNotEmpty) {
          // Ordinary work may settle one original request while another stays
          // held. Recompute categories instead of attributing its old guard to
          // the neighbouring request. No second receipt lookup is needed.
          final debt = (await database.rows(
            "SELECT EXISTS(SELECT 1 FROM crypto_outbox WHERE partition=? AND ${cryptoActiveOutboxPredicate()} AND state='blocked') AS crypto, EXISTS(SELECT 1 FROM linked_payment_intents WHERE (json_extract(data,'\$.partition')=? OR json_extract(data,'\$.partition') IS NULL) AND state='quarantine') AS payment",
            [partition, partition],
          )).single;
          _checkEpoch(epoch);
          final heldDetails = debt['crypto'] == 1
              ? await _heldDiagnostics(partition, epoch)
              : null;
          _checkEpoch(epoch);
          _syncFailures.removeWhere(_heldReceiptFailures.contains);
          _heldReceiptFailures.clear();
          for (final reason in [
            if (debt['crypto'] == 1) 'crypto_command_receipt_pending',
            if (debt['payment'] == 1) 'crypto_payment_quarantined',
          ]) {
            final error = CollaborationException(reason);
            _captureSyncFailure(
              error,
              epoch: epoch,
              stage: SyncFailureStage.preflight,
              heldDiagnostics: reason == 'crypto_command_receipt_pending'
                  ? heldDetails
                  : null,
            );
            _heldReceiptFailures.add(_syncFailures.last);
            if (_lastError == null) {
              _lastError = error;
              _heldReceiptError = error;
            }
          }
        }
        completed = true;
      } on CryptoAuthorityPending catch (error) {
        capture(error);
        if (epoch == _epoch) {
          _lastError = const CollaborationException(
            'crypto_reconciliation_required',
          );
        }
      } on CollaborationException catch (error) {
        capture(error);
        if (epoch == _epoch) _lastError = error;
      } catch (error) {
        capture(error);
        if (epoch == _epoch) {
          _lastError = const CollaborationException('invalid_response');
        }
      } finally {
        try {
          if (leaseClaimed) {
            await database.execute(
              'DELETE FROM sync_leases WHERE partition=? AND owner=?',
              [session.profile.partition, _leaseOwner],
            );
          }
        } catch (error) {
          _captureSyncFailure(
            error,
            epoch: epoch,
            stage: SyncFailureStage.completion,
          );
          completed = false;
          if (epoch == _epoch) {
            _lastError = error is CollaborationException
                ? error
                : const CollaborationException('invalid_response');
          }
          rethrow;
        } finally {
          _syncing = false;
          _syncEpoch = null;
          if (resumePayments &&
              (!completed || epoch != _epoch) &&
              _fullSyncEpoch == epoch) {
            _fullSyncEpoch = null;
          }
          try {
            await refreshLocal(
              scopeIds: changes == null || changes.access
                  ? null
                  : changes.scopes.keys.toSet(),
            );
          } catch (error) {
            _captureSyncFailure(
              error,
              epoch: epoch,
              stage: SyncFailureStage.localProjection,
            );
            if (resumePayments && _fullSyncEpoch == epoch) {
              _fullSyncEpoch = null;
            }
            rethrow;
          } finally {
            done.complete();
          }
        }
      }
      if (resumePayments && epoch == _epoch && _lastError == null) {
        try {
          await LinkedPaymentsRepository(
            database,
            collaboration: this,
          ).resumePending();
        } on CollaborationException catch (error) {
          _captureSyncFailure(
            error,
            epoch: epoch,
            stage: SyncFailureStage.linkedPayments,
          );
          if (epoch == _epoch) _lastError = error;
        } catch (error) {
          _captureSyncFailure(
            error,
            epoch: epoch,
            stage: SyncFailureStage.linkedPayments,
          );
          if (epoch == _epoch) {
            _lastError = const CollaborationException('invalid_response');
          }
        }
      }
      if (resumePayments && epoch == _epoch && !_closed) {
        final previousSuccess = _lastSuccessfulSyncAt;
        if (completed && _lastError == null) {
          final local = await _readSyncStatusLocalEvidence(
            partition,
            includeHeldReceiptRefresh: changes != null,
          );
          _checkEpoch(epoch);
          if (!local.business &&
              !local.unresolved &&
              !local.reconciliation &&
              !state.sessionInvalid &&
              !state.deletionPending &&
              !_financeStatusRequiresRefresh &&
              state.conflicts.isEmpty &&
              state.financeConflicts.isEmpty) {
            _lastSuccessfulSyncAt = clock().toUtc();
            _verifiedSyncCompletionSequence = completionSequence;
          }
        }
        if (_fullSyncEpoch == epoch) _fullSyncEpoch = null;
        try {
          await refreshLocal(
            scopeIds: changes == null || changes.access
                ? null
                : changes.scopes.keys.toSet(),
          );
        } catch (error) {
          _captureSyncFailure(
            error,
            epoch: epoch,
            stage: SyncFailureStage.localProjection,
          );
          if (epoch == _epoch) {
            _lastSuccessfulSyncAt = previousSuccess;
            _lastError = error is CollaborationException
                ? error
                : const CollaborationException('invalid_response');
          }
          rethrow;
        }
      }
    } catch (error) {
      capture(error);
      completed = false;
      if (epoch == _epoch) {
        _lastError = error is CollaborationException
            ? error
            : const CollaborationException('invalid_response');
      }
      rethrow;
    } finally {
      try {
        if (resumePayments && leaseClaimed && epoch == _epoch && !_closed) {
          CollaborationSyncWork work;
          try {
            work = await syncWork();
          } catch (error) {
            _captureSyncFailure(
              error,
              epoch: epoch,
              stage: SyncFailureStage.completion,
            );
            completed = false;
            work = const CollaborationSyncWork(
              'bookkeeping_failed',
              unresolved: true,
            );
            if (epoch == _epoch) {
              _lastSuccessfulSyncAt = previousFullSuccess;
              _lastError = error is CollaborationException
                  ? error
                  : const CollaborationException('invalid_response');
              try {
                await refreshLocal(
                  scopeIds: changes == null || changes.access
                      ? null
                      : changes.scopes.keys.toSet(),
                );
              } catch (_) {
                // The completion still reports failure if local storage cannot
                // render its status; it must never advertise drained success.
              }
            }
          }
          final error = completed
              ? _lastError
              : (_lastError ??
                    const CollaborationException('invalid_response'));
          final at = clock().toUtc();
          final retry =
              error is CollaborationApiException && error.code == 'rate_limited'
              ? error.details['retryAfter']
              : null;
          if (retry is int && retry >= 1 && retry <= 86400) {
            final minimum = at.add(Duration(seconds: retry));
            if (_automaticSyncRetryIdentity != completionIdentity ||
                _automaticSyncRetryAt == null ||
                minimum.isAfter(_automaticSyncRetryAt!)) {
              _automaticSyncRetryAt = minimum;
              _automaticSyncRetryIdentity = completionIdentity;
            }
          }
          await _rememberSuccessfulSync(epoch, at, work, error);
          if (epoch == _epoch &&
              !_closed &&
              completionSequence > (lastSyncCompletion?.sequence ?? 0)) {
            lastSyncCompletion = CollaborationSyncCompletion(
              sequence: completionSequence,
              identity: completionIdentity,
              at: at,
              work: work,
              error: error,
              retryAt: _automaticSyncRetryIdentity == completionIdentity
                  ? _automaticSyncRetryAt
                  : null,
            );
            _syncCompletions.add(lastSyncCompletion!);
          }
        }
      } finally {
        if (resumePayments && _fullAttemptEpoch == epoch) {
          _fullAttemptEpoch = null;
        }
      }
    }
  }

  Future<void> _reconcileTerminalTaskConflicts(
    DeviceSession session,
    int epoch,
  ) async {
    final router = cryptoRouter;
    if (router is! CryptoTerminalTaskConflicts &&
        router is! CryptoTerminalRecordConflicts)
      return;
    final partition = session.profile.partition;
    final candidates = await database.rows(
      "SELECT o.* FROM outbox o WHERE o.partition=? AND o.state='pending' "
      "AND json_extract(o.request,'\$.type') IN ('task','project','event','shoppingList','shoppingItem','householdPerson') AND o.wire_version=6 "
      "AND NOT EXISTS(SELECT 1 FROM local_meta m WHERE m.name='task_cost_pair:'||o.partition||':'||o.op_id) "
      'ORDER BY o.sequence LIMIT 32',
      [partition],
    );
    for (final row in candidates) {
      _checkEpoch(epoch);
      await _validLease(partition);
      final operation = CollaborationRepository._map(row['request']);
      if (operation['opId'] != row['op_id'] ||
          (operation['recordId'] ?? operation['id']) != row['record_id']) {
        throw const FormatException('crypto_task_conflict_binding');
      }
      final rejected = router is CryptoTerminalRecordConflicts
          ? await (router as CryptoTerminalRecordConflicts)
                .hasTerminalRecordConflict(
                  session: session,
                  scopeId: row['scope_id'] as String,
                  operation: operation,
                )
          : operation['type'] == 'task' &&
                await (router as CryptoTerminalTaskConflicts)
                    .hasTerminalTaskConflict(
                      session: session,
                      scopeId: row['scope_id'] as String,
                      operation: operation,
                    );
      if (!rejected) continue;
      await database.transaction(() async {
        _checkEpoch(epoch);
        await _validLease(partition);
        final current = await database.rows(
          'SELECT state,request,scope_id,record_id,sequence,wire_version FROM outbox WHERE partition=? AND op_id=?',
          [partition, row['op_id']],
        );
        if (current.length != 1 ||
            current.single['state'] != 'pending' ||
            current.single['request'] != row['request'] ||
            current.single['scope_id'] != row['scope_id'] ||
            current.single['record_id'] != row['record_id'] ||
            current.single['sequence'] != row['sequence'] ||
            current.single['wire_version'] != row['wire_version'] ||
            (await database.rows('SELECT 1 FROM local_meta WHERE name=?', [
              'task_cost_pair:$partition:${row['op_id']}',
            ])).isNotEmpty) {
          return;
        }
        _checkEpoch(epoch);
        await _persistRecordConflict(
          partition,
          row['scope_id'] as String,
          row,
          'conflict',
          null,
          exactOperation: true,
        );
      });
    }
  }

  /// Caller owns the epoch/lease-checked transaction and retains original bytes.
  Future<void> _persistRecordConflict(
    String partition,
    String scopeId,
    Map<String, dynamic> operation,
    String reason,
    Map<String, dynamic>? canonical, {
    bool exactOperation = false,
  }) async {
    await database.execute(
      "UPDATE outbox SET state='conflict' WHERE partition=? AND scope_id=? AND record_id=?"
      '${exactOperation ? ' AND op_id=?' : ''}',
      [
        partition,
        scopeId,
        operation['record_id'],
        if (exactOperation) operation['op_id'],
      ],
    );
    await database.execute(
      'INSERT OR REPLACE INTO conflicts(id,partition,scope_id,record_id,type,reason,remote) VALUES(?,?,?,?,?,?,?)',
      [
        operation['op_id'],
        partition,
        scopeId,
        operation['record_id'],
        CollaborationRepository._map(operation['request'])['type'],
        reason,
        canonical == null ? null : jsonEncode(canonical),
      ],
    );
  }

  Map<String, dynamic> _canonical(Object? value, {bool personal = false}) {
    if (value is! Map<String, dynamic> ||
        !isSharedUuid(value['id']) ||
        value['revision'] is! int ||
        (value['revision'] as int) < 1 ||
        value['deleted'] is! bool ||
        value['type'] is! String) {
      throw const CollaborationException('invalid_response');
    }
    final type = SharedRecordType.values.byName(value['type'] as String);
    if (value['deleted'] == true) {
      if (value['payload'] != null) {
        throw const CollaborationException('invalid_response');
      }
    } else {
      if (value['payload'] is! Map<String, dynamic>) {
        throw const CollaborationException('invalid_response');
      }
      validateSharedPayload(
        type,
        value['payload'] as Map<String, dynamic>,
        personal: personal,
      );
      final json = {
        ...normalizeSharedPayloadDates(
          value['payload'] as Map<String, dynamic>,
        ),
        'id': value['id'],
        'revision': value['revision'],
      };
      switch (type) {
        case SharedRecordType.idea:
          if ((value['payload'] as Map)['id'] != value['id']) {
            throw const CollaborationException('invalid_response');
          }
          IdeaBoard.fromJson(json);
        case SharedRecordType.garden:
          if ((value['payload'] as Map)['id'] != value['id']) {
            throw const CollaborationException('invalid_response');
          }
          Garden.fromJson(json);
        case SharedRecordType.householdPerson:
          HouseholdPerson.fromJson(json);
        case SharedRecordType.event:
          SharedEvent.fromJson(json);
        case SharedRecordType.project:
          LocalProject.fromJson(json);
        case SharedRecordType.task:
          LocalTask.fromJson(json);
        case SharedRecordType.shoppingList:
          LocalShoppingList.fromJson(json);
        case SharedRecordType.shoppingItem:
          LocalShoppingItem.fromJson(json);
      }
    }
    return value;
  }

  Future<void> _applyRemote(
    String partition,
    String scope,
    Map<String, dynamic> canonical, {
    Map<String, dynamic>? acknowledgedOperation,
  }) async {
    final id = canonical['id'];
    final old = await database.rows(
      'SELECT * FROM records WHERE partition=? AND scope_id=? AND id=?',
      [partition, scope, id],
    );
    await database.execute(
      r"UPDATE conflicts SET remote=? WHERE partition=? AND scope_id=? AND record_id=? AND (remote IS NULL OR json_extract(remote,'$.revision') <= ?)",
      [jsonEncode(canonical), partition, scope, id, canonical['revision']],
    );
    if (old.isNotEmpty && old.first['type'] != canonical['type']) {
      throw const CollaborationException('invalid_response');
    }
    final queued = await database.rows(
      'SELECT op_id FROM outbox WHERE partition=? AND scope_id=? AND record_id=?',
      [partition, scope, id],
    );
    final preserve = queued.isNotEmpty;
    if (old.isNotEmpty &&
        (old.first['server_revision'] as int) >=
            (canonical['revision'] as int)) {
      if (preserve || old.first['remote'] == null) return;
      // A lost ACK may be replayed after a newer canonical was pulled while
      // blocked. Once the last draft is acknowledged, materialize that newest
      // canonical rather than leaving an old candidate behind a passed cursor.
      canonical = _canonical(
        CollaborationRepository._map(old.first['remote']),
        personal: await _isPersonalScope(partition, scope),
      );
      final payload = canonical['payload'] == null
          ? null
          : jsonEncode(canonical['payload']);
      if (old.first['payload'] == payload &&
          old.first['deleted'] == (canonical['deleted'] == true ? 1 : 0)) {
        return;
      }
    }
    // A second garden editor can already be open when the first Save is
    // acknowledged. That ACK is transport bookkeeping, not a newer garden, but
    // only if it proves this exact immutable operation and still-visible copy.
    // Pulls, deletions/restores, later canonicals and changed payloads retain
    // the normal revision advance and therefore invalidate stale editors.
    final ack = acknowledgedOperation;
    final unchangedOwnGardenAck =
        !preserve &&
        old.isNotEmpty &&
        canonical['type'] == 'garden' &&
        old.first['type'] == 'garden' &&
        canonical['deleted'] == false &&
        old.first['deleted'] == 0 &&
        ack?['type'] == 'garden' &&
        ack?['recordId'] == id &&
        ack?['deleted'] == false &&
        ack?['expectedRevision'] is int &&
        old.first['server_revision'] == ack!['expectedRevision'] &&
        canonical['revision'] == (ack['expectedRevision'] as int) + 1 &&
        _session?.profile.partition == partition &&
        canonical['updatedByAccountId'] == _session?.profile.accountId &&
        ack['payload'] is Map &&
        canonical['payload'] is Map &&
        old.first['payload'] != null &&
        CryptoBusinessJson.canonical(ack['payload']) ==
            CryptoBusinessJson.canonical(canonical['payload']) &&
        CryptoBusinessJson.canonical(ack['payload']) ==
            CryptoBusinessJson.canonical(
              CollaborationRepository._map(old.first['payload']),
            );
    await _reconcileLocalReminders(
      partition,
      scope,
      canonical['type'] as String,
      id as String,
      old.isEmpty || old.first['payload'] == null
          ? null
          : CollaborationRepository._map(old.first['payload']),
      canonical['payload'] as Map<String, dynamic>?,
      canonical['deleted'] == true,
    );
    await database.execute(
      'INSERT INTO records(partition,scope_id,id,type,local_revision,server_revision,payload,deleted,remote) VALUES(?,?,?,?,?,?,?,?,?) ON CONFLICT(partition,scope_id,id) DO UPDATE SET local_revision=excluded.local_revision,server_revision=excluded.server_revision,payload=excluded.payload,deleted=excluded.deleted,remote=excluded.remote',
      [
        partition,
        scope,
        id,
        canonical['type'],
        preserve || unchangedOwnGardenAck
            ? old.first['local_revision']
            : ((old.isEmpty ? 0 : old.first['local_revision'] as int) + 1),
        canonical['revision'],
        preserve
            ? old.first['payload']
            : (canonical['payload'] == null
                  ? null
                  : jsonEncode(canonical['payload'])),
        preserve
            ? old.first['deleted']
            : (canonical['deleted'] == true ? 1 : 0),
        jsonEncode(canonical),
      ],
    );
    if (await _activePrivateScope(partition, scope)) {
      await database.touchPersonal();
    }
  }

  Future<void> _blockScope(String partition, String scopeId, int epoch) =>
      database.transaction(() async {
        _checkEpoch(epoch);
        final rows = await database.rows(
          'SELECT data FROM scopes WHERE partition=? AND id=?',
          [partition, scopeId],
        );
        if (rows.isNotEmpty) {
          final scope = SharedScope.fromJson(
            CollaborationRepository._map(rows.first['data']),
          );
          await _upsertScope(
            partition,
            SharedScope.fromJson({...scope.toJson(), 'revoked': true}),
          );
        }
      });
  Future<void> resumeBlockedChanges(String scopeId) async {
    final profile = _requireSession().profile, epoch = _epoch;
    final reply = await _call('scopes.list', {});
    final scope = (reply['scopes'] as List)
        .map((r) => SharedScope.fromJson(r as Map<String, dynamic>))
        .where((r) => r.id == scopeId)
        .firstOrNull;
    if (scope == null || scope.role == SharedRole.viewer) {
      throw const CollaborationException('permission_revoked');
    }
    await database.transaction(() async {
      _checkEpoch(epoch);
      await database.execute(
        'UPDATE scopes SET data=?,blocked=0 WHERE partition=? AND id=?',
        [jsonEncode(scope.toJson()), profile.partition, scopeId],
      );
      await database.execute(
        "UPDATE outbox SET state='pending' WHERE partition=? AND scope_id=? AND state='blocked'",
        [profile.partition, scopeId],
      );
    });
    await refreshLocal();
    await syncNow();
  }

  Future<void> resolveConflict({
    required String conflictId,
    required bool keepLocal,
  }) async {
    // Paired restoration needs a new joint financial review, never half of a
    // restored task/cost. Detect this before either resolver can mutate work.
    if (keepLocal) {
      final p = _requireSession().profile.partition;
      final pair = await database.rows(
        'SELECT 1 FROM local_meta WHERE name=?',
        ['task_cost_pair:$p:$conflictId'],
      );
      if (pair.isNotEmpty) {
        final rows = await database.rows(
          'SELECT remote FROM conflicts WHERE partition=? AND id=?',
          [p, conflictId],
        );
        if (rows.length == 1 &&
            rows.single['remote'] != null &&
            CollaborationRepository._map(rows.single['remote'])['deleted'] ==
                true) {
          throw const CollaborationException(
            'crypto_record_restore_paired_pending',
          );
        }
      }
    }
    if (await _resolvePairedTaskCostConflict(
      conflictId: conflictId,
      keepLocal: keepLocal,
    ))
      return;
    final session = _requireSession(),
        profile = _requireSession().profile,
        epoch = _epoch;
    if (keepLocal) {
      await syncNow();
      _checkEpoch(epoch);
      if (_lastError != null) throw _lastError!;
    }
    Map<String, dynamic>? restoreIntent;
    String? restoreSnapshot;
    if (keepLocal) {
      final conflicts = await database.rows(
        'SELECT * FROM conflicts WHERE partition=? AND id=?',
        [profile.partition, conflictId],
      );
      if (conflicts.length != 1)
        throw const CollaborationException('conflict_missing');
      final conflict = conflicts.single;
      final records = await database.rows(
        'SELECT * FROM records WHERE partition=? AND scope_id=? AND id=?',
        [profile.partition, conflict['scope_id'], conflict['record_id']],
      );
      if (records.length != 1)
        throw const CollaborationException('record_missing');
      final candidate = records.single;
      final remoteValue = candidate['remote'] ?? conflict['remote'];
      if (remoteValue != null &&
          CollaborationRepository._map(remoteValue)['deleted'] == true) {
        if (candidate['payload'] == null || candidate['deleted'] == 1) {
          throw const CollaborationException('record_deleted');
        }
        if (candidate['type'] == 'table') {
          throw const CollaborationException(
            'crypto_record_restore_table_pending',
          );
        }
        final restorePayload = CollaborationRepository._map(
          candidate['payload'],
        );
        final imageIdea =
            candidate['type'] == 'idea' &&
            (restorePayload['elements'] as List? ?? const []).any(
              (element) => element is Map && element['asset'] != null,
            );
        if (imageIdea ||
            utf8.encode(candidate['payload'] as String).length > 90000) {
          throw const CollaborationException(
            'crypto_record_restore_large_blob_pending',
          );
        }
        final router = cryptoRouter;
        if (router is! CryptoRecordRestores) {
          throw const CollaborationException(
            'crypto_record_restore_upgrade_pending',
          );
        }
        final remote = CollaborationRepository._map(remoteValue);
        restoreSnapshot = jsonEncode({
          'record': candidate,
          'conflict': conflict,
        });
        final prepared = await (router as CryptoRecordRestores)
            .prepareRecordRestore(
              session: session,
              scopeId: conflict['scope_id'] as String,
              domain: 'content',
              type: candidate['type'] as String,
              recordId: conflict['record_id'] as String,
              expectedRevision: remote['revision'] as int,
            );
        _checkEpoch(epoch);
        final binding = prepared['recordRestore'];
        const restoreFields = {
          'version',
          'scopeId',
          'domain',
          'type',
          'recordId',
          'expectedRevision',
          'createdByAccountId',
          'recordRestore',
        };
        if (prepared.length != restoreFields.length ||
            !prepared.keys.every(restoreFields.contains) ||
            (prepared['createdByAccountId'] != null &&
                !isSharedUuid(prepared['createdByAccountId'])) ||
            prepared['version'] != 1 ||
            prepared['scopeId'] != conflict['scope_id'] ||
            prepared['domain'] != 'content' ||
            prepared['type'] != candidate['type'] ||
            prepared['recordId'] != conflict['record_id'] ||
            prepared['expectedRevision'] != remote['revision'] ||
            !prepared.containsKey('createdByAccountId') ||
            binding is! Map ||
            binding.length != 3 ||
            binding['version'] != 1 ||
            ![
              binding['tombstoneProofHash'],
              binding['previousLiveProofHash'],
            ].every(
              (v) => v is String && RegExp(r'^[a-f0-9]{64}$').hasMatch(v),
            )) {
          throw const CollaborationException('invalid_response');
        }
        restoreIntent = Map<String, dynamic>.from(prepared);
      }
    }
    await database.transaction(() async {
      _checkEpoch(epoch);
      final rows = await database.rows(
        'SELECT * FROM conflicts WHERE partition=? AND id=?',
        [profile.partition, conflictId],
      );
      if (rows.isEmpty) throw const CollaborationException('conflict_missing');
      final conflict = rows.single,
          scope = conflict['scope_id'] as String,
          id = conflict['record_id'] as String;
      final current = await _storedScope(profile.partition, scope);
      if (current?.canRead != true) {
        throw const CollaborationException('permission_revoked');
      }
      final records = await database.rows(
        'SELECT * FROM records WHERE partition=? AND scope_id=? AND id=?',
        [profile.partition, scope, id],
      );
      if (records.length != 1)
        throw const CollaborationException('record_missing');
      final candidate = records.single,
          remoteValue = candidate['remote'] ?? conflict['remote'];
      final remote = remoteValue == null
          ? null
          : _canonical(
              CollaborationRepository._map(remoteValue),
              personal: await _isPersonalScope(profile.partition, scope),
            );
      if (keepLocal && remote?['deleted'] == true) {
        if (restoreIntent == null ||
            restoreSnapshot !=
                jsonEncode({'record': candidate, 'conflict': conflict})) {
          throw const CollaborationException('stale_edit');
        }
        final exact = await database.rows(
          r"SELECT record_proof_hash FROM crypto_business_records WHERE partition=? AND scope_id=? AND domain='content' AND type=? AND deleted=1 AND json_extract(projection,'$.id')=?",
          [profile.partition, scope, candidate['type'], id],
        );
        if (exact.length != 1 ||
            exact.single['record_proof_hash'] !=
                (restoreIntent!['recordRestore']
                    as Map)['tombstoneProofHash']) {
          throw const CollaborationException('stale_edit');
        }
      }
      if (keepLocal &&
          const {
            'parent_missing',
            'live_children',
          }.contains(conflict['reason']))
        throw const CollaborationException('requires_remote_resolution');
      final payload = candidate['payload'] == null
          ? null
          : CollaborationRepository._map(candidate['payload']);
      if (keepLocal) {
        if (payload != null && remote?['payload'] is Map) {
          for (final entry
              in (remote!['payload'] as Map<String, dynamic>).entries)
            payload.putIfAbsent(entry.key, () => entry.value);
        }
        if (payload != null && _recordContractVersion >= 2) {
          if (candidate['type'] == 'task' || candidate['type'] == 'project') {
            payload.putIfAbsent('startAt', () => null);
            payload.putIfAbsent('endAt', () => null);
          }
          if (_recordContractVersion >= 3)
            addRichPlanningDefaults(payload, candidate['type'] as String);
          if (candidate['type'] == 'task')
            payload.putIfAbsent('assigneeAccountIds', () => <String>[]);
        }
        final onlyCheck =
            candidate['type'] == 'shoppingItem' &&
            remote?['payload'] is Map &&
            payload != null &&
            SharedRecordPermissions.onlyShoppingCheck(
              Map<String, dynamic>.from(remote!['payload'] as Map),
              payload,
            );
        await _writable(
          profile.partition,
          scope,
          allowShoppingCheck: onlyCheck,
          allowRecordPolicy: true,
        );
        await _requireRecordAuthor(
          profile.partition,
          scope,
          candidate['type'] as String,
          id,
          old: {
            ...candidate,
            'remote': remote == null ? null : jsonEncode(remote),
          },
          payload: payload,
          deleted: candidate['deleted'] == 1,
        );
      }
      // A read member can reject their draft, but unknown signed outcomes remain
      // retained until exact terminal reconciliation has made replacement safe.
      await _archiveConflictOperations(session, scope, id);
      _checkEpoch(epoch);
      await database.execute(
        'DELETE FROM outbox WHERE partition=? AND scope_id=? AND record_id=?',
        [profile.partition, scope, id],
      );
      await database.execute(
        'DELETE FROM conflicts WHERE partition=? AND scope_id=? AND record_id=?',
        [profile.partition, scope, id],
      );
      final revision = (remote?['revision'] as int?) ?? 0;
      await database.execute(
        'UPDATE records SET server_revision=?,remote=?,deleted=0 WHERE partition=? AND scope_id=? AND id=?',
        [
          revision,
          remote == null ? null : jsonEncode(remote),
          profile.partition,
          scope,
          id,
        ],
      );
      if (keepLocal) {
        await _put(
          profile.partition,
          scope,
          SharedRecordType.values.byName(candidate['type'] as String),
          id,
          payload,
          deleted: candidate['deleted'] == 1,
          expectedLocalRevision: candidate['local_revision'] as int,
          restoreIntent: restoreIntent,
        );
      } else {
        await database.execute(
          'UPDATE records SET local_revision=local_revision+1,payload=?,deleted=? WHERE partition=? AND scope_id=? AND id=?',
          [
            remote?['payload'] == null ? null : jsonEncode(remote!['payload']),
            remote == null || remote['deleted'] == true ? 1 : 0,
            profile.partition,
            scope,
            id,
          ],
        );
      }
    });
    await refreshLocal();
  }

  /// Recovery export contains no password, OTP, device token or remote base snapshot.
  Future<String> exportUnsentWork() async {
    final session = _requireSession(), epoch = _epoch;
    final partition = session.profile.partition;
    final profiles = await database.rows(
      'SELECT profile FROM accounts WHERE partition=?',
      [partition],
    );
    final ops = await database.rows(
      'SELECT scope_id,record_id,state,request FROM outbox WHERE partition=? ORDER BY sequence',
      [partition],
    );
    final conflicts = await database.rows(
      'SELECT scope_id,record_id,type,reason FROM conflicts WHERE partition=?',
      [partition],
    );
    final commands = await database.rows(
      'SELECT operation,params,state FROM commands WHERE partition=? ORDER BY sequence',
      [partition],
    );
    // This explicit recovery contains only this device's immutable candidates.
    // It intentionally survives loss of read rights; no canonical/base rows or
    // authorization objects enter the document and nothing is resumed here.
    final financial = await database.rows(
      'SELECT scope_id,record_id,state,request FROM finance_outbox WHERE partition=? ORDER BY sequence',
      [partition],
    );
    final ownIdeaDrafts = <Map<String, dynamic>>[];
    final media = <String, Map<String, dynamic>>{};
    Future<void> collectMedia(IdeaBoard board, String workspace) async {
      for (final asset in board.assets) {
        final key = '$workspace:${asset.sha256}';
        if (media.containsKey(key)) continue;
        final rows = await database.rows(
          'SELECT bytes FROM idea_assets WHERE workspace=? AND sha256=?',
          [workspace, asset.sha256],
        );
        if (rows.isEmpty) {
          throw const CollaborationException('idea_asset_missing');
        }
        final bytes = Uint8List.fromList(rows.single['bytes'] as List<int>);
        await verifyIdeaAsset(asset, bytes);
        media[key] = {
          'workspace': workspace,
          'metadata': asset.toJson(),
          'bytes': base64Encode(bytes),
        };
      }
    }

    for (final row in ops) {
      final operation = CollaborationRepository._map(row['request']);
      if (operation['type'] == 'idea' && operation['payload'] != null) {
        await collectMedia(
          IdeaBoard.fromJson(
            CollaborationRepository._map(operation['payload']),
          ),
          'shared:$partition:${row['scope_id']}',
        );
      }
    }
    for (final row in await database.rows(
      'SELECT workspace,id,payload,base FROM idea_drafts WHERE workspace LIKE ? ORDER BY workspace,id',
      ['shared:$partition:%'],
    )) {
      // An unchanged preview of somebody else's downloaded board is not work.
      if (row['payload'] == row['base']) continue;
      final board = IdeaBoard.fromJson(
        CollaborationRepository._map(row['payload']),
      );
      await collectMedia(board, row['workspace'] as String);
      ownIdeaDrafts.add({
        'workspace': row['workspace'],
        'id': row['id'],
        'payload': board.toJson(),
      });
    }
    _checkEpoch(epoch);
    return jsonEncode({
      'format': 'vsakdan-unsent-work',
      'schemaVersion': ownIdeaDrafts.isNotEmpty || media.isNotEmpty ? 2 : 1,
      'account': CollaborationRepository._map(profiles.first['profile']),
      'operations': ops
          .map(
            (r) => {
              'scopeId': r['scope_id'],
              'recordId': r['record_id'],
              'state': r['state'],
              'operation': CollaborationRepository._map(r['request']),
            },
          )
          .toList(),
      'conflicts': conflicts,
      'commands': commands
          .map(
            (r) => {
              'operation': r['operation'],
              'params': CollaborationRepository._map(r['params']),
              'state': r['state'],
            },
          )
          .toList(),
      'financeOperations': financial
          .map(
            (r) => {
              'scopeId': r['scope_id'],
              'recordId': r['record_id'],
              'state': r['state'],
              'operation': CollaborationRepository._map(r['request']),
            },
          )
          .toList(),
      if (ownIdeaDrafts.isNotEmpty || media.isNotEmpty) ...{
        'ideaDrafts': ownIdeaDrafts,
        'ideaAssets': media.values.toList(),
      },
    });
  }
}
