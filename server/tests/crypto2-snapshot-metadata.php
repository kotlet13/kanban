<?php
/** Isolated development database only. Exercises the actual transaction wrapper. */
require '/var/www/app/app/common.php';
if (!defined('FAMILYHUB_DEVELOPMENT_MODE') || FAMILYHUB_DEVELOPMENT_MODE !== true) {
    throw new RuntimeException('Synthetic database required');
}
use Kanboard\Plugin\FamilyHub\Model\NativeDatabase;
use Kanboard\Plugin\FamilyHub\Model\NativeError;

class SnapshotMetadataProbe extends NativeDatabase
{
    public static $queries = 0;

    protected function query($sql, array $params = [])
    {
        ++self::$queries;
        return parent::query($sql, $params);
    }

    public function runSnapshot(callable $read) { return $this->transaction($read, false, true); }
    public function block($scope, $account)
    {
        return $this->one('SELECT scope_id FROM familyhub_moderation_blocks WHERE scope_id=? AND account_id=?', [$scope, $account]);
    }
    public function addBlock($scope, $account)
    {
        $this->change('INSERT INTO familyhub_moderation_blocks(scope_id,account_id,created_at) VALUES(?,?,?)', [$scope, $account, time()]);
    }
    public function ordinaryRead() { return $this->one('SELECT 1'); }
}

function expectSnapshot($condition, $description)
{
    if (!$condition) { throw new RuntimeException($description); }
    echo "PASS: $description\n";
}

$one = new SnapshotMetadataProbe($container);
$two = new SnapshotMetadataProbe($container);
$scope = bin2hex(random_bytes(16));
$member = bin2hex(random_bytes(16));
$other = bin2hex(random_bytes(16));
$one->runSnapshot(function () use ($one, $two, $scope, $member, $other) {
    SnapshotMetadataProbe::$queries = 0;
    expectSnapshot($one->block($scope, $member) === null && $two->block($scope, $member) === null && SnapshotMetadataProbe::$queries === 1,
        'nested readers share a missing block row only for identical parameters');
    $two->block($scope, $other);
    $two->block($other, $member);
    expectSnapshot(SnapshotMetadataProbe::$queries === 3, 'both account and scope distinguish block lookups');
    $one->ordinaryRead();
    $two->ordinaryRead();
    expectSnapshot(SnapshotMetadataProbe::$queries === 5, 'non-allowlisted SQL always executes');
    try {
        $one->addBlock($scope, $member);
        throw new RuntimeException('read snapshot accepted a write');
    } catch (NativeError $e) {
        expectSnapshot($e->errorCode === 'crypto_authority_snapshot_read_only', 'snapshot write guard is preserved');
    }
});
$one->addBlock($scope, $member);
$one->runSnapshot(function () use ($one, $two, $scope, $member) {
    SnapshotMetadataProbe::$queries = 0;
    $r = $one->block($scope, $member);
    expectSnapshot($r === ['scope_id'=>$scope], 'a fresh snapshot observes the block added after the old snapshot');
    $r['scope_id'] = 'caller-local';
    expectSnapshot($two->block($scope, $member) === ['scope_id'=>$scope] && SnapshotMetadataProbe::$queries === 1,
        'a caller modifying its result cannot modify the cached database row');
    for ($i=0; $i<260; ++$i) { $one->block($scope, (string)$i); }
    $n = SnapshotMetadataProbe::$queries;
    $one->block($scope, '259');
    expectSnapshot(SnapshotMetadataProbe::$queries === $n+1, 'overflow falls through to SQL without changing the row');
});
try {
    $one->runSnapshot(function () use ($one, $scope, $member) {
        $one->block($scope, $member);
        throw new RuntimeException('abort fixture');
    });
} catch (RuntimeException $e) {
    if ($e->getMessage() !== 'abort fixture') { throw $e; }
}
SnapshotMetadataProbe::$queries = 0;
$one->block($scope, $member);
$two->block($scope, $member);
expectSnapshot(SnapshotMetadataProbe::$queries === 2, 'after rollback ordinary readers execute on every call');
