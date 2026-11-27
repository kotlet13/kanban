part of 'portable_backup_repository.dart';

/// Explicitly creates device-owned copies. Exact server work remains encrypted
/// in restored_backups, with its original operation IDs and canonical evidence.
extension PortableBackupLocalRecovery on PortableBackupRepository {
  bool _hasOfflineLinkedPayments(Map<String, dynamic> doc, Set<String> scopes) {
    final linked = doc['linkedPayments'];
    if (linked is! Map) return false;
    for (final kind in ['events', 'projections', 'cashMovements']) {
      if ((linked[kind] as List? ?? []).any(
        (raw) => scopes.any(
          (scope) => (raw['space_key'] as String).endsWith(':$scope'),
        ),
      )) {
        return true;
      }
    }
    return (linked['intents'] as List? ?? []).any(
      (raw) => scopes.contains(
        PaymentSourceRef.fromJson(
          backupMap(backupMap(jsonDecode(raw['data'] as String))['source']),
        ).space.id,
      ),
    );
  }

  Future<void> _validateLocalLinkedPayments() async {
    final refundEvents = <String, PaymentEvent>{},
        refunds = <String, PaymentReimbursement>{};
    for (final row in await database.rows(
      "SELECT space_key,data FROM linked_payment_events WHERE space_key LIKE 'local:%'",
    )) {
      final event = PaymentEvent.fromJson(
        backupMap(jsonDecode(row['data'] as String)),
      );
      final source = await storage.localSnapshot(
        workspace: event.sourceScopeId,
      );
      final entry = source.financeEntries
          .where((e) => e.id == event.sourceEntryId)
          .firstOrNull;
      if (row['space_key'] != 'local:${event.sourceScopeId}' ||
          entry == null ||
          entry.kind != FinanceEntryKind.expense ||
          entry.amountMinor != event.amountMinor ||
          entry.currency != event.currency ||
          entry.paidAt != event.paidAt) {
        throw const CollaborationException('backup_conflict');
      }
      for (final leg in event.reimbursements) {
        if (refunds.containsKey(leg.legId)) {
          throw const CollaborationException('backup_conflict');
        }
        refunds[leg.legId] = leg;
        refundEvents[leg.legId] = event;
      }
    }
    for (final row in await database.rows(
      "SELECT space_key,data FROM linked_payment_projections WHERE space_key LIKE 'local:%'",
    )) {
      final projection = PaymentProjection.fromJson(
        backupMap(jsonDecode(row['data'] as String)),
      );
      if (projection.privateAccountId == null) continue;
      final target = await storage.localSnapshot(
        workspace: (row['space_key'] as String).substring(6),
      );
      if (!target.financeAccounts.any(
        (a) =>
            a.id == projection.privateAccountId &&
            a.currency == projection.event.currency,
      )) {
        throw const CollaborationException('backup_conflict');
      }
    }
    for (final row in await database.rows(
      "SELECT space_key,data FROM linked_payment_cash WHERE space_key LIKE 'local:%'",
    )) {
      final movement = PaymentCashMovement.fromJson(
        backupMap(jsonDecode(row['data'] as String)),
      );
      final snapshot = await storage.localSnapshot(
        workspace: (row['space_key'] as String).substring(6),
      );
      final leg = refunds[movement.id], event = refundEvents[movement.id];
      if (leg == null ||
          event == null ||
          movement.amountMinor != -leg.amountMinor ||
          movement.paidAt != leg.paidAt ||
          movement.currency != event.currency ||
          movement.accountId != leg.organizationAccountId ||
          (row['space_key'] as String) !=
              'local:${leg.organizationAccountScopeId ?? event.sourceScopeId}' ||
          !snapshot.financeAccounts.any(
            (a) =>
                a.id == movement.accountId && a.currency == movement.currency,
          )) {
        throw const CollaborationException('backup_conflict');
      }
    }
  }

  Future<Set<String>> _unavailableBackupScopes(
    List<Map<String, dynamic>> rows,
    Map<String, SharedScope> saved,
    String? sourceDeviceId, {
    bool copyingToLocal = false,
  }) async {
    if (rows.isEmpty) return {};
    final partition = rows.first['partition'] as String;
    final profile = database.personalProfile;
    final deviceId = profile?.partition == partition
        ? profile!.deviceId
        : sourceDeviceId;
    final sessionMarkers = await database.rows(
      'SELECT name,value FROM local_meta WHERE name=? OR name=?',
      ['deleted_account:$partition', 'invalid_session:$partition:$deviceId'],
    );
    if (sessionMarkers.any(
      (r) =>
          (r['name'] as String).startsWith('deleted_account:') ||
          r['value'] == 'device_revoked',
    )) {
      return saved.keys.toSet();
    }
    final currentRows = await database.rows(
      'SELECT id,data,blocked FROM scopes WHERE partition=?',
      [partition],
    );
    final current = _resolvedBackupScopes(currentRows);
    final blocked = {
      for (final row in currentRows)
        if (copyingToLocal && row['blocked'] == 1) row['id'] as String,
    };
    for (final row in rows) {
      final scope = saved[row['id']]!;
      // A restored backup can be the only source on a new device. Once a
      // current parent is known, its revocation also applies to a missing child.
      final known =
          current[scope.id] ??
          (current.containsKey(scope.parentSpaceId)
              ? scope.resolveCachedParent(current[scope.parentSpaceId])
              : scope);
      if (copyingToLocal && row['blocked'] == 1 ||
          !scope.canRead ||
          !known.canRead) {
        blocked.add(scope.id);
      }
    }
    return blocked.intersection(saved.keys.toSet());
  }

  Future<bool> _offlineFinanceDenied(Map<String, dynamic> scopeRow) async {
    bool denied(Map<String, dynamic> row) =>
        row['finance_blocked'] == 1 ||
        row['finance_policy'] == null ||
        !SharedFinancePolicy.fromJson(
          backupMap(jsonDecode(row['finance_policy'] as String)),
        ).canRead;
    if (denied(scopeRow)) return true;
    final current = await database.rows(
      'SELECT finance_blocked,finance_policy FROM scopes WHERE partition=? AND id=?',
      [scopeRow['partition'], scopeRow['id']],
    );
    return current.isNotEmpty && denied(current.single);
  }

  Future<OfflineSpacesRecoveryPreview> reviewRestoredSpacesAsLocal(
    String id,
    String password,
  ) async {
    final doc = await _restored(id, password),
        source = doc['source'] == null
            ? <String, dynamic>{}
            : backupMap(doc['source']);
    final rows = backupRows(doc, 'scopes');
    final allScopes = _resolvedBackupScopes(rows);
    final blocked = (await _unavailableBackupScopes(
      rows,
      allScopes,
      source['deviceId'] as String?,
      copyingToLocal: true,
    )).toList()..sort();
    var financeUnavailable = false;
    for (final row in rows) {
      financeUnavailable =
          await _offlineFinanceDenied(row) || financeUnavailable;
    }
    final scopes = {
      for (final scope in allScopes.values)
        if (!blocked.contains(scope.id)) scope.id: scope,
    };
    final items = <OfflineSpaceRecoveryItem>[];
    for (final scope in scopes.values) {
      if (scope.parentSpaceId != null &&
          scopes.containsKey(scope.parentSpaceId)) {
        continue;
      }
      final members = {
        scope.id,
        ...scopes.values
            .where((s) => s.parentSpaceId == scope.id)
            .map((s) => s.id),
      };
      final records = backupRows(doc, 'records')
          .where((r) => members.contains(r['scope_id']) && r['deleted'] == 0)
          .toList();
      items.add(
        OfflineSpaceRecoveryItem(
          scopeId: scope.id,
          name: scope.name,
          kind: scope.kind == SharedScopeKind.personal
              ? LocalSpaceKind.personal
              : scope.kind == SharedScopeKind.household
              ? LocalSpaceKind.household
              : LocalSpaceKind.organization,
          recordCount:
              records.length +
              backupRows(doc, 'finance_records')
                  .where(
                    (r) => members.contains(r['scope_id']) && r['deleted'] == 0,
                  )
                  .length,
          gardenCount: records.where((r) => r['type'] == 'garden').length,
        ),
      );
    }
    final digest = await Sha256().hash(
      utf8.encode(jsonEncode([doc, await _rightsStamp(), blocked])),
    );
    return OfflineSpacesRecoveryPreview(
      backupId: id,
      fingerprint: base64Encode(digest.bytes),
      sourceAccount: source['displayName'] as String?,
      sourceServer: source['serverUrl'] as String?,
      spaces: items,
      blockedScopeIds: blocked,
      limitations: [
        'original_server_operations_audit_and_access_remain_archived',
        'new_local_copy_does_not_grant_server_access',
        if (backupTableDrafts(doc).isNotEmpty)
          'spreadsheet_drafts_require_server_recovery',
        if (backupRows(
          doc,
          'finance_records',
        ).any((r) => r['type'] == 'financeTransfer'))
          'finance_transfers_remain_archived',
        if (_hasOfflineLinkedPayments(doc, scopes.keys.toSet()))
          'linked_payments_require_reconciliation',
        if (financeUnavailable) 'finance_access_unavailable',
        if ((doc['completeness'] as List).isNotEmpty)
          'source_copy_may_be_incomplete',
      ],
    );
  }

  Future<List<LocalSpace>> recoverRestoredSpacesAsLocal(
    OfflineSpacesRecoveryPreview preview, {
    required String password,
  }) async {
    await _restored(preview.backupId, password);
    final recovered = await database.rows(
      'SELECT value FROM local_meta WHERE name=?',
      ['offline_recovery:${preview.backupId}'],
    );
    if (recovered.isNotEmpty) {
      return (jsonDecode(recovered.single['value'] as String) as List)
          .map((s) => LocalSpace.fromJson(backupMap(s)))
          .toList();
    }
    final current = await reviewRestoredSpacesAsLocal(
      preview.backupId,
      password,
    );
    if (current.fingerprint != preview.fingerprint) {
      throw const CollaborationException('backup_stale');
    }
    final doc = await _restored(preview.backupId, password);
    final marker = 'offline_recovery:${preview.backupId}';
    final created = await database.transaction(() async {
      final already = await database.rows(
        'SELECT value FROM local_meta WHERE name=?',
        [marker],
      );
      if (already.isNotEmpty) {
        return (jsonDecode(already.single['value'] as String) as List)
            .map((s) => LocalSpace.fromJson(backupMap(s)))
            .toList();
      }
      if ((await reviewRestoredSpacesAsLocal(
            preview.backupId,
            password,
          )).fingerprint !=
          preview.fingerprint) {
        throw const CollaborationException('backup_stale');
      }
      final scopes = {
        for (final row in backupRows(doc, 'scopes'))
          row['id'] as String: SharedScope.fromJson(
            backupMap(jsonDecode(row['data'] as String)),
          ),
      };
      final result = <LocalSpace>[];
      for (final item in preview.spaces) {
        final deniedFinance = <String>{};
        final scopeRows = backupRows(doc, 'scopes')
            .where(
              (r) =>
                  !preview.blockedScopeIds.contains(r['id']) &&
                  (r['id'] == item.scopeId ||
                      scopes[r['id']]?.parentSpaceId == item.scopeId),
            )
            .toList();
        for (final row in scopeRows) {
          if (await _offlineFinanceDenied(row)) {
            deniedFinance.add(row['id'] as String);
          }
        }
        final availableAccounts = {
          for (final row in backupRows(doc, 'finance_records'))
            if (row['type'] == 'financeAccount' &&
                row['deleted'] != 1 &&
                row['payload'] != null &&
                !deniedFinance.contains(row['scope_id']) &&
                scopeRows.any((scope) => scope['id'] == row['scope_id']))
              '${row['scope_id']}:${row['id']}',
        };
        final unresolvedParentAccount = backupRows(doc, 'finance_records').any((
          row,
        ) {
          if (row['type'] != 'financeEntry' ||
              row['payload'] == null ||
              !scopeRows.any((scope) => scope['id'] == row['scope_id'])) {
            return false;
          }
          final payload = backupMap(jsonDecode(row['payload'] as String));
          return payload['accountScopeId'] != null &&
              !availableAccounts.contains(
                '${payload['accountScopeId']}:${payload['accountId']}',
              );
        });
        final space = LocalSpace(
          id: newSharedId(),
          kind: item.kind,
          name: item.name,
          address: scopes[item.scopeId]?.address ?? '',
          financeRecoveryIncomplete:
              deniedFinance.isNotEmpty ||
              unresolvedParentAccount ||
              _hasOfflineLinkedPayments(doc, {
                for (final row in scopeRows) row['id'] as String,
              }) ||
              backupRows(doc, 'finance_records').any(
                (r) =>
                    scopeRows.any((s) => s['id'] == r['scope_id']) &&
                    r['type'] == 'financeTransfer',
              ),
        );
        final group = {
          item.scopeId,
          ...scopes.values
              .where(
                (s) =>
                    s.parentSpaceId == item.scopeId &&
                    !preview.blockedScopeIds.contains(s.id),
              )
              .map((s) => s.id),
        };
        final ordinary = backupRows(
              doc,
              'records',
            ).where((r) => group.contains(r['scope_id'])).toList(),
            finance = backupRows(doc, 'finance_records')
                .where(
                  (r) =>
                      group.contains(r['scope_id']) &&
                      !deniedFinance.contains(r['scope_id']),
                )
                .toList();
        final ids = <String, String>{};
        String key(String scope, String id) => '$scope:$id';
        void collect(String scope, Object? value) {
          if (value is Map) {
            if (value['id'] is String) {
              ids.putIfAbsent(key(scope, value['id'] as String), newSharedId);
            }
            for (final child in value.values) {
              collect(scope, child);
            }
          } else if (value is List) {
            for (final child in value) {
              collect(scope, child);
            }
          }
        }

        for (final row in [...ordinary, ...finance]) {
          ids.putIfAbsent(
            key(row['scope_id'] as String, row['id'] as String),
            newSharedId,
          );
          if (row['payload'] != null) {
            collect(
              row['scope_id'] as String,
              jsonDecode(row['payload'] as String),
            );
          }
        }
        final draftPrefix = 'shared:${backupMap(doc['source'])['partition']}:';
        final sourceDrafts = (doc['ideaDrafts'] as List? ?? const [])
            .cast<Map<String, dynamic>>()
            .where(
              (r) =>
                  (r['workspace'] as String).startsWith(draftPrefix) &&
                  group.contains(
                    (r['workspace'] as String).substring(draftPrefix.length),
                  ),
            )
            .toList();
        for (final draft in sourceDrafts) {
          final scope = (draft['workspace'] as String).substring(
            draftPrefix.length,
          );
          collect(scope, jsonDecode(draft['payload'] as String));
          if (draft['base'] != null) {
            collect(scope, jsonDecode(draft['base'] as String));
          }
        }
        Object? remap(String scope, Object? value, {String? field}) {
          if (value is Map) {
            return {
              for (final entry in value.entries)
                entry.key as String: remap(
                  scope,
                  entry.value,
                  field: entry.key as String,
                ),
            };
          }
          if (value is List) {
            return value.map((v) => remap(scope, v, field: field)).toList();
          }
          if (value is String &&
              (field == 'id' ||
                  field?.endsWith('Id') == true ||
                  field?.endsWith('Ids') == true)) {
            return ids[key(scope, value)] ?? value;
          }
          return value;
        }

        final localRows = <Map<String, dynamic>>[],
            gardens = <Garden>[],
            ideas = <IdeaBoard>[];
        for (final row in [...ordinary, ...finance]) {
          if (row['deleted'] == 1 || row['payload'] == null) continue;
          final scope = row['scope_id'] as String, type = row['type'] as String;
          final rejected =
              backupRows(
                doc,
                finance.contains(row) ? 'finance_outbox' : 'outbox',
              ).any(
                (q) =>
                    q['scope_id'] == scope &&
                    q['record_id'] == row['id'] &&
                    q['state'] != 'pending',
              );
          final remote = row['remote'] == null
              ? null
              : backupMap(jsonDecode(row['remote'] as String));
          if (rejected && (remote == null || remote['deleted'] == true)) {
            continue;
          }
          final raw = Map<String, dynamic>.from(
            rejected
                ? remote!['payload'] as Map
                : jsonDecode(row['payload'] as String) as Map,
          );
          raw['id'] = row['id'];
          raw['revision'] = 0;
          if (type == 'financeTransfer') continue;
          if (type == 'event') {
            raw['startsAt'] = raw.remove('startAt');
            raw['endsAt'] = raw.remove('endAt');
          }
          if (type == 'financeEntry') {
            raw['ledgerAccountId'] ??= raw['accountId'];
            if (scopes[scope]?.kind == SharedScopeKind.project) {
              raw['projectId'] = scopes[scope]?.projectRootId;
            }
          }
          if (type == 'financeAccount' || type == 'personalFinanceAccount') {
            raw['archived'] ??= false;
            raw.putIfAbsent('openingBalanceAt', () => null);
          }
          final payload = backupMap(remap(scope, raw));
          if (type == 'financeEntry' && raw['accountScopeId'] != null) {
            final accountKey = key(
              raw['accountScopeId'] as String,
              raw['accountId'] as String,
            );
            // No account is invented when a project-only backup omits the
            // parent's ledger. Preserve the movement as unassigned and flag
            // the local copy incomplete; exact server work stays encrypted.
            payload['ledgerAccountId'] = availableAccounts.contains(accountKey)
                ? ids[accountKey]
                : null;
          }
          if (type == 'idea') {
            ideas.add(IdeaBoard.fromJson(payload));
            continue;
          }
          if (type == 'garden') {
            gardens.add(Garden.fromJson(payload));
            continue;
          }
          final localType = type == 'personalFinanceEntry'
              ? 'financeEntry'
              : type == 'personalFinanceAccount'
              ? 'financeAccount'
              : type;
          if (![
            'project',
            'task',
            'event',
            'householdPerson',
            'shoppingList',
            'shoppingItem',
            'financeEntry',
            'financeAccount',
            'financeRecurrenceRule',
          ].contains(localType)) {
            continue;
          }
          localRows.add({'type': localType, 'payload': jsonEncode(payload)});
        }
        final snapshot = snapshotFromRows(localRows, revision: 0);
        snapshot.validate();
        await database.execute(
          'INSERT INTO local_spaces(id,data) VALUES(?,?)',
          [space.id, jsonEncode(space.toJson())],
        );
        await database.execute(
          'INSERT INTO personal_workspaces(id) VALUES(?)',
          [space.id],
        );
        for (final row in snapshotRows(snapshot)) {
          await commitPersonalRow(database, space.id, row);
        }
        for (final garden in gardens) {
          await database.execute(
            'INSERT INTO device_gardens(id,payload) VALUES(?,?)',
            [garden.id, jsonEncode(garden.toJson())],
          );
          await database.execute(
            'INSERT INTO garden_space_links(garden_id,space_id) VALUES(?,?)',
            [garden.id, space.id],
          );
        }
        for (final board in ideas) {
          await database.execute(
            'INSERT INTO device_ideas(id,payload) VALUES(?,?)',
            [board.id, jsonEncode(board.toJson())],
          );
          await database.execute(
            'INSERT INTO idea_space_links(idea_id,space_id) VALUES(?,?)',
            [board.id, space.id],
          );
          for (final asset in board.assets) {
            final original = (doc['ideaAssets'] as List? ?? const [])
                .cast<Map<String, dynamic>>()
                .where(
                  (r) =>
                      r['sha256'] == asset.sha256 &&
                      group.any(
                        (scope) =>
                            r['workspace'] ==
                            'shared:${backupMap(doc['source'])['partition']}:$scope',
                      ),
                )
                .firstOrNull;
            if (original != null) {
              await database.execute(
                'INSERT INTO idea_assets(workspace,sha256,metadata,bytes) VALUES(?,?,?,?) ON CONFLICT(workspace,sha256) DO NOTHING',
                [
                  space.id,
                  asset.sha256,
                  original['metadata'],
                  Uint8List.fromList(base64Decode(original['data'] as String)),
                ],
              );
            }
          }
        }
        for (final draft in sourceDrafts) {
          final scope = (draft['workspace'] as String).substring(
            draftPrefix.length,
          );
          final restored = IdeaBoard.fromJson(
            backupMap(remap(scope, jsonDecode(draft['payload'] as String))),
          );
          final base = draft['base'] == null
              ? null
              : IdeaBoard.fromJson(
                  backupMap(remap(scope, jsonDecode(draft['base'] as String))),
                );
          await database.execute(
            'INSERT INTO idea_drafts(workspace,id,payload,base) VALUES(?,?,?,?) ON CONFLICT(workspace,id) DO NOTHING',
            [
              space.id,
              restored.id,
              jsonEncode(restored.toJson()),
              base == null ? null : jsonEncode(base.toJson()),
            ],
          );
          for (final asset in [...restored.assets, ...?base?.assets]) {
            final original = (doc['ideaAssets'] as List? ?? const [])
                .cast<Map<String, dynamic>>()
                .where(
                  (r) =>
                      r['sha256'] == asset.sha256 &&
                      r['workspace'] == '$draftPrefix$scope',
                )
                .firstOrNull;
            if (original != null) {
              await database.execute(
                'INSERT INTO idea_assets(workspace,sha256,metadata,bytes) VALUES(?,?,?,?) ON CONFLICT(workspace,sha256) DO NOTHING',
                [
                  space.id,
                  asset.sha256,
                  original['metadata'],
                  Uint8List.fromList(base64Decode(original['data'] as String)),
                ],
              );
            }
          }
        }
        result.add(space);
      }
      await database.execute('INSERT INTO local_meta(name,value) VALUES(?,?)', [
        marker,
        jsonEncode(result.map((s) => s.toJson()).toList()),
      ]);
      await database.touchPersonal();
      return result;
    });
    database.personalChanged();
    return created;
  }
}
