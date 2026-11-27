<?php
namespace Kanboard\Plugin\FamilyHub\Schema;

use PDO;

class RetiredReaderRevocations
{
    /** Snapshot only existing scopes. New projects must never be disclosed to a former reader. */
    public static function record(PDO $pdo)
    {
        $pdo->exec("INSERT INTO familyhub_scope_revocations(scope_id,account_id)
            SELECT former.scope_id,former.account_id FROM (
                SELECT m.scope_id,m.account_id FROM familyhub_members m
                JOIN familyhub_accounts a ON a.account_id=m.account_id AND a.user_id=m.user_id
                JOIN familyhub_scopes s ON s.id=m.scope_id
                WHERE m.active=1 AND m.role='viewer' AND s.deleted_at IS NULL
                UNION
                SELECT s.id,m.account_id FROM familyhub_members m
                JOIN familyhub_accounts a ON a.account_id=m.account_id AND a.user_id=m.user_id
                JOIN familyhub_scopes p ON p.id=m.scope_id
                JOIN familyhub_scopes s ON COALESCE(s.parent_scope_id,s.organization_id)=p.id
                LEFT JOIN familyhub_organization_leaders l ON l.scope_id=p.id AND l.account_id=m.account_id
                WHERE m.active=1 AND m.role='viewer' AND p.deleted_at IS NULL AND s.deleted_at IS NULL AND s.kind='project'
                  AND ((p.access_policy_version=3 AND p.kind IN ('organization','household'))
                     OR (p.access_policy_version=2 AND p.kind='organization' AND l.account_id IS NOT NULL))
                  AND NOT EXISTS (SELECT 1 FROM familyhub_moderation_blocks b WHERE b.scope_id=p.id AND b.account_id=m.account_id)
            ) former
            WHERE NOT EXISTS (SELECT 1 FROM familyhub_moderation_blocks b WHERE b.scope_id=former.scope_id AND b.account_id=former.account_id)
              AND NOT EXISTS (SELECT 1 FROM familyhub_scope_revocations r WHERE r.scope_id=former.scope_id AND r.account_id=former.account_id)");
    }
}
