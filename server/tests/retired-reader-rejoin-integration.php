<?php
/** Run via test-retired-reader-rejoin.py with the pre-cutover plugin for seed and the new plugin for upgrade. */
define('JIVIE_CRYPTO_TEST_HELPERS_ONLY',true);
require __DIR__.'/crypto2-scope-integration.php';
require __DIR__.'/crypto2-record-helpers.php';
use Kanboard\Plugin\FamilyHub\Model\NativeCryptoCodec;
use Kanboard\Plugin\FamilyHub\Model\NativeCryptoScopeV2;

function rejoinActor($name) {
    $user=user($name);$root=keys();$device=keys();$epoch=uid();$bundle=base64_encode(random_bytes(96));
    foreach ([&$root,&$device] as &$key) {
        $key['pair']=sodium_crypto_box_keypair();
        $key['boxPublic']=base64_encode(sodium_crypto_box_publickey($key['pair']));
    }
    unset($key);
    $snapshot=['version'=>2,'serverId'=>$user['serverId'],'accountId'=>$user['user']['accountId'],
        'rootSigningKeyBase64'=>$root['signPublic'],'rootEncryptionKeyBase64'=>$root['boxPublic'],
        'recoveryRootCiphertextHash'=>hash('sha256',base64_decode($bundle)),'recoveryRootEpochId'=>$epoch,
        'identityEpochId'=>$epoch,'devices'=>[dev2($user,$device,$epoch)],'keyringEntries'=>[]];
    $payload=['rootSigningKeyBase64'=>$root['signPublic'],'rootEncryptionKeyBase64'=>$root['boxPublic'],
        'deviceSigningKeyBase64'=>$device['signPublic'],'deviceEncryptionKeyBase64'=>$device['boxPublic'],'keyringCiphertextBase64'=>$bundle];
    call('crypto2.account.initialize',request2('crypto2.account.initialize',$payload,$user,$root,$snapshot,null,'root'),$user);
    return ['user'=>$user,'root'=>$root,'device'=>$device,'state'=>call('crypto2.account.status',[],$user)];
}

function rejoinCatalog($scope,$owner) {
    $catalog=call('crypto2.scopes.catalog',[],$owner['user']);
    return array_values(array_filter($catalog['scopes'],fn($row)=>$row['id']===$scope['id']))[0];
}

function rejoinHead($scope,$owner,$reader,$role,$history,$intents=[],$membershipChange=true) {
    $previous=$history ? end($history)['head'] : null;
    $epoch=count($history)+1;
    $catalog=rejoinCatalog($scope,$owner);
    $scope['accessRevision']=$catalog['accessRevision'];
    $sid=$scope['id'];
    $closure=[];$hashes=null;
    if ($previous) {
        $service=new NativeCryptoScopeV2($GLOBALS['container']);
        foreach (['content','finance'] as $domain) {
            $hash=hash_init('sha256');$count=0;
            foreach ($service->manifestRows($sid,$domain) as $row) {
                hash_update($hash,NativeCryptoCodec::canonical((object)$row)."\n");$count++;
            }
            $hashes[$domain]=hash_final($hash);
            $closure[$domain]=['expectedSequence'=>$service->domainSequence($sid,$domain),'recordCount'=>$count,'manifestHash'=>$hashes[$domain]];
        }
    }
    $body=candidate2($scope,$owner['state'],$epoch,$previous['headHash']??null,$hashes);
    $body['accessBasis']=$catalog['accessBasis'];
    $body['membershipIntents']=$intents;
    if ($previous && $membershipChange) $body['accessRevision']++;
    if ($role!==null) {
        $s=$reader['state']['snapshot'];
        $body['members'][]=['accountId'=>$s['accountId'],'rootSigningKeyBase64'=>$s['rootSigningKeyBase64'],
            'rootEncryptionKeyBase64'=>$s['rootEncryptionKeyBase64'],'recoveryRootEpochId'=>$s['recoveryRootEpochId'],
            'identityEpochId'=>$s['identityEpochId'],'directoryHeadHash'=>$reader['state']['headHash'],
            'deviceSnapshotHash'=>$reader['state']['deviceSnapshotHash'],'role'=>$role,'financeRole'=>$role==='member'?'write':'read','manageKeys'=>$role==='member'];
        usort($body['members'],fn($a,$b)=>strcmp($a['accountId'],$b['accountId']));
    }
    $keys=['content'=>random_bytes(32),'finance'=>random_bytes(32)];
    foreach ($keys as $domain=>$value) $body['keyCommitments'][$domain]=hash('sha256',"JivieScopeKey/v2\n".$value);
    $author=$owner['user'];$signer=$owner['device'];
    $put=send2('crypto2.scope.headPut',$body,$author,$signer);
    $head=call('crypto2.scope.headGet',['scopeId'=>$sid,'headHash'=>$put['headHash']],$author);
    $entry=['head'=>$head,'keys'=>$keys];$history[]=$entry;
    foreach (array_keys($keys) as $domain) {
        if ($previous) send2('crypto2.scope.closeDomain',['scopeId'=>$sid,'candidateHeadHash'=>$head['headHash'],'domain'=>$domain,
            'epoch'=>$previous['payload']['epoch'],'membershipHeadHash'=>$previous['headHash'],'authorDirectoryHeadHash'=>$owner['state']['headHash'],
            'historyBasis'=>'reviewedRecoveryBaseline']+$closure[$domain],$author,$signer);
        foreach ($role===null?[$owner]:[$owner,$reader] as $actor) {
            foreach ($history as $source) {
                $envelopes=[];
                foreach (['device'=>[$actor['user']['device']['id'],$actor['device']],'recovery'=>[$actor['state']['snapshot']['recoveryRootEpochId'],$actor['root']]] as $kind=>[$id,$key]) {
                    $envelopes[]=['recipientKind'=>$kind,'recipientId'=>$id,'publicKeyBase64'=>$key['boxPublic'],'sealedEnvelopeBase64'=>base64_encode(sodium_crypto_box_seal($source['keys'][$domain],base64_decode($key['boxPublic'])))];
                }
                send2('crypto2.grants.put',['scopeId'=>$sid,'headHash'=>$head['headHash'],'keySourceHeadHash'=>$source['head']['headHash'],
                    'keyId'=>$source['head']['payload']['keyIds'][$domain],'accountId'=>$actor['user']['user']['accountId'],'domain'=>$domain,
                    'epoch'=>$source['head']['payload']['epoch'],'expectedGeneration'=>0,'recipients'=>$envelopes],$author,$signer);
            }
        }
    }
    $manifest=call('crypto2.grants.manifest',['scopeId'=>$sid,'headHash'=>$head['headHash']],$author);
    $activationScope=$scope;
    if ($previous) unset($activationScope['parentScopeId']); // The topology companion applies only at project creation.
    $reply=activateLifecycleHead2($activationScope,$head,$manifest,$owner['state'],$author,$signer);
    ck($reply['state']==='keysReady'&&$reply['epoch']===$epoch,'owner activates signed epoch '.$epoch);
    return $entry;
}

function verifyDeviceKey($scope,$entry,$actor) {
    $head=$entry['head'];
    $found=call('crypto2.grants.list',['scopeId'=>$scope['id'],'headHash'=>$head['headHash'],'domain'=>'content','epoch'=>$head['payload']['epoch']],$actor['user']);
    $mine=array_values(array_filter($found['grants'][0]['recipients'],fn($g)=>$g['recipientKind']==='device' && $g['recipientId']===$actor['user']['device']['id']));
    ck(count($mine)===1 && sodium_crypto_box_seal_open(base64_decode($mine[0]['sealedEnvelopeBase64']),$actor['device']['pair'])===$entry['keys']['content'],'account opens its own content key for epoch '.$head['payload']['epoch']);
}

$file='/tmp/test-retired-reader-seed';
if (($argv[1]??null)==='seed') {
    $owner=rejoinActor('reader_owner');$reader=rejoinActor('former_reader');
    $scope=send2('crypto2.scope.create',['id'=>uid(),'kind'=>'household'],$owner['user'],$owner['device'])['scope'];
    q("INSERT INTO familyhub_members(scope_id,user_id,account_id,role,active) VALUES(?,?,?,'viewer',1)",[$scope['id'],$reader['user']['user']['id'],$reader['user']['user']['accountId']]);
    q('UPDATE familyhub_scopes SET access_revision=1 WHERE id=?',[$scope['id']]);$scope['accessRevision']=1;
    $old=rejoinHead($scope,$owner,$reader,'viewer',[]);
    verifyDeviceKey($scope,$old,$reader);
    $parentCatalog=rejoinCatalog($scope,$owner);
    $child=send2('crypto2.scope.create',['id'=>uid(),'kind'=>'project','parentScopeId'=>$scope['id'],
        'expectedParentAccessRevision'=>$parentCatalog['accessRevision'],'expectedParentAccessBasis'=>$parentCatalog['accessBasis']],$owner['user'],$owner['device'])['scope'];
    q("INSERT INTO familyhub_members(scope_id,user_id,account_id,role,active) VALUES(?,?,?,'viewer',1)",[$child['id'],$reader['user']['user']['id'],$reader['user']['user']['accountId']]);
    $oldChild=rejoinHead($child,$owner,$reader,'viewer',[]);
    verifyDeviceKey($child,$oldChild,$reader);
    if (file_put_contents($file,serialize([$scope,$owner,$reader,$old,$child,$oldChild]),LOCK_EX)===false) throw new RuntimeException('seed not saved');
    echo json_encode(['phase'=>'seed','checks'=>$checks,'result'=>'pass']).PHP_EOL;
    exit;
}
if (($argv[1]??null)!=='upgrade') throw new RuntimeException('expected seed or upgrade');
[$scope,$owner,$reader,$old,$child,$oldChild]=unserialize(file_get_contents($file),['allowed_classes'=>false]);
$sid=$scope['id'];$target=$reader['user']['user']['accountId'];
deny(fn()=>call('crypto2.scope.headGet',['scopeId'=>$sid],$reader['user']),'permission_revoked','old account loses current scope access on upgrade');
deny(fn()=>call('crypto2.scope.headGet',['scopeId'=>$child['id']],$reader['user']),'permission_revoked','overlapping retired parent and project reader grants lose access on upgrade');
$removed=rejoinHead($scope,$owner,$reader,null,[$old]);$scope['accessRevision']++;
ck(q('SELECT active,role FROM familyhub_members WHERE scope_id=? AND account_id=?',[$sid,$target])[0]['active']==0 && count(q('SELECT scope_id FROM familyhub_scope_revocations WHERE scope_id=? AND account_id=?',[$sid,$target]))===1,'revocation recorded without changing the historical role to member');
ck(q('SELECT account_id FROM familyhub_crypto_grant_entries_v2 WHERE scope_id=? AND head_hash=? AND account_id=?',[$sid,$removed['head']['headHash'],$target])===[],'rotated key envelopes omit former reader');
deny(fn()=>call('crypto2.grants.list',['scopeId'=>$sid,'headHash'=>$removed['head']['headHash'],'domain'=>'content','epoch'=>2],$reader['user']),'permission_revoked','former reader cannot fetch epoch 2 key');
$historical=call('crypto2.scope.headGet',['scopeId'=>$sid,'headHash'=>$old['head']['headHash']],$owner['user']);
ck($historical['authorization']===$old['head']['authorization'] && $historical['payload']===$old['head']['payload'],'historical viewer proposal retains the original signed bytes');
$rec=call('crypto2.invitations.resolve',['scopeId'=>$sid,'recipient'=>$reader['user']['username']],$owner['user'])['recipient'];
$payload=['scopeId'=>$sid,'invitationId'=>uid(),'recipient'=>$rec,'role'=>'member','expiresAt'=>time()+3600,'language'=>'sl','expectedAccessRevision'=>$scope['accessRevision'],
    'membershipHeadHash'=>$removed['head']['headHash'],'authorDirectoryHeadHash'=>$owner['state']['headHash'],'tokenHash'=>hash('sha256',random_bytes(32))];
$invite=send2('crypto2.invitations.create',$payload,$owner['user'],$owner['device'])['invitation'];
$accept=send2('crypto2.invitations.accept',['scopeId'=>$sid,'invitationId'=>$invite['id'],'tokenHash'=>$payload['tokenHash'],'creatorProofHash'=>$invite['creatorProofHash'],'role'=>'member',
    'expiresAt'=>$payload['expiresAt'],'membershipHeadHash'=>$removed['head']['headHash'],'authorDirectoryHeadHash'=>$reader['state']['headHash']],$reader['user'],$reader['device']);
ck($accept['state']==='pendingKeys','same account signs fresh member consent');
deny(fn()=>call('crypto2.scope.headGet',['scopeId'=>$sid],$reader['user']),'permission_revoked','acceptance alone does not restore live scope access');
deny(fn()=>call('crypto2.scope.headGet',['scopeId'=>$child['id']],$reader['user']),'permission_revoked','pending parent keys do not release project keys');
$joined=rejoinHead($scope,$owner,$reader,'member',[$old,$removed],[['accountId'=>$target,'invitationId'=>$invite['id'],'acceptanceProofHash'=>$accept['acceptanceProofHash']]]);
$now=call('crypto2.scope.headGet',['scopeId'=>$sid],$reader['user']);
$my=array_values(array_filter($now['payload']['members'],fn($m)=>$m['accountId']===$target));
ck($now['headHash']===$joined['head']['headHash'] && $my[0]['role']==='member','same account reads the new signed shared head as a member');
verifyDeviceKey($scope,$joined,$reader);
ck((int)q('SELECT active FROM familyhub_members WHERE scope_id=? AND account_id=? AND role=?',[$sid,$target,'member'])[0]['active']===1 && q('SELECT * FROM familyhub_scope_revocations WHERE scope_id=? AND account_id=?',[$sid,$target])===[],'fresh activation restores member SQL access and clears the prior revocation');
$inherited=rejoinCatalog($child,$owner);
$childJoined=rejoinHead($child,$owner,$reader,'member',[$oldChild],[],false);
$activeChild=call('crypto2.scope.headGet',['scopeId'=>$child['id']],$reader['user']);
$member=array_values(array_filter($activeChild['payload']['members'],fn($m)=>$m['accountId']===$target))[0];
ck($activeChild['headHash']===$childJoined['head']['headHash'] && $member['role']==='member'
    && $activeChild['payload']['accessRevision']===$inherited['accessRevision'],'child activates inherited member with the catalog revision');
foreach (['content','finance'] as $domain) ck($activeChild['payload']['keyCommitments'][$domain]!==$oldChild['head']['payload']['keyCommitments'][$domain],'child rotates the '.$domain.' key');
verifyDeviceKey($child,$childJoined,$reader);
$direct=q('SELECT role FROM familyhub_members WHERE scope_id=? AND account_id=?',[$child['id'],$target]);
ck($direct[0]['role']==='viewer','consenting to parent membership does not convert the child direct grant');
echo json_encode(['phase'=>'upgrade','checks'=>$checks,'result'=>'pass','fixture'=>'same database, household, child project, owner, recipient, and devices across plugin upgrade']).PHP_EOL;
