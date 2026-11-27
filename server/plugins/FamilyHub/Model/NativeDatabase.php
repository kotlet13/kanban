<?php
namespace Kanboard\Plugin\FamilyHub\Model;

use Kanboard\Core\Base;
use PDO;

/** Shared transaction, validation and ACL primitives; no web-session identity. */
abstract class NativeDatabase extends Base
{
    protected $pdo;
    protected $bearer;
    protected $ip;
    protected $sqlite;
    protected $cryptoAccess=false;
    /** PDO SQLite does not report transactions opened with BEGIN IMMEDIATE.
     * Track only this wrapper's successful begin on the exact shared PDO;
     * nested model objects cannot manufacture a transaction by setting a bool. */
    private static $nativeTransactions;
    private static $snapshotTransactions;
    // Deterministic single-row metadata reads repeated by the signed routes
    // composed inside authority.snapshot. Keep proofs, sessions, expiry checks
    // and locking reads on their original paths.
    private const SNAPSHOT_METADATA = [
        'SELECT scope_id FROM familyhub_moderation_blocks WHERE scope_id=? AND account_id=?' => true,
        'SELECT sequence FROM familyhub_crypto_domain_cursors WHERE scope_id=? AND domain=?' => true,
        'SELECT organization_id,parent_scope_id FROM familyhub_scopes WHERE id=?' => true,
        'SELECT * FROM familyhub_scopes WHERE id = ?' => true,
        'SELECT * FROM familyhub_scopes WHERE id=?' => true,
        'SELECT * FROM familyhub_members WHERE scope_id = ? AND user_id = ?' => true,
        'SELECT account_id FROM familyhub_accounts WHERE user_id = ?' => true,
        'SELECT * FROM familyhub_crypto_scope_state WHERE scope_id=?' => true,
    ];
    private const MAX_SNAPSHOT_METADATA_ROWS = 256;

    public function __construct($container, $bearer = '', $ip = 'unknown')
    {
        parent::__construct($container);
        $this->pdo = $this->db->getConnection();
        $this->sqlite = $this->pdo->getAttribute(PDO::ATTR_DRIVER_NAME) === 'sqlite';
        $this->bearer = $bearer;
        $this->ip = $ip;
    }

    protected function query($sql, array $params = [])
    {
        $statement = $this->pdo->prepare($sql);
        $statement->execute($params);
        return $statement;
    }

    protected function one($sql, array $params = [])
    {
        $rows = null;
        if (isset(self::$snapshotTransactions[$this->pdo], self::SNAPSHOT_METADATA[$sql])) {
            $rows = self::$snapshotTransactions[$this->pdo];
            $key = $sql."\0".serialize($params);
            // offsetExists includes a cached null, e.g. an absent block row.
            if ($rows->offsetExists($key)) { return $rows[$key]; }
        }
        $statement = $this->query($sql, $params);
        $row = $statement->fetch(PDO::FETCH_ASSOC) ?: null;
        $statement->closeCursor();
        if ($rows !== null && count($rows) < self::MAX_SNAPSHOT_METADATA_ROWS) {
            $rows[$key] = $row;
        }
        return $row;
    }

    protected function many($sql, array $params = [])
    {
        $statement = $this->query($sql, $params);
        $rows = $statement->fetchAll(PDO::FETCH_ASSOC);
        $statement->closeCursor();
        return $rows;
    }

    protected function iterate($sql, array $params = [])
    {
        $buffered = !$this->sqlite ? $this->pdo->getAttribute(PDO::MYSQL_ATTR_USE_BUFFERED_QUERY) : null;
        if (!$this->sqlite) { $this->pdo->setAttribute(PDO::MYSQL_ATTR_USE_BUFFERED_QUERY, false); }
        $statement = null;
        try {
            $statement = $this->query($sql, $params);
            while ($row = $statement->fetch(PDO::FETCH_ASSOC)) { yield $row; }
        } finally {
            if ($statement) { $statement->closeCursor(); }
            if (!$this->sqlite) { $this->pdo->setAttribute(PDO::MYSQL_ATTR_USE_BUFFERED_QUERY, $buffered); }
        }
    }

    protected function change($sql, array $params = [])
    {
        if ($this->snapshotRead()) {
            throw new NativeError('crypto_authority_snapshot_read_only', 500);
        }
        $statement = $this->query($sql, $params);
        $count = $statement->rowCount();
        $statement->closeCursor();
        return $count;
    }

    protected function snapshotRead()
    {
        return self::$snapshotTransactions !== null && isset(self::$snapshotTransactions[$this->pdo]);
    }

    protected function lockSuffix() { return $this->sqlite || self::$snapshotTransactions !== null && isset(self::$snapshotTransactions[$this->pdo]) ? '' : ' FOR UPDATE'; }

    protected function transactionActive()
    {
        return $this->pdo->inTransaction() ||
            (self::$nativeTransactions!==null && isset(self::$nativeTransactions[$this->pdo]));
    }

    protected function transaction(callable $callback, $global = false, $snapshot = false)
    {
        if ($this->sqlite) { $this->pdo->exec($snapshot ? 'BEGIN' : 'BEGIN IMMEDIATE'); }
        else {
            // Earlier identity reads must not establish a stale repeatable-read
            // snapshot before waiting for the scope lock and reading its cursor.
            $this->pdo->exec('SET TRANSACTION ISOLATION LEVEL '.($snapshot ? 'REPEATABLE READ' : 'READ COMMITTED'));
            if ($snapshot) { $this->pdo->exec('SET TRANSACTION READ ONLY'); }
            $this->pdo->beginTransaction();
        }
        if(self::$nativeTransactions===null){self::$nativeTransactions=new \WeakMap();}
        self::$nativeTransactions[$this->pdo]=true;
        try {
            if ($global) {
                $this->one('SELECT counter FROM familyhub_native_lock WHERE id = 1'.$this->lockSuffix());
            }
            // The snapshot view starts at the callback's first ordinary read
            // (after the optional global lock). All
            // nested ACL/identity reads must use that same view, never a mix of
            // repeatable reads and newer SELECT FOR UPDATE rows. This mode is
            // reserved for the bounded authority reader, which cannot write.
            if ($snapshot) {
                if(self::$snapshotTransactions===null){self::$snapshotTransactions=new \WeakMap();}
                self::$snapshotTransactions[$this->pdo]=new \ArrayObject();
            }
            $result = $callback();
            if ($this->sqlite) { $this->pdo->exec('COMMIT'); }
            else { $this->pdo->commit(); }
            return $result;
        } catch (\Throwable $error) {
            if ($this->sqlite) { $this->pdo->exec('ROLLBACK'); }
            elseif ($this->pdo->inTransaction()) { $this->pdo->rollBack(); }
            throw $error;
        } finally {
            unset(self::$nativeTransactions[$this->pdo]);
            if(self::$snapshotTransactions!==null){unset(self::$snapshotTransactions[$this->pdo]);}
        }
    }

    public function rate(array $buckets)
    {
        $retry = $this->transaction(function () use ($buckets) {
            $now = time(); $retry = 0;
            foreach ($buckets as [$key, $maximum, $duration]) {
                $id = hash('sha256', $key);
                $row = $this->one('SELECT * FROM familyhub_rate_limits WHERE id = ?', [$id]);
                if (!$row) {
                    $this->change('INSERT INTO familyhub_rate_limits(id,window_start,attempts) VALUES(?,?,1)', [$id, $now]);
                } elseif ((int)$row['window_start'] + $duration <= $now) {
                    $this->change('UPDATE familyhub_rate_limits SET window_start = ?, attempts = 1 WHERE id = ?', [$now, $id]);
                } else {
                    $attempts = (int)$row['attempts'] + 1;
                    $this->change('UPDATE familyhub_rate_limits SET attempts = ? WHERE id = ?', [$attempts, $id]);
                    if ($attempts > $maximum) { $retry = max($retry, (int)$row['window_start'] + $duration - $now); }
                }
            }
            return $retry;
        }, true);
        // Rate counters survive the denied operation's transaction rollback.
        if ($retry > 0) { throw new NativeError('rate_limited', 429, ['retryAfter' => $retry]); }
    }

    protected function actor($lock = true)
    {
        if (!preg_match('/^Bearer (fh1_[a-f0-9]{64})$/D', $this->bearer, $match)) {
            throw new NativeError('auth_required', 401);
        }
        $hash = hash('sha256', $match[1]);
        $device = $this->one('SELECT * FROM familyhub_devices WHERE token_hash = ?', [$hash]);
        if (!$device || $device['revoked_at'] !== null || (int)$device['expires_at'] <= time()) {
            throw new NativeError('device_revoked', 401);
        }
        $user = $this->one('SELECT * FROM users WHERE id = ?'.($lock ? $this->lockSuffix() : ''), [$device['user_id']]);
        // Lock order is user -> device -> scope. Revoking another device of the
        // same user cannot deadlock with that device's in-flight request.
        if ($lock) {
            $device = $this->one('SELECT * FROM familyhub_devices WHERE token_hash = ?'.$this->lockSuffix(), [$hash]);
            if (!$device || $device['revoked_at'] !== null || (int)$device['expires_at'] <= time()) {
                throw new NativeError('device_revoked', 401);
            }
        }
        $account = $this->one('SELECT * FROM familyhub_accounts WHERE user_id = ?', [$device['user_id']]);
        if (!$user || (int)$user['is_active'] !== 1 || (int)$user['is_ldap_user'] !== 0 ||
                !$account || !hash_equals($device['account_id'], $account['account_id']) ||
                (int)$user['disable_login_form'] !== 0 || !hash_equals($device['credentials_hash'], $this->fingerprint($user))) {
            throw new NativeError('device_revoked', 401);
        }
        NativeCryptoAccountTombstoneV2::assertAccount($this->pdo,$account['account_id']);
        $user['account_id'] = $account['account_id'];
        return ['user' => $user, 'device' => $device];
    }

    /** Live same-scope list context, including legacy deleted-item group history. */
    protected function shoppingContextRecord(array $inbox,$record=null)
    {
        $payload=$record && !(int)$record['deleted']?json_decode($record['payload'],true,32,JSON_THROW_ON_ERROR):[];
        $ids=[$payload['listId']??null,explode(':',$inbox['group_key'])[1]??null];
        foreach ($this->many("SELECT group_key FROM familyhub_inbox WHERE scope_id=? AND target_type='shoppingItem' AND target_id=? AND recipient_account_id=? AND id<? ORDER BY id DESC LIMIT 20",[$inbox['scope_id'],$inbox['target_id'],$inbox['recipient_account_id'],$inbox['id']]) as $previous) { $ids[]=explode(':',$previous['group_key'])[1]??null; }
        foreach (array_unique(array_filter($ids)) as $id) {
            $list=$this->one("SELECT * FROM familyhub_records WHERE scope_id=? AND id=? AND type='shoppingList' AND deleted=0",[$inbox['scope_id'],$id]);
            if ($list) { return $list; }
        }
        return null;
    }

    protected function financialRecordType($type)
    {
        return in_array($type,['financeAccount','financeEntry','financeTransfer','personalFinanceEntry','personalFinanceAccount','financeRecurrenceRule'],true);
    }

    protected function fingerprint(array $user)
    {
        return hash('sha256', json_encode([$user['password'], (int)$user['twofactor_activated'], $user['twofactor_secret']], JSON_THROW_ON_ERROR));
    }

    /** Worker lifecycle gate shares the same parent-before-child lock order as API writes. */
    protected function lockScopeLifecycle($id)
    {
        if(NativeCryptoFence::workerBlocked($this->pdo,$id)){return null;}
        $links=$this->one('SELECT organization_id,parent_scope_id FROM familyhub_scopes WHERE id=?',[$id]);
        $parentId=$links['parent_scope_id']??$links['organization_id']??null;
        $parent=$parentId?$this->one('SELECT * FROM familyhub_scopes WHERE id=?'.$this->lockSuffix(),[$parentId]):null;
        $scope=$this->one('SELECT * FROM familyhub_scopes WHERE id=?'.$this->lockSuffix(),[$id]);
        if (!$scope) { return null; }
        // The fence can commit while this worker waits for the parent/child locks.
        if(NativeCryptoFence::workerBlocked($this->pdo,$id)||$parentId&&NativeCryptoFence::workerBlocked($this->pdo,$parentId)){return null;}
        $scope['archived']=(int)($scope['archived']??0) || (int)($parent['archived']??0);
        if (($parent['deleted_at']??null)!==null) { $scope['deleted_at']=$parent['deleted_at']; }
        return $scope;
    }

    /** Inbox discovery uses alias i; this only selects candidates, never grants
     * delivery authority. Each lease/send rechecks under lifecycle locks. */
    protected function notificationWorkerDiscoverySql()
    {
        $legacy = NativeCryptoFence::workerDiscoverySql($this->pdo, 'i.scope_id');
        $crypto = NativeCryptoFence::workerDiscoverySql($this->pdo, 'i.scope_id', true);
        return "((i.kind LIKE 'crypto2.%' AND ".$crypto.") OR (i.kind NOT LIKE 'crypto2.%' AND ".$legacy.'))';
    }

    protected function lockNotificationDeliveryScope(array $inbox)
    {
        return str_starts_with($inbox['kind'], 'crypto2.')
            ? (new NativeCryptoNotificationV2($this->container))->lockDeliveryScope($inbox['scope_id'])
            : $this->lockScopeLifecycle($inbox['scope_id']);
    }

    protected function scope($id, $userId, $write = false, $owner = false)
    {
        // Parent before child: leadership changes and project reads share lock order.
        $parent = $this->one('SELECT organization_id,parent_scope_id FROM familyhub_scopes WHERE id=?', [$id]);
        $parentId=$parent['parent_scope_id']??$parent['organization_id']??null;
        if ($parentId) { $this->one('SELECT id FROM familyhub_scopes WHERE id=?'.$this->lockSuffix(), [$parentId]); }
        $scope = $this->one('SELECT * FROM familyhub_scopes WHERE id = ?'.$this->lockSuffix(), [$id]);
        $member = $scope ? $this->one('SELECT * FROM familyhub_members WHERE scope_id = ? AND user_id = ?', [$id, $userId]) : null;
        $account = $this->one('SELECT account_id FROM familyhub_accounts WHERE user_id = ?', [$userId]);
        if (!$scope) { throw new NativeError('scope_unavailable',409); }
        if (($scope['deleted_at']??null)!==null) { throw new NativeError('scope_deleted',409); }
        if (!$account) { throw new NativeError('permission_revoked',403); }
        $directRole=$member && $member['account_id']===$account['account_id'] && (int)$member['active']===1 ? $member['role'] : null;
        $scope=(new NativeOrganizationAccess($this->container))->decorate($scope,$account['account_id'],$directRole);
        if (!$scope || ($write && $scope['role'] === 'viewer') || ($owner && $scope['role'] !== 'owner' && !((int)$scope['effective_access_policy_version']===3 && $scope['role']==='member'))) {
            throw new NativeError('permission_revoked', 403);
        }
        if(!$this->cryptoAccess){NativeCryptoFence::guard($this->pdo,$id);if($parentId){NativeCryptoFence::guard($this->pdo,$parentId);}}
        if($write){(new NativeConnectedWritePolicy($this->container,$this->bearer,$this->ip))->requireAccount($account['account_id']);}
        if ($write && (int)($scope['archived']??0)===1) { throw new NativeError('scope_archived',403); }
        if ($scope['kind'] === 'personal') {
            $private = $this->one('SELECT scope_id FROM familyhub_personal_scopes WHERE account_id=?', [$account['account_id']]);
            if ((int)$scope['owner_id'] !== (int)$userId || $member['role'] !== 'owner' || !$private || $private['scope_id'] !== $id) { throw new NativeError('permission_revoked', 403); }
        }
        // Effective role has already been resolved with the account binding.
        return $scope;
    }

    protected function advance($scope)
    {
        $sequence = (int)$scope['sequence'] + 1;
        $this->change('UPDATE familyhub_scopes SET sequence = ? WHERE id = ?', [$sequence, $scope['id']]);
        return $sequence;
    }

    protected function scopeWire(array $scope)
    {
        if(!$this->cryptoAccess){NativeCryptoFence::guard($this->pdo,$scope['id']);}
        return ['id' => $scope['id'], 'address'=>$scope['address']??null,'metadataRevision'=>(int)($scope['metadata_revision']??0), 'kind' => $scope['kind'], 'name' => $scope['name'], 'role' => $scope['role'], 'sequence' => (int)$scope['sequence'], 'archived'=>(int)($scope['archived']??0)===1, 'parentScopeId'=>$scope['parent_scope_id']??$scope['organization_id']??null, 'parentScopeKind'=>$scope['parent_scope_kind']??null, 'organizationId' => $scope['organization_id'] ?? null, 'projectRootId'=>$scope['project_root_id']??(!empty($scope['organization_id']) ? $scope['id'] : null), 'requiredRecordContractVersion' => (int)($scope['required_record_contract'] ?? 1), 'accessPolicyVersion'=>(int)($scope['effective_access_policy_version']??$scope['access_policy_version']??1), 'accessRevision'=>(int)($scope['effective_access_revision']??$scope['access_revision']??0), 'organizationLeader'=>(bool)($scope['organization_leader']??false), 'accessSource'=>$scope['access_source']??'direct'];
    }

    protected function userWire(array $user)
    {
        return ['id' => (int)$user['id'], 'accountId' => $user['account_id'], 'username' => $user['username'], 'displayName' => $user['name'] ?: $user['username']];
    }

    protected function serverId() { return $this->one('SELECT server_id FROM familyhub_instance WHERE id = 1')['server_id']; }

    protected function deviceWire(array $device)
    {
        return ['id' => $device['id'], 'name' => $device['name'], 'expiresAt' => (int)$device['expires_at']];
    }

    protected function uuid($value)
    {
        if (!is_string($value) || !preg_match('/^[a-f0-9]{8}-[a-f0-9]{4}-[1-5][a-f0-9]{3}-[89ab][a-f0-9]{3}-[a-f0-9]{12}$/D', $value)) {
            throw new NativeError('validation_error');
        }
        return $value;
    }

    protected function newUuid()
    {
        $bytes = random_bytes(16);
        $bytes[6] = chr((ord($bytes[6]) & 15) | 64);
        $bytes[8] = chr((ord($bytes[8]) & 63) | 128);
        $hex = bin2hex($bytes);
        return substr($hex, 0, 8).'-'.substr($hex, 8, 4).'-'.substr($hex, 12, 4).'-'.substr($hex, 16, 4).'-'.substr($hex, 20);
    }

    protected function text($value, $maximum, $empty = false)
    {
        if (!is_string($value) || strlen($value) > $maximum || (!$empty && trim($value) === '') || str_contains($value, "\0") || !mb_check_encoding($value, 'UTF-8')) {
            throw new NativeError('validation_error');
        }
        return $value;
    }

    protected function username($value)
    {
        $name = strtolower(trim($this->text($value, 64)));
        if ($name === 'jsonrpc' || !preg_match('/^[a-z0-9_.-]{3,64}$/D', $name)) { throw new NativeError('validation_error'); }
        return $name;
    }

    protected function fields(array $value, array $required, array $optional = [])
    {
        if (array_diff($required, array_keys($value)) || array_diff(array_keys($value), array_merge($required, $optional))) {
            throw new NativeError('validation_error');
        }
    }

    protected function hashRequest($operation, array $params)
    {
        return hash('sha256', $this->canonical(['op' => $operation, 'params' => $params]));
    }

    protected function canonical($value)
    {
        if (is_array($value)) {
            if (!array_is_list($value)) { ksort($value); }
            foreach ($value as &$part) { $part = json_decode($this->canonical($part), true, 32, JSON_THROW_ON_ERROR); }
        }
        return json_encode($value, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES | JSON_THROW_ON_ERROR);
    }

    protected function replay($scopeId, $userId, $id, $hash)
    {
        $saved = $this->one('SELECT * FROM familyhub_operations WHERE scope_id = ? AND user_id = ? AND id = ?', [$scopeId, $userId, $id]);
        if (!$saved) { return null; }
        if (!hash_equals($saved['request_hash'], $hash)) { throw new NativeError('idempotency_mismatch', 409); }
        return ['status' => (int)$saved['status'], 'body' => json_decode($saved['response'], true, 32, JSON_THROW_ON_ERROR)];
    }

    protected function remember($scopeId, $userId, $id, $hash, array $body, $status = 200)
    {
        $this->change('INSERT INTO familyhub_operations(scope_id,user_id,id,request_hash,response,status) VALUES(?,?,?,?,?,?)', [$scopeId, $userId, $id, $hash, json_encode($body, JSON_THROW_ON_ERROR), $status]);
    }
}
