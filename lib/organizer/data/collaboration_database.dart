import 'dart:async';
import 'dart:convert';
import 'collaboration_database_version.dart';
import 'e2ee/crypto_sync_schema.dart';
import 'package:drift/drift.dart';
import '../domain/collaboration_models.dart' show AccountSession, SharedScope;

/// Captured account binding; workspace selection is deliberately independent.
typedef LocalSyncWorkIdentity = ({
  String partition,
  String deviceId,
  int generation,
});

typedef _DocumentChange = ({
  String partition,
  String scope,
  String? type,
  String? id,
  String? targetType,
  String? targetId,
  Object? origin,
});

/// Shared rows and their immutable outgoing operations use one SQLite commit.
/// Anonymous and explicitly enabled private workspaces share this atomic store.
class CollaborationDatabase extends GeneratedDatabase {
  CollaborationDatabase(super.executor);
  @override
  int get schemaVersion => collaborationDatabaseSchemaVersion;
  String selectedLocalWorkspaceId = 'local';
  bool localSelectionLoaded = false;
  void activateLocalWorkspace(String id) {
    selectedLocalWorkspaceId = id;
    personalIdentityGeneration++;
    personalChanged();
  }

  AccountSession? personalProfile;
  final personalChanges = StreamController<void>.broadcast();
  final _contentChanges = StreamController<Set<String>?>.broadcast();

  /// Null means an identity/restore/legacy mutation invalidated every domain.
  /// A scoped publication does not wake unrelated local repositories.
  Stream<void> changesFor(String domain) => _contentChanges.stream
      .where((domains) => domains == null || domains.contains(domain))
      .map<void>((_) {});

  final _documentChanges = StreamController<Set<_DocumentChange>>.broadcast();
  final Object _documentReadKey = Object();
  final Object _documentTransactionKey = Object();
  final Object _localWorkTransactionKey = Object();
  final _committedLocalWork =
      StreamController<LocalSyncWorkIdentity>.broadcast();
  int _localWorkAccountGeneration = 0;

  /// Delivery demand is separate from projection/read invalidations. Outboxes
  /// remain the durable source of work if no foreground consumer is attached.
  Stream<LocalSyncWorkIdentity> get committedLocalWork =>
      _committedLocalWork.stream;

  LocalSyncWorkIdentity? captureLocalWorkIdentity(AccountSession? expected) {
    final current = personalProfile;
    if (expected == null ||
        current == null ||
        expected.partition != current.partition ||
        expected.deviceId != current.deviceId) {
      return null;
    }
    return (
      partition: current.partition,
      deviceId: current.deviceId,
      generation: _localWorkAccountGeneration,
    );
  }

  bool isCurrentLocalWorkIdentity(LocalSyncWorkIdentity identity) =>
      identity.generation == _localWorkAccountGeneration &&
      identity.partition == personalProfile?.partition &&
      identity.deviceId == personalProfile?.deviceId;

  /// Call only after an actual outgoing operation insert in the same transaction.
  void localWorkQueued(LocalSyncWorkIdentity? identity) {
    if (identity == null || !isCurrentLocalWorkIdentity(identity)) return;
    final pending =
        Zone.current[_localWorkTransactionKey] as Set<LocalSyncWorkIdentity>?;
    if (pending == null) throw StateError('local_work_requires_transaction');
    pending.add(identity);
  }

  /// Failed projections and unrelated account/status updates cannot wake a view.
  /// Untyped legacy invalidations remain broad. Each durable commit wakes a
  /// matching reader once, even when it contains several document projections.
  Stream<void> documentChanges(
    String partition,
    String scope, {
    String? type,
    String? id,
    String? targetType,
    String? targetId,
    Object? ignoreOrigin,
  }) => _documentChanges.stream
      .where(
        (batch) => batch.any((change) {
          if (change.partition != partition || change.scope != scope) {
            return false;
          }
          if (ignoreOrigin != null && identical(change.origin, ignoreOrigin)) {
            return false;
          }
          if (change.type == null) return true;
          if (targetType != null) {
            // A table deletion also invalidates its attachment panel. Unknown old
            // attachment targets (e.g. legacy tombstones) conservatively wake panels.
            return (change.type == targetType && change.id == targetId) ||
                (change.type == 'attachment' &&
                    (change.targetType == null ||
                        (change.targetType == targetType &&
                            change.targetId == targetId)));
          }
          return (type == null || change.type == type) &&
              (id == null || change.id == id);
        }),
      )
      .map<void>((_) {});

  /// Suppress only this exact reader's own verified projection notification.
  /// Other readers and independent sync commits still receive it. This does
  /// not cache results or bypass any authorization, revision or proof check.
  Future<T> withDocumentRead<T>(Object reader, Future<T> Function() action) =>
      runZoned(action, zoneValues: {_documentReadKey: reader});

  void documentsChanged(
    String partition,
    String scope, {
    String? type,
    String? id,
    String? targetType,
    String? targetId,
  }) {
    final change = (
      partition: partition,
      scope: scope,
      type: type,
      id: id,
      targetType: targetType,
      targetId: targetId,
      origin: Zone.current[_documentReadKey],
    );
    final pending =
        Zone.current[_documentTransactionKey] as Set<_DocumentChange>?;
    if (pending != null) {
      pending.add(change);
    } else if (!_documentChanges.isClosed) {
      _documentChanges.add({change});
    }
  }

  @override
  Future<T> transaction<T>(
    Future<T> Function() action, {
    bool requireNew = false,
  }) async {
    final parent =
        Zone.current[_documentTransactionKey] as Set<_DocumentChange>?;
    final pending = <_DocumentChange>{};
    final workParent =
        Zone.current[_localWorkTransactionKey] as Set<LocalSyncWorkIdentity>?;
    final work = <LocalSyncWorkIdentity>{};
    final result = await super.transaction(
      () => runZoned(
        action,
        zoneValues: {
          _documentTransactionKey: pending,
          _localWorkTransactionKey: work,
        },
      ),
      requireNew: requireNew,
    );
    // A nested success is not durable until its parent succeeds. An exception
    // skips this publication entirely, including a later outer commit failure.
    if (parent != null) {
      parent.addAll(pending);
    } else if (pending.isNotEmpty && !_documentChanges.isClosed) {
      _documentChanges.add(Set.unmodifiable(pending));
    }
    if (workParent != null) {
      workParent.addAll(work);
    } else if (!_committedLocalWork.isClosed) {
      for (final identity in work) {
        if (isCurrentLocalWorkIdentity(identity)) {
          _committedLocalWork.add(identity);
        }
      }
    }
    return result;
  }

  @override
  Future<void> close() async {
    await _committedLocalWork.close();
    await _documentChanges.close();
    await super.close();
  }

  void activatePersonal(AccountSession? profile) {
    _localWorkAccountGeneration++;
    personalIdentityGeneration++;
    personalProfile = profile;
    personalChanged();
  }

  Future<void> touchPersonal() => execute(
    "INSERT INTO local_meta(name,value) VALUES('organizer_generation','1') ON CONFLICT(name) DO UPDATE SET value=CAST(value AS INTEGER)+1",
  );
  int personalIdentityGeneration = 0;
  void personalChanged({Set<String>? domains}) {
    if (domains != null && domains.isEmpty) return;
    if (!personalChanges.isClosed) personalChanges.add(null);
    if (!_contentChanges.isClosed) {
      _contentChanges.add(domains == null ? null : Set.unmodifiable(domains));
    }
  }

  @override
  Iterable<TableInfo<Table, dynamic>> get allTables => const [];
  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (_) async {
      for (final statement in _schema) {
        await customStatement(statement);
      }
      for (final statement in [
        ..._upgrade2,
        ..._upgrade3,
        ..._upgrade4,
        ..._upgrade5,
        ..._upgrade6,
        ..._upgrade7,
        ..._upgrade8,
        ..._upgrade9,
        ...cryptoSyncSchema,
      ]) {
        await customStatement(statement);
      }
    },
    onUpgrade: (_, from, to) async {
      if (from < 1 || from > 11 || to != 12) {
        throw const FormatException('Unsupported shared database schema');
      }
      if (from < 2) {
        for (final statement in _upgrade2) {
          await customStatement(statement);
        }
      }
      if (from < 3) {
        for (final statement in _upgrade3) {
          await customStatement(statement);
        }
      }
      if (from < 4) {
        for (final statement in _upgrade4) {
          await customStatement(statement);
        }
      }
      if (from < 5) {
        for (final statement in _upgrade5) {
          await customStatement(statement);
        }
      }
      if (from < 6) {
        for (final statement in _upgrade6) {
          await customStatement(statement);
        }
      }
      if (from < 7) {
        for (final statement in _upgrade7) {
          await customStatement(statement);
        }
      }
      if (from < 8) {
        for (final statement in _upgrade8) {
          await customStatement(statement);
        }
      }
      if (from < 9) {
        for (final statement in _upgrade9) {
          await customStatement(statement);
        }
      }
      // Schema10 fences extended JSON contracts; existing rows/operations are unchanged.
      if (from < 11) {
        for (final statement in cryptoSyncSchema) {
          await customStatement(statement);
        }
      }
      if (from == 11) {
        // Only the reconciliation reason constraint changes. Preserve every
        // immutable request and existing link; publish the table atomically.
        await transaction(() async {
          await customStatement(
            'ALTER TABLE crypto_outbox_reconciliations RENAME TO crypto_outbox_reconciliations_v11',
          );
          await customStatement(
            cryptoSyncSchema.singleWhere(
              (sql) => sql.startsWith(
                'CREATE TABLE crypto_outbox_reconciliations (',
              ),
            ),
          );
          await customStatement(
            'INSERT INTO crypto_outbox_reconciliations(partition,old_request_id,new_request_id,reason) '
            'SELECT partition,old_request_id,new_request_id,reason FROM crypto_outbox_reconciliations_v11',
          );
          await customStatement('DROP TABLE crypto_outbox_reconciliations_v11');
        });
      }
    },
    beforeOpen: (_) async {
      await customStatement('PRAGMA foreign_keys = ON');
      await customStatement('PRAGMA busy_timeout = 5000');
    },
  );

  static const _schema = [
    'CREATE TABLE accounts (partition TEXT PRIMARY KEY, profile TEXT NOT NULL)',
    'CREATE TABLE local_meta (name TEXT PRIMARY KEY, value TEXT NOT NULL)',
    '''CREATE TABLE scopes (partition TEXT NOT NULL, id TEXT NOT NULL, data TEXT NOT NULL,
       cursor INTEGER NOT NULL DEFAULT 0, blocked INTEGER NOT NULL DEFAULT 0,
       PRIMARY KEY(partition,id), FOREIGN KEY(partition) REFERENCES accounts(partition))''',
    '''CREATE TABLE records (partition TEXT NOT NULL, scope_id TEXT NOT NULL, id TEXT NOT NULL,
       type TEXT NOT NULL, local_revision INTEGER NOT NULL, server_revision INTEGER NOT NULL,
       payload TEXT, deleted INTEGER NOT NULL, remote TEXT,
       PRIMARY KEY(partition,scope_id,id),
       FOREIGN KEY(partition,scope_id) REFERENCES scopes(partition,id))''',
    '''CREATE TABLE outbox (sequence INTEGER PRIMARY KEY AUTOINCREMENT, op_id TEXT NOT NULL UNIQUE,
       partition TEXT NOT NULL, scope_id TEXT NOT NULL, record_id TEXT NOT NULL,
       request TEXT NOT NULL, state TEXT NOT NULL DEFAULT 'pending',
       FOREIGN KEY(partition,scope_id,record_id) REFERENCES records(partition,scope_id,id))''',
    'CREATE INDEX outbox_partition ON outbox(partition,sequence)',
    '''CREATE TABLE conflicts (id TEXT PRIMARY KEY, partition TEXT NOT NULL, scope_id TEXT NOT NULL,
       record_id TEXT NOT NULL, type TEXT NOT NULL, reason TEXT NOT NULL, remote TEXT,
       FOREIGN KEY(partition,scope_id,record_id) REFERENCES records(partition,scope_id,id))''',
    '''CREATE TABLE sync_leases (partition TEXT PRIMARY KEY, owner TEXT NOT NULL,
       expires_at INTEGER NOT NULL, FOREIGN KEY(partition) REFERENCES accounts(partition))''',
  ];

  static const _upgrade2 = [
    'ALTER TABLE outbox ADD COLUMN wire_version INTEGER NOT NULL DEFAULT 1',
    'ALTER TABLE scopes ADD COLUMN finance_cursor INTEGER NOT NULL DEFAULT 0',
    'ALTER TABLE scopes ADD COLUMN finance_access_revision INTEGER NOT NULL DEFAULT 0',
    'ALTER TABLE scopes ADD COLUMN finance_policy TEXT',
    'ALTER TABLE scopes ADD COLUMN finance_blocked INTEGER NOT NULL DEFAULT 0',
    'CREATE TABLE members (partition TEXT NOT NULL,scope_id TEXT NOT NULL,account_id TEXT NOT NULL,data TEXT NOT NULL,PRIMARY KEY(partition,scope_id,account_id))',
    'CREATE TABLE inbox (partition TEXT NOT NULL,id INTEGER NOT NULL,data TEXT NOT NULL,PRIMARY KEY(partition,id))',
    'CREATE TABLE inbox_state (partition TEXT PRIMARY KEY,cursor INTEGER NOT NULL DEFAULT 0,visibility_revision INTEGER NOT NULL DEFAULT 0)',
    "CREATE TABLE commands (sequence INTEGER PRIMARY KEY AUTOINCREMENT,id TEXT NOT NULL UNIQUE,partition TEXT NOT NULL,operation TEXT NOT NULL,params TEXT NOT NULL,entity_key TEXT NOT NULL,state TEXT NOT NULL DEFAULT 'pending')",
    'CREATE INDEX commands_partition ON commands(partition,sequence)',
    'CREATE TABLE notification_preferences (partition TEXT NOT NULL,scope_id TEXT NOT NULL,data TEXT NOT NULL,PRIMARY KEY(partition,scope_id))',
    'CREATE TABLE scheduled_reminders (partition TEXT NOT NULL,id TEXT NOT NULL,scope_id TEXT NOT NULL,data TEXT NOT NULL,PRIMARY KEY(partition,id))',
    'CREATE TABLE finance_records (partition TEXT NOT NULL,scope_id TEXT NOT NULL,id TEXT NOT NULL,type TEXT NOT NULL,local_revision INTEGER NOT NULL,server_revision INTEGER NOT NULL,payload TEXT,deleted INTEGER NOT NULL,remote TEXT,PRIMARY KEY(partition,scope_id,id))',
    "CREATE TABLE finance_outbox (sequence INTEGER PRIMARY KEY AUTOINCREMENT,op_id TEXT NOT NULL UNIQUE,partition TEXT NOT NULL,scope_id TEXT NOT NULL,record_id TEXT NOT NULL,request TEXT NOT NULL,state TEXT NOT NULL DEFAULT 'pending')",
    'CREATE INDEX finance_outbox_partition ON finance_outbox(partition,sequence)',
    'CREATE TABLE finance_conflicts (id TEXT PRIMARY KEY,partition TEXT NOT NULL,scope_id TEXT NOT NULL,record_id TEXT NOT NULL,type TEXT NOT NULL,reason TEXT NOT NULL,remote TEXT)',
  ];

  static const _upgrade3 = [
    'ALTER TABLE inbox ADD COLUMN remote TEXT',
    'ALTER TABLE scheduled_reminders ADD COLUMN remote TEXT',
    'ALTER TABLE scopes ADD COLUMN finance_complete INTEGER NOT NULL DEFAULT 0',
    'UPDATE inbox SET remote=data',
    'UPDATE scheduled_reminders SET remote=data',
  ];

  static const _upgrade4 = [
    "CREATE TABLE personal_workspaces(id TEXT PRIMARY KEY,revision INTEGER NOT NULL DEFAULT 0,partition TEXT,scope_id TEXT,paused INTEGER NOT NULL DEFAULT 0,enabled INTEGER NOT NULL DEFAULT 1,migration_snapshot TEXT)",
    "CREATE TABLE personal_records(workspace TEXT NOT NULL,id TEXT NOT NULL,type TEXT NOT NULL,payload TEXT NOT NULL,PRIMARY KEY(workspace,id))",
    "CREATE TABLE personal_record_map(workspace TEXT NOT NULL,id TEXT NOT NULL,remote_id TEXT NOT NULL,type TEXT NOT NULL,PRIMARY KEY(workspace,id),UNIQUE(workspace,remote_id))",
    "CREATE TABLE restored_backups(id TEXT PRIMARY KEY,created_at TEXT NOT NULL,source_partition TEXT,data TEXT NOT NULL)",
  ];

  static const _upgrade5 = [
    "CREATE TABLE device_gardens(id TEXT PRIMARY KEY,payload TEXT NOT NULL)",
  ];

  static const _upgrade6 = [
    'ALTER TABLE finance_outbox ADD COLUMN wire_version INTEGER NOT NULL DEFAULT 1',
  ];

  static const _upgrade7 = [
    'CREATE TABLE local_spaces(id TEXT PRIMARY KEY,data TEXT NOT NULL)',
    "INSERT INTO local_spaces(id,data) VALUES('local','{\"id\":\"local\",\"name\":\"\",\"kind\":\"personal\",\"address\":\"\"}')",
    'CREATE TABLE garden_space_links(garden_id TEXT PRIMARY KEY,space_id TEXT NOT NULL,FOREIGN KEY(space_id) REFERENCES local_spaces(id))',
  ];
  static const _upgrade8 = [
    'CREATE TABLE linked_payment_cash(space_key TEXT NOT NULL,movement_id TEXT NOT NULL,data TEXT NOT NULL,PRIMARY KEY(space_key,movement_id))',
    'CREATE TABLE linked_payment_events(space_key TEXT NOT NULL,event_id TEXT NOT NULL,data TEXT NOT NULL,PRIMARY KEY(space_key,event_id))',
    'CREATE TABLE linked_payment_projections(space_key TEXT NOT NULL,event_id TEXT NOT NULL,data TEXT NOT NULL,PRIMARY KEY(space_key,event_id))',
    'CREATE TABLE linked_payment_intents(id TEXT PRIMARY KEY,data TEXT NOT NULL,state TEXT NOT NULL)',
  ];

  static const _upgrade9 = [
    'CREATE TABLE device_ideas(id TEXT PRIMARY KEY,payload TEXT NOT NULL)',
    'CREATE TABLE idea_space_links(idea_id TEXT PRIMARY KEY,space_id TEXT NOT NULL,FOREIGN KEY(space_id) REFERENCES local_spaces(id))',
    'CREATE TABLE idea_assets(workspace TEXT NOT NULL,sha256 TEXT NOT NULL,metadata TEXT NOT NULL,bytes BLOB NOT NULL,PRIMARY KEY(workspace,sha256))',
    'CREATE TABLE idea_drafts(workspace TEXT NOT NULL,id TEXT NOT NULL,payload TEXT NOT NULL,base TEXT,PRIMARY KEY(workspace,id))',
  ];

  Future<SharedScope> resolveCachedParent(
    String partition,
    SharedScope scope,
  ) async {
    if (!scope.requiresCachedParent || scope.revoked) return scope;
    final parent = await rows(
      'SELECT data FROM scopes WHERE partition=? AND id=?',
      [partition, scope.parentSpaceId],
    );
    return scope.resolveCachedParent(
      parent.isEmpty
          ? null
          : SharedScope.fromJson(
              jsonDecode(parent.single['data'] as String)
                  as Map<String, dynamic>,
            ),
    );
  }

  Future<List<Map<String, dynamic>>> rows(
    String sql, [
    List<Object?> args = const [],
  ]) async => (await customSelect(
    sql,
    variables: args.map(_variable).toList(),
  ).get()).map((row) => row.data).toList();
  Future<void> execute(String sql, [List<Object?> args = const []]) =>
      customStatement(sql, args);
  Variable<Object> _variable(Object? value) => switch (value) {
    int value => Variable<int>(value),
    String value => Variable<String>(value),
    null => const Variable<String>(null),
    _ => throw ArgumentError('Unsupported SQL argument'),
  };
}
