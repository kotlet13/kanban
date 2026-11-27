part of 'collaboration_repository.dart';

extension CollaborationPendingDiagnostics on CollaborationRepository {
  /// Read only on explicit user request, including while a sync is in flight.
  /// This snapshot uses the same partition rules as the displayed pending count.
  Future<List<PendingSyncDiagnostic>> pendingSyncDiagnostics(
    String expectedIdentity,
    AccountSession expectedSession,
  ) async {
    void checkIdentity() {
      final profile = _session?.profile;
      if (_closed ||
          profile == null ||
          expectedIdentity != backgroundSyncIdentity ||
          profile.partition != expectedSession.partition ||
          profile.deviceId != expectedSession.deviceId ||
          state.sessionInvalid ||
          state.deletionPending ||
          !state.localAccessAllowed ||
          !profile.expiresAt.isAfter(clock())) {
        throw const CollaborationException('session_changed');
      }
    }

    checkIdentity();
    final partition = _session!.profile.partition;
    final result = await database.transaction(() async {
      final rows = await database.rows(
        '''SELECT o.operation, a.event,
          CASE WHEN json_valid(a.details) THEN
            COALESCE(json_extract(a.details,'\$.code'),json_extract(a.details,'\$.reason')) END AS reason,
          EXISTS(SELECT 1 FROM crypto_outbox_records claim
            WHERE claim.partition=o.partition AND claim.request_id=o.request_id) AS has_claims
        FROM (SELECT partition,request_id,operation FROM crypto_outbox
          WHERE partition=? AND state='pending' AND ${cryptoActiveOutboxPredicate()}
          ORDER BY sequence LIMIT 10) o
        LEFT JOIN crypto_outbox_attempts a ON a.sequence=(
          SELECT last.sequence FROM crypto_outbox_attempts last
          WHERE last.partition=o.partition AND last.request_id=o.request_id
          ORDER BY last.sequence DESC LIMIT 1)
        ''',
        [partition],
      );
      final payments = await database.rows(
        '''SELECT state FROM linked_payment_intents
        WHERE (json_extract(data,'\$.partition')=? OR json_extract(data,'\$.partition') IS NULL)
          AND state IN ('pending','waiting_source_publication')
        ORDER BY rowid LIMIT 10''',
        [partition],
      );
      return [
        for (final row in rows)
          PendingSyncDiagnostic.signed(
            operation: safeHeldOperation(row['operation'] as String),
            lastEvent: switch (row['event']) {
              null => null,
              'retry' => 'retry',
              'manual_resume' => 'manual_resume',
              'blocked' => 'blocked',
              _ => 'other',
            },
            previousReason: row['reason'] is String
                ? safeSyncFailureReason(row['reason'] as String)
                : null,
            hasRecordClaims: row['has_claims'] == 1,
          ),
        for (final row in payments)
          PendingSyncDiagnostic.payment(
            waitingForSource: row['state'] == 'waiting_source_publication',
          ),
      ];
    });
    checkIdentity();
    return result;
  }
}
