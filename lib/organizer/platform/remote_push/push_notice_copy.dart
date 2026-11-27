import 'dart:ui' show Locale;
import '../../../l10n/app_localizations.dart';
import '../reminder_notice_copy.dart';

/// Fixed presentation hints only. Never display provider-supplied record content.
class PushNoticeCopy {
  PushNoticeCopy(String language)
    : _l = lookupAppLocalizations(Locale(language));
  final AppLocalizations _l;

  String get genericTitle => _l.pushNoticeGeneric;
  String get body => _l.pushNoticeOpenDetails;
  Map<String, String> get titles => {
    'task.assigned': _l.pushNoticeTaskAssigned,
    'task.created': _l.pushNoticeTaskCreated,
    'task.updated': _l.pushNoticeTaskUpdated,
    'task.completed': _l.pushNoticeTaskCompleted,
    'task.deleted': _l.pushNoticeTaskDeleted,
    'event.assigned': _l.pushNoticeEventAssigned,
    'event.created': _l.pushNoticeEventCreated,
    'event.updated': _l.pushNoticeEventUpdated,
    'event.deleted': _l.pushNoticeEventDeleted,
    'project.created': _l.pushNoticeProjectCreated,
    'project.updated': _l.pushNoticeProjectUpdated,
    'project.deleted': _l.pushNoticeProjectDeleted,
    'shoppingList.created': _l.pushNoticeShoppingListCreated,
    'shoppingList.updated': _l.pushNoticeShoppingListUpdated,
    'shoppingList.deleted': _l.pushNoticeShoppingListDeleted,
    'shoppingItem.created': _l.pushNoticeShoppingItemCreated,
    'shoppingItem.updated': _l.pushNoticeShoppingItemUpdated,
    'shoppingItem.checked': _l.pushNoticeShoppingItemChecked,
    'shoppingItem.deleted': _l.pushNoticeShoppingItemDeleted,
    'idea.created': _l.pushNoticeIdeaCreated,
    'idea.updated': _l.pushNoticeIdeaUpdated,
    'idea.deleted': _l.pushNoticeIdeaDeleted,
    'financeAccount.created': _l.pushNoticeFinanceAccountCreated,
    'financeAccount.updated': _l.pushNoticeFinanceAccountUpdated,
    'financeAccount.deleted': _l.pushNoticeFinanceAccountDeleted,
    'financeEntry.created': _l.pushNoticeFinanceEntryCreated,
    'financeEntry.updated': _l.pushNoticeFinanceEntryUpdated,
    'financeEntry.deleted': _l.pushNoticeFinanceEntryDeleted,
    'personalFinanceEntry.created': _l.pushNoticePersonalFinanceEntryCreated,
    'personalFinanceEntry.updated': _l.pushNoticePersonalFinanceEntryUpdated,
    'personalFinanceEntry.deleted': _l.pushNoticePersonalFinanceEntryDeleted,
    'financeTransfer.created': _l.pushNoticeFinanceTransferCreated,
    'financeTransfer.updated': _l.pushNoticeFinanceTransferUpdated,
    'financeTransfer.deleted': _l.pushNoticeFinanceTransferDeleted,
    'reminder.due': _l.pushNoticeReminderDue,
    'invitation.accepted': _l.pushNoticeInvitationAccepted,
    'member.joined': _l.pushNoticeMemberJoined,
  };

  String title(Object? eventKind, {Object? reminderKind}) =>
      eventKind == 'reminder.due'
      ? ReminderNoticeCopy(_l.localeName).remoteTitle(reminderKind)
      : titles[eventKind] ?? genericTitle;

  /// Older notifications may contain private free text or use another language.
  /// Keep only an exact known label and translate it to the current language.
  String previousTitle(String? title) {
    for (final language in const ['sl', 'en']) {
      for (final entry in PushNoticeCopy(language).titles.entries) {
        if (entry.value == title) return titles[entry.key]!;
      }
      for (final entry in ReminderNoticeCopy(language).titles.entries) {
        if (entry.value == title) {
          return ReminderNoticeCopy(_l.localeName).title(entry.key);
        }
      }
    }
    return genericTitle;
  }
}
