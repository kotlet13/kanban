<?php
namespace Kanboard\Plugin\FamilyHub\Model;

/** Resolve display metadata for an inbox item after delivery visibility is established. */
final class NativePushReminderKind extends NativeDatabase
{
    public function kind(array $inbox): ?string
    {
        $kind = $inbox['kind'] ?? null;
        $eventKey = $inbox['event_key'] ?? null;
        if (!in_array($kind, ['reminder.due', 'crypto2.reminder.due'], true) ||
            ($inbox['category'] ?? null) !== 'reminders' || ($inbox['audience'] ?? null) !== 'personal' || !is_string($eventKey) ||
            !is_string($inbox['scope_id'] ?? null) || !is_string($inbox['recipient_account_id'] ?? null) ||
            !is_string($inbox['target_id'] ?? null) || !is_string($inbox['target_type'] ?? null)) {
            return null;
        }
        $crypto = $kind === 'crypto2.reminder.due';
        try {
            $reminder = $crypto && str_starts_with($eventKey, 'r2a:')
                ? $this->shared($inbox, $eventKey)
                : $this->personal($inbox, $eventKey, $crypto);
        } catch (\PDOException $error) {
            // A presentation lookup failure falls back to the existing generic reminder.
            return null;
        }
        return $reminder === null ? null : self::fromSchedule($reminder);
    }

    private function shared(array $inbox, string $eventKey): ?array
    {
        if ($inbox['target_type'] !== 'task' || !is_string($inbox['actor_account_id'] ?? null) ||
            !preg_match('/^r2a:([a-f0-9]{8}-[a-f0-9]{4}-[1-5][a-f0-9]{3}-[89ab][a-f0-9]{3}-[a-f0-9]{12}):([1-9][0-9]{0,18})$/D', $eventKey, $match)) {
            return null;
        }
        $reminder = $this->one('SELECT id,revision,scope_id,account_id,target_id,target_type,state,schedule_mode,offset_minutes FROM familyhub_crypto_reminders_v2 WHERE id=?', [$match[1]]);
        return $reminder && $this->matchesTarget($inbox, $reminder) && $reminder['id'] === $match[1] &&
            (string)$reminder['revision'] === $match[2] && $reminder['account_id'] === $inbox['actor_account_id'] ? $reminder : null;
    }

    private function personal(array $inbox, string $eventKey, bool $crypto): ?array
    {
        if (($inbox['actor_account_id'] ?? null) !== null || !preg_match('/^[a-f0-9]{64}$/D', $eventKey)) {
            return null;
        }
        $table = $crypto ? 'familyhub_crypto_reminders_v2' : 'familyhub_reminders';
        $prefix = $crypto ? 'crypto2-reminder:' : 'reminder:';
        // Historical own events store only a hash. Check exact recent candidates and fall back if absent.
        $rows = $this->many("SELECT id,revision,scope_id,account_id,target_id,target_type,state,schedule_mode,offset_minutes FROM $table
            WHERE scope_id=? AND account_id=? AND target_id=? AND target_type=? AND state='delivered'
            ORDER BY remind_epoch DESC,id DESC LIMIT 100", [$inbox['scope_id'],$inbox['recipient_account_id'],$inbox['target_id'],$inbox['target_type']]);
        foreach ($rows as $reminder) {
            if ($this->matchesTarget($inbox, $reminder) && $reminder['account_id'] === $inbox['recipient_account_id'] &&
                hash_equals($eventKey, hash('sha256', $prefix.$reminder['id'].':'.$reminder['revision']))) {
                return $reminder;
            }
        }
        return null;
    }

    private function matchesTarget(array $inbox, array $reminder): bool
    {
        return $reminder['scope_id'] === $inbox['scope_id'] && $reminder['target_id'] === $inbox['target_id'] &&
            $reminder['target_type'] === $inbox['target_type'] && $reminder['state'] === 'delivered';
    }

    private static function fromSchedule(array $reminder): ?string
    {
        $offset = $reminder['offset_minutes'];
        if ($reminder['schedule_mode'] === 'deadline' && $reminder['target_type'] === 'task') {
            return match ($offset) {
                0, '0' => 'task_due',
                60, '60', 1440, '1440' => 'task_before_due',
                default => null,
            };
        }
        if ($reminder['schedule_mode'] !== 'absolute' || $offset !== null) {
            return null;
        }
        return match ($reminder['target_type']) {
            'task' => 'task',
            'event' => 'event',
            'financeEntry', 'personalFinanceEntry' => 'finance',
            default => null,
        };
    }
}
