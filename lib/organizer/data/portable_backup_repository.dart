import 'dart:convert';
import 'e2ee/crypto_backup_evidence.dart';
import 'dart:typed_data';
import 'package:cryptography/cryptography.dart' show Sha256;
import '../domain/offline_recovery_models.dart';
import '../domain/linked_payment_models.dart';
import '../domain/garden_models.dart';
import '../domain/idea_models.dart';
import 'idea_storage.dart';
import 'idea_repository.dart' show verifyIdeaAsset;
import '../domain/local_space_models.dart';
import 'garden_storage.dart';
import '../domain/collaboration_models.dart';
import '../domain/organizer_models.dart';
import '../domain/finance_reminder_plans.dart';
import 'collaboration_database.dart';
import 'collaboration_repository.dart';
import 'organizer_storage.dart';
import 'portable_backup_crypto.dart';
import 'portable_backup_document.dart';
import 'e2ee/crypto_document_backup_drafts.dart';
import 'e2ee/crypto_document_backup_recovery.dart';
import 'e2ee/crypto_document_blob.dart';
import 'e2ee/session_crypto_access.dart';
import 'e2ee/crypto_backup_command_codec.dart';
import 'e2ee/crypto_json.dart';
import 'sqlite_organizer_storage.dart';
import 'local_spaces_repository.dart';
part 'portable_backup_local_recovery.dart';
part 'portable_backup_preview.dart';
part 'portable_backup_ideas.dart';
part 'portable_backup_tables.dart';

abstract interface class BackupUiPreferencesStore {
  Future<Map<String, Object?>> read();
  Future<void> restore(Map<String, Object?> values);
}

class MemoryBackupUiPreferencesStore implements BackupUiPreferencesStore {
  Map<String, Object?> values = {};
  @override
  Future<Map<String, Object?>> read() async => Map.of(values);
  @override
  Future<void> restore(Map<String, Object?> values) async {
    this.values = Map.of(values);
  }
}

/// SQL restore commits data and its encrypted recovery package together. Remote
/// candidates stay quarantined until an explicit authenticated, authorized resume.
class PortableBackupRepository {
  PortableBackupRepository(
    this.database,
    this.storage,
    this.uiPreferences, {
    this.collaboration,
    this.documentDraftDecryptor,
    PortableBackupCrypto? crypto,
  }) : crypto = crypto ?? PortableBackupCrypto();
  final CollaborationDatabase database;
  final SqliteOrganizerStorage storage;
  final BackupUiPreferencesStore uiPreferences;
  final CollaborationRepository? Function()? collaboration;
  final PortableBackupCrypto crypto;
  final CryptoDraftCipherDecryptor? documentDraftDecryptor;
  final _prepared = <String, String>{};
  static const exclusions = [
    'bearer tokens',
    'passwords and verification codes',
    'FCM tokens and opt-in',
    'OS permissions and scheduled delivery IDs',
    'device_reminder_snoozes',
    'other server attachments and complete server database',
    'other signed-out accounts',
  ];

  Map<String, SharedScope> _resolvedBackupScopes(
    List<Map<String, dynamic>> rows,
  ) {
    final scopes = {
      for (final row in rows)
        row['id'] as String: SharedScope.fromJson(
          backupMap(jsonDecode(row['data'] as String)),
        ),
    };
    return scopes.map(
      (id, scope) =>
          MapEntry(id, scope.resolveCachedParent(scopes[scope.parentSpaceId])),
    );
  }

  Future<String> _rightsStamp() async {
    final profile = database.personalProfile;
    final parts = <Object?>[
      database.personalIdentityGeneration,
      profile?.partition,
    ];
    if (profile != null) {
      final rows = await database.rows(
        'SELECT id,data,blocked,finance_policy,finance_blocked FROM scopes WHERE partition=? ORDER BY id',
        [profile.partition],
      );
      final scopes = _resolvedBackupScopes(rows);
      for (final row in rows) {
        final scope = scopes[row['id']]!;
        final policy = row['finance_policy'] == null
            ? const SharedFinancePolicy()
            : SharedFinancePolicy.fromJson(
                backupMap(jsonDecode(row['finance_policy'] as String)),
              );
        parts.add([
          scope.id,
          scope.role.name,
          scope.revoked,
          scope.deleted,
          scope.canRead,
          row['blocked'],
          policy.canRead ? policy.toJson() : null,
          row['finance_blocked'],
        ]);
        if (policy.canRead) {
          parts.add(
            await database.rows('SELECT value FROM local_meta WHERE name=?', [
              'finance_access_generation:${profile.partition}:${scope.id}',
            ]),
          );
        }
      }
    }
    return jsonEncode(parts);
  }

  Future<void> validatePreparedExport(String backupId) async {
    if (_prepared[backupId] == null ||
        _prepared[backupId] != await _rightsStamp()) {
      throw const CollaborationException('backup_stale');
    }
  }

  Future<Uint8List> _decryptBackupDraftCipher(
    Map<String, dynamic> descriptor,
    Uint8List cipher,
  ) async {
    final repository = collaboration?.call();
    if (repository == null) throw const CollaborationException('backup_stale');
    final account = await repository.connectedCryptoAccount();
    if (account.store.partition != database.personalProfile?.partition) {
      throw const CollaborationException('backup_stale');
    }
    final own = await account.directory.requireFresh();
    own.activeDevice(account.directory.session.profile.deviceId);
    final access = SessionCryptoAccess(account: account);
    return access.withVerifiedOperation(() async {
      final head = await access.currentHead(
        descriptor['scopeId'],
        online: true,
      );
      final member = head.member(own.accountId);
      if (descriptor['domain'] == 'finance' &&
          member['financeRole'] == 'none') {
        throw const CollaborationException('forbidden');
      }
      final source = await access.headAt(
        descriptor['scopeId'],
        descriptor['membershipHeadHash'],
      );
      if (source.epoch != descriptor['epoch'])
        throw const FormatException('crypto_blob_source');
      final ownPinKey =
              'directory2:${account.store.partition}:${own.accountId}',
          scopePinKey = 'scope2:${account.store.partition}:${head.scopeId}';
      final ownPin = await account.store.secure.read(ownPinKey),
          scopePin = await account.store.secure.read(scopePinKey);
      if (ownPin == null || scopePin == null) {
        throw const CollaborationException('backup_stale');
      }
      final key = await access.getScopeKey(
        descriptor['scopeId'],
        descriptor['domain'],
        descriptor['epoch'],
      );
      Uint8List? plain;
      try {
        plain = await decryptCryptoDocumentCipher(
          account.directory.reducer.crypto,
          descriptor,
          key.key,
          cipher,
          serverId: account.directory.session.profile.serverId,
        );
        if (!account.directory.isCurrent() ||
            await account.store.secure.read(ownPinKey) != ownPin ||
            await account.store.secure.read(scopePinKey) != scopePin ||
            !account.directory.isCurrent()) {
          plain.fillRange(0, plain.length, 0);
          throw const CollaborationException('backup_stale');
        }
        return plain;
      } finally {
        key.release();
      }
    });
  }

  Future<Uint8List> exportEncryptedBackup(String password) async {
    await storage.initialize();
    final exportPartition = database.personalProfile?.partition;
    // Network-backed READ/key verification precedes the SQL snapshot. Only
    // exact decrypted cipher/upload equivalence can remove duplicate bytes.
    final uploadRecoveries = await verifyCryptoUploadRecoveries(
      database,
      exportPartition,
      documentDraftDecryptor ?? _decryptBackupDraftCipher,
    );
    final preferences = await uiPreferences.read();
    validateBackupUiPreferences(Map<String, dynamic>.from(preferences));
    late String stamp;
    final doc = await database.transaction(() async {
      stamp = await _rightsStamp();
      final profile = database.personalProfile;
      if (profile?.partition != exportPartition)
        throw const CollaborationException('backup_stale');
      final tables = <String, dynamic>{
        for (final table in backupTables.keys) table: <Map<String, dynamic>>[],
      };
      final completeness = <String>[];
      if (profile != null) {
        final scopeRows = await database.rows(
          'SELECT * FROM scopes WHERE partition=?',
          [profile.partition],
        );
        final allowed = <String>{}, financial = <String>{};
        final scopes = _resolvedBackupScopes(scopeRows);
        for (final row in scopeRows) {
          final scope = scopes[row['id']]!;
          if (scope.revoked ||
              scope.deleted ||
              !scope.canRead ||
              row['blocked'] == 1) {
            continue;
          }
          allowed.add(scope.id);
          final policy = row['finance_policy'] == null
              ? const SharedFinancePolicy()
              : SharedFinancePolicy.fromJson(
                  backupMap(jsonDecode(row['finance_policy'] as String)),
                );
          if (policy.canRead && row['finance_blocked'] != 1) {
            financial.add(scope.id);
          }
          if (row['finance_complete'] != 1 || row['cursor'] == 0) {
            completeness.add(scope.id);
          }
          // Cached policy is descriptive only; importing never grants access.
          (tables['scopes'] as List).add({
            for (final col in backupTables['scopes']!) col: row[col],
          });
        }
        for (final table in backupTables.keys.where((t) => t != 'scopes')) {
          for (final row in await database.rows(
            'SELECT * FROM $table WHERE partition=?',
            [profile.partition],
          )) {
            final scopeId = row['scope_id'];
            if (scopeId != null &&
                scopeId != '' &&
                !allowed.contains(scopeId)) {
              continue;
            }
            if (table.startsWith('finance_') && !financial.contains(scopeId)) {
              continue;
            }
            if (const ['inbox', 'scheduled_reminders'].contains(table)) {
              final data = backupMap(jsonDecode(row['data'] as String));
              final scope = data['scopeId'];
              if (scope != null && !allowed.contains(scope)) continue;
              if ((data['category'] == 'finance' ||
                      (data['targetType'] as String? ?? '').contains(
                        'Finance',
                      ) ||
                      (data['targetType'] as String? ?? '').startsWith(
                        'finance',
                      )) &&
                  !financial.contains(scope)) {
                continue;
              }
            }
            if (table == 'commands') {
              final params = backupMap(jsonDecode(row['params'] as String));
              if (params['scopeId'] != null &&
                  !allowed.contains(params['scopeId'])) {
                continue;
              }
              if (params['targetType'] is String &&
                  (params['targetType'] as String).contains('Finance') &&
                  !financial.contains(params['scopeId'])) {
                continue;
              }
            }
            (tables[table] as List).add({
              for (final col in backupTables[table]!) col: row[col],
            });
          }
        }
      }
      final operationPairs = <Map<String, dynamic>>[];
      if (profile != null) {
        final genericIds = (tables['outbox'] as List)
            .map((r) => (r as Map)['op_id'])
            .toSet();
        final financeIds = (tables['finance_outbox'] as List)
            .map((r) => (r as Map)['op_id'])
            .toSet();
        final prefix = 'task_cost_pair:${profile.partition}:';
        for (final row in await database.rows(
          'SELECT name,value FROM local_meta WHERE name LIKE ?',
          ['$prefix%'],
        )) {
          final genericId = (row['name'] as String).substring(prefix.length),
              financeId = row['value'];
          if (!genericIds.contains(genericId)) continue;
          if (!financeIds.contains(financeId)) {
            throw const CollaborationException('backup_incomplete_operation');
          }
          operationPairs.add({
            'genericOpId': genericId,
            'financeOpId': financeId,
          });
        }
      }
      final local = await storage.localSnapshot();
      final revision = (await storage.read()).revision;
      final binding = await storage.activeBinding();
      final visible = await storage.read();
      final cachedShared = collaboration?.call()?.state ?? CollaborationState();
      final selectedShared =
          cachedShared.session?.partition == profile?.partition
          ? cachedShared
          : CollaborationState();
      final allowedReceiptNames = allowedFinanceInboxReadNames(
        personal: visible,
        shared: selectedShared,
        localSnapshots: (await LocalSpacesRepository(
          database,
        ).read()).snapshots.values,
      );
      final allowedFinancialScopes = (tables['scopes'] as List)
          .cast<Map<String, dynamic>>()
          .where((row) {
            final raw = row['finance_policy'];
            return raw != null &&
                row['finance_blocked'] != 1 &&
                SharedFinancePolicy.fromJson(
                  backupMap(jsonDecode(raw as String)),
                ).canRead;
          })
          .map((row) => row['id'] as String)
          .toSet();
      final financeInboxReads = <Map<String, dynamic>>[];
      for (final receipt in await database.rows(
        "SELECT name,value FROM local_meta WHERE name LIKE 'finance_inbox_read:%'",
      )) {
        final name = receipt['name'] as String;
        if (!allowedReceiptNames.contains(name)) continue;
        if (!name.startsWith('finance_inbox_read:personal:local:') &&
            !allowedFinancialScopes.any(
              (scope) => name.startsWith(
                'finance_inbox_read:${profile?.partition}:$scope:',
              ),
            )) {
          continue;
        }
        financeInboxReads.add({'name': name, 'value': receipt['value']});
      }
      final privateData = <String, dynamic>{
        'binding': binding == null
            ? null
            : {
                'id': binding['id'],
                'partition': binding['partition'],
                'scope_id': binding['scope_id'],
                'paused': binding['paused'],
              },
        'maps': binding == null
            ? []
            : await database.rows(
                'SELECT * FROM personal_record_map WHERE workspace=?',
                [binding['id']],
              ),
        'reminders': binding == null
            ? []
            : await database.rows(
                "SELECT * FROM personal_records WHERE workspace=? AND type='reminder'",
                [binding['id']],
              ),
      };
      Future<List<Map<String, dynamic>>> paymentRows(String table) async =>
          (await database.rows('SELECT * FROM $table')).where((row) {
            if (table == 'linked_payment_intents') {
              final intent = backupMap(jsonDecode(row['data'] as String));
              return intent['partition'] == null ||
                  intent['partition'] == profile?.partition;
            }
            final key = row['space_key'] as String;
            return key.startsWith('local:') ||
                profile != null &&
                    allowedFinancialScopes.any(
                      (scope) => key == 'remote:${profile.partition}:$scope',
                    );
          }).toList();
      late Map<String, dynamic> cryptoDrafts;
      try {
        cryptoDrafts = await exportCryptoDocumentDrafts(
          database,
          profile?.partition,
          verifiedUploadRecoveries: uploadRecoveries,
        );
      } on FormatException catch (error) {
        if (error.message != 'crypto_private_drafts_size') rethrow;
        final possible = profile == null
            ? <Map<String, Object?>>[]
            : await database.rows(
                "SELECT u.id FROM crypto_document_uploads u JOIN crypto_document_jobs j ON j.partition=u.partition AND j.scope_id=u.scope_id AND j.record_id=u.id AND j.operation_id=u.id WHERE u.partition=? AND u.state<>'complete' AND u.received=json_extract(u.metadata,'\$.size') AND j.kind='attachment' LIMIT 1",
                [profile.partition],
              );
        throw CollaborationException(
          possible.isNotEmpty
              ? 'backup_pending_files_need_access'
              : 'backup_too_large',
        );
      }
      final cryptoEvidence = await exportCryptoEvidence(
        database,
        profile?.partition,
      );
      final published = await cryptoDocumentPublishedBlobIds(
        database,
        profile?.partition,
      );
      final retainedJobs = {
        for (final row
            in (cryptoDrafts['tables'] as Map)['crypto_document_jobs'] as List)
          (row as Map)['id'] as String,
      };
      final omittedRequests = <String>{};
      final evidenceTables = cryptoEvidence['tables'] as Map;
      evidenceTables['crypto_outbox'] =
          (evidenceTables['crypto_outbox'] as List).where((raw) {
            final row = raw as Map;
            if (row['state'] != 'applied' ||
                !const {
                  'crypto2.blob.begin',
                  'crypto2.blob.chunk',
                  'crypto2.blob.complete',
                }.contains(row['operation']))
              return true;
            final signed = jsonDecode(row['signed_body'] as String) as Map;
            final body =
                CryptoJson.decode(cryptoBase64(signed['commandBase64'])) as Map;
            final blob = (body['payload'] as Map)['id'];
            if (published.contains(blob) && !retainedJobs.contains(blob)) {
              omittedRequests.add(row['request_id'] as String);
              return false;
            }
            return true;
          }).toList();
      for (final table in ['crypto_command_keys', 'crypto_outbox_attempts']) {
        evidenceTables[table] = (evidenceTables[table] as List)
            .where((r) => !omittedRequests.contains((r as Map)['request_id']))
            .toList();
      }
      final compactCryptoEvidence = await CryptoBackupCommandCodec(
        cryptoDrafts,
        profile?.partition,
      ).compactEvidence(cryptoEvidence);
      return <String, dynamic>{
        'format': 'vsakdan-portable-data',
        'version': 9,
        'databaseVersion': 11,
        'cryptoPrivateDrafts': cryptoDrafts,
        'cryptoEvidence': compactCryptoEvidence,
        'localTaskReminderPreferences': await database.rows(
          "SELECT name,value FROM local_meta WHERE name LIKE 'local_task_deadline_reminder:%' ORDER BY name",
        ),
        ...await _exportIdeas(tables, completeness),
        'tableDrafts': await _exportTableDrafts(tables),
        'linkedPayments': {
          'cashMovements': await paymentRows('linked_payment_cash'),
          'events': await paymentRows('linked_payment_events'),
          'projections': await paymentRows('linked_payment_projections'),
          'intents': await paymentRows('linked_payment_intents'),
        },
        'localSpaces': [
          for (final row in await database.rows(
            "SELECT id,data FROM local_spaces ORDER BY id",
          ))
            {
              'space': jsonDecode(row['data'] as String),
              'snapshot': OrganizerBackupCodec.encode(
                await storage.localSnapshot(workspace: row['id'] as String),
              ),
            },
        ],
        'gardenSpaceLinks': await database.rows(
          'SELECT garden_id,space_id FROM garden_space_links ORDER BY garden_id',
        ),
        'operationPairs': operationPairs,
        'financeInboxReads': financeInboxReads,
        'gardens': (await GardenStorage(database).readAll()).toJson(),
        'id': newSharedId(),
        'createdAt': DateTime.now().toUtc().toIso8601String(),
        'source': profile == null
            ? null
            : {
                'partition': profile.partition,
                'serverId': profile.serverId,
                'accountId': profile.accountId,
                'serverUrl': profile.serverUrl,
                'username': profile.username,
                'displayName': profile.displayName,
                'deviceId': profile.deviceId,
              },
        'privateData': privateData,
        'personal': OrganizerBackupCodec.encode(
          local.copyWith(revision: revision),
        ),
        'tables': tables,
        'uiPreferences': preferences,
        'completeness': completeness,
        'exclusions': exclusions,
      };
    });
    validateBackupDocument(doc);
    final bytes = await crypto.encrypt(doc, password);
    if (stamp != await _rightsStamp()) {
      throw const CollaborationException('backup_stale');
    }
    _prepared[doc['id'] as String] = stamp;
    return bytes;
  }

  Future<Map<String, dynamic>> _decode(List<int> bytes, String password) async {
    final doc = await crypto.decrypt(bytes, password);
    validateBackupDocument(doc);
    await _verifyIdeaArchive(doc);
    return doc;
  }

  BackupPreview _preview(Map<String, dynamic> doc) {
    final local = backupPersonal(doc),
        source = doc['source'] == null ? null : backupMap(doc['source']);
    final scopes = backupRows(doc, 'scopes');
    final summary = _backupContentSummary(doc);
    return BackupPreview(
      backupId: doc['id'] as String,
      createdAt: DateTime.parse(doc['createdAt'] as String),
      personalRevision: local.revision,
      personalCounts: {
        ...personalCounts(local),
        if (backupIdeas(doc) != null)
          'ideas':
              backupIdeas(doc)!.boards.length -
              (doc['ideaSpaceLinks'] as List).length,
        if (backupGardens(doc) != null)
          'gardens':
              backupGardens(doc)!.gardens.length -
              (doc['gardenSpaceLinks'] as List? ?? const []).length,
      },
      scopeCount: scopes.length,
      pendingCount:
          backupRows(doc, 'outbox').length +
          backupRows(doc, 'finance_outbox').length +
          backupRows(doc, 'commands').length +
          summary.linkedPendingCount +
          backupTableDrafts(doc).length,
      contentSummary: summary,
      hasRemoteRecovery: scopes.isNotEmpty,
      sourceAccount: source?['displayName'] as String?,
      sourceServer: source?['serverUrl'] as String?,
      incompleteScopes: (doc['completeness'] as List).cast<String>(),
      exclusions: (doc['exclusions'] as List).cast<String>(),
    );
  }

  Future<BackupPreview> inspectEncryptedBackup(
    List<int> bytes,
    String password,
  ) async => _preview(await _decode(bytes, password));
  Future<BackupRestoreResult> restoreEncryptedBackup(
    List<int> bytes,
    String password, {
    required BackupRestoreMode mode,
    required int expectedPersonalRevision,
  }) async {
    final stamp = await _rightsStamp(),
        doc = await _decode(bytes, password),
        imported = backupPersonal(doc);
    final id = doc['id'] as String;
    final sourcePartition = doc['source'] == null
        ? null
        : backupMap(doc['source'])['partition'];
    final sourceDeleted =
        sourcePartition != null &&
        (await database.rows('SELECT value FROM local_meta WHERE name=?', [
          'deleted_account:$sourcePartition',
        ])).isNotEmpty;
    await database.transaction(() async {
      if (stamp != await _rightsStamp() ||
          (await storage.read()).revision != expectedPersonalRevision) {
        throw const CollaborationException('backup_stale');
      }
      final current = await storage.localSnapshot();
      final gardenStorage = GardenStorage(database),
          currentGardens = await gardenStorage.readAll();
      final importedGardens = backupGardens(doc);
      GardenSnapshot? candidateGardens;
      OrganizerSnapshot candidate;
      try {
        final existingGardens = {
          for (final g in currentGardens.gardens) g.id: g,
        };
        candidateGardens = importedGardens == null
            ? null
            : mode == BackupRestoreMode.replace
            ? GardenSnapshot(
                gardens: importedGardens.gardens.map((g) {
                  final old = existingGardens[g.id];
                  return old == null
                      ? g
                      : g.copyWith(
                          revision: g.revision > old.revision
                              ? g.revision
                              : old.revision + 1,
                        );
                }),
              )
            : mergeGardenSnapshots(currentGardens, importedGardens);
        candidate = mode == BackupRestoreMode.replace
            ? imported.copyWith(
                financeEntries: (doc['version'] as int) < 3
                    ? preserveLegacyFinanceEntries(imported, current)
                    : imported.financeEntries,
                people: (doc['version'] as int) < 3
                    ? current.people
                    : imported.people,
                financeAccounts: (doc['version'] as int) < 3
                    ? current.financeAccounts
                    : imported.financeAccounts,
                financeRecurrenceRules: (doc['version'] as int) < 3
                    ? current.financeRecurrenceRules
                    : imported.financeRecurrenceRules,
              )
            : mergePersonalSnapshots(
                current,
                imported,
                revision: current.revision,
              );
        candidate.validate();
      } on Object {
        throw const CollaborationException('backup_conflict');
      }
      final active = await storage.activeBinding();
      if (active != null) {
        mergePersonalSnapshots(
          candidate,
          await storage.privateSnapshot(active),
          revision: candidate.revision,
        );
      }
      // Keep non-content revision floors across replacement and deletion.
      final candidateIds = candidate.recordIds;
      for (final row in snapshotRows(
        current,
      ).where((r) => r.type != 'reminder')) {
        await savePersonalRevisionFloor(
          database,
          SqliteOrganizerStorage.localWorkspace,
          row.id,
          (row.json['revision'] as int? ?? 0) +
              (candidateIds.contains(row.id) ? 0 : 1),
        );
      }
      // Restore anonymous data directly. The active B profile must never enqueue A.
      await database.execute(
        "DELETE FROM personal_records WHERE workspace='local'",
      );
      for (final row in snapshotRows(candidate)) {
        await commitPersonalRow(
          database,
          SqliteOrganizerStorage.localWorkspace,
          row,
        );
      }
      for (final raw in (doc['financeInboxReads'] as List? ?? const [])) {
        final receipt = backupMap(raw);
        if ((receipt['name'] as String).startsWith(
          'finance_inbox_read:personal:local:',
        )) {
          await database.execute(
            'INSERT INTO local_meta(name,value) VALUES(?,?) ON CONFLICT(name) DO UPDATE SET value=excluded.value',
            [receipt['name'], receipt['value']],
          );
        }
      }
      if ((doc['version'] as int) >= 4) {
        final linked = doc['linkedPayments'];
        if (linked is Map) {
          if (mode == BackupRestoreMode.replace) {
            final replaced = <String>{
              'local',
              for (final raw in doc['localSpaces'] as List)
                backupMap(backupMap(raw)['space'])['id'] as String,
            };
            for (final spaceId in replaced) {
              for (final table in [
                'linked_payment_events',
                'linked_payment_projections',
                'linked_payment_cash',
              ]) {
                await database.execute('DELETE FROM $table WHERE space_key=?', [
                  'local:$spaceId',
                ]);
              }
            }
            for (final row in await database.rows(
              'SELECT id,data FROM linked_payment_intents',
            )) {
              final intent = backupMap(jsonDecode(row['data'] as String));
              if (intent['partition'] == null && intent['source'] is Map) {
                final source = PaymentSourceRef.fromJson(
                  backupMap(intent['source']),
                );
                if (source.space.isLocal &&
                    replaced.contains(source.space.id)) {
                  await database.execute(
                    'DELETE FROM linked_payment_intents WHERE id=?',
                    [row['id']],
                  );
                }
              }
            }
          }
          for (final kind in [
            'events',
            'projections',
            'intents',
            'cashMovements',
          ]) {
            final table = kind == 'cashMovements'
                ? 'linked_payment_cash'
                : 'linked_payment_$kind';
            for (final raw in linked[kind] as List? ?? const []) {
              final row = backupMap(raw);
              if (kind == 'intents') {
                final intent = backupMap(jsonDecode(row['data'] as String));
                final state =
                    intent['partition'] == null &&
                        intent['source'] is Map &&
                        PaymentSourceRef.fromJson(
                          backupMap(intent['source']),
                        ).space.isLocal
                    ? row['state']
                    : 'quarantine';
                final prior = await database.rows(
                  'SELECT data FROM linked_payment_intents WHERE id=?',
                  [row['id']],
                );
                if (prior.isNotEmpty &&
                    prior.single['data'] != row['data'] &&
                    mode == BackupRestoreMode.merge) {
                  throw const CollaborationException('backup_conflict');
                }
                await database.execute(
                  'INSERT INTO linked_payment_intents(id,data,state) VALUES(?,?,?) ON CONFLICT(id) DO UPDATE SET data=excluded.data,state=excluded.state',
                  [row['id'], row['data'], state],
                );
              } else if ((row['space_key'] as String).startsWith('local:')) {
                final column = kind == 'cashMovements'
                    ? 'movement_id'
                    : 'event_id';
                final prior = await database.rows(
                  'SELECT data FROM $table WHERE space_key=? AND $column=?',
                  [row['space_key'], row[column]],
                );
                if (prior.isNotEmpty &&
                    prior.single['data'] != row['data'] &&
                    mode == BackupRestoreMode.merge) {
                  throw const CollaborationException('backup_conflict');
                }
                await database.execute(
                  'INSERT INTO $table(space_key,$column,data) VALUES(?,?,?) ON CONFLICT DO UPDATE SET data=excluded.data',
                  [
                    row['space_key'],
                    row[kind == 'cashMovements' ? 'movement_id' : 'event_id'],
                    row['data'],
                  ],
                );
              }
            }
          }
        }
        for (final raw in doc['localSpaces'] as List) {
          final item = backupMap(raw),
              space = LocalSpace.fromJson(backupMap(item['space']));
          if (space.id == 'local') {
            await database.execute(
              'UPDATE local_spaces SET data=? WHERE id=?',
              [jsonEncode(space.toJson()), space.id],
            );
            continue;
          }
          final incoming = OrganizerBackupCodec.decode(
            item['snapshot'] as String,
          );
          final existing = await database.rows(
            'SELECT data FROM local_spaces WHERE id=?',
            [space.id],
          );
          if (existing.isNotEmpty &&
              existing.single['data'] != jsonEncode(space.toJson())) {
            throw const CollaborationException('backup_conflict');
          }
          await database.execute(
            'INSERT OR IGNORE INTO local_spaces(id,data) VALUES(?,?)',
            [space.id, jsonEncode(space.toJson())],
          );
          await database.execute(
            'INSERT OR IGNORE INTO personal_workspaces(id) VALUES(?)',
            [space.id],
          );
          final previous = await storage.localSnapshot(workspace: space.id);
          final next = mode == BackupRestoreMode.replace
              ? incoming
              : mergePersonalSnapshots(
                  previous,
                  incoming,
                  revision: previous.revision,
                );
          await database.execute(
            'DELETE FROM personal_records WHERE workspace=?',
            [space.id],
          );
          for (final row in snapshotRows(next)) {
            await commitPersonalRow(database, space.id, row);
          }
        }
      }
      // A legacy v1 file has no garden section and must preserve local gardens.
      if (candidateGardens != null) {
        await gardenStorage.write(
          candidateGardens,
          expectedRevision: currentGardens.revision,
          allSpaces: true,
        );
      }
      if ((doc['version'] as int) >= 4) {
        for (final raw in doc['gardenSpaceLinks'] as List) {
          final link = backupMap(raw);
          await database.execute(
            'INSERT INTO garden_space_links(garden_id,space_id) VALUES(?,?) ON CONFLICT(garden_id) DO UPDATE SET space_id=excluded.space_id',
            [link['garden_id'], link['space_id']],
          );
        }
      }
      if ((doc['version'] as int) >= 5) await _restoreIdeas(doc, mode);
      if ((doc['version'] as int) >= 6) {
        for (final raw in doc['localTaskReminderPreferences'] as List) {
          final row = backupMap(raw);
          await database.execute(
            'INSERT INTO local_meta(name,value) VALUES(?,?) ON CONFLICT(name) DO NOTHING',
            [row['name'], row['value']],
          );
        }
      }
      if ((doc['version'] as int) >= 9) {
        await fenceRestoredCryptoEvidence(
          database,
          doc['cryptoEvidence'],
          sourcePartition as String?,
          id,
        );
      }
      if (!sourceDeleted) {
        await _validateLocalLinkedPayments();
        await database.execute(
          'INSERT INTO restored_backups(id,created_at,source_partition,data) VALUES(?,?,?,?) ON CONFLICT(id) DO UPDATE SET data=excluded.data',
          [
            id,
            doc['createdAt'],
            doc['source'] == null
                ? null
                : backupMap(doc['source'])['partition'],
            jsonEncode({
              'preview': _previewJson(_preview(doc)),
              'encrypted': base64Encode(bytes),
              if (doc['cryptoPrivateDrafts'] != null)
                'cryptoPrivateDrafts': doc['cryptoPrivateDrafts'],
            }),
          ],
        );
      }
      await database.execute(
        "INSERT INTO local_meta(name,value) VALUES('backup_ui_preferences_pending',?) ON CONFLICT(name) DO UPDATE SET value=excluded.value",
        [jsonEncode(doc['uiPreferences'])],
      );
      await database.touchPersonal();
    });
    database.personalChanged();
    await applyPendingUiPreferences();
    return BackupRestoreResult(
      backupId: id,
      personalRecordCount:
          imported.recordIds.length + (backupGardens(doc)?.gardens.length ?? 0),
      hasRemoteRecovery: !sourceDeleted && backupRows(doc, 'scopes').isNotEmpty,
    );
  }

  Future<void> applyPendingUiPreferences() async {
    final rows = await database.rows(
      "SELECT value FROM local_meta WHERE name='backup_ui_preferences_pending'",
    );
    if (rows.isEmpty) return;
    final text = rows.single['value'] as String;
    await uiPreferences.restore(backupMap(jsonDecode(text)));
    await database.execute(
      "DELETE FROM local_meta WHERE name='backup_ui_preferences_pending' AND value=?",
      [text],
    );
  }

  Map<String, dynamic> _previewJson(BackupPreview p) => {
    'backupId': p.backupId,
    'createdAt': p.createdAt.toIso8601String(),
    'personalRevision': p.personalRevision,
    'personalCounts': p.personalCounts,
    'scopeCount': p.scopeCount,
    'pendingCount': p.pendingCount,
    'hasRemoteRecovery': p.hasRemoteRecovery,
    'sourceAccount': p.sourceAccount,
    'sourceServer': p.sourceServer,
    'incompleteScopes': p.incompleteScopes,
    'exclusions': p.exclusions,
  };
  Future<List<BackupPreview>> listRestoredBackups() async {
    final rows = await database.rows(
      'SELECT data FROM restored_backups ORDER BY created_at DESC',
    );
    return rows.map((r) {
      final p = backupMap(
        backupMap(jsonDecode(r['data'] as String))['preview'],
      );
      return BackupPreview(
        backupId: p['backupId'] as String,
        createdAt: DateTime.parse(p['createdAt'] as String),
        personalRevision: p['personalRevision'] as int,
        personalCounts: Map<String, int>.from(p['personalCounts'] as Map),
        scopeCount: p['scopeCount'] as int,
        pendingCount: p['pendingCount'] as int,
        hasRemoteRecovery: p['hasRemoteRecovery'] as bool,
        sourceAccount: p['sourceAccount'] as String?,
        sourceServer: p['sourceServer'] as String?,
        incompleteScopes: (p['incompleteScopes'] as List).cast<String>(),
        exclusions: (p['exclusions'] as List).cast<String>(),
      );
    }).toList();
  }

  Future<Map<String, dynamic>> _restored(String id, String password) async {
    final rows = await database.rows(
      'SELECT data FROM restored_backups WHERE id=?',
      [id],
    );
    if (rows.isEmpty) throw const CollaborationException('backup_missing');
    final doc = await _decode(
      base64Decode(
        backupMap(jsonDecode(rows.single['data'] as String))['encrypted']
            as String,
      ),
      password,
    );
    final partition = doc['source'] == null
        ? null
        : backupMap(doc['source'])['partition'];
    if (partition != null &&
        (await database.rows('SELECT value FROM local_meta WHERE name=?', [
          'deleted_account:$partition',
        ])).isNotEmpty) {
      throw const CollaborationException('account_deleted');
    }
    return doc;
  }

  Future<bool> _knownFinanceDenied(String partition, String scope) async {
    final rows = await database.rows(
      'SELECT data,finance_policy,finance_blocked FROM scopes WHERE partition=? AND id=?',
      [partition, scope],
    );
    if (rows.isEmpty) return true;
    final row = rows.single;
    return row['finance_blocked'] == 1 ||
        SharedScope.fromJson(
          backupMap(jsonDecode(row['data'] as String)),
        ).revoked ||
        row['finance_policy'] == null ||
        !SharedFinancePolicy.fromJson(
          backupMap(jsonDecode(row['finance_policy'] as String)),
        ).canRead;
  }

  Future<BackupRecoveryReview> reviewRestoredWork(
    String id,
    String password,
  ) async {
    final stamp = await _rightsStamp();
    final doc = await _restored(id, password),
        source = doc['source'] == null ? null : backupMap(doc['source']);
    final scopeRows = backupRows(doc, 'scopes');
    final scopes = _resolvedBackupScopes(scopeRows);
    final blocked = await _unavailableBackupScopes(
      scopeRows,
      scopes,
      source?['deviceId'] as String?,
    );
    final items = <BackupRecoveryItem>[];
    for (final table in ['records', 'finance_records']) {
      for (final row in backupRows(doc, table)) {
        if (blocked.contains(row['scope_id'])) continue;
        if (table == 'finance_records' &&
            (database.personalProfile?.partition != row['partition'] ||
                await _knownFinanceDenied(
                  row['partition'] as String,
                  row['scope_id'] as String,
                ))) {
          continue;
        }
        final payload = row['payload'] == null
            ? <String, dynamic>{}
            : backupMap(jsonDecode(row['payload'] as String));
        final queue =
            backupRows(doc, table == 'records' ? 'outbox' : 'finance_outbox')
                .where(
                  (q) =>
                      q['record_id'] == row['id'] &&
                      q['scope_id'] == row['scope_id'],
                )
                .toList();
        items.add(
          BackupRecoveryItem(
            scopeId: row['scope_id'] as String,
            scopeName: scopes[row['scope_id']]!.name,
            recordId: row['id'] as String,
            recordType: row['type'] as String,
            title: (payload['title'] ?? payload['name'] ?? '') as String,
            state: queue.isEmpty ? 'cached' : queue.last['state'] as String,
            isFinancial: table == 'finance_records',
          ),
        );
      }
    }
    for (final row in backupTableDrafts(doc)) {
      if (blocked.contains(row['scopeId'])) continue;
      final draft = backupMap(row['draft']);
      items.add(
        BackupRecoveryItem(
          scopeId: row['scopeId'] as String,
          scopeName: scopes[row['scopeId']]!.name,
          recordId: row['tableId'] as String,
          recordType: 'tableDraft',
          title: draft['title'] as String,
          state: 'pending',
          isFinancial: false,
        ),
      );
    }
    if (stamp != await _rightsStamp()) {
      throw const CollaborationException('backup_stale');
    }
    return BackupRecoveryReview(
      backupId: id,
      canResume: database.personalProfile?.partition == source?['partition'],
      sourceAccount: source?['displayName'] as String?,
      sourceServer: source?['serverUrl'] as String?,
      items: items,
    );
  }

  Future<void> resumeRestoredWork(String id, {required String password}) async {
    final repo = collaboration?.call();
    if (repo == null) throw const CollaborationException('auth_required');
    final stamp = await _rightsStamp(), doc = await _restored(id, password);
    if (stamp != await _rightsStamp()) {
      throw const CollaborationException('backup_stale');
    }
    await repo.resumePortableBackup(doc);
    database.personalChanged();
  }
}

List<FinanceEntry> preserveLegacyFinanceEntries(
  OrganizerSnapshot imported,
  OrganizerSnapshot current,
) {
  final entries = {for (final e in imported.financeEntries) e.id: e};
  final tasks = {for (final t in imported.tasks) t.id: t};
  final projectIds = imported.projects.map((p) => p.id).toSet();
  for (final entry in current.financeEntries.where(
    (e) => privateRecordWireVersion('financeEntry', e.toJson()) >= 2,
  )) {
    final task = tasks[entry.taskId];
    entries[entry.id] = entry.copyWith(
      taskId: task?.id,
      plannedAt: task == null ? entry.plannedAt : task.dueAt,
      projectId:
          task?.projectId ??
          (projectIds.contains(entry.projectId) ? entry.projectId : null),
    );
  }
  return entries.values.toList();
}
