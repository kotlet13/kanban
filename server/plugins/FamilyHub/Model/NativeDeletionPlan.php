<?php
namespace Kanboard\Plugin\FamilyHub\Model;

/** Computes a deletion graph without writing. Returned mutations remain internal. */
class NativeDeletionPlan extends NativeDatabase
{
    const SYSTEM_ACTOR = '00000000-0000-4000-8000-000000000000';

    public function build(array $user, array $scopes)
    {
        $id=(int)$user['id'];$account=$user['account_id'];$mutations=[];$resolutions=[];$owned=[];$shared=[];$blocks=[];$versions=[];$organizationLinks=[];$linkedFacts=[];
        $impact=['personalScopes'=>0,'personalRecords'=>0,'personalFinanceRecords'=>0,'devices'=>$this->n('familyhub_devices','user_id=?',[$id]),'sharedMemberships'=>0,'kanboardAssignedTasks'=>$this->n('tasks','owner_id=?',[$id]),'kanboardAssignedSubtasks'=>$this->n('subtasks','user_id=?',[$id]),'sharedRecordsDeleted'=>0,'sharedRecordsUpdated'=>0,'sharedFinanceRecordsDeleted'=>0,'sharedFinanceRecordsUpdated'=>0,'kanboardTasksDeleted'=>$this->n('tasks','creator_id=?',[$id]),'kanboardCommentsDeleted'=>$this->n('comments','user_id=?',[$id]),'kanboardFilesDeleted'=>$this->n('task_has_files','user_id=?',[$id])+$this->n('project_has_files','user_id=?',[$id])];
        if ($user['role']==='app-admin' && $this->n('users',"role='app-admin' AND is_active=1",[])<2) { $blocks[]=['code'=>'last_admin','count'=>1]; }
        // Shared legacy projects and tasks lack durable author IDs/revision contracts.
        // Their owned private-project deletion is allowed only without other members.
        $private=$this->many('SELECT p.id FROM projects p WHERE p.is_private=1 AND p.owner_id=?',[$id]);
        foreach ($private as $p) {
            if ($this->n('project_has_users','project_id=? AND user_id<>?',[$p['id'],$id]) || $this->n('tasks','project_id=? AND creator_id<>?',[$p['id'],$id]) || $this->n('comments','task_id IN (SELECT id FROM tasks WHERE project_id=?) AND user_id<>?',[$p['id'],$id]) || $this->n('project_has_files','project_id=? AND user_id<>?',[$p['id'],$id]) || $this->n('task_has_files','task_id IN (SELECT id FROM tasks WHERE project_id=?) AND user_id<>?',[$p['id'],$id]) || $this->n('subtasks','task_id IN (SELECT id FROM tasks WHERE project_id=?)',[$p['id']]) || $this->n('subtask_time_tracking','subtask_id IN (SELECT id FROM subtasks WHERE task_id IN (SELECT id FROM tasks WHERE project_id=?)) AND user_id<>?',[$p['id'],$id])) { $blocks[]=['code'=>'legacy_shared_private_project','count'=>1]; }
        }
        $unsafeTasks=$this->many('SELECT id FROM tasks WHERE creator_id=?',[$id]);
        foreach ($unsafeTasks as $task) {
            if ($this->n('comments','task_id=? AND user_id<>?',[$task['id'],$id]) || $this->n('task_has_files','task_id=? AND user_id<>?',[$task['id'],$id]) || $this->n('subtasks','task_id=?',[$task['id']])) { $blocks[]=['code'=>'legacy_task_has_other_contributions','count'=>1]; }
        }
        foreach ($scopes as $s) {
            $sid=$s['id'];$members=$this->many('SELECT m.*,u.name,u.username,u.is_active FROM familyhub_members m LEFT JOIN users u ON u.id=m.user_id WHERE scope_id=? ORDER BY user_id',[$sid]);
            $generic=$this->many('SELECT * FROM familyhub_records WHERE scope_id=? ORDER BY id',[$sid]);
            $finance=$this->many('SELECT * FROM familyhub_finance_records WHERE scope_id=? ORDER BY id',[$sid]);
            $paymentEvents=$this->many('SELECT * FROM familyhub_payment_events WHERE scope_id=? ORDER BY event_id',[$sid]);
            $paymentProjections=$this->many('SELECT * FROM familyhub_payment_projections WHERE scope_id=? ORDER BY event_id',[$sid]);
            $effectiveMembers=(new NativeOrganizationAccess($this->container))->members($sid);
            $related=(bool)(new NativeOrganizationAccess($this->container))->visibleScope($sid,$account) || (bool)array_filter($paymentEvents,fn($e)=>$e['payer_account_id']===$account) || (int)$s['owner_id']===$id || count(array_filter($members,fn($m)=>(int)$m['user_id']===$id));
            foreach (array_merge($generic,$finance) as $r) { if ($r['created_by']===$account || $r['updated_by']===$account || str_contains($r['payload']??'',$account)) { $related=true;break; } }
            if (!$related) { continue; }
            $versions[]=[$paymentEvents,$paymentProjections];
            if ($paymentEvents) {
                $legs=0;foreach($paymentEvents as $event){$legs+=count(json_decode($event['data'],true,32,JSON_THROW_ON_ERROR)['reimbursements']);}
                $linkedFacts[]=['scopeId'=>(new NativeFinanceAccess($this->container))->visible($sid,$account,true)?$sid:null,'eventsRetainedIfScopeKept'=>count($paymentEvents),'eventsDeletedIfScopeDeleted'=>count($paymentEvents),'refundLegs'=> $legs,'reason'=>'retained_shared_financial_fact'];
            }
            $versions[]=[$s,$members,$effectiveMembers,$generic,$finance,$this->one('SELECT * FROM familyhub_finance_policy WHERE scope_id=?',[$sid])];
            if ($s['kind']==='personal' && (int)$s['owner_id']===$id) {
                $impact['personalScopes']++;$impact['personalRecords']+=count($generic);$impact['personalFinanceRecords']+=count($finance);
                if (count(array_filter($members,fn($m)=>(int)$m['user_id']!==$id))) { $blocks[]=['code'=>'personal_scope_has_other_member','count'=>1,'scopeId'=>$sid]; }
                continue;
            }
            $member=array_values(array_filter($members,fn($m)=>(int)$m['user_id']===$id));
            if ($member) { $impact['sharedMemberships']++;if ((new NativeFinanceAccess($this->container))->visible($sid,$account)) { $shared[]=['id'=>$sid,'kind'=>$s['kind'],'name'=>$s['name'],'role'=>$member[0]['role']]; } }
            if (!$member && (new NativeOrganizationAccess($this->container))->visibleScope($sid,$account)) { $shared[]=['id'=>$sid,'kind'=>$s['kind'],'name'=>$s['name'],'role'=>(new NativeOrganizationAccess($this->container))->visibleScope($sid,$account)['role']]; }
            if ((int)$s['owner_id']===$id) {
                $eligible=array_values(array_filter($members,fn($m)=>(int)$m['user_id']!==$id && $m['role']==='member' && (int)$m['active']===1 && (int)$m['is_active']===1 && $this->one('SELECT user_id FROM familyhub_accounts WHERE account_id=? AND user_id=?',[$m['account_id'],$m['user_id']])));
                if ((int)($s['access_policy_version']??1)===3 || !empty($s['parent_scope_id'])) { $eligible=array_map(fn($m)=>['user_id'=>$m['userId'],'account_id'=>$m['accountId'],'name'=>$m['displayName'],'username'=>$m['username']],array_values(array_filter($effectiveMembers,fn($m)=>$m['userId']!==$id))); }
                $foreignDocuments=false;
                if ((new NativeAttachmentService($this->container))->available()) { $foreignDocuments=(bool)$this->one('SELECT id FROM familyhub_tables WHERE scope_id=? AND deleted=0 AND created_by<>? LIMIT 1',[$sid,$account]) || (bool)$this->one('SELECT id FROM familyhub_attachments WHERE scope_id=? AND deleted=0 AND owner_account_id<>? LIMIT 1',[$sid,$account]); }
                $externalAccountReferences=$this->many("SELECT scope_id,id,revision FROM familyhub_finance_records WHERE scope_id<>? AND type='financeEntry' AND deleted=0 AND json_extract(payload,'$.accountScopeId')=? ORDER BY scope_id,id",[$sid,$sid]);
                $versions[]=$externalAccountReferences;
                $foreign=(bool)$externalAccountReferences || $foreignDocuments || count(array_filter($members,fn($m)=>(int)$m['user_id']!==$id)) || count(array_filter($effectiveMembers,fn($m)=>$m['userId']!==$id)) || count(array_filter(array_merge($generic,$finance),fn($r)=>!(int)$r['deleted'] && $r['payload']!==null && !in_array($r['created_by'],[$account,self::SYSTEM_ACTOR],true)));
                $owned[]=['id'=>$sid,'kind'=>$s['kind'],'name'=>$s['name'],'canDeleteScope'=>!$foreign,'eligibleSuccessors'=>array_map(fn($m)=>['accountId'=>$m['account_id'],'displayName'=>$m['name'] ?: $m['username']],$eligible)];
                if (in_array($s['kind'],['organization','household'],true)) {
                    foreach ($this->many('SELECT * FROM familyhub_scopes WHERE deleted_at IS NULL AND (parent_scope_id=? OR organization_id=?) ORDER BY id',[$sid,$sid]) as $child) {
                        $canRead=(new NativeFinanceAccess($this->container))->visible($child['id'],$account);
                        $opaque=hash_hmac('sha256','organization-link:'.$sid.':'.$child['id'],$this->fingerprint($user));
                        $token=substr($opaque,0,8).'-'.substr($opaque,8,4).'-4'.substr($opaque,13,3).'-a'.substr($opaque,17,3).'-'.substr($opaque,20,12);
                        $resolutions[]=['scopeId'=>$sid,'recordId'=>$token,'type'=>'organizationProjectLink','action'=>'detachOrganization','name'=>$canRead ? $child['name'] : null,'childScopeId'=>$canRead ? $child['id'] : null];
                        $organizationLinks[]=['organizationId'=>$sid,'childScopeId'=>$child['id'],'recordId'=>$token];
                        $versions[]=['organizationLink'=>$child,'visible'=>$canRead];
                    }
                }
                $blocks[]=['code'=>count($eligible) || !$foreign ?'shared_scope_owner':'shared_scope_without_successor','count'=>1,'scopeId'=>$sid];
            }
            $ownGeneric=array_column(array_filter($generic,fn($r)=>$r['created_by']===$account),'type','id');
            $ownFinance=array_column(array_filter($finance,fn($r)=>$r['created_by']===$account),'type','id');
            foreach ([['familyhub_records',$generic,$ownGeneric,false],['familyhub_finance_records',$finance,$ownFinance,true]] as [$table,$records,$own,$isFinance]) {
                foreach ($records as $r) {
                    $payload=$r['payload']===null ? null:json_decode($r['payload'],true,32,JSON_THROW_ON_ERROR);$before=$payload;$deleted=(int)$r['deleted'];$created=$r['created_by'];$updated=$r['updated_by'];$ownRecord=isset($own[$r['id']]);$structural=false;
                    if ($ownRecord && !$deleted) {
                        if ($r['type']==='shoppingList') {
                            $structural=(bool)array_filter($generic,fn($c)=>$c['type']==='shoppingItem' && !(int)$c['deleted'] && $c['created_by']!==$account && (json_decode($c['payload'],true)['listId']??null)===$r['id']);
                            if ($structural) { $payload['title']='Shared shopping list'; }
                        }
                        if ($r['type']==='project' && ($s['project_root_id']??null)===$r['id']) {
                            $structural=true;$payload['title']='Shared project';$payload['description']='';
                            $payload['availabilityMinutes']=null;$payload['availabilityPeriod']=null;
                            if (isset($payload['phases'])) { foreach ($payload['phases'] as &$phase) { $phase['title']='Shared phase';$phase['milestone']=''; } unset($phase); }
                        }
                        if ($r['type']==='householdPerson') {
                            $structural=(bool)array_filter(array_merge($generic,$finance),function($c) use($account,$r) {
                                if ((int)$c['deleted'] || $c['created_by']===$account) return false;
                                $p=json_decode($c['payload']??'null',true,32,JSON_THROW_ON_ERROR);
                                return in_array($r['id'],[$p['assigneePersonId']??null,$p['payerPersonId']??null,$p['recipientPersonId']??null,$p['createdByPersonId']??null],true) || in_array($r['id'],$p['subjectPersonIds']??[],true);
                            });
                            if ($structural) { $payload['name']='Shared person';$payload['notes']='';$payload['archived']=true; }
                        }
                        if ($r['type']==='financeEntry' && (($payload['accountScopeId']??null)!==null || array_filter($paymentEvents,fn($e)=>$e['entry_id']===$r['id']))) {
                            $structural=true;$payload['title']='Shared financial expense';$payload['notes']='';$payload['category']='';
                        }
                        if ($r['type']==='financeAccount') {
                            $external=(bool)$this->one("SELECT id FROM familyhub_finance_records WHERE scope_id<>? AND type='financeEntry' AND deleted=0 AND json_extract(payload,'$.accountScopeId')=? AND json_extract(payload,'$.accountId')=? LIMIT 1",[$sid,$sid,$r['id']]);
                            $structural=$external ||(bool)array_filter($finance,function($c) use ($account,$r) { $p=json_decode($c['payload']??'null',true); return !(int)$c['deleted'] && $c['created_by']!==$account && in_array($r['id'],[$p['accountId']??null,$p['fromAccountId']??null,$p['toAccountId']??null,$p['ledgerAccountId']??null],true); });
                            $structural=$structural || (bool)$this->one("SELECT movement_id FROM familyhub_payment_cash WHERE scope_id=? AND json_extract(data,'$.accountId')=? LIMIT 1",[$sid,$r['id']]) || (bool)array_filter($finance,fn($f)=>array_filter($paymentEvents,fn($e)=>$e['entry_id']===$f['id']) && (json_decode($f['payload']??'null',true)['accountId']??null)===$r['id']);
                            if ($structural) { $payload['name']='Shared financial account';$payload['ownerAccountId']=null; }
                        }
                        if ($structural) {
                            $canRead=(new NativeFinanceAccess($this->container))->visible($sid,$account,$isFinance);
                            // Opaque resolution ID is meaningful only for this
                            // actor/preview; no financial UUID leaks after revocation.
                            $opaque=hash_hmac('sha256',$sid.':'.$r['id'],$this->fingerprint($user));
                            $token=substr($opaque,0,8).'-'.substr($opaque,8,4).'-4'.substr($opaque,13,3).'-a'.substr($opaque,17,3).'-'.substr($opaque,20,12);
                            $resolution=['scopeId'=>$canRead ? $sid:$token,'recordId'=>$token,'type'=>$r['type'],'action'=>'preserveStructure','name'=>$canRead ? ($before['title']??$before['name']):null];
                            if ($isFinance && $r['type']==='financeAccount' && $canRead) { $resolution['currency']=$before['currency'];$resolution['openingBalanceMinor']=$before['openingBalanceMinor']; }
                            $resolutions[]=$resolution;
                            $blocks[]=['code'=>'shared_structure_resolution','count'=>1,'scopeId'=>$canRead ? $sid:$token];
                        } else { $deleted=1;$payload=null; }
                    }
                    if ($payload!==null) {
                        if (isset($payload['projectId']) && ($ownGeneric[$payload['projectId']]??null)==='project' && ($s['project_root_id']??null)!==$payload['projectId']) { $payload['projectId']=null; if (array_key_exists('phaseId',$payload)) { $payload['phaseId']=null; } }
                        if (isset($payload['taskId']) && ($ownGeneric[$payload['taskId']]??null)==='task') { $payload['taskId']=null; }
                        if (isset($payload['recurrenceRuleId']) && ($ownFinance[$payload['recurrenceRuleId']]??null)==='financeRecurrenceRule') { $payload['recurrenceRuleId']=null;$payload['occurrenceKey']=null; }
                        if (isset($payload['assigneeAccountIds'])) { $payload['assigneeAccountIds']=array_values(array_filter($payload['assigneeAccountIds'],fn($a)=>$a!==$account)); }
                        foreach (['ownerAccountId','payerAccountId','recipientAccountId'] as $key) { if (($payload[$key]??null)===$account) { $payload[$key]=null; } }
                    }
                    if ($created===$account) { $created=$isFinance || $structural ? self::SYSTEM_ACTOR:null; }
                    if ($updated===$account || $payload!==$before || $deleted!==(int)$r['deleted']) { $updated=$isFinance ? self::SYSTEM_ACTOR:null; }
                    if ($payload!==$before || $deleted!==(int)$r['deleted'] || $created!==$r['created_by'] || $updated!==$r['updated_by']) {
                        $mutations[]=['table'=>$table,'scopeId'=>$sid,'id'=>$r['id'],'payload'=>$payload,'deleted'=>$deleted,'created'=>$created,'updated'=>$updated,'revision'=>(int)$r['revision']+1,'ownRecord'=>$ownRecord,'preservedStructure'=>$structural];
                        if ((new NativeFinanceAccess($this->container))->visible($sid,$account,$isFinance)) { $impact[$isFinance ? ($deleted?'sharedFinanceRecordsDeleted':'sharedFinanceRecordsUpdated'):($deleted?'sharedRecordsDeleted':'sharedRecordsUpdated')]++; }
                    }
                }
            }
        }
        $nullableFinancialStructure=count(array_filter($mutations,fn($m)=>$m['table']==='familyhub_finance_records' && $m['preservedStructure'] && array_key_exists('openingBalanceMinor',$m['payload']??[]) && $m['payload']['openingBalanceMinor']===null));
        $policy= $nullableFinancialStructure || count(array_filter(array_merge($shared,$owned),fn($scope)=>$scope['kind']==='organization')) || count(array_filter($resolutions,fn($r)=>in_array($r['type'],['householdPerson','organizationProjectLink','project'],true))) ? 2 : 1;
        $impact['privatePaymentProjectionsDeleted']=$this->n('familyhub_payment_projections',"owner_account_id=? AND json_extract(data,'$.privateAccountId') IS NOT NULL",[$account]);
        $impact['sharedPaymentReceiptsRetained']=$this->n('familyhub_payment_projections',"owner_account_id=? AND json_extract(data,'$.privateAccountId') IS NULL",[$account]);
        if ($linkedFacts || $impact['privatePaymentProjectionsDeleted'] || $impact['sharedPaymentReceiptsRetained']) { $policy=3; }
        $impact['organizationProjectsDetached']=count($organizationLinks);
        $impact['sharedContentAcceptancesDeleted']=$this->n('familyhub_policy_acceptances','account_id=?',[$account]);
        $impact['moderationReportsDeleted']=$this->n('familyhub_moderation_reports',"reporter_account_id=? OR (target_type='user' AND target_id=?) OR EXISTS(SELECT 1 FROM familyhub_records g WHERE target_type='record' AND g.scope_id=familyhub_moderation_reports.scope_id AND g.id=target_id AND g.created_by=?) OR EXISTS(SELECT 1 FROM familyhub_finance_records f WHERE target_type='finance' AND f.scope_id=familyhub_moderation_reports.scope_id AND f.id=target_id AND f.created_by=?)",[$account,$account,$account,$account]);
        // The review also binds private/staged images: a later upload cannot be erased under an old preview.
        $ideaAssets=$this->many('SELECT a.scope_id,a.board_id,a.sha256,a.owner_account_id,a.mime,a.size,a.width,a.height,a.received,a.complete,a.published,a.created_at,s.kind,s.owner_id FROM familyhub_idea_assets a LEFT JOIN familyhub_scopes s ON s.id=a.scope_id WHERE a.owner_account_id=? OR s.owner_id=? ORDER BY a.scope_id,a.board_id,a.sha256',[$account,$id]);
        $versions[]=$ideaAssets;$impact['privateIdeaAssetsDeleted']=0;$impact['stagedIdeaAssetsDeleted']=0;
        foreach($ideaAssets as $asset){if($asset['kind']==='personal'&&(int)$asset['owner_id']===$id){$impact['privateIdeaAssetsDeleted']++;}elseif($asset['owner_account_id']===$account&&!(int)$asset['published']){$impact['stagedIdeaAssetsDeleted']++;}}
        foreach ($owned as &$ownedScope) { $ownedScope['ideaAssetsDeletedIfScopeDeleted']=$this->n('familyhub_idea_assets','scope_id=?',[$ownedScope['id']]);$ownedScope['moderationReportsDeletedIfScopeDeleted']=$this->n('familyhub_moderation_reports','scope_id=?',[$ownedScope['id']]); }unset($ownedScope);
        if ((new NativeAttachmentService($this->container))->available()) {
            $documentTables=$this->many('SELECT t.* FROM familyhub_tables t JOIN familyhub_scopes s ON s.id=t.scope_id WHERE t.created_by=? OR s.owner_id=? ORDER BY t.scope_id,t.id',[$account,$id]);
            $documents=$this->many('SELECT a.*,s.kind AS document_scope_kind,s.owner_id AS document_scope_owner FROM familyhub_attachments a JOIN familyhub_scopes s ON s.id=a.scope_id WHERE a.owner_account_id=? OR s.owner_id=? ORDER BY a.scope_id,a.id',[$account,$id]);
            $documentReports=$this->many("SELECT r.* FROM familyhub_moderation_reports r WHERE (r.target_type='table' AND EXISTS(SELECT 1 FROM familyhub_tables t WHERE t.scope_id=r.scope_id AND t.id=r.target_id AND t.created_by=?)) OR (r.target_type='attachment' AND EXISTS(SELECT 1 FROM familyhub_attachments a WHERE a.scope_id=r.scope_id AND a.id=r.target_id AND a.owner_account_id=?)) ORDER BY r.id",[$account,$account]);
            $versions[]=[$documentTables,$documents,$documentReports];$impact['moderationReportsDeleted']+=count(array_filter($documentReports,fn($r)=>$r['reporter_account_id']!==$account));$impact['stagedAttachmentsDeleted']=count(array_filter($documents,fn($a)=>!(int)$a['deleted'] && !(int)$a['complete'] && $a['owner_account_id']===$account));
            $impact['sharedTablesRetainedIfScopeKept']=count(array_filter($documentTables,fn($t)=>!(int)$t['deleted'] && $t['created_by']===$account));
            $impact['privateAttachmentsDeleted']=count(array_filter($documents,fn($a)=>!(int)$a['deleted'] && $a['document_scope_kind']==='personal' && (int)$a['document_scope_owner']===$id));
            $impact['sharedAttachmentsRetainedIfScopeAndTargetKept']=count(array_filter($documents,fn($a)=>!(int)$a['deleted'] && $a['document_scope_kind']!=='personal' && (int)$a['complete'] && $a['owner_account_id']===$account));
            foreach ($owned as &$ownedScope) { $ownedScope['tablesDeletedIfScopeDeleted']=$this->n('familyhub_tables','scope_id=? AND deleted=0',[$ownedScope['id']]);$ownedScope['attachmentsDeletedIfScopeDeleted']=$this->n('familyhub_attachments','scope_id=? AND deleted=0',[$ownedScope['id']]); }unset($ownedScope);
        }
        $plan=['serverId' =>$this->serverId(),'accountId'=>$account,'policyVersion'=>$policy,'canDelete'=>!$blocks,'blockers'=>$blocks,'impact'=>$impact,'sharedScopes'=>$shared,'ownedScopes'=>$owned,'resolutions'=>$resolutions];
        if ($policy===3) { $plan['linkedFinancialFacts']=$linkedFacts; }
        $plan['previewHash']=hash('sha256',$this->canonical([$plan,$versions,$this->fingerprint($user)]));
        return ['wire'=>$plan,'mutations'=>$mutations,'organizationLinks'=>$organizationLinks,'privateProjects'=>array_column($private,'id')];
    }

    private function n($table,$where,$params) { return (int)$this->one('SELECT COUNT(*) n FROM '.$table.' WHERE '.$where,$params)['n']; }
}
