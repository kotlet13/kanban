/// Local queue metadata for a status snapshot. The protocol operation and audit
/// codes supplied by the repository are allowlisted before reaching the UI.
class PendingSyncDiagnostic {
  const PendingSyncDiagnostic.signed({
    required this.operation,
    this.lastEvent,
    this.previousReason,
    required this.hasRecordClaims,
  }) : waitingForSource = false;

  const PendingSyncDiagnostic.payment({required this.waitingForSource})
    : operation = null,
      lastEvent = null,
      previousReason = null,
      hasRecordClaims = false;

  final String? operation, lastEvent, previousReason;
  final bool hasRecordClaims, waitingForSource;
}
