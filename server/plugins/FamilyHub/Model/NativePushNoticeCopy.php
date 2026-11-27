<?php
namespace Kanboard\Plugin\FamilyHub\Model;

/** Fixed notification copy derived only from a bounded event code. */
final class NativePushNoticeCopy
{
    private const CRYPTO_PREFIX = 'crypto2.';

    private const TITLES = [
        'task.assigned' => ['Dodeljeno vam je opravilo', 'Task assigned to you'],
        'task.created' => ['Dodano opravilo', 'Task added'],
        'task.updated' => ['Opravilo spremenjeno', 'Task updated'],
        'task.completed' => ['Opravilo zaključeno', 'Task completed'],
        'task.deleted' => ['Opravilo izbrisano', 'Task deleted'],
        'event.assigned' => ['Dodeljen vam je dogodek', 'Event assigned to you'],
        'event.created' => ['Dodan dogodek', 'Event added'],
        'event.updated' => ['Dogodek spremenjen', 'Event updated'],
        'event.deleted' => ['Dogodek izbrisan', 'Event deleted'],
        'project.created' => ['Dodan projekt', 'Project added'],
        'project.updated' => ['Projekt spremenjen', 'Project updated'],
        'project.deleted' => ['Projekt izbrisan', 'Project deleted'],
        'shoppingList.created' => ['Dodan nakupovalni seznam', 'Shopping list added'],
        'shoppingList.updated' => ['Nakupovalni seznam spremenjen', 'Shopping list updated'],
        'shoppingList.deleted' => ['Nakupovalni seznam izbrisan', 'Shopping list deleted'],
        'shoppingItem.created' => ['Dodan izdelek na nakupovalni seznam', 'Item added to shopping list'],
        'shoppingItem.updated' => ['Izdelek na seznamu spremenjen', 'Shopping item updated'],
        'shoppingItem.checked' => ['Izdelek označen kot kupljen', 'Item marked as bought'],
        'shoppingItem.deleted' => ['Izdelek odstranjen s seznama', 'Item removed from shopping list'],
        'idea.created' => ['Dodana ideja', 'Idea added'],
        'idea.updated' => ['Ideja spremenjena', 'Idea updated'],
        'idea.deleted' => ['Ideja izbrisana', 'Idea deleted'],
        'financeAccount.created' => ['Dodan finančni račun', 'Financial account added'],
        'financeAccount.updated' => ['Finančni račun spremenjen', 'Financial account updated'],
        'financeAccount.deleted' => ['Finančni račun izbrisan', 'Financial account deleted'],
        'financeEntry.created' => ['Dodan finančni vnos', 'Financial entry added'],
        'financeEntry.updated' => ['Finančni vnos spremenjen', 'Financial entry updated'],
        'financeEntry.deleted' => ['Finančni vnos izbrisan', 'Financial entry deleted'],
        'personalFinanceEntry.created' => ['Dodan finančni vnos', 'Financial entry added'],
        'personalFinanceEntry.updated' => ['Finančni vnos spremenjen', 'Financial entry updated'],
        'personalFinanceEntry.deleted' => ['Finančni vnos izbrisan', 'Financial entry deleted'],
        'financeTransfer.created' => ['Dodan prenos med računi', 'Account transfer added'],
        'financeTransfer.updated' => ['Prenos med računi spremenjen', 'Account transfer updated'],
        'financeTransfer.deleted' => ['Prenos med računi izbrisan', 'Account transfer deleted'],
        'reminder.due' => ['Opomnik', 'Reminder'],
        'invitation.accepted' => ['Povabilo sprejeto', 'Invitation accepted'],
        'member.joined' => ['Nov član prostora', 'New space member'],
    ];

    private const REMINDER_TITLES = [
        'task' => ['Opomnik za opravilo', 'Task reminder'],
        'task_due' => ['Rok opravila', 'Task due'],
        'task_before_due' => ['Opomnik pred rokom opravila', 'Task due soon'],
        'event' => ['Opomnik za dogodek', 'Event reminder'],
        'finance' => ['Finančni opomnik', 'Financial reminder'],
    ];

    public static function canonicalKind($kind): ?string
    {
        if (!is_string($kind)) {
            return null;
        }
        if (str_starts_with($kind, self::CRYPTO_PREFIX)) {
            $kind = substr($kind, strlen(self::CRYPTO_PREFIX));
        }
        return isset(self::TITLES[$kind]) ? $kind : null;
    }

    public static function reminderKind($eventKind, $reminderKind): ?string
    {
        return self::canonicalKind($eventKind) === 'reminder.due' && is_string($reminderKind) &&
            isset(self::REMINDER_TITLES[$reminderKind]) ? $reminderKind : null;
    }

    public static function presentation($kind, $language, $reminderKind = null): array
    {
        $en = $language === 'en';
        $canonical = self::canonicalKind($kind);
        $reminderKind = self::reminderKind($kind, $reminderKind);
        $titles = $reminderKind !== null ? self::REMINDER_TITLES[$reminderKind] :
            ($canonical === null ? ['Novo obvestilo', 'New notification'] : self::TITLES[$canonical]);
        return [
            'title' => $titles[$en ? 1 : 0],
            'body' => $en ? 'Open Jivie to view details.' : 'Odprite Jivie za ogled podrobnosti.',
        ];
    }
}
