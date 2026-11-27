<?php
namespace Kanboard\Plugin\FamilyHub\Model;
/** One authority for derived read access. Never creates project edit grants. */

class NativeOrganizationAccess extends NativeDatabase
{

    public function leader($organization, $accountId, $includeRetiredReaders = false)
    {
        if ($organization && $this->one('SELECT scope_id FROM familyhub_moderation_blocks WHERE scope_id=? AND account_id=?',[$organization['id'],$accountId])) { return false; }
        if (!$organization || $organization['kind'] !== 'organization' || (int)$organization['access_policy_version'] !== 2) {
            return false;
        }
        $member = $this->one('SELECT m.role FROM familyhub_members m JOIN familyhub_accounts a ON a.account_id=m.account_id AND a.user_id=m.user_id JOIN users u ON u.id=a.user_id WHERE m.scope_id=? AND m.account_id=? AND m.active=1 AND u.is_active=1', [$organization['id'], $accountId]);
        return $member && ($includeRetiredReaders || in_array($member['role'],['owner','member'],true)) && ($member['role'] === 'owner' || (bool)$this->one('SELECT account_id FROM familyhub_organization_leaders WHERE scope_id=? AND account_id=?', [$organization['id'], $accountId]));
    }

    public function directMember($scopeId, $accountId, $includeRetiredReaders = false)
    {
        if ($this->one('SELECT scope_id FROM familyhub_moderation_blocks WHERE scope_id=? AND account_id=?',[$scopeId,$accountId])) { return null; }
        $member = $this->one('SELECT m.*,u.username,u.name FROM familyhub_members m JOIN familyhub_accounts a ON a.account_id=m.account_id AND a.user_id=m.user_id JOIN users u ON u.id=a.user_id WHERE m.scope_id=? AND m.account_id=? AND m.active=1 AND u.is_active=1', [$scopeId, $accountId]);
        return $member && ($includeRetiredReaders || in_array($member['role'],['owner','member'],true)) ? $member : null;
    }

    public function decorate($scope, $accountId, $directRole = null, $includeRetiredReaders = false)
    {
        if (!$scope || ($scope['deleted_at']??null)!==null || $this->one('SELECT scope_id FROM familyhub_moderation_blocks WHERE scope_id=? AND account_id=?',[$scope['id'],$accountId])) { return null; }
        if (!$includeRetiredReaders && !in_array($directRole,['owner','member'],true)) { $directRole = null; }
        $parentId = $scope['parent_scope_id'] ?? $scope['organization_id'] ?? null;
        $parent = $parentId ? $this->one('SELECT * FROM familyhub_scopes WHERE id=?', [$parentId]) : null;
        $organization = $scope['kind'] === 'organization' ? $scope : ($parent && $parent['kind']==='organization' ? $parent : null);
        $leader = $this->leader($organization, $accountId, $includeRetiredReaders);
        $version = (int)($parent['access_policy_version'] ?? $scope['access_policy_version'] ?? 1);
        $inherited = $version===3 && $scope['kind']==='project' && $parent && in_array($parent['kind'],['household','organization'],true) ? $this->directMember($parentId,$accountId,$includeRetiredReaders) : null;
        if ($directRole === null && !$inherited && !($scope['kind']==='project' && $leader)) { return null; }
        $role = $directRole ?? ($inherited ? ($inherited['role']==='owner' ? 'member' : $inherited['role']) : 'viewer');
        if ($inherited && $inherited['role']!=='viewer' && $role==='viewer') { $role='member'; }
        if ($parent && ($parent['deleted_at']??null)!==null) { return null; }
        $scope['archived']=(int)($scope['archived']??0) || (int)($parent['archived']??0);
        $scope['role'] = $role;
        $scope['effective_access_policy_version'] = $version;
        $scope['effective_access_revision'] = (int)($scope['access_revision']??0) + ($parent ? (int)$parent['access_revision'] : 0);
        $scope['organization_leader'] = $version===3 ? $scope['kind']==='organization' && $role==='owner' : $leader;
        $scope['parent_scope_kind'] = $parent['kind'] ?? null;
        $scope['access_source'] = $directRole === null ? ($inherited ? 'spaceMembership' : 'leadership') : 'direct';
        return $scope;
    }

    public function automaticFinanceRead($scope)
    {
        $version=(int)($scope['effective_access_policy_version'] ?? 1);
        return $version===3 && $scope['kind']!=='personal' || $version===2 && (($scope['kind']==='project' && !empty($scope['organization_id'])) || ($scope['kind']==='organization' && !empty($scope['organization_leader'])));
    }

    /** Effective union, used by notifications, assignees and member management. */
    public function members($scopeId, $includeRetiredReaders = false)
    {
        $scope=$this->one('SELECT * FROM familyhub_scopes WHERE id=?',[$scopeId]);
        if (!$scope) { return []; }
        $ids=[$scopeId];$parent=$scope['parent_scope_id']??$scope['organization_id']??null;
        if ($parent && (int)($this->one('SELECT access_policy_version FROM familyhub_scopes WHERE id=?',[$parent])['access_policy_version']??1)===3) { $ids[]=$parent; }
        $accounts=$this->many('SELECT DISTINCT m.account_id FROM familyhub_members m WHERE m.scope_id IN ('.implode(',',array_fill(0,count($ids),'?')).') AND m.active=1 ORDER BY m.account_id',$ids);
        $result=[];
        foreach ($accounts as $account) {
            $effective=$this->visibleScope($scopeId,$account['account_id'],$includeRetiredReaders);
            if (!$effective) { continue; }
            $direct=$this->directMember($scopeId,$account['account_id'],$includeRetiredReaders);
            $parentMember=$parent ? $this->directMember($parent,$account['account_id'],$includeRetiredReaders) : null;
            $member=$direct ?? $parentMember;
            if (!$member) { continue; }
            $result[]=['userId'=>(int)$member['user_id'],'accountId'=>$member['account_id'],'username'=>$member['username'],'displayName'=>$member['name']?:$member['username'],'role'=>$effective['role'],'active'=>true,'accessSource'=>$effective['access_source'],'membershipScopeId'=>$direct?$scopeId:$parent,'accessSources'=>array_values(array_filter([$direct?'direct':null,$effective['access_source']==='leadership'?'leadership':($parentMember?'spaceMembership':null)])),'inheritedFromScopeId'=>$parentMember?$parent:null,'organizationLeader'=>$effective['organization_leader']];
        }
        return $result;
    }

    /** Used before pagination by both crypto catalog routes. */
    public static function catalogVisibilitySql()
    {
        return "(NOT EXISTS (SELECT 1 FROM familyhub_moderation_blocks b WHERE b.scope_id=s.id AND b.account_id=?)
            AND NOT EXISTS (SELECT 1 FROM familyhub_scopes p WHERE p.id=COALESCE(s.parent_scope_id,s.organization_id) AND p.deleted_at IS NOT NULL)
            AND (EXISTS (SELECT 1 FROM familyhub_members m WHERE m.scope_id=s.id AND m.account_id=? AND m.user_id=? AND m.active=1 AND m.role IN ('owner','member'))
            OR EXISTS (SELECT 1 FROM familyhub_members m JOIN familyhub_scopes p ON p.id=m.scope_id
                LEFT JOIN familyhub_organization_leaders l ON l.scope_id=p.id AND l.account_id=m.account_id
                WHERE p.id=COALESCE(s.parent_scope_id,s.organization_id) AND s.kind='project' AND m.account_id=? AND m.user_id=? AND m.active=1 AND m.role IN ('owner','member')
                AND NOT EXISTS (SELECT 1 FROM familyhub_moderation_blocks b WHERE b.scope_id=p.id AND b.account_id=m.account_id)
                AND ((p.access_policy_version=3 AND p.kind IN ('household','organization'))
                  OR (p.access_policy_version=2 AND p.kind='organization' AND (m.role='owner' OR l.account_id IS NOT NULL))))))";
    }

    /** Only a stored revocation authorizes disclosure of a previously held scope. */
    public function revocationNotices($accountId, $scopeIds = null)
    {
        $args=[$accountId];
        $where='';
        if ($scopeIds !== null) {
            $where=' AND s.id IN ('.implode(',',array_fill(0,count($scopeIds),'?')).')';
            $args=array_merge($args,$scopeIds);
        }
        $rows=$this->many('SELECT s.id AS scope_id,s.deleted_at FROM familyhub_scope_revocations r
            JOIN familyhub_scopes s ON s.id=r.scope_id WHERE r.account_id=?'.$where.' ORDER BY s.id',$args);
        return array_values(array_filter($rows,fn($row)=>!$this->visibleScope($row['scope_id'],$accountId)));
    }

    /** Explicit server decision, never synthesized from a missing listing. */

    public function reconcileRevocations($scopeIds, $accountId)
    {
        foreach (array_unique($scopeIds) as $scopeId) {
            $this->change('DELETE FROM familyhub_scope_revocations WHERE scope_id=? AND account_id=?', [$scopeId, $accountId]);
            if (!$this->visibleScope($scopeId, $accountId) && $this->one('SELECT id FROM familyhub_scopes WHERE id=?', [$scopeId])) {
                $this->change('INSERT INTO familyhub_scope_revocations VALUES(?,?)', [$scopeId, $accountId]);
            }
        }
    }

    public function relatedScopeIds($scopeId)
    {
        return array_merge([$scopeId], array_column($this->many('SELECT id FROM familyhub_scopes WHERE parent_scope_id=? OR organization_id=? ORDER BY id', [$scopeId,$scopeId]), 'id'));
    }

    public function visibleScope($scopeId, $accountId, $includeRetiredReaders = false)
    {
        $scope = $this->one('SELECT * FROM familyhub_scopes WHERE id=?', [$scopeId]);
        if (!$scope) {
            return null;
        }
        $member = $this->one('SELECT m.role FROM familyhub_members m JOIN familyhub_accounts a ON a.account_id=m.account_id AND a.user_id=m.user_id JOIN users u ON u.id=a.user_id WHERE m.scope_id=? AND m.account_id=? AND m.active=1 AND u.is_active=1', [$scopeId, $accountId]);
        return $this->decorate($scope, $accountId, $member['role'] ?? null, $includeRetiredReaders);
    }
}
