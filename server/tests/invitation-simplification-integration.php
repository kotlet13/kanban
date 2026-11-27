<?php
/** Synthetic-only identity, policy3 recipient and atomic resend regression. */
umask(0077);
$mail=!in_array('--no-mail',$argv,true);
if($mail){define('FAMILYHUB_ACCOUNT_MAIL_KEY_BASE64',base64_encode(random_bytes(32)));define('FAMILYHUB_SMTP_HOST','127.0.0.1');define('FAMILYHUB_SMTP_PORT',25252);define('FAMILYHUB_SMTP_ENCRYPTION','none');define('FAMILYHUB_SMTP_ALLOW_LOCAL_PLAINTEXT',true);define('FAMILYHUB_SMTP_FROM','sender@capture.invalid');define('FAMILYHUB_PUBLIC_URL','http://127.0.0.1:18380');}
require '/var/www/app/app/common.php';if(session_status()===PHP_SESSION_ACTIVE){session_abort();}
if(!defined('FAMILYHUB_DEVELOPMENT_MODE')||FAMILYHUB_DEVELOPMENT_MODE!==true){throw new RuntimeException('Synthetic only');}
use Kanboard\Plugin\FamilyHub\Model\NativeService;
use Kanboard\Plugin\FamilyHub\Model\NativeError;
use Kanboard\Plugin\FamilyHub\Model\NativeAccountMailCrypto;
use Kanboard\Plugin\FamilyHub\Model\NativeInvitationMailQueue;
$pdo=$container['db']->getConnection();$service=new NativeService($container);$checks=0;$prefix='simple_'.bin2hex(random_bytes(5));$ip='simple-test-'.bin2hex(random_bytes(8));$password=bin2hex(random_bytes(16));
function check($v,$m){global$checks;if(!$v){throw new RuntimeException('FAIL: '.$m);}$checks++;echo 'PASS: '.$m.PHP_EOL;}
function q($s,$p=[]){global$pdo;$q=$pdo->prepare($s);$q->execute($p);$r=$q->fetchAll(PDO::FETCH_ASSOC);$q->closeCursor();return$r;}
function api($op,$p=[],$token=''){global$service,$ip;return$service->dispatch($op,$p,$token?'Bearer '.$token:'',$ip);}
function deny($op,$p,$token,$code){try{api($op,$p,$token);$ok=false;}catch(NativeError$e){$ok=$e->errorCode===$code;}check($ok,$op.' denies '.$code);}
function uuid(){$h=bin2hex(random_bytes(16));return substr($h,0,8).'-'.substr($h,8,4).'-4'.substr($h,13,3).'-a'.substr($h,17,3).'-'.substr($h,20);}
function user($suffix){global$container,$prefix,$password;$container['userModel']->create(['username'=>$prefix.'_'.$suffix,'password'=>$password,'email'=>$prefix.$suffix.'@capture.invalid','role'=>'app-user']);$u=api('auth.login',['username'=>$prefix.'_'.$suffix,'password'=>$password,'deviceName'=>'Simplification test']);api('moderation.acceptPolicy',['policyVersion'=>1],$u['token']);return$u;}
function create($recipient,$scope=null,$token=null){global$root,$owner;return api('invitations3.create',['scopeId'=>($scope??$root)['id'],'recipient'=>$recipient,'role'=>'member','requestId'=>uuid(),'language'=>'sl','accessScope'=>($scope??$root)['kind']==='project'?'project':'space'],$token??$owner['token']);}
function resetRates(){global$owner,$ip,$prefix;q('DELETE FROM familyhub_rate_limits WHERE id IN (?,?)',[hash('sha256','invite-sender:'.$owner['user']['accountId']),hash('sha256','email-invitation-ip:'.$ip)]);foreach(q('SELECT username FROM users WHERE username LIKE ?',[$prefix.'%']) as$u){q('DELETE FROM familyhub_rate_limits WHERE id=?',[hash('sha256','invite-recipient:'.$u['username'])]);}}
function secret($inv){global$container;$job=q('SELECT * FROM familyhub_invitation_mail WHERE invitation_id=?',[$inv['id']])[0];return NativeAccountMailCrypto::decrypt($job['token_cipher'],(new NativeInvitationMailQueue($container))->aad($inv['id']));}
function race($requests){$children=[];$paths=[];try{foreach($requests as$r){if(defined('FAMILYHUB_ACCOUNT_MAIL_KEY_BASE64')){$r['mailKey']=FAMILYHUB_ACCOUNT_MAIL_KEY_BASE64;}$r['ip']='simple-race-'.bin2hex(random_bytes(8));$path='/tmp/simple-race-'.bin2hex(random_bytes(8)).'.json';file_put_contents($path,json_encode($r));$paths[]=$path;$proc=proc_open([PHP_BINARY,'/familyhub-tests/account-race-child.php',$path],[0=>['pipe','r'],1=>['pipe','w'],2=>['pipe','w']],$pipes);stream_set_timeout($pipes[1],20);if(trim(fgets($pipes[1]))!=='ready'){throw new RuntimeException('Race unavailable');}$children[]=[$proc,$pipes];}foreach($children as[$proc,$pipes]){fwrite($pipes[0],"go\n");fflush($pipes[0]);}$out=[];foreach($children as[$proc,$pipes]){$out[]=json_decode(fgets($pipes[1]),true,32,JSON_THROW_ON_ERROR);foreach($pipes as$p){fclose($p);}proc_close($proc);}return$out;}finally{foreach($paths as$p){@unlink($p);}}}
$owner=user('owner');$target=user('target');$wrong=user('wrong');$cap=api('capabilities');
check($cap['features']['usernameInvitations']&&$cap['features']['invitationResend']&&$cap['features']['emailInvitations']===$mail,'capabilities gate username/resend independently of SMTP');
$root=api('scopes.create',['id'=>uuid(),'kind'=>'household','name'=>'Simple household','accessPolicyVersion'=>3,'requestId'=>uuid()],$owner['token'])['scope'];
$child=api('scopes.create',['id'=>uuid(),'kind'=>'project','name'=>'Private project','parentScopeId'=>$root['id'],'requestId'=>uuid()],$owner['token'])['scope'];
$request=['scopeId'=>$child['id'],'recipient'=>'  '.strtoupper($target['user']['username']).'  ','role'=>'member','requestId'=>uuid(),'language'=>'en','accessScope'=>'project'];
$created=api('invitations3.create',$request,$owner['token']);$inv=$created['invitation'];
check(!$created['deliveryQueued']&&!isset($created['token'])&&$inv['recipientEmail']===null&&$inv['recipientUsername']===$target['user']['username'],'username creates private account-bound invitation with no email disclosure or secret');
check(q('SELECT recipient_account_id FROM familyhub_invitations WHERE id=?',[$inv['id']])[0]['recipient_account_id']===$target['user']['accountId']&&q('SELECT * FROM familyhub_invitation_mail WHERE invitation_id=?',[$inv['id']])===[],'native account binding with no SMTP job');
check(api('invitations3.create',$request,$owner['token'])===$created,'recipient create idempotent replay');$changed=$request;$changed['role']='viewer';deny('invitations3.create',$changed,$owner['token'],'idempotency_mismatch');
resetRates();
$changed['requestId']=uuid();deny('invitations3.create',$changed,$owner['token'],'validation_error');
$legacy=create($target['user']['username'],$child)['invitation'];
q("UPDATE familyhub_invitations SET role='viewer' WHERE id=?",[$legacy['id']]);
deny('invitations3.resend',['scopeId'=>$child['id'],'invitationId'=>$legacy['id'],'language'=>'sl','requestId'=>uuid()],$owner['token'],'validation_error');
deny('invitations3.accept',['invitationId'=>$legacy['id']],$target['token'],'invitation_invalid');
check(q('SELECT accepted_at,revoked_at FROM familyhub_invitations WHERE id=?',[$legacy['id']])[0]===['accepted_at'=>null,'revoked_at'=>null],'rejected viewer resend and acceptance preserve the original invitation');
resetRates();
$savedHash=q('SELECT token_hash FROM familyhub_invitations WHERE id=?',[$inv['id']])[0]['token_hash'];$syntheticToken='fhi3_'.str_repeat('a',64);q('UPDATE familyhub_invitations SET token_hash=? WHERE id=?',[hash('sha256',$syntheticToken),$inv['id']]);
check(!api('invitations3.preview',['token'=>$syntheticToken])['registrationAllowed'],'username token preview never offers registration');deny('auth.registerInvitation3',['token'=>$syntheticToken,'username'=>$prefix.'_signup','password'=>$password,'displayName'=>'No automatic join','deviceName'=>'Synthetic'],'','invitation_authentication_required');q('UPDATE familyhub_invitations SET token_hash=? WHERE id=?',[$savedHash,$inv['id']]);
$pending=api('invitations3.pending',[],$target['token'])['invitations'];check(count($pending)===1&&$pending[0]['scope']['id']===$child['id']&&!$pending[0]['registrationAllowed']&&$pending[0]['requiresExplicitAcceptance'],'unverified-email account sees username invitation and explicit acceptance only');
check(api('scopes.list',[],$target['token'])['scopes']===[],'username create and login grant no membership');check(api('invitations3.pending',[],$wrong['token'])['invitations']===[],'wrong identity pending inbox empty');deny('invitations3.accept',['invitationId'=>$inv['id']],$wrong['token'],'invitation_invalid');deny('invitations2.accept',['invitationId'=>$inv['id']],$target['token'],'client_upgrade_required');
$unaccepted=create($target['user']['username'],$child)['invitation'];
// Username reuse cannot transfer an invitation to a new account.
q('UPDATE users SET username=? WHERE id=?',[$prefix.'_renamed',$target['user']['id']]);$replacement=user('target');check(api('invitations3.pending',[],$replacement['token'])['invitations']===[],'recycled username never inherits invitation');api('invitations3.accept',['invitationId'=>$inv['id']],$target['token']);check(api('invitations3.accept',['invitationId'=>$inv['id']],$target['token'])['scope']['id']===$child['id'],'renamed original account accepts and replays explicitly');deny('sync3.pull',['scopeId'=>$root['id'],'cursor'=>0],$target['token'],'permission_revoked');check(api('finance2.policy',['scopeId'=>$child['id']],$target['token'])['grant']==='write','username project membership retains policy3 finance and narrow scope');
resetRates();
foreach([$prefix.'_missing',$owner['user']['username']] as$name){deny('invitations3.create',array_replace($request,['requestId'=>uuid(),'recipient'=>$name]),$owner['token'],'recipient_unavailable');}
$inactive=user('inactive');q('UPDATE users SET is_active=0 WHERE id=?',[$inactive['user']['id']]);deny('invitations3.create',array_replace($request,['requestId'=>uuid(),'recipient'=>$inactive['user']['username']]),$owner['token'],'recipient_unavailable');
$container['userModel']->create(['username'=>$prefix.'_coreonly','password'=>$password,'role'=>'app-user']);deny('invitations3.create',array_replace($request,['requestId'=>uuid(),'recipient'=>$prefix.'_coreonly']),$owner['token'],'recipient_unavailable');
deny('invitations3.create',array_replace($request,['requestId'=>uuid(),'recipientEmail'=>'other@capture.invalid']),$owner['token'],'validation_error');deny('invitations2.create',$request,$owner['token'],'validation_error');deny('invitations3.create',array_replace($request,['requestId'=>uuid(),'recipient'=>$wrong['user']['username']]),$wrong['token'],'permission_revoked');
resetRates();
// Resend is one transaction: same recipient/rights, fresh expiry and identity, old revoked.
$first=create($replacement['user']['username'])['invitation'];q('UPDATE familyhub_invitations SET expires_at=? WHERE id=?',[time()-10,$first['id']]);
$resend=['scopeId'=>$root['id'],'invitationId'=>$first['id'],'requestId'=>uuid(),'language'=>'en'];$renewed=api('invitations3.resend',$resend,$owner['token']);$fresh=$renewed['invitation'];
check($fresh['id']!==$first['id']&&$fresh['expiresAt']>time()+86390&&!$renewed['deliveryQueued']&&$fresh['role']===$first['role']&&$fresh['recipientUsername']===$first['recipientUsername'],'expired username resend creates new identity and 24h expiry with same access');
check(q('SELECT revoked_at FROM familyhub_invitations WHERE id=?',[$first['id']])[0]['revoked_at']!==null,'resend revokes old invitation atomically');check(api('invitations3.resend',$resend,$owner['token'])===$renewed,'resend lost response replays same invitation');deny('invitations3.accept',['invitationId'=>$first['id']],$replacement['token'],'invitation_invalid');deny('invitations3.resend',array_replace($resend,['requestId'=>uuid()]),$owner['token'],'invitation_invalid');deny('invitations3.resend',array_replace($resend,['requestId'=>uuid(),'scopeId'=>$child['id']]),$owner['token'],'invitation_invalid');
api('invitations3.accept',['invitationId'=>$fresh['id']],$replacement['token']);deny('invitations3.resend',['scopeId'=>$root['id'],'invitationId'=>$fresh['id'],'requestId'=>uuid(),'language'=>'sl'],$owner['token'],'invitation_already_accepted');
resetRates();
// Both create and resend require the independent current policy acceptance.
q('DELETE FROM familyhub_policy_acceptances WHERE account_id=?',[$owner['user']['accountId']]);deny('invitations3.resend',array_replace($resend,['requestId'=>uuid()]),$owner['token'],'policy_acceptance_required');deny('invitations3.create',array_replace($request,['requestId'=>uuid(),'recipient'=>$wrong['user']['username']]),$owner['token'],'policy_acceptance_required');api('moderation.acceptPolicy',['policyVersion'=>1],$owner['token']);resetRates();
if(!$mail){deny('invitations3.create',array_replace($request,['requestId'=>uuid(),'recipient'=>$prefix.'email@capture.invalid']),$owner['token'],'email_unavailable');}
else{
 $first=create($prefix.'email@capture.invalid')['invitation'];$oldToken=secret($first);$resend=['scopeId'=>$root['id'],'invitationId'=>$first['id'],'requestId'=>uuid(),'language'=>'en'];
 $trigger='simple_fail_'.bin2hex(random_bytes(4));$sqlite=$pdo->getAttribute(PDO::ATTR_DRIVER_NAME)==='sqlite';
 $pdo->exec($sqlite?"CREATE TRIGGER $trigger BEFORE INSERT ON familyhub_invitation_mail BEGIN SELECT RAISE(ABORT,'synthetic queue failure'); END":"CREATE TRIGGER $trigger BEFORE INSERT ON familyhub_invitation_mail FOR EACH ROW SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='synthetic queue failure'");
 try{try{api('invitations3.resend',$resend,$owner['token']);$failed=false;}catch(Throwable$e){$failed=true;}check($failed,'queue write failure aborts resend');}finally{$pdo->exec("DROP TRIGGER $trigger");}
 check(q('SELECT revoked_at FROM familyhub_invitations WHERE id=?',[$first['id']])[0]['revoked_at']===null&&api('invitations3.preview',['token'=>$oldToken])['invitation']['id']===$first['id'],'failed resend retains valid old invitation and secret');
 $fresh=api('invitations3.resend',$resend,$owner['token']);$newToken=secret($fresh['invitation']);check($newToken!==$oldToken&&$fresh['deliveryQueued']&&$fresh['invitation']['expiresAt']>=time()+86390,'resend retry after rollback queues new encrypted token and expiry');deny('invitations3.preview',['token'=>$oldToken],'','invitation_invalid');
 $job=q('SELECT * FROM familyhub_invitation_mail WHERE invitation_id=?',[$first['id']])[0];check($job['state']==='cancelled'&&$job['token_cipher']===null,'old encrypted mail secret cleared on successful resend');
 $fake=new class { public $messages=[]; public function send($recipient,$purpose,$url,$id,$language,$details){$this->messages[]=compact('recipient','purpose','url','id','language','details');return['accepted'=>true];}};
 $run=(new NativeInvitationMailQueue($container))->run(20,$fake);$messages=array_values(array_filter($fake->messages,fn($m)=>$m['id']===$fresh['invitation']['id']));check(count($messages)===1&&$messages[0]['details']['expiresAt']===$fresh['invitation']['expiresAt']&&$messages[0]['details']['contractVersion']===3&&$messages[0]['language']==='en','queue passes exact expiry, policy and language to understandable mail');
 q("UPDATE familyhub_invitation_mail SET state='cancelled',token_cipher=NULL,lease_token=NULL WHERE invitation_id IN (SELECT i.id FROM familyhub_invitations i JOIN users u ON u.id=i.creator_id WHERE u.username LIKE ?) AND state<>'accepted'",[$prefix.'%']);
}
resetRates();
$raceInv=create($wrong['user']['username'])['invitation'];$resend=['scopeId'=>$root['id'],'invitationId'=>$raceInv['id'],'requestId'=>uuid(),'language'=>'sl'];
$out=race([['operation'=>'invitations3.resend','params'=>$resend,'bearer'=>'Bearer '.$owner['token']],['operation'=>'invitations3.accept','params'=>['invitationId'=>$raceInv['id']],'bearer'=>'Bearer '.$wrong['token']]]);
check(($out[0]['ok']&&!$out[1]['ok']&&$out[1]['error']==='invitation_invalid')||(!$out[0]['ok']&&$out[0]['error']==='invitation_already_accepted'&&$out[1]['ok']),'simultaneous resend and acceptance serialize to exactly one valid result');
$row=q('SELECT accepted_at,revoked_at FROM familyhub_invitations WHERE id=?',[$raceInv['id']])[0];check(($row['accepted_at']===null)!==($row['revoked_at']===null),'raced original is accepted or superseded, never both');
resetRates();$raceInv=create($wrong['user']['username'])['invitation'];$a=['scopeId'=>$root['id'],'invitationId'=>$raceInv['id'],'requestId'=>uuid(),'language'=>'sl'];$b=array_replace($a,['requestId'=>uuid()]);
$out=race([['operation'=>'invitations3.resend','params'=>$a,'bearer'=>'Bearer '.$owner['token']],['operation'=>'invitations3.resend','params'=>$b,'bearer'=>'Bearer '.$owner['token']]]);check(count(array_filter($out,fn($r)=>$r['ok']))===1&&count(array_filter($out,fn($r)=>($r['error']??'')==='invitation_invalid'))===1,'two different concurrent resend requests create one successor');
$winner=api('invitations3.resend',$out[0]['ok']?$a:$b,$owner['token']);check($winner['invitation']['id']!==$raceInv['id'],'concurrent resend winner remains replayable');
// Legacy username cleanup must not revoke or purge a modern invitation bound to
// another account merely because a username was renamed and then reused.
api('scopes.removeMember',['scopeId'=>$root['id'],'userId'=>$replacement['user']['id'],'requestId'=>uuid()],$owner['token']);
check(q('SELECT revoked_at FROM familyhub_invitations WHERE id=?',[$unaccepted['id']])[0]['revoked_at']===null,'removing recycled username leaves original-account invitation valid');
$plan=api('account.deletion.preview',[],$replacement['token']);$deleted=api('account.deletion.confirm',['operationId'=>uuid(),'receiptToken'=>bin2hex(random_bytes(32)),'previewHash'=>$plan['previewHash'],'password'=>$password,'confirmation'=>'DELETE'],$replacement['token']);check($deleted['deleted'],'synthetic recycled-username account deletion completes');
check(count(q('SELECT id FROM familyhub_invitations WHERE id IN (?,?)',[$inv['id'],$unaccepted['id']]))===2,'deleting recycled username preserves other account accepted and pending invitations');
check(in_array($unaccepted['id'],array_column(array_column(api('invitations3.pending',[],$target['token'])['invitations'],'invitation'),'id'),true),'original renamed recipient still sees preserved pending invitation after other account deletion');
resetRates();$limited=array_replace($request,['recipient'=>$prefix.'_quota','requestId'=>uuid()]);for($i=0;$i<5;$i++){$limited['requestId']=uuid();deny('invitations3.create',$limited,$owner['token'],'recipient_unavailable');}$limited['requestId']=uuid();deny('invitations3.create',$limited,$owner['token'],'rate_limited');
echo 'SUCCESS '.$checks.' invitation simplification checks ('.$pdo->getAttribute(PDO::ATTR_DRIVER_NAME).', '.($mail?'encrypted synthetic queue':'SMTP disabled').')'.PHP_EOL;
