<?php
/** Synthetic signed invitations, historical viewer reservations and membership planning. */
use Kanboard\Plugin\FamilyHub\Model\NativeCryptoInvitationV2 as Invitations;
use Kanboard\Plugin\FamilyHub\Model\NativeCryptoV2Codec as V2;
use Kanboard\Plugin\FamilyHub\Model\NativeCryptoScopeV2 as Scopes;
require __DIR__.'/crypto5-invitation-preauthorization-memory-fixture.php';

[$sid,$body,$head]=scopeFixture(3,$owner);
$scope=$prepared->access($sid,$owner);
$account=$recipient['user']['account_id'];
$invites=new Invitations($container);
sql('INSERT INTO familyhub_crypto_scope_origins VALUES(?,?,?,?)',[$sid,$owner['user']['account_id'],json_encode(signCommand('crypto2.scope.origin',['scopeId'=>$sid],$owner)),time()]);
$payload=[
    'scopeId'=>$sid,'invitationId'=>uid(),'recipient'=>['kind'=>'username','value'=>'synthetic_recipient','accountId'=>$account],
    'role'=>'viewer','expiresAt'=>time()+3600,'language'=>'sl','expectedAccessRevision'=>0,'membershipHeadHash'=>$head,
    'authorDirectoryHeadHash'=>$owner['head'],'tokenHash'=>hash('sha256',random_bytes(32))
];
foreach (['crypto2.invitations.create','crypto2.invitations.resend'] as $op) {
    $request=$payload;
    if ($op==='crypto2.invitations.resend') $request['replacesInvitationId']=uid();
    denied(fn()=>$invites->write($op,$request,$owner,signCommand($op,$request,$owner)),'validation_error',$op.' rejects a new viewer grant');
}
$resolve=['scopeId'=>$sid,'recipient'=>'synthetic_recipient','role'=>'viewer'];
denied(fn()=>$prepared->resolve($resolve,$owner),'crypto_invitation_preauthorization_policy','conditional viewer grant cannot be prepared');
$resolve['role']='member';
$binding=$prepared->resolve($resolve,$owner)['preauthorization'];
$active=$payload;
$active['invitationId']=uid();$active['tokenHash']=hash('sha256',random_bytes(32));$active['role']='member';
$active['preauthorization']=$binding;
$created=$invites->write('crypto2.invitations.create',$active,$owner,signCommand('crypto2.invitations.create',$active,$owner));
ck($created['invitation']['id']===$active['invitationId']&&count($scopes->effectiveMembers($sid))===1,'valid signed member invitation succeeds without granting access');

$member=$binding['member'];
$viewer=array_replace($member,['role'=>'viewer','financeRole'=>'read','manageKeys'=>false]);
$payload['preauthorization']=array_replace($binding,['member'=>$viewer]);
$proof=signCommand('crypto2.invitations.create',$payload,$owner);
$id=$payload['invitationId'];$hash=V2::hash((object)$proof);
sql('INSERT INTO familyhub_crypto_invitations_v2 VALUES(?,?,?,?,?,?,?,?,?,?,?,?,?,?,NULL)',[$id,$sid,$owner['user']['account_id'],$owner['device']['id'],'username','synthetic_recipient',$account,'viewer',$payload['tokenHash'],time(),$payload['expiresAt'],'pending',json_encode($proof),'sl']);
$slot=['accountId'=>$account,'invitationId'=>$id,'invitationScopeId'=>$sid,'preauthorizationProofHash'=>$hash];
sql("INSERT INTO familyhub_crypto_invitation_reservations_v5 VALUES(?,?,?,?,?,?,'reserved')",[$sid,$account,$id,$sid,$hash,json_encode($viewer)]);
$accept=['scopeId'=>$sid,'invitationId'=>$id,'tokenHash'=>$payload['tokenHash'],'creatorProofHash'=>$hash,'role'=>'viewer','expiresAt'=>$payload['expiresAt'],'membershipHeadHash'=>$head,'authorDirectoryHeadHash'=>$recipient['head']];
denied(fn()=>$invites->write('crypto2.invitations.accept',$accept,$recipient,signCommand('crypto2.invitations.accept',$accept,$recipient)),'invitation_invalid','old pending recipient consent cannot activate a viewer');
denied(fn()=>$invites->intent($sid,['invitationId'=>$id],$viewer),'invitation_invalid','old consent cannot finalize a viewer addition');
denied(fn()=>$prepared->intent($sid,$slot,$viewer),'invitation_invalid','old signed reservation cannot enter a new head');
ck(count($prepared->reservations($sid))===0 && count($prepared->reservations($sid,true))===1,'the old reservation is retained for revocation and excluded from live key recipients');
ck(json_decode(sql('SELECT authorization FROM familyhub_crypto_invitations_v2 WHERE id=?',[$id])[0]['authorization'],true)===$proof,'old signed invitation remains byte-verifiable');

sql("INSERT INTO familyhub_members VALUES(?,?,?,'viewer',1)",[$sid,$recipient['user']['id'],$account]);
$body['expectedAccessRevision']=0;$body['accessRevision']=1;$body['accessBasis']=$scopes->accessBasis($scope);
$plan=new ReflectionMethod(Scopes::class,'membershipPlan');
$apply=new ReflectionMethod(Scopes::class,'applyMembershipPlan');
$propose=fn($candidate)=>$plan->invoke($scopes,$scope,$candidate,$scopes->current($sid),$owner);
$update=$body;$update['members'][]=$member;
denied(fn()=>$propose($update),'crypto_invitation_acceptance_required','retired viewer cannot be promoted by editing the encrypted roster');
$update['members'][1]=$viewer;
denied(fn()=>$propose($update),'validation_error','retired direct viewer cannot receive new encrypted keys');
sql("UPDATE familyhub_members SET role='member' WHERE scope_id=? AND account_id=?",[$sid,$account]);
denied(fn()=>$propose($update),'validation_error','current member cannot be demoted to a viewer');
sql("UPDATE familyhub_members SET role='viewer' WHERE scope_id=? AND account_id=?",[$sid,$account]);
$apply->invoke($scopes,$scope,$propose($body));
ck((int)sql('SELECT active FROM familyhub_members WHERE scope_id=? AND account_id=?',[$sid,$account])[0]['active']===0 && count(sql('SELECT * FROM familyhub_scope_revocations WHERE scope_id=? AND account_id=?',[$sid,$account]))===1,'signed removal deactivates the direct reader and records revocation');
ck(sql('SELECT state FROM familyhub_crypto_invitation_reservations_v5 WHERE invitation_id=?',[$id])[0]['state']==='retired','removal retires the historical conditional grant');
// The signed child head can outlive its parent's SQL membership and reservation.
[$child,$childBody,$childHash]=scopeFixture(3,$owner,'project',$sid);
$childScope=$prepared->access($child,$owner);
$old=$childBody;
$old['members'][]=$viewer;$old['epoch']=2;$old['previousHeadHash']=$childHash;
installHead($child,$old,$owner);
$childBody['expectedAccessRevision']=(int)$childScope['effective_access_revision'];
$childBody['accessRevision']=$childBody['expectedAccessRevision'];
$childBody['accessBasis']=$scopes->accessBasis($childScope);
$childPlan=fn($candidate)=>$plan->invoke($scopes,$childScope,$candidate,$scopes->current($child),$owner);
denied(fn()=>$childPlan($childBody),'crypto_access_changed','removing the old signed child reader increments the access revision after parent cleanup');
$childBody['accessRevision']++;
$apply->invoke($scopes,$childScope,$childPlan($childBody));
ck(count(sql('SELECT * FROM familyhub_scope_revocations WHERE scope_id=? AND account_id=?',[$child,$account]))===1,'child rotation records loss even when its SQL projection had already lost the reader');

// A surviving parent membership allows access without becoming a direct project grant.
sql("UPDATE familyhub_members SET active=1,role='member' WHERE account_id=? AND scope_id=?",[$account,$sid]);
sql("INSERT INTO familyhub_members VALUES(?,?,?,'viewer',1)",[$child,$recipient['user']['id'],$account]);
$childScope=$prepared->access($child,$owner);
$childBody['members'][]=$member;
$childBody['expectedAccessRevision']=(int)$childScope['effective_access_revision'];
$childBody['accessRevision']=$childBody['expectedAccessRevision'];
$childBody['accessBasis']=$scopes->accessBasis($childScope);
$overlap=$plan->invoke($scopes,$childScope,$childBody,$scopes->current($child),$owner);
$apply->invoke($scopes,$childScope,$overlap);
ck(sql('SELECT role FROM familyhub_members WHERE scope_id=? AND account_id=?',[$child,$account])[0]['role']==='viewer' && $prepared->access($child,$recipient)['access_source']==='spaceMembership','an inherited member retains access without a direct promotion');

// A new parent reservation is eligible for the child rotation before parent consent.
sql("UPDATE familyhub_members SET active=0 WHERE scope_id=? AND account_id=?",[$sid,$account]);
$proofHash=$created['invitation']['creatorProofHash'];
$newSlot=['accountId'=>$account,'invitationId'=>$active['invitationId'],'preauthorizationProofHash'=>$proofHash,'invitationScopeId'=>$sid];
$prepared->synchronize($prepared->access($sid,$owner),[$newSlot],[$member]);
$childBody['membershipIntents']=[['accountId'=>$account,'invitationId'=>$active['invitationId'],'preauthorizationProofHash'=>$proofHash]];
$childBody['invitationPreauthorizations']=[$newSlot];
$childScope=$prepared->access($child,$owner);
$childBody['expectedAccessRevision']=(int)$childScope['effective_access_revision'];
$childBody['accessRevision']=$childBody['expectedAccessRevision'];
$childBody['accessBasis']=$scopes->accessBasis($childScope);
$conditional=$scopes->validateMembershipPlan($childScope,$childBody,$scopes->current($child),$owner);
ck(!$conditional['changed'] && $conditional['additions'][$account]['preauthorizationInherited'],'fresh signed parent reservation uses the published child revision over an old direct reader');
$apply->invoke($scopes,$childScope,$conditional);
$direct=sql('SELECT role FROM familyhub_members WHERE scope_id=? AND account_id=?',[$child,$account]);
ck($direct[0]['role']==='viewer' && !$prepared->consented($active['invitationId']),'preparing child keys neither materializes a direct member grant nor invents parent consent');
denied(fn()=>$prepared->access($child,$recipient),'permission_revoked','child access remains denied until the fresh parent invitation is accepted');

echo json_encode(['status'=>'pass','checks'=>$checks]).PHP_EOL;
