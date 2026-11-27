<?php
// Exercise the same authenticated read routes and SQL migrations as the plugin, in disposable SQLite.
require __DIR__.'/account-changes-fixture.php';

use Kanboard\Plugin\FamilyHub\Model\NativeCryptoNotificationV2;
use Kanboard\Plugin\FamilyHub\Model\NativeCryptoScopeV2;
use Kanboard\Plugin\FamilyHub\Model\NativeFinanceAccess;
use Kanboard\Plugin\FamilyHub\Model\NativeOrganizationAccess;
use Kanboard\Plugin\FamilyHub\Model\NativeScopeService;
use function Kanboard\Plugin\FamilyHub\Schema\version_24;

function space($n,$kind,$version,$parent=null) {
    sql('INSERT INTO familyhub_scopes(id,kind,name,owner_id,sequence,created_at,access_policy_version,parent_scope_id) VALUES(?,?,?,1,0,1,?,?)',
        [id($n),$kind,'Synthetic scope',$version,$parent===null?null:id($parent)]);
    sql("INSERT INTO familyhub_members VALUES(?,1,?,'owner',1)",[id($n),id(1)]);
    sql('INSERT INTO familyhub_finance_policy(scope_id,enabled,revision,sequence) VALUES(?,1,1,0)',[id($n)]);
}
function viewGrant($n,$role) {
    sql('INSERT INTO familyhub_members VALUES(?,2,?,?,1)',[id($n),id(2),$role]);
}

space(11,'household',3); viewGrant(11,'viewer');
space(12,'project',3,11); viewGrant(12,'member');
space(13,'project',3,11);
space(14,'household',3); viewGrant(14,'member');
space(15,'project',3,14); viewGrant(15,'viewer');
space(16,'project',1); viewGrant(16,'viewer');
space(17,'organization',2); viewGrant(17,'member');
space(18,'project',2,17); viewGrant(18,'viewer');
space(19,'organization',2); viewGrant(19,'viewer');
space(20,'project',2,19);
foreach ([17,19] as $n) { sql('INSERT INTO familyhub_organization_leaders(scope_id,account_id) VALUES(?,?)',[id($n),id(2)]); }
sql("INSERT INTO familyhub_finance_grants VALUES(?,?,'write')",[id(16),id(2)]);
version_24($pdo);
version_24($pdo);
space(21,'project',3,11);

$container=['db'=>$db];
$access=new NativeOrganizationAccess($container);
$finance=new NativeFinanceAccess($container);
$crypto=new NativeCryptoScopeV2($container);
$notifications=new NativeCryptoNotificationV2($container);
$scopes=new NativeScopeService($container,bearer(2));
$user=sql('SELECT * FROM users WHERE id=2')->fetch(PDO::FETCH_ASSOC)+['account_id'=>id(2)];
$actor=['user'=>$user,'device'=>['id'=>id(102)]];
$denied=array_map('id',[11,13,16,19,20]);
foreach ($denied as $sid) {
    ck($access->visibleScope($sid,id(2))===null && !$finance->visible($sid,id(2),true),'retired grant has no scope or finance visibility '.$sid);
}
ck($access->visibleScope(id(12),id(2))['access_source']==='direct','independent project member remains eligible');
ck($access->visibleScope(id(15),id(2))['access_source']==='spaceMembership','valid parent membership supersedes retired project reader');
ck($access->visibleScope(id(18),id(2))['access_source']==='leadership','policy-two leader retains derived project read via valid parent membership');
ck($access->visibleScope(id(20),id(2),true)['role']==='viewer','stored former leader/reader remains available for signed cleanup planning');
ck($access->visibleScope(id(16),id(1))['role']==='owner','owner of former reader scope retains access');
$changes=$scopes->execute('scopes.list',['includeAccessChanges'=>true,'includeOrganizations'=>true]);
ck($changes['revokedScopeIds']===$denied && !in_array(id(21),$changes['revokedScopeIds'],true),'full notices are idempotent and exclude surviving grants and future projects');
$selector=array_map('id',range(11,21));
$changes=$scopes->execute('scopes.list',['includeAccessChanges'=>true,'accessChangesOnly'=>true,'scopeIds'=>$selector]);
ck($changes['revokedScopeIds']===$denied && $changes['deletedScopeIds']===[],'scoped polling confirms the same revocations');
foreach (['crypto2.scope.headGet','crypto2.grants.list'] as $operation) {
    deny(fn()=>$crypto->read($operation,['scopeId'=>id(16)],$actor),'permission_revoked',$operation.' checks current eligibility before reading retained proofs');
}
deny(fn()=>$crypto->author(id(16),str_repeat('a',64),1,0,$actor,'content',true,true),'permission_revoked','record-policy writes still require current scope admission');
deny(fn()=>$finance->policyForCrypto(id(16),$user),'permission_revoked','an old explicit finance grant does not bypass scope revocation');
ck(!$notifications->recipientVisible(id(16),id(2),'content'),'notification delivery filters the former reader');
$stored=$crypto->effectiveMembers(id(16),true);
ck(in_array(id(2),array_column($stored,'accountId'),true) && !in_array(id(2),array_column($crypto->effectiveMembers(id(16)),'accountId'),true),'new key recipients and stored removal planning use distinct membership projections');
deny(fn()=>$crypto->assertCurrentMembership($access->visibleScope(id(16),id(1)),[
    'access_revision'=>0,'payload'=>json_encode(['members'=>[['accountId'=>id(2),'role'=>'viewer']]])]),
    'crypto_scope_rotation_required','business writes stop while a former reader still knows the active key');

// A candidate staged before the upgrade may still name a retired recipient.
$staged=new class($container) extends NativeCryptoScopeV2 {
    public $candidate;
    public function current($sid) { return ['head_hash'=>str_repeat('a',64)]; }
    public function head($sid,$hash) { return $this->candidate; }
    public function refreshPending($sid,$current) {}
};
$staged->candidate=['payload'=>json_encode(['members'=>[['accountId'=>id(2),'role'=>'viewer']]]),
    'state'=>'historical','previous_head_hash'=>str_repeat('a',64)];
$ownerActor=['user'=>['id'=>1,'account_id'=>id(1)]];
$put=['headHash'=>str_repeat('b',64),'keySourceHeadHash'=>str_repeat('a',64),'keyId'=>id(900),
    'accountId'=>id(2),'domain'=>'content','epoch'=>2,'expectedGeneration'=>0,'recipients'=>[]];
deny(fn()=>$staged->write('crypto2.grants.put',['scopeId'=>id(16)]+$put,$ownerActor,[]),
    'crypto_scope_rotation_required','pending envelope upload with a retired recipient is rejected');
deny(fn()=>$staged->write('crypto2.grants.put',['scopeId'=>id(18)]+$put,$ownerActor,[]),
    'crypto_scope_head_conflict','independent project-leadership recipient proceeds to ordinary signed candidate validation');

$page=$crypto->catalog(['limit'=>1],$actor); $catalog=array_column($page['scopes'],'id');
while ($page['hasMore']) {
    $page=$crypto->catalog(['limit'=>1,'afterId'=>$page['nextAfterId']],$actor);
    $catalog=array_merge($catalog,array_column($page['scopes'],'id'));
}
$eligible=array_map('id',[5,12,14,15,17,18]);
ck($catalog===$eligible,'crypto catalog paginates only eligible scopes');
$service=new ObservedChanges($container,bearer(2));
$fresh=$service->readOnly(null);
ck(array_column($fresh['scopes'],'scopeId')===$eligible,'account polling uses the same eligible scope set as catalog');
[$bytes]=explode('.',$fresh['cursor']);$old=json_decode(base64_decode($bytes),true);
$formerly=array_merge($eligible,$denied); sort($formerly,SORT_STRING);
$old['account']['access']=hash('sha256',json_encode([$formerly,null],JSON_THROW_ON_ERROR));
foreach ($denied as $sid) { $old['scopes'][$sid]=$old['scopes'][id(5)]; }
$bytes=base64_encode(json_encode($old,JSON_THROW_ON_ERROR));
$key=hash_hmac('sha256',"JivieAccountChanges/v1\n",base64_decode(FAMILYHUB_ACCOUNT_MAIL_KEY_BASE64),true);
$delta=$service->readOnly($bytes.'.'.hash_hmac('sha256',$bytes,$key));
ck($delta['accountDomains']===['access'] && $delta['scopes']===[] && !$service->readOnly($delta['cursor'])['changed'],'a pre-cutover cursor wakes revocation review once with unchanged DB counters');
echo "SUCCESS $checks reader retirement controls\n";
