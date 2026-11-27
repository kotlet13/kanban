// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get documentsTables => 'Tables';

  @override
  String get documentsAttachments => 'Attachments';

  @override
  String get documentsUnavailable =>
      'This space does not have this feature enabled yet.';

  @override
  String get documentsContextChanged =>
      'This view is no longer current. Return to the space and reopen it. Your draft stays on this device.';

  @override
  String get routeError => 'Route error';

  @override
  String get unknownError => 'Unknown error';

  @override
  String get projects => 'Projects';

  @override
  String get refresh => 'Refresh';

  @override
  String get logout => 'Logout';

  @override
  String get active => 'Active';

  @override
  String get deleteProject => 'Delete project';

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get createProject => 'Create project';

  @override
  String get projectName => 'Project name';

  @override
  String get description => 'Description';

  @override
  String get save => 'Save';

  @override
  String get stop => 'Stop';

  @override
  String get close => 'Close';

  @override
  String get appLanguage => 'App language';

  @override
  String get language => 'Language';

  @override
  String get reset => 'Reset';

  @override
  String get serverURL => 'Server URL';

  @override
  String get username => 'Username';

  @override
  String get password => 'Password';

  @override
  String get done => 'Done';

  @override
  String get tasks => 'Tasks';

  @override
  String get planned => 'Planned';

  @override
  String get edit => 'Edit';

  @override
  String get name => 'Name';

  @override
  String get month => 'Month';

  @override
  String get closing => 'Closing';

  @override
  String get source => 'Source';

  @override
  String get enabled => 'Enabled';

  @override
  String get category => 'Category';

  @override
  String get amount => 'Amount';

  @override
  String get deleteTask => 'Delete task?';

  @override
  String get task => 'Task';

  @override
  String get themeMode => 'Theme mode';

  @override
  String get systemTheme => 'System theme';

  @override
  String get lightTheme => 'Light theme';

  @override
  String get darkTheme => 'Dark theme';

  @override
  String get add => 'Add';

  @override
  String get type => 'Type';

  @override
  String get url => 'URL';

  @override
  String get title => 'Title';

  @override
  String get expense => 'Expense';

  @override
  String get export => 'Export';

  @override
  String get remove => 'Remove';

  @override
  String get project => 'Project';

  @override
  String get open => 'Open';

  @override
  String get createTask => 'Create task';

  @override
  String get amountMustBeAValidNumber => 'Amount must be a valid number.';

  @override
  String position(Object position) {
    return 'Position $position';
  }

  @override
  String get organizerAppName => 'Jivie';

  @override
  String get jivieAbout => 'About Jivie';

  @override
  String get jivieDescription =>
      'A free personal and family organizer for tasks, plans, shopping and finances. Create and edit personal data on your device without an account or connection. Enable synchronization and sharing when you choose.';

  @override
  String get organizerToday => 'Today';

  @override
  String get organizerPlans => 'Plans';

  @override
  String get organizerShopping => 'Shopping';

  @override
  String get organizerMore => 'More';

  @override
  String get organizerCalendar => 'Calendar';

  @override
  String get organizerProjects => 'Projects';

  @override
  String get organizerFinances => 'Finances';

  @override
  String get organizerHome => 'Home';

  @override
  String get organizerSettings => 'Settings';

  @override
  String get organizerLocalOnly => 'Saved on this device';

  @override
  String get organizerLocalDescription =>
      'Tasks and plans live on this device. No account needed.';

  @override
  String get organizerTodayIntro => 'Room for what matters today.';

  @override
  String get organizerNextEvent => 'Next on your calendar';

  @override
  String get organizerNoEvents => 'Your calendar is empty.';

  @override
  String get organizerNoEventsDescription =>
      'Add an event to keep your next step in sight.';

  @override
  String get organizerNextTasks => 'Next steps';

  @override
  String get organizerNoTasks => 'Start with one task.';

  @override
  String get organizerNoTasksDescription =>
      'Small tasks, bigger plans. Everything in its place.';

  @override
  String get organizerAddTask => 'Add task';

  @override
  String get organizerEditTask => 'Edit task';

  @override
  String get organizerAddEvent => 'Add event';

  @override
  String get organizerEditEvent => 'Edit event';

  @override
  String get organizerAddProject => 'New project';

  @override
  String get organizerEditProject => 'Edit project';

  @override
  String get organizerNoProjects => 'What would you like to plan?';

  @override
  String get organizerNoProjectsDescription =>
      'Create a project for a trip, renovation or everyday tasks.';

  @override
  String get organizerShoppingShortcut => 'Open shopping lists';

  @override
  String get organizerShoppingIntro =>
      'Write down what you need. Check it off when it is in your basket.';

  @override
  String get organizerAddList => 'New list';

  @override
  String get organizerEditList => 'Edit list';

  @override
  String get organizerNoLists => 'A list for your next shop.';

  @override
  String get organizerNoListsDescription =>
      'Create a list and add the first thing you need.';

  @override
  String get organizerAddItem => 'Add item';

  @override
  String get organizerEditItem => 'Edit item';

  @override
  String get organizerItemHint => 'What do you need?';

  @override
  String get organizerQuantity => 'Quantity';

  @override
  String get organizerBought => 'Purchased';

  @override
  String get organizerEmptyList => 'There are no items on this list yet.';

  @override
  String get organizerTasks => 'Tasks';

  @override
  String get organizerAllTasks => 'All tasks';

  @override
  String get organizerNoProject => 'No project';

  @override
  String get organizerCompleted => 'Completed';

  @override
  String get organizerTitle => 'Title';

  @override
  String get organizerNotes => 'Notes';

  @override
  String get organizerDescription => 'Description';

  @override
  String get organizerRequired => 'Enter a title.';

  @override
  String get organizerSaveError =>
      'Could not save the change. Please try again.';

  @override
  String get organizerLoadError => 'Could not open local data.';

  @override
  String get organizerRetry => 'Try again';

  @override
  String get organizerNoDate => 'No due date';

  @override
  String get organizerRemoveDate => 'Remove date';

  @override
  String get organizerUpcoming => 'Upcoming';

  @override
  String get organizerCalendarIntro =>
      'Events and task deadlines in one place.';

  @override
  String get organizerAddFinance => 'Add entry';

  @override
  String get organizerEditFinance => 'Edit entry';

  @override
  String get organizerNoFinance => 'Your overview starts with the first entry.';

  @override
  String get organizerIncome => 'Income';

  @override
  String get organizerExpense => 'Expense';

  @override
  String get organizerCurrency => 'Currency';

  @override
  String get organizerInvalidMoney =>
      'Enter a positive amount with at most two decimal places.';

  @override
  String get organizerBackup => 'Backup';

  @override
  String get organizerBackupDescription =>
      'Export local records to a JSON file or restore them from a backup. The file is not encrypted; store it in a safe place.';

  @override
  String get organizerExport => 'Export backup';

  @override
  String get organizerImport => 'Restore backup';

  @override
  String get organizerRestoreWarning =>
      'Restoring adds records from the backup. If the backup contains records that already exist, the entire import is rejected. Export your current backup first.';

  @override
  String get organizerRestoreConfirm => 'Restore';

  @override
  String get organizerRestored => 'Local data restored.';

  @override
  String get organizerHomeIntro =>
      'Organize home plans with projects and tasks in your personal space.';

  @override
  String get organizerDeleteConfirm => 'Delete this entry?';

  @override
  String get organizerDeleteProjectNote =>
      'Tasks, events and finance entries are kept without a project.';

  @override
  String organizerProjectProgress(int done, int total) {
    return '$done of $total completed';
  }

  @override
  String organizerShoppingCount(int count) {
    return '$count items on your lists';
  }

  @override
  String get organizerNoMatchingTasks =>
      'There are no tasks in this project yet.';

  @override
  String get organizerPersonal => 'Personal';

  @override
  String get organizerSystemLanguage => 'Device language';

  @override
  String get organizerWithoutDate => 'Without a deadline';

  @override
  String get organizerHomeProjects => 'Home projects';

  @override
  String get organizerProjectArea => 'Area';

  @override
  String get organizerPersonalArea => 'Personal';

  @override
  String get organizerHomeArea => 'Home';

  @override
  String get organizerConflict =>
      'The record changed or the backup contains existing records. Open the latest version of the record; a conflicting import is rejected.';

  @override
  String get organizerInvalidData =>
      'The data is invalid or the backup format is unsupported.';

  @override
  String get secureStorageUnavailable =>
      'Secure storage is unavailable. Credentials were not saved; check this device’s secure storage settings.';

  @override
  String get secureConnectionRequired =>
      'Use HTTPS. HTTP is allowed only for an explicit local development connection.';

  @override
  String get localDevelopmentConnection =>
      'Local development connection (HTTP on this computer)';

  @override
  String get sharingAccount => 'Account';

  @override
  String get sharingIntro =>
      'Personal data stays on this device. Connect an account when you want to use shared lists and projects.';

  @override
  String get sharingPersonal => 'Personal';

  @override
  String get sharingShared => 'Shared';

  @override
  String get sharingConnect => 'Connect for sharing';

  @override
  String get sharingLogin => 'Sign in';

  @override
  String get sharingLoginAction => 'Sign in';

  @override
  String get sharingHaveInvite => 'I have an invitation';

  @override
  String get sharingInvitationCode => 'Invitation code';

  @override
  String get sharingInvitationHint =>
      'Paste the code sent by the person you want to collaborate with.';

  @override
  String get sharingPreviewInvite => 'Check invitation';

  @override
  String get sharingAcceptInvite => 'Accept invitation';

  @override
  String get sharingRegisterAction => 'Create account and accept';

  @override
  String get sharingDisplayName => 'Display name';

  @override
  String get sharingConfirmPassword => 'Confirm password';

  @override
  String get sharingPasswordMismatch => 'Passwords do not match.';

  @override
  String get sharingTwoFactorCode => 'Two-factor authentication code';

  @override
  String get sharingDeviceName => 'This device’s name';

  @override
  String get sharingCreateSpace => 'New shared space';

  @override
  String get sharingSpaceName => 'Space name';

  @override
  String get sharingScopeType => 'Space type';

  @override
  String get sharingHousehold => 'Household';

  @override
  String get sharingProject => 'Project';

  @override
  String get sharingScopeDescription =>
      'In this version you share lists, projects, and tasks. Shared finances will follow in the finance redesign.';

  @override
  String get sharingNoSpaces => 'No shared spaces yet.';

  @override
  String get sharingChooseSpace => 'Choose a shared space';

  @override
  String get sharingMembers => 'Members';

  @override
  String get sharingOwner => 'Owner';

  @override
  String get sharingViewer => 'Can view';

  @override
  String get sharingRole => 'Role';

  @override
  String get sharingInvitePerson => 'Invite someone';

  @override
  String get sharingInvitationResent => 'Invitation sent again';

  @override
  String get sharingInvitations => 'Invitations';

  @override
  String get sharingRevokeInvite => 'Revoke invitation';

  @override
  String get sharingRemoveMember => 'Remove member';

  @override
  String get sharingRemoveMemberConfirm =>
      'Once removed, this member can no longer access this space. Previously downloaded copies cannot be erased remotely.';

  @override
  String get sharingSyncNow => 'Sync now';

  @override
  String get sharingSyncing => 'Syncing …';

  @override
  String get sharingPending => 'Waiting to sync';

  @override
  String get sharingConflicts => 'Changes need a decision';

  @override
  String get sharingConflictDescription =>
      'The same record also changed elsewhere. Compare both versions and choose which to keep.';

  @override
  String get sharingLocalVersion => 'On this device';

  @override
  String get sharingRemoteVersion => 'On the server';

  @override
  String get sharingKeepLocal => 'Keep my version';

  @override
  String get sharingKeepRemote => 'Keep server version';

  @override
  String get sharingAccessRevoked =>
      'Access was revoked. Pending changes have not been sent.';

  @override
  String get sharingUnsupported =>
      'This server does not support the required sharing features yet.';

  @override
  String get sharingOperationFailed =>
      'The action failed. Check the connection and try again.';

  @override
  String get sharingRetiredInvitation =>
      'This invitation was issued for read-only access. Ask for a new invitation to join as a member.';

  @override
  String get sharingInvalidInvite =>
      'The invitation is invalid, expired, or already used.';

  @override
  String get sharingAccountChanged =>
      'The account is still loading or the sign-in changed. Reopen the action once the account is ready.';

  @override
  String get sharingSessionExpired =>
      'Your session expired. Sign in again; personal data stays on this device.';

  @override
  String get sharingPermissionDenied =>
      'You do not have permission for this action.';

  @override
  String get sharingNoSharedListsDescription =>
      'Create a list to collaborate. Personal lists are not shared automatically.';

  @override
  String get sharingCreateSharedList => 'New shared list';

  @override
  String get sharingReadOnly => 'Read only';

  @override
  String get sharingNoMembers => 'No member information available.';

  @override
  String get sharingNoInvitations => 'No active invitations.';

  @override
  String get sharingGoToAccount => 'Open account and sharing';

  @override
  String get sharingConnectBeforeShared =>
      'Connect an account or accept an invitation to use shared lists.';

  @override
  String get sharingMember => 'Member';

  @override
  String get sharingRequired => 'Complete this field.';

  @override
  String get sharingSaveDrafts => 'Save my unsynced changes';

  @override
  String get sharingSaveDraftsDescription =>
      'The export contains your pending shared changes, without credentials. The JSON file is not encrypted.';

  @override
  String get sharingCopyAction => 'Create a shared copy';

  @override
  String get sharingCopyDone =>
      'Shared copy created. Your personal original is unchanged.';

  @override
  String get sharingCopyDescription =>
      'This version copies only this list or the project with its tasks. Finances and events are not transferred in this action. Later edits to the personal original are not sent to the shared copy.';

  @override
  String get sharingLoginNeedsOtp =>
      'Enter the code from your two-factor authentication app.';

  @override
  String get sharingInvalidCredentials =>
      'Sign-in failed. Check your username, password, and any two-factor code.';

  @override
  String get sharingSelectDestination =>
      'Where should the shared copy be created?';

  @override
  String get sharingPendingSignOut =>
      'The shared view will be hidden after signing out. Personal data remains. Unsynced shared changes are not sent under another account; you can export them before signing out.';

  @override
  String get sharingResumeBlocked => 'Resume syncing my changes';

  @override
  String get sharingResumeBlockedDescription =>
      'Access has been restored. Previously blocked changes are sent only when you explicitly resume syncing.';

  @override
  String get sharingOfflineSignOut =>
      'Signed out on this device. Server session revocation could not be confirmed; that session remains valid until revoked or expired.';

  @override
  String get sharingExpires => 'Expires';

  @override
  String get sharingAccepted => 'Accepted';

  @override
  String get sharingRevoked => 'Revoked';

  @override
  String get sharingExpired => 'Expired';

  @override
  String get sharingSessionEnds => 'Session expires';

  @override
  String get sharingConflictsButton => 'Review changes';

  @override
  String get sharingDeletedVersion =>
      'This version is absent or the record has been deleted.';

  @override
  String get sharingNetworkError =>
      'Connection unavailable. Unsynced changes stay on this device; try syncing again.';

  @override
  String get sharingSessionRevoked =>
      'This device’s session was revoked. Sign in again; unsynced changes are not sent under another account.';

  @override
  String get sharingStorageUnavailable =>
      'Durable storage for shared data is unavailable. The action was not confirmed; check this device’s storage and try again.';

  @override
  String get sharingInvalidServer =>
      'Check the server address. Use HTTPS for a normal connection.';

  @override
  String get sharingRateLimited =>
      'Too many attempts. Wait a while, then try again.';

  @override
  String get sharingUnsupportedAuth =>
      'This sign-in method is not supported. Use a supported local user account on the server for sharing.';

  @override
  String get sharingIncompatibleServer =>
      'The server version is not compatible with sharing in this app. Check the server plugin; local data stays on this device.';

  @override
  String get sharingValidationError =>
      'The data is invalid. Check your input and try again.';

  @override
  String get sharingBlockedDescription =>
      'These changes are blocked because access was revoked. You can export them. Restored access requires an explicit choice to resume them.';

  @override
  String get sharingAdvancedLogin => 'Additional sign-in options';

  @override
  String get sharingMoreDetails => 'Record details';

  @override
  String get sharingNoConflicts => 'No changes need a decision.';

  @override
  String get sharingRefreshMembers => 'Refresh members';

  @override
  String get sharingDeletedConflict =>
      'This record was deleted on the server. You can save your version in an export; accepting the server state does not restore it.';

  @override
  String get sharingRelatedConflict =>
      'Related records have changed. First save your version, accept the server state, and review related records. You can then explicitly create a copy or choose deletion again.';

  @override
  String get sharingStaleEditor =>
      'This record changed while you were editing it. Close the editor and open the latest version; you can copy your text first.';

  @override
  String get sharingInvalidResponse =>
      'The app could not process the data for this operation. Local changes remain on this device. Check for an app update; if the problem continues, contact support.';

  @override
  String get sharingRequestMismatch =>
      'The server rejected a repeated request with different content. Save your changes in an export and review the state; do not blindly resend the request.';

  @override
  String get planningAssignees => 'Assigned to';

  @override
  String get planningUnassigned => 'Not assigned yet';

  @override
  String get planningFormerMember => 'Former member';

  @override
  String get planningSchedule => 'Planned schedule';

  @override
  String get planningStart => 'Start';

  @override
  String get planningEnd => 'End';

  @override
  String get planningDue => 'Due';

  @override
  String get planningCreatedBy => 'Created by';

  @override
  String get planningInvalidSchedule => 'The end cannot be before the start.';

  @override
  String get planningSharedToday => 'Today in this shared space';

  @override
  String get planningTimeline => 'Timeline';

  @override
  String get planningNoAgenda =>
      'There are no shared scheduled items for this day.';

  @override
  String get planningNoTimeline =>
      'Add a schedule to a task or project to see the timeline.';

  @override
  String get planningAllPeople => 'Everyone';

  @override
  String get planningNoTime => 'No schedule';

  @override
  String get planningPreviousDay => 'Previous day';

  @override
  String get planningNextDay => 'Next day';

  @override
  String get financeMinorUnits => 'minor units';

  @override
  String get financeUnspecifiedPerson => 'Not specified';

  @override
  String get financeUnavailableAccount => 'Account unavailable';

  @override
  String get financePosted => 'Posted';

  @override
  String get financePlanned => 'Planned';

  @override
  String get financeAddTransfer => 'Add transfer';

  @override
  String get financeTransfer => 'Transfer';

  @override
  String get financeInternalTransfer => 'Transfer between accounts';

  @override
  String get financeAddAccount => 'Add account';

  @override
  String get financeNoAccounts =>
      'Create the first financial account in this space.';

  @override
  String get financeAccounts => 'Financial accounts';

  @override
  String get financeAccount => 'Financial account';

  @override
  String get financeAllAccounts => 'All accounts';

  @override
  String get financePayerRecipient => 'Payer / recipient';

  @override
  String get financeEnteredBy => 'Entered by';

  @override
  String get financeStatus => 'Entry status';

  @override
  String get financeAllStatuses => 'All statuses';

  @override
  String get financeNoMatchingEntries => 'No entries match these filters.';

  @override
  String get financeCategory => 'Category';

  @override
  String get financePayer => 'Payer';

  @override
  String get financeRecipient => 'Recipient';

  @override
  String get financeJointAccount => 'Joint account';

  @override
  String get financeAudit => 'Change history';

  @override
  String get financeScopeTotals => 'Entire financial space';

  @override
  String get financeTransfersExcluded =>
      'Totals include posted entries. Transfers between accounts are not new income or expenses. The filters below apply to the table.';

  @override
  String get financeSharedAccountsDescription =>
      'These accounts are shared in this space. Private local accounts are not connected automatically.';

  @override
  String get financeDate => 'Date and time';

  @override
  String get planningAllProjects => 'All projects';

  @override
  String get inboxDeviceReminder =>
      'It is time for your reminder. Open the app for details.';

  @override
  String get inboxDeviceEventReminder =>
      'Your event is approaching. Open the app for details.';

  @override
  String get inboxTitle => 'Notifications';

  @override
  String get inboxForMe => 'For me';

  @override
  String get inboxInSharedSpace => 'In a shared space';

  @override
  String get inboxAll => 'All';

  @override
  String get inboxRead => 'Read';

  @override
  String get inboxUnread => 'Unread';

  @override
  String get inboxPushDeviceDeliveryInactive =>
      'These preferences apply to registered devices. Push delivery on this device is currently inactive.';

  @override
  String get inboxMarkAllRead => 'Mark all as read';

  @override
  String get inboxMarkRead => 'Mark as read';

  @override
  String get inboxMarkUnread => 'Mark as unread';

  @override
  String get inboxEmpty => 'There are no notifications in this view yet.';

  @override
  String get inboxSettings => 'Notification settings';

  @override
  String get inboxDeviceSettings => 'Reminders on this device';

  @override
  String get inboxDevicePrivacy =>
      'System notifications show a generic reminder only. Open the app for details. Enabling applies to personal and accessible shared reminders on this device.';

  @override
  String get inboxDeviceEnable => 'Enable system reminders';

  @override
  String get inboxSound => 'Sound';

  @override
  String get inboxDeviceUnsupported =>
      'Timed system notifications are not supported here. The in-app notification center remains available.';

  @override
  String get inboxDeviceDenied =>
      'System permission is not enabled. Change it in device settings and return to the app.';

  @override
  String get inboxDeviceGranted => 'Device permission is enabled.';

  @override
  String get inboxDeviceUnknown =>
      'System permission status has not been confirmed yet.';

  @override
  String get inboxDeviceError =>
      'System reminders could not be prepared. Check device permissions and try again; your data remains saved.';

  @override
  String get inboxDeviceInexact =>
      'Android may deliver the notification later, especially in battery-saving mode.';

  @override
  String inboxDeviceLimit(int count) {
    return '$count later reminders are waiting. The nearest 60 are scheduled; the list is replenished when the app opens or refreshes.';
  }

  @override
  String inboxDeviceScheduled(int count) {
    return 'Scheduled reminders: $count.';
  }

  @override
  String get inboxDeleted => 'The source record was deleted.';

  @override
  String get inboxNeedsConnection =>
      'A connection is needed to verify access and open this notification.';

  @override
  String get inboxWrongAccount =>
      'This notification belongs to another account. Sign in with the correct account.';

  @override
  String get inboxOfflineView =>
      'Offline · last accessible copy. Current server permissions cannot be checked.';

  @override
  String inboxPersonalReminders(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Reminders for $count tasks',
      one: 'Reminder for $count task',
    );
    return '$_temp0';
  }

  @override
  String inboxTasksAssigned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tasks were assigned to you',
      one: '$count task was assigned to you',
    );
    return '$_temp0';
  }

  @override
  String inboxTaskCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tasks were added',
      one: '$count task was added',
    );
    return '$_temp0';
  }

  @override
  String get inboxEventCreated => 'An event was added';

  @override
  String get inboxEventAssigned => 'An event was assigned to you';

  @override
  String get inboxShoppingListCreated => 'A shopping list was added';

  @override
  String inboxShoppingItemsCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items were added',
      one: '$count item was added',
    );
    return '$_temp0';
  }

  @override
  String get inboxRecordUpdated => 'A record was updated';

  @override
  String get inboxRecordDeleted => 'A record was deleted';

  @override
  String get inboxTaskCompleted => 'A task was completed';

  @override
  String get inboxShoppingChecked => 'An item was marked as bought';

  @override
  String get inboxFinanceChanged => 'A shared finance change';

  @override
  String get inboxProjectChanged => 'A project change';

  @override
  String get inboxReminderDue => 'It is time for a reminder';

  @override
  String get inboxSharedPreferencesUnavailable =>
      'This server does not support notification preferences yet.';

  @override
  String get planningFullDay => 'Full shared day';

  @override
  String get sharingView => 'View';

  @override
  String get financeAccountOverview => 'Account overview';

  @override
  String get financeEditAccount => 'Edit account';

  @override
  String get financeOpeningBalance => 'Opening balance';

  @override
  String get financeDeleteAccountDescription =>
      'You can delete an account when it has no linked entries or transfers.';

  @override
  String get financeEditEntry => 'Edit financial entry';

  @override
  String get financeAccountCurrencyAmount =>
      'Amount in selected account currency';

  @override
  String get financeEditTransfer => 'Edit transfer';

  @override
  String get financeTransferDescription =>
      'A transfer moves funds between shared accounts in the same currency within this space. It does not count as income or expense.';

  @override
  String get financeFromAccount => 'From account';

  @override
  String get financeToAccount => 'To account';

  @override
  String get financeInvalidTransfer =>
      'Choose two different accounts in the same currency.';

  @override
  String get financeNoAudit => 'No financial audit yet.';

  @override
  String get financeRevision => 'Revision';

  @override
  String get financeBefore => 'Before change';

  @override
  String get financeAfter => 'After change';

  @override
  String get financeEnable => 'Enable shared finances';

  @override
  String get financeDisabled => 'Finances are not enabled in this space yet.';

  @override
  String get financeNoAccess =>
      'You do not have finance access in this space. The owner can grant viewing or editing rights.';

  @override
  String get financePermissions => 'Finance access';

  @override
  String get financeGrantNone => 'No access';

  @override
  String get financeGrantRead => 'View';

  @override
  String get financeGrantWrite => 'Edit';

  @override
  String get financeLoadingSnapshot =>
      'Preparing the complete financial overview.';

  @override
  String get financeUnsupported =>
      'This server does not support shared finances yet.';

  @override
  String get financeDisable => 'Disable finances';

  @override
  String get financeDisableDescription =>
      'Finances will be hidden from members. Records and my unsynced changes are retained.';

  @override
  String get financePending => 'Financial changes are waiting to sync.';

  @override
  String get financeBlocked =>
      'Financial changes are blocked. Save a copy before resolving access.';

  @override
  String get financeConflicts => 'Conflicting financial changes';

  @override
  String get inboxPreferencesDescription =>
      'Preferences apply to the selected shared space and notification type. System reminders on this device are a separate setting.';

  @override
  String get inboxChannelInApp => 'In notification center';

  @override
  String get inboxChannelSound => 'Reminder sound';

  @override
  String get inboxChannelPush => 'Remote system notifications';

  @override
  String get inboxChannelEmail => 'Email';

  @override
  String get inboxChannelUnavailable =>
      'This channel is unavailable on this server.';

  @override
  String get inboxPreferencesUnsupported =>
      'This server does not support notification preferences yet.';

  @override
  String get inboxCategoryTasks => 'Tasks and plans';

  @override
  String get inboxCategoryShopping => 'Shopping';

  @override
  String get inboxCategoryMembers => 'Members';

  @override
  String get inboxCategoryReminders => 'Reminders';

  @override
  String get inboxCategoryFinance => 'Finances';

  @override
  String get financeHolder => 'Account holder';

  @override
  String get inboxScope => 'Shared space';

  @override
  String get inboxCategoryEvents => 'Events';

  @override
  String get inboxJoinedScope => 'You joined the space';

  @override
  String get financeUnsupportedCurrency =>
      'Editing this currency is not supported yet. The amount remains preserved in minor units.';

  @override
  String get financeTotalBalance => 'Total balance';

  @override
  String inboxPushCategoriesNone(String space) {
    return 'No remote notification types are selected for “$space”.';
  }

  @override
  String inboxPushCategoriesSelected(String space, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count remote notification types selected.',
      one: '1 remote notification type selected.',
    );
    return 'Space “$space”: $_temp0';
  }

  @override
  String get inboxPushCategoriesDescription =>
      'Push notifications are enabled by default for all types in a space. You can turn individual types off below. Delivery to a device requires explicitly enabling and registering that device.';

  @override
  String get remotePushRegistrationOnly =>
      'Registration connects this device to your account. Push notifications are enabled by default; you can turn individual types off in the space notification settings.';

  @override
  String get remoteReminderTitle => 'Remote reminder';

  @override
  String get remoteReminderDescription =>
      'This reminder is only for your account. The server saves it in your inbox; phone or email delivery depends on your settings and connection.';

  @override
  String get remoteReminderRecipients => 'Reminder recipients';

  @override
  String get remoteReminderRecipientsSelf => 'Only you';

  @override
  String get remoteReminderRecipientsTaskAssignees =>
      'You and assignees at reminder time';

  @override
  String get remoteReminderTaskRecipientsDescription =>
      'You and whoever is assigned to the task at reminder time receive the reminder. If nobody is assigned, only you receive it. Phone or email delivery depends on each recipient’s settings.';

  @override
  String get remoteReminderDate => 'Reminder date';

  @override
  String get remoteReminderTime => 'Reminder time';

  @override
  String get remoteReminderAdd => 'Add remote reminder';

  @override
  String get remoteReminderEdit => 'Edit remote reminder';

  @override
  String get remoteReminderCancel => 'Cancel reminder';

  @override
  String get remoteReminderQueued =>
      'Waiting for server confirmation. Delivery is not confirmed yet.';

  @override
  String get remoteReminderScheduled => 'The schedule is saved on the server.';

  @override
  String get remoteReminderDelivered => 'The reminder was added to your inbox.';

  @override
  String get remoteReminderCancelled => 'The reminder is cancelled.';

  @override
  String get remoteReminderBlocked =>
      'The change was not accepted. Check your access and refresh the data.';

  @override
  String get remoteReminderFuture => 'Choose a future time.';

  @override
  String get remoteReminderUnavailable =>
      'A remote reminder is unavailable for this record.';

  @override
  String get remoteReminderSaved =>
      'The reminder is saved on this device and waiting for the server.';

  @override
  String get remoteReminderCancelQueued =>
      'Cancellation is saved on this device and waiting for the server.';

  @override
  String get remotePushTitle => 'Remote notifications on this device';

  @override
  String get remotePushPrivacy =>
      'Notifications show generic text. Content opens only after checking the account and access.';

  @override
  String get remotePushEnable => 'Enable remote notifications';

  @override
  String get remotePushUnsupported =>
      'Remote notifications are prepared for Android and iPhone. Use the inbox on this platform.';

  @override
  String get remotePushUnconfigured =>
      'This build has no Firebase configuration yet. The inbox and local reminders remain available.';

  @override
  String get remotePushInvalidConfiguration =>
      'Notification configuration does not match this app. An updated installation is required.';

  @override
  String get remotePushNeedsAccount =>
      'Sign in to receive remote notifications. Personal use remains available without an account.';

  @override
  String get remotePushDisabled =>
      'Remote notifications on this device are disabled.';

  @override
  String get remotePushPreparing =>
      'Preparing permission and device registration…';

  @override
  String get remotePushDenied =>
      'Notifications are blocked by the system. Enable them in device settings and try again.';

  @override
  String get remotePushWaitingApns =>
      'Waiting for Apple to register this device. Check the connection and push-enabled signing.';

  @override
  String get remotePushRegistered =>
      'This device is registered. Choose notification types for each shared space.';

  @override
  String get remotePushOffline =>
      'Registration is waiting for a connection. App changes remain saved.';

  @override
  String get remotePushServerUnavailable =>
      'The server has no compatible remote notification configuration. The inbox remains available.';

  @override
  String get remotePushProjectMismatch =>
      'The app and server use different Firebase projects. This device is not registered.';

  @override
  String get remotePushCleanupRequired =>
      'The previous device registration could not be removed. Retry before enabling another account.';

  @override
  String get remotePushError =>
      'Remote notifications could not be prepared. Retry; the inbox remains available.';

  @override
  String get remotePushRetry => 'Check notifications again';

  @override
  String get remotePushLoginForOpen =>
      'Sign in to the account that received this notification.';

  @override
  String get setupTitle => 'How would you like to start?';

  @override
  String get setupIntro =>
      'Choose how you want to use Jivie. You can change how you use the app in settings later.';

  @override
  String get setupHint =>
      'Your personal space already works without an account. Optionally connect your devices or create a shared home.';

  @override
  String get setupChoose => 'Choose your starting point';

  @override
  String get setupDeviceOnly => 'Only on this device';

  @override
  String get setupDeviceOnlyDescription =>
      'No account or server. Protect your data with a backup.';

  @override
  String get setupPrivateDevices => 'Connect my devices';

  @override
  String get setupPrivateDevicesDescription =>
      'Private synchronization of my data. Enable upload separately after signing in.';

  @override
  String get setupHousehold => 'Shared home';

  @override
  String get setupHouseholdDescription =>
      'Create a home and invite another person. Your personal space stays separate.';

  @override
  String get setupOpen => 'Getting started';

  @override
  String get inviteOpenTitle => 'Open invitation';

  @override
  String get inviteOpenWarning =>
      'Check the server address. Invitations are not accepted automatically; preview it first.';

  @override
  String get inviteOpenContinue => 'Continue to invitation';

  @override
  String get inviteLinkInvalid =>
      'This link is not a valid invitation. You can enter the server and code manually in the app.';

  @override
  String get accountFirstTitle => 'First account with a code';

  @override
  String get accountFirstDescription =>
      'The server operator provides a one-use setup code. This creates a regular user account. Once the first account exists, others join by invitation.';

  @override
  String get accountBootstrapCode => 'Operator setup code';

  @override
  String get accountCreate => 'Create account';

  @override
  String accountCreatedSignedIn(String username) {
    return 'Your account is created. You are signed in as $username.';
  }

  @override
  String accountCreatedSignInRequired(String username) {
    return 'Account $username is created, but sign-in could not be saved on this device. Sign in with this username and the password you chose. Do not use the setup code or invitation again.';
  }

  @override
  String get accountEmailConfirmed => 'Your email address is verified.';

  @override
  String get accountSessionAutoRenew =>
      'Sign-in on this device renews automatically while you use the app.';

  @override
  String get accountPasswordRule => 'Password must contain 12 to 72 bytes.';

  @override
  String get accountForgotPassword => 'Forgot password';

  @override
  String get accountResetRequestDescription =>
      'A code is sent only to an already verified email address. For privacy, we do not reveal whether a username exists.';

  @override
  String get accountSendReset => 'Request recovery code';

  @override
  String get accountResetGeneric =>
      'If this account supports recovery, a code was sent to its verified address.';

  @override
  String get accountResetConfirm => 'I have a recovery code';

  @override
  String get accountResetConfirmDescription =>
      'Enter the received code and a new password. Two-factor accounts also require a TOTP code. Sign in again afterward; old device sessions are revoked.';

  @override
  String get accountEmailCode => 'Email code';

  @override
  String get accountResetPassword => 'Reset password';

  @override
  String get accountResetDone =>
      'Password reset. Sign in with the new password.';

  @override
  String get accountEmailTitle => 'Email and account recovery';

  @override
  String get accountEmailNone => 'No email address is set yet.';

  @override
  String get accountEmailVerified => 'Verified address';

  @override
  String get accountEmailUnverified => 'Address is not verified yet';

  @override
  String get accountEmailPending => 'Awaiting verification';

  @override
  String get accountEmailChange => 'Set or change email';

  @override
  String get accountEmailRequestDescription =>
      'Confirm your password again and TOTP if required. Your current verified address stays active until you verify the new one.';

  @override
  String get accountEmail => 'Email address';

  @override
  String get accountEmailSend => 'Send verification code';

  @override
  String get accountEmailConfirm => 'Confirm email code';

  @override
  String get accountEmailSent =>
      'A verification code was requested. Enter it after receiving the email.';

  @override
  String get accountEmailUnavailable =>
      'The server has not configured account security email yet.';

  @override
  String get accountCodeInvalid =>
      'The code is invalid, expired or already used. Request a new one.';

  @override
  String get accountEnrollmentUnavailable =>
      'First-account setup is no longer available here. Sign in or use an invitation.';

  @override
  String get planningPhases => 'Phases and milestones';

  @override
  String get planningAddPhase => 'Add phase';

  @override
  String get planningPhaseTitle => 'Phase name';

  @override
  String get planningMilestone => 'Milestone';

  @override
  String get planningRemovePhase => 'Remove phase';

  @override
  String get planningNoPhase => 'No phase';

  @override
  String get planningEstimateMinutes => 'Estimated work in minutes';

  @override
  String get planningAvailabilityMinutes => 'Available minutes';

  @override
  String get planningAvailabilityPeriod => 'Availability period';

  @override
  String get planningPerDay => 'Per day';

  @override
  String get planningPerWeek => 'Per week';

  @override
  String get planningTimerStart => 'Start timer';

  @override
  String get planningTimerPause => 'Pause';

  @override
  String get planningElapsed => 'Elapsed time';

  @override
  String get planningRemaining => 'Remaining time';

  @override
  String get planningEstimated => 'Estimated time';

  @override
  String get planningCalendar => 'Calendar dates';

  @override
  String get taskCostTitle => 'Task cost';

  @override
  String get taskCostEnabled => 'Add cost';

  @override
  String get taskCostPaid => 'Paid';

  @override
  String get taskCostPlanned => 'Planned';

  @override
  String get taskCostAccount => 'Financial account';

  @override
  String get taskCostUnassignedAccount => 'No account selected';

  @override
  String get taskCostPayer => 'Payer';

  @override
  String get taskCostRecipient => 'Recipient';

  @override
  String get taskCostNoDue =>
      'Without a task due date, the cost has no planned date.';

  @override
  String get taskCostDetachHint =>
      'Removing the link preserves the financial entry.';

  @override
  String get spacePickerTitle => 'Space';

  @override
  String get organizationTitle => 'Organization';

  @override
  String get organizationProjects => 'Organization projects';

  @override
  String get organizationCreateProject => 'Add organization project';

  @override
  String get organizationAccessDescription =>
      'A whole-space invitation includes all its content, finances and projects, including future projects. A project-only invitation includes only that project. Members can also edit, delete, invite others and manage members within their scope.';

  @override
  String get peopleTitle => 'People';

  @override
  String get peopleAdd => 'Add person';

  @override
  String get peopleName => 'Name';

  @override
  String get peopleNotes => 'Notes';

  @override
  String get peopleArchive => 'Archive';

  @override
  String get peopleRestore => 'Restore';

  @override
  String get peopleWithoutAccountDescription =>
      'A person profile has no login or access rights.';

  @override
  String get peopleEmpty => 'Add people whose tasks you want to manage.';

  @override
  String get peopleArchived => 'Archived person';

  @override
  String get financePlanTitle => 'Monthly plan';

  @override
  String get financePlanWizard => 'Set up a financial plan';

  @override
  String get financePlanDescription =>
      'Estimates stay expected until you confirm actual receipt or payment.';

  @override
  String get financePlanLocal =>
      'The plan is saved on this device and in portable backups.';

  @override
  String get financePlanPrivate =>
      'The plan is saved in your selected private space with sync enabled.';

  @override
  String get financePlanUpgrade =>
      'Planning in a synced space requires the newer server finance contract.';

  @override
  String get financePlanMonthEnd =>
      'If the day does not exist in a month, its last day is used.';

  @override
  String get financePlanWeekend =>
      'Weekend salary checks occur on Friday and Monday for the same income. Holidays are not adjusted automatically.';

  @override
  String get financePlanSalary => 'When do you expect your monthly salary?';

  @override
  String get financePlanNoSalary => 'No regular salary';

  @override
  String get financePlanLoan => 'Do you have a loan?';

  @override
  String get financePlanLoanPrincipal => 'Total loan amount (optional)';

  @override
  String get financePlanInstallment => 'Estimated monthly installment';

  @override
  String get financePlanCard => 'Do you have a deferred payment card?';

  @override
  String get financePlanCardEstimate => 'Estimated monthly settlement';

  @override
  String get financePlanOtherIncome => 'Other monthly income';

  @override
  String get financePlanOtherExpenses => 'Monthly expenses';

  @override
  String get financePlanAddIncome => 'Add income';

  @override
  String get financePlanAddExpense => 'Add expense';

  @override
  String get financePlanEstimatedAmount => 'Estimated amount';

  @override
  String get financePlanDay => 'Day of month';

  @override
  String get financePlanFirstDate => 'First expected date';

  @override
  String get financePlanSalaryLabel => 'Salary';

  @override
  String get financePlanLoanLabel => 'Loan installment';

  @override
  String get financePlanCardLabel => 'Card settlement';

  @override
  String get financePlanReview => 'Review plan';

  @override
  String get financePlanSave => 'Save plan';

  @override
  String get financePlanRules => 'Monthly recurrences';

  @override
  String get financePlanAddRule => 'Add monthly rule';

  @override
  String get financePlanEditRule => 'Edit monthly rule';

  @override
  String get financePlanRuleActive => 'Rule is active';

  @override
  String get financePlanReminders => 'Reminders for this plan';

  @override
  String get financePlanReminderTime => 'Reminder time';

  @override
  String get financePlanReminderOptIn =>
      'This does not enable phone permission. Enable device reminders in notification settings.';

  @override
  String get financePlanSalaryQuestion => 'Have you received your salary?';

  @override
  String get financePlanConfirm => 'Confirm actual amount';

  @override
  String get financePlanActualAmount => 'Actual amount';

  @override
  String get financePlanActualDate => 'Receipt or payment date';

  @override
  String get financePlanConfirmed => 'The actual amount is confirmed.';

  @override
  String get financePlanForecast => 'Forecast by date';

  @override
  String get financePlanNetChange => 'Expected net change';

  @override
  String get financePlanProjectedBalance => 'Projected balance';

  @override
  String get financePlanOpeningBalance => 'Opening balance (optional)';

  @override
  String get financePlanOpeningDate => 'Opening balance at the start of day';

  @override
  String get financePlanNoOpening =>
      'No opening balance is set; net change is shown.';

  @override
  String get financePlanUndated =>
      'Undated entries are excluded from the dated forecast.';

  @override
  String get financePlanSymbolicAccount =>
      'This is a named ledger account; it does not move money or connect to a bank.';

  @override
  String get financePlanEmpty => 'No dated entries in the selected period.';

  @override
  String get financePlanRuleType => 'Recurrence type';

  @override
  String get financePlanBack => 'Back';

  @override
  String get financePlanNext => 'Next';

  @override
  String get financePlanDateNeeded => 'Choose a date.';

  @override
  String get financePlanNoItems => 'No additional entries.';

  @override
  String get financePlanAccountName => 'Financial account name';

  @override
  String get financePlanAccountArchived => 'Archived account';

  @override
  String get financePlanReminderBody =>
      'Have you received your salary? Open the expected income and confirm the actual amount.';

  @override
  String get peopleTaskSubjects => 'Who this task concerns';

  @override
  String get financePlanYes => 'Yes';

  @override
  String get financePlanNo => 'No';

  @override
  String get financePlanRecordedChange => 'Recorded net change';

  @override
  String get financePairedConflict =>
      'Review the task and cost conflict in finances.';

  @override
  String get deletionDetachOrganization =>
      'Keep this project as an independent space when the organization is deleted. Its members and finances remain unchanged.';

  @override
  String get financePlanIncomeQuestion => 'Have you received this income?';

  @override
  String get financePlanExpenseQuestion => 'Has this obligation been paid?';

  @override
  String get financePlanIncomeReminderBody =>
      'Have you received this income? Open the expected entry and confirm the actual amount.';

  @override
  String get financePlanExpenseReminderBody =>
      'Has this obligation been paid? Open the planned entry and confirm the actual amount.';

  @override
  String get financePlanManageRule =>
      'Manage a recurring entry through its monthly rule. Disabling the rule stops future entries and preserves confirmed history.';

  @override
  String get scopeArchivedProjects => 'Archived projects';

  @override
  String get scopeArchivedDescription =>
      'This project is archived. Data and financial history remain available according to your permissions; tasks do not contribute to the daily overview or reminders.';

  @override
  String get peopleCopyDescription =>
      'Related person profiles (names and notes) will also be copied into the selected space.';

  @override
  String get financePlanPrincipalOnlyLoan =>
      'The total loan amount can only be entered for a loan installment.';

  @override
  String get financePlanOpeningUndated => 'No reference date';

  @override
  String planningInvalidMinutes(int max) {
    return 'Enter a positive number of minutes, up to $max.';
  }

  @override
  String get taskCostSelectAccount => 'Choose a financial account.';

  @override
  String get financeDuplicateOccurrence =>
      'Another device already created the canonical entry for this month. Your local version is kept for comparison; the same income or expense is not counted twice.';

  @override
  String get financePairedTaskReview =>
      'Linked task: these changes and the cost will be reviewed together.';

  @override
  String get privateSyncTitle => 'My devices';

  @override
  String get privateSyncDescription =>
      'A private space for this account only. Other people cannot be invited.';

  @override
  String get privateSyncOff =>
      'Personal data currently stays on this device. Signing in does not upload it automatically.';

  @override
  String get privateSyncReview => 'Review before enabling';

  @override
  String get privateSyncEnable => 'Enable private synchronization';

  @override
  String get privateSyncUploadWarning =>
      'This uploads the reviewed personal records, including personal finances, to your account’s private space. Server synchronization is not a backup.';

  @override
  String get privateSyncRemoteCount => 'Existing records in private space';

  @override
  String get privateSyncOn => 'Private synchronization is enabled.';

  @override
  String get privateSyncPaused =>
      'Synchronization is paused. Local work remains saved.';

  @override
  String get privateSyncPause => 'Pause synchronization';

  @override
  String get privateSyncResume => 'Resume synchronization';

  @override
  String get privateSyncUnavailable =>
      'Private synchronization requires sign-in and a supported server.';

  @override
  String get privateSyncIssue =>
      'Resolve incompatible or conflicting records before enabling. Personal data stays on this device.';

  @override
  String get backupTitle => 'Encrypted backup';

  @override
  String get backupDescription =>
      'A password protects this copy of personal records, settings and authorized shared work. Credentials are excluded. This does not add encryption to the active database.';

  @override
  String get backupCreate => 'Create backup';

  @override
  String get backupRestore => 'Restore backup';

  @override
  String get backupPassword => 'Backup password';

  @override
  String get backupPasswordHint =>
      'The password is not saved. If you forget it, we cannot open the backup.';

  @override
  String get backupPasswordRule =>
      'Use at least 12 characters and no more than 1024 UTF-8 bytes.';

  @override
  String get backupPrepare => 'Prepare encrypted backup';

  @override
  String get backupPrepareFailed =>
      'The encrypted backup could not be prepared from the data on this device.';

  @override
  String get backupPick => 'Choose encrypted backup';

  @override
  String get backupOpen => 'Open and review backup';

  @override
  String get backupReview => 'Content review';

  @override
  String get backupSave => 'Save backup file';

  @override
  String get backupSaved => 'Backup file saved.';

  @override
  String get backupCreatedAt => 'Created';

  @override
  String get backupScopes => 'Server spaces in backup';

  @override
  String get backupPersonalContent => 'Personal local records';

  @override
  String get backupLocalSpaces => 'Other local spaces';

  @override
  String get backupRetainedLocalSpaces =>
      'Retained local originals of connected spaces';

  @override
  String get backupRetainedLocalExplanation =>
      'These are local records from before connection. They may overlap with downloaded records and are not additional shared content.';

  @override
  String get backupStandaloneFinanceLimit =>
      'When continuing locally without the server, some financial transfers and linked payments remain in the original encrypted backup; they are not activated as a complete local finance view.';

  @override
  String get backupDownloadedContent => 'Downloaded server records';

  @override
  String get backupPrivateSpaces => 'Private personal spaces';

  @override
  String get backupSharedSpaces => 'Shared spaces';

  @override
  String get backupNoRecords => 'Records';

  @override
  String get backupLinkedPaymentContent => 'Linked payment records';

  @override
  String get backupPaymentEvents => 'Payments';

  @override
  String get backupPaymentProjections => 'Personal and household payment views';

  @override
  String get backupPaymentCashMovements => 'Reimbursement cash movements';

  @override
  String get backupPendingPayments => 'Of these, pending linked payments';

  @override
  String get backupBlockedOperations => 'Of these, blocked or conflicting work';

  @override
  String get backupDeletedRecords => 'Retained record deletions';

  @override
  String get backupScheduledReminders => 'Server reminders';

  @override
  String get backupFinanceTransfers => 'Transfers between financial accounts';

  @override
  String get backupCountsExplanation =>
      'Counts show the content stored in the backup. Downloaded records are initially kept separately after restoration; their count does not confirm activation or a complete finance view.';

  @override
  String get backupPaymentCountsExplanation =>
      'A payment and its personal or household views are separate records of the same event. Their counts do not represent additional expenses or income.';

  @override
  String get backupPending => 'Unsent operations in backup';

  @override
  String get backupCredentialsExcluded =>
      'Passwords, device sessions and notification tokens are excluded.';

  @override
  String get backupRemoteQuarantine =>
      'Restored shared work stays protected and separate. After signing in to the matching account, review it and explicitly allow recovery; nothing is sent automatically.';

  @override
  String get backupMerge => 'Merge with personal records';

  @override
  String get backupReplace => 'Replace personal records';

  @override
  String get backupMergeDescription =>
      'Add missing personal records. Different content with the same ID rejects the entire merge.';

  @override
  String get backupReplaceDescription =>
      'The backup replaces current personal records. Save a current backup first.';

  @override
  String get backupRestoreConfirm => 'Confirm restore';

  @override
  String get backupRestored =>
      'Backup restored. Shared work is not sent automatically.';

  @override
  String get backupWrongPassword =>
      'The password is incorrect or the backup is damaged. Data was not changed.';

  @override
  String get backupUnsupported =>
      'This backup version cannot be opened. Use a compatible app.';

  @override
  String get backupChanged =>
      'This preview is no longer current. Prepare the backup again or review the contents before restoring.';

  @override
  String get backupRecoveryTitle => 'Restored shared work';

  @override
  String get backupRecoveryReview => 'Review restored work';

  @override
  String get backupRecoveryResume => 'Allow restored work to resume';

  @override
  String get backupRecoveryBlocked =>
      'This work requires the matching account and current access. The copy remains protected.';

  @override
  String get backupRecoveryNone => 'No restored shared-work packages.';

  @override
  String get backupReadError =>
      'The backup could not be opened or saved. Try again.';

  @override
  String get backupShoppingItems => 'Shopping items';

  @override
  String get backupOtherRecords => 'Other records';

  @override
  String get backupSaveCancelled => 'Saving cancelled. The file was not saved.';

  @override
  String get backupDownloadStarted =>
      'Backup download started. Check your browser downloads.';

  @override
  String get backupSourceAccount => 'Backup account';

  @override
  String get backupSourceServer => 'Backup server';

  @override
  String get backupLocalOnly => 'Device only';

  @override
  String get backupAccountMatches =>
      'Personal records can be restored locally. Resuming shared work checks the account and permissions again.';

  @override
  String get backupCompleteness =>
      'The backup includes personal content, other local spaces, permitted downloaded records, financial records and unsynced work. Server data that has not been downloaded to this device is excluded. Reminder snoozes apply only on this device and are not included.';

  @override
  String get backupTooLarge =>
      'The backup is too large for a safe transfer. Your data was not changed.';

  @override
  String get backupMergeConflict =>
      'The backup contains different content with an existing ID. Merge was rejected; your data was not changed.';

  @override
  String get privateSyncLocalPending =>
      'New local records are awaiting your review.';

  @override
  String get backupRecoveryReady => 'Ready to review and resume';

  @override
  String get backupLegacyJson => 'Legacy unencrypted JSON export';

  @override
  String get backupIncomplete =>
      'Some cached spaces in this backup are incomplete. They need to sync again after restoration.';

  @override
  String get backupArchiveReview =>
      'Separate unlocked backup preview. These records do not enter the active account until you explicitly resume permitted work.';

  @override
  String get backupCached => 'Cached record; no pending change';

  @override
  String get backupSettingsRetry =>
      'Restored settings have not been applied yet. Your records are preserved; try again.';

  @override
  String get privateFinanceIncomplete =>
      'The private financial view has not fully downloaded. Visible records and pending changes are preserved; totals appear after a complete sync.';

  @override
  String get guideTitle => 'Welcome to Jivie';

  @override
  String get guideOpen => 'A quick guide to Jivie';

  @override
  String get guideLocalTitle => 'Start on your device';

  @override
  String get guideLocalBody =>
      'Start with a task or event in your personal space. Create households and organizations without an account; select a household for shopping lists, gardens and people. Data stays on your device; explicitly enable connection and synchronization.';

  @override
  String get guideTodayBody =>
      'Pulse brings together today’s events, the next seven days and projects in progress. Tap an item to open it, or follow a link to your full calendar, tasks or projects.';

  @override
  String get guidePlansBody =>
      'Switch between Tasks, Calendar and Ideas in Planner. Write down an idea, sketch it or add a photo, then plan the next steps. The space selected at the top determines whose content you’re working with.';

  @override
  String get guideShoppingBody =>
      'A household has its own shopping lists, gardens and people. Add items and mark purchases. Existing personal lists and gardens remain available; choose a household before assigning them.';

  @override
  String get guideMoreBody =>
      'More is home to your account, settings, backups and help. Manage members and invitations in Space settings. Local work doesn’t need an account; connecting and sharing content are always your choice.';

  @override
  String get guideSkip => 'Skip';

  @override
  String get guideBack => 'Back';

  @override
  String get guideNext => 'Next';

  @override
  String get guideDone => 'Get started';

  @override
  String guideProgress(int step, int total) {
    return '$step of $total';
  }

  @override
  String get deletionAccountSettings => 'Account settings';

  @override
  String get deletionTitle => 'Permanently delete account';

  @override
  String get deletionLocalOnly =>
      'You are using local mode. There is no server account to delete. Local work stays on your device.';

  @override
  String get deletionWarning =>
      'Deletion affects the displayed account on this self-hosted server, including the same Kanboard account. It is permanent. Copies already obtained by other members cannot be recalled.';

  @override
  String get deletionPreview => 'Review account deletion';

  @override
  String get deletionLocalConsequences =>
      'Deletion also removes this account’s private SYNCED data, its local server copy, pending changes, reminders, sync binding and staged recovery work. Independent personal data in the local workspace remains. Synced data is not automatically copied back to local mode.';

  @override
  String get deletionExportLimit =>
      'An encrypted .vsakdan backup is not a complete Kanboard or attachment archive. It cannot resume this account’s server work after deletion. To retain private synced personal records for standalone use, use the explicit JSON export below. Contact the administrator for a full Kanboard archive before deleting.';

  @override
  String get deletionImpact => 'Server impact';

  @override
  String get deletionSharedRemains => 'shared space remains';

  @override
  String get deletionBlocked =>
      'Resolve the requirements below before deletion, then review the impact again.';

  @override
  String get deletionAcknowledge =>
      'I understand the permanent deletion of this account, its synced data and the described effects on shared work.';

  @override
  String get deletionTypeDelete => 'Type DELETE to confirm';

  @override
  String get deletionConfirm => 'Delete permanently';

  @override
  String get deletionUnknown =>
      'Deletion is not confirmed. The connection was interrupted or the response was inconclusive. Check the status of this same request in Account settings; your password is not stored.';

  @override
  String get deletionNotConfirmed =>
      'The server has not confirmed deletion. The account may still be active. Retry with the same decisions and a fresh password/TOTP.';

  @override
  String get deletionSuccess =>
      'The server confirmed deletion. You can continue in local mode.';

  @override
  String get deletionCheckStatus => 'Check deletion status';

  @override
  String get deletionUnavailable =>
      'This server does not support account deletion in Jivie. Its administrator must enable deletion. Deletion cannot be confirmed offline.';

  @override
  String get deletionStale =>
      'Data has changed. Review the impact again and confirm your decisions.';

  @override
  String get deletionPersonalScopes => 'Private spaces to delete';

  @override
  String get deletionPersonalRecords => 'Private records to delete';

  @override
  String get deletionPersonalFinance => 'Private finance records to delete';

  @override
  String get deletionMemberships => 'Memberships to remove';

  @override
  String get deletionDevices => 'Devices and sessions to revoke';

  @override
  String get deletionPush => 'Push registrations to remove';

  @override
  String get deletionEmailTokens => 'Email codes to revoke';

  @override
  String get deletionRelatedData => 'Related records to remove';

  @override
  String get deletionOwnedScopes => 'Choose a new owner for the shared space';

  @override
  String get deletionLastAdmin => 'Assign another Kanboard administrator first';

  @override
  String get deletionContributions =>
      'Resolve your contributions and their shared references';

  @override
  String get deletionStructure =>
      'Keep only a generic structure for other members’ records. The original name and owner are removed; a finance account retains its currency and opening balance. My entries are deleted and shared totals may change.';

  @override
  String get deletionSharedRecordsDeleted => 'Own shared records to delete';

  @override
  String get deletionSharedRecordsUpdated => 'Shared records to detach';

  @override
  String get deletionSharedFinanceDeleted =>
      'Own shared finance records to delete';

  @override
  String get deletionSharedFinanceUpdated => 'Shared finance records to detach';

  @override
  String get deletionLegacyTasks => 'Own Kanboard tasks to delete';

  @override
  String get deletionLegacyComments => 'Own Kanboard comments to delete';

  @override
  String get deletionLegacyFiles => 'Own Kanboard attachments to delete';

  @override
  String get deletionAssignedTasks => 'Kanboard tasks to unassign';

  @override
  String get deletionAssignedSubtasks => 'Kanboard subtasks to unassign';

  @override
  String get deletionLegacyPrivate =>
      'Resolve the private Kanboard project first';

  @override
  String get deletionServerCleanup =>
      'The account and database records have been removed. The server is still deleting attachments; check status until completion is confirmed.';

  @override
  String get deletionRetry => 'Retry the same request';

  @override
  String get deletionRetryReview =>
      'This retry uses the same decisions and the same preview below. Enter your password and TOTP again. If the preview is stale, the server rejects deletion and requires a new review.';

  @override
  String get deletionDeleteOwnedScope =>
      'Permanently delete this space and its content too';

  @override
  String get deletionUnnamedStructure =>
      'Shared structure without permission to view details';

  @override
  String get deletionRetainedEdits =>
      'Server records created by your account are deleted. Records created by others remain, including your edits to their content. Your identity references are removed; individual field edits cannot be separated by author.';

  @override
  String get jiviePrivacyLink => 'Privacy';

  @override
  String get jivieHelpLink => 'Help and support';

  @override
  String get jivieDeletionLink => 'Account deletion website';

  @override
  String get jivieLinkFailed => 'Could not open the link.';

  @override
  String get deletionSpaceDeleted =>
      'This shared space and its content will be permanently deleted.';

  @override
  String get deletionCancelPending => 'Cancel pending request';

  @override
  String get deletionCancelled =>
      'The server confirmed cancellation. This request can no longer delete the account. Review the impact again to delete it.';

  @override
  String get deletionLegacyLocal =>
      'Locally stored data from earlier application versions remain on this device. This action does not remove them.';

  @override
  String get deletionPersonalExport =>
      'Export personal data for local recovery';

  @override
  String get deletionJsonWarning =>
      'This standalone copy contains currently accessible personal records, including private synced records. JSON is not encrypted; save it securely. It contains no shared work, sessions or sync bindings. After deletion, explicitly import it in local mode through Settings. Do not upload recovered data to another account without your explicit choice.';

  @override
  String get gardenTitle => 'Garden';

  @override
  String get gardenIntro =>
      'Keep planting notes and arrange beds, plants or other areas by hand.';

  @override
  String get gardenLocalOnly => 'On this device · no sync or sharing';

  @override
  String get gardenNew => 'New garden';

  @override
  String get gardenName => 'Garden name';

  @override
  String get gardenNameRequired => 'Enter a garden name.';

  @override
  String get gardenEmptyTitle => 'Your first garden';

  @override
  String get gardenEmptyBody =>
      'Name your garden, add notes and draw its layout. You can edit everything without an account or connection.';

  @override
  String get gardenLayout => 'Layout';

  @override
  String get gardenSelectTool => 'Select / move';

  @override
  String get gardenDrawTool => 'Draw area';

  @override
  String get gardenUndo => 'Undo layout change';

  @override
  String get gardenDrawHelp =>
      'Drag from one corner to another to draw a rectangular area.';

  @override
  String get gardenSelectHelp =>
      'Tap a bed to select it. Drag it to move or drag a corner handle to resize. The form remains available in the list.';

  @override
  String get gardenCanvasDescription =>
      'Garden layout sketch. Areas can also be edited in the list.';

  @override
  String get gardenSketchDisclaimer =>
      'This is a layout sketch, without a physical scale or real distances. Confirm your changes with Save.';

  @override
  String get gardenAreas => 'Areas';

  @override
  String get gardenAreaListHelp =>
      'You can also add and edit areas using a form, without drawing.';

  @override
  String get gardenAddArea => 'Add area';

  @override
  String get gardenNoAreas =>
      'No areas yet. Draw the first one or add it using the form.';

  @override
  String get gardenEditArea => 'Edit area';

  @override
  String get gardenAreaLabel => 'What goes here?';

  @override
  String get gardenLabelRequired => 'Enter an area label.';

  @override
  String get gardenPositionX => 'From left';

  @override
  String get gardenPositionY => 'From top';

  @override
  String get gardenWidth => 'Width';

  @override
  String get gardenHeight => 'Height';

  @override
  String get gardenGeometryHelp =>
      'Position and size are percentages of the whole sketch.';

  @override
  String get gardenNumberError => 'Enter 0–100; size must be greater than 0.';

  @override
  String get gardenGeometryError =>
      'The whole area must stay inside the sketch. Reduce its size or adjust its position.';

  @override
  String get gardenUnsavedTitle => 'Unsaved changes';

  @override
  String get gardenUnsavedBody =>
      'Your garden changes have not been saved. Leaving the editor discards them.';

  @override
  String get gardenKeepEditing => 'Keep editing';

  @override
  String get gardenDiscard => 'Discard changes';

  @override
  String get gardenSaveError =>
      'Could not save changes. Your draft is still open. Try again; if the saved garden changed, reopen it.';

  @override
  String get gardenEditConflict =>
      'The garden changed while you were editing it. Saving is blocked to preserve the newer version. Your changes are still in the open editor.';

  @override
  String get gardenDeleteTitle => 'Delete garden?';

  @override
  String gardenDeleteBody(String name) {
    return 'The garden “$name”, its notes and all areas will be deleted from this device.';
  }

  @override
  String gardenDefaultArea(int number) {
    return 'Area $number';
  }

  @override
  String gardenAreaCount(int count) {
    return '$count areas';
  }

  @override
  String get financePlanPendingEntries => 'Unconfirmed entries';

  @override
  String get financePlanPendingDescription =>
      'All expected income and expenses, including undated entries and entries beyond the forecast. Open an entry to confirm the actual amount.';

  @override
  String get financePlanUndatedEntry => 'No date set';

  @override
  String financePlanForecastPeriod(String date) {
    return 'Dated entries through $date, showing the closing total for each day.';
  }

  @override
  String get organizerMenuOpen => 'Open menu';

  @override
  String get organizerMenuClose => 'Close menu';

  @override
  String get planningCapacityTitle => 'Approximate duration';

  @override
  String get planningCapacityRule =>
      'We use remaining estimated work and assume tasks are done in sequence. A task uses its own availability, otherwise the project’s; tasks share project capacity. Weekly capacity is averaged over seven days. This is an approximate amount of time, not a promised date; weekends and actual working days are not scheduled.';

  @override
  String planningCapacityDuration(String days) {
    return 'Approximate duration in days: $days';
  }

  @override
  String planningCapacityMissingEstimates(int count) {
    return 'Open tasks without an effort estimate: $count.';
  }

  @override
  String planningCapacityMissingAvailability(int count) {
    return 'Open tasks without daily or weekly availability: $count.';
  }

  @override
  String get planningCapacityNoTasks => 'No tasks to estimate duration.';

  @override
  String get planningCapacityComplete => 'All tasks are complete.';

  @override
  String organizationProjectPreview(String name) {
    return 'Organization: $name';
  }

  @override
  String get organizationProjectInitialVisibility =>
      'Initially only the creator can access this project. Other organization members and external collaborators gain access only through an explicit project invitation.';

  @override
  String get organizationProjectCreated =>
      'Project created. You can now invite collaborators or open the project.';

  @override
  String get organizationProjectOpen => 'Open project';

  @override
  String get reminderSnooze => 'Snooze reminder';

  @override
  String get reminderSnooze15Minutes => 'In 15 minutes';

  @override
  String get reminderSnooze1Hour => 'In one hour';

  @override
  String get reminderSnoozeTomorrow => 'Tomorrow at this time';

  @override
  String get reminderSnoozeChooseTime => 'Choose date and time';

  @override
  String get reminderSnoozeSaved => 'Reminder snoozed.';

  @override
  String get reminderSnoozeFutureRequired => 'Choose a future time.';

  @override
  String financeSourceTask(String title) {
    return 'Linked task: $title';
  }

  @override
  String financeSourceProject(String title) {
    return 'Project: $title';
  }

  @override
  String get financeSourceUnlinked => 'No linked task';

  @override
  String get financeSourceUnavailable =>
      'The linked task is no longer available.';

  @override
  String get financeAccountUnavailable =>
      'The financial account is no longer available.';

  @override
  String get financeNoFilterResults => 'No entries for the selected account.';

  @override
  String get reminderSnoozeDeviceOnly =>
      'Snoozing applies on this device. The task or payment due date stays the same.';

  @override
  String get guideMenuTitle => 'Menu and settings';

  @override
  String get spacePickerCreateAction => 'New space';

  @override
  String get spacePickerNewSpace => '+ New space';

  @override
  String get spacePickerSharedProject => 'Shared project';

  @override
  String get gardenSeason => 'Season';

  @override
  String get gardenNewSeason => 'New season';

  @override
  String get gardenNoSeasons =>
      'Start with a new season. Your existing bed layout is preserved.';

  @override
  String get gardenSeasonYear => 'Year';

  @override
  String get gardenSeasonYearError => 'Enter a new year between 1900 and 9999.';

  @override
  String get gardenSeasonEmpty => 'Empty season';

  @override
  String get gardenSeasonCopy => 'Copy crops from season';

  @override
  String get gardenSeasonCopyHelp =>
      'Copied crops form a new plan with new entries and no dates. Actual plantings and history in the source season are preserved.';

  @override
  String get gardenSharedGeometry =>
      'The bed layout is shared across seasons. Moving or resizing a bed applies to every year; crops and dates belong to individual seasons.';

  @override
  String get gardenPanTool => 'Pan / zoom';

  @override
  String get gardenPanHelp =>
      'Drag to pan and pinch or use the buttons to zoom. Choose Select / move to edit beds.';

  @override
  String get gardenZoomIn => 'Zoom in';

  @override
  String get gardenZoomOut => 'Zoom out';

  @override
  String get gardenResetView => 'Fit plan';

  @override
  String get gardenBed => 'Bed';

  @override
  String get gardenZone => 'Other area';

  @override
  String get gardenAreaKind => 'Area type';

  @override
  String get gardenArchiveArea => 'Retire bed';

  @override
  String get gardenRestoreArea => 'Restore bed';

  @override
  String get gardenArchivedArea => 'Retired bed · history preserved';

  @override
  String get gardenSelectBed => 'Select a bed on the plan or in the list.';

  @override
  String get gardenSeasonPlantings => 'Crops in selected season';

  @override
  String get gardenNoPlantings =>
      'This bed has no crops in the selected season yet.';

  @override
  String get gardenAddPlanting => 'Add crop';

  @override
  String get gardenEditPlanting => 'Edit crop';

  @override
  String get gardenCrop => 'Crop';

  @override
  String get gardenCropRequired => 'Enter a crop.';

  @override
  String get gardenVariety => 'Variety';

  @override
  String get gardenFamily => 'Plant family';

  @override
  String get gardenFamilyHelp =>
      'Choose a known family or enter your own. We do not infer a family from the crop name.';

  @override
  String get gardenPlantingPlanned => 'Planned';

  @override
  String get gardenPlantingActual => 'Actual planting';

  @override
  String get gardenPlantingStatus => 'Planting status';

  @override
  String get gardenSowDate => 'Sowing';

  @override
  String get gardenPlantDate => 'Planting';

  @override
  String get gardenHarvestDate => 'Harvest';

  @override
  String get gardenChooseDate => 'Choose date';

  @override
  String get gardenClearDate => 'Clear date';

  @override
  String get gardenPlantingDatesError =>
      'Dates must follow the order sowing, planting, harvest.';

  @override
  String get gardenHistory => 'Bed history';

  @override
  String get gardenNoHistory =>
      'No seasons have been recorded for this bed yet.';

  @override
  String get gardenRotationInfo =>
      'We compare entered known families with actual plantings on the same bed during the previous three years. An unknown family or missing history does not mean the rotation is suitable.';

  @override
  String gardenRotationRepeated(String family, String years) {
    return 'The same recorded family $family was planted in this bed in $years.';
  }

  @override
  String get gardenDetails => 'Garden name and notes';

  @override
  String get gardenSeasonNotes => 'Season notes';

  @override
  String get gardenDeletePlanting => 'Delete crop?';

  @override
  String get gardenDeletePlantingBody =>
      'The selected crop entry will be removed from this season.';

  @override
  String get gardenDeleteSeason => 'Delete season?';

  @override
  String get gardenDeleteSeasonBody =>
      'The selected season’s plantings and notes will be removed. The bed layout is preserved.';

  @override
  String get gardenDeleteSeasonAction => 'Delete season';

  @override
  String get gardenConfirmDraft =>
      'After closing this form, save the garden too.';

  @override
  String get gardenSave => 'Save garden';

  @override
  String get gardenUndoPreserved =>
      'The bed with plantings is preserved as retired. Its history is available in the list.';

  @override
  String get gardenFamilySolanaceae => 'Nightshades (Solanaceae)';

  @override
  String get gardenFamilyFabaceae => 'Legumes (Fabaceae)';

  @override
  String get gardenFamilyBrassicaceae => 'Brassicas (Brassicaceae)';

  @override
  String get gardenFamilyApiaceae => 'Umbellifers (Apiaceae)';

  @override
  String get gardenFamilyAsteraceae => 'Composites (Asteraceae)';

  @override
  String get gardenFamilyCucurbitaceae => 'Cucurbits (Cucurbitaceae)';

  @override
  String get gardenFamilyAmaryllidaceae => 'Amaryllis family (Amaryllidaceae)';

  @override
  String get gardenFamilyAmaranthaceae => 'Amaranths (Amaranthaceae)';

  @override
  String get gardenFamilyPoaceae => 'Grasses (Poaceae)';

  @override
  String get allSpacesSources => 'Space overview';

  @override
  String get allSpacesTitle => 'All';

  @override
  String get allSpacesDescription =>
      'Your personal space and all accessible shared spaces. Every entry keeps its source.';

  @override
  String get allSpacesEmpty => 'There are no entries in this view yet.';

  @override
  String get allSpacesChooseTarget => 'Choose a space to add to';

  @override
  String get allSpacesChooseTargetDescription =>
      'Open the intended space and add the entry there.';

  @override
  String get allSpacesOpenSource => 'Open source space';

  @override
  String get allSpacesAdd => 'Add to a space';

  @override
  String get allSpacesFinanceDescription =>
      'Currency summaries include posted income and expenses from permitted, complete data. Transfers are not income or expenses.';

  @override
  String get allSpacesFinanceIncomplete =>
      'Some spaces do not yet have a complete finance snapshot. Totals include only complete sources.';

  @override
  String get allSpacesAllDates => 'All dates';

  @override
  String get allSpacesTodayEmpty =>
      'No open tasks, events or expected payments for today.';

  @override
  String get organizerPressBackAgainToExit => 'Press back again to exit';

  @override
  String get spaceSettingsTitle => 'Space settings';

  @override
  String get spaceSettingsChoose =>
      'Choose a shared space to manage members and invitations.';

  @override
  String get spaceSettingsConnect =>
      'Connect an account to manage shared spaces.';

  @override
  String get spaceSettingsUnavailable =>
      'This space is currently unavailable. Choose another shared space.';

  @override
  String get localSpaceDescription =>
      'This device stores the space and its records. You explicitly enable connection and sharing later.';

  @override
  String get localSpaceState => 'Local · not synchronized';

  @override
  String get localSpaceAddress => 'Address (optional)';

  @override
  String get localSpaceRename => 'Edit space';

  @override
  String get localSpaceMembersDescription =>
      'People are a record of persons. Account access and invitations require a server connection for the space.';

  @override
  String get localSpaceLinkAction => 'Connect and synchronize';

  @override
  String get legacyLocalDescription =>
      'These records remain on this device. Choose a household before moving them; connecting a server does not automatically share them.';

  @override
  String get localSpaceMoveToHousehold => 'Assign to household';

  @override
  String localSpaceMovePreview(String name, String household) {
    return 'Move “$name” to household “$household”? The data becomes part of this space. If you later enable sharing, its permissions apply.';
  }

  @override
  String get localSpaceChooseHousehold => 'Choose a household';

  @override
  String get localSpaceNoHouseholds =>
      'First create a local household using the space picker.';

  @override
  String get localSpaceOfflineWork =>
      'Your data remains on this device. Local work continues; invitations and server permission changes require a connection.';

  @override
  String get organizationLeader => 'Organization leader';

  @override
  String get organizationLeaderGrant => 'Grant leader role';

  @override
  String get organizationLeaderRemove => 'Remove leader role';

  @override
  String get organizationProjectFinanceVisibility =>
      'Accepting this invitation includes access to all finances of this project. Private finances in other spaces remain separate.';

  @override
  String get localSpaceCreate => 'Create space';

  @override
  String get organizationAccessReview => 'Review project finance visibility';

  @override
  String get organizationAccessReviewDescription =>
      'Project members will see all of their project finances. Organization leaders will see all existing and future projects and finances. Review who gains broader access before confirming.';

  @override
  String get organizationAccessApply => 'Confirm new visibility';

  @override
  String get organizationAccessCurrent =>
      'Members see all finances of their projects. Leaders see all organization projects and their finances.';

  @override
  String get organizationAccessNoReaders =>
      'No one gains additional access in this project.';

  @override
  String get organizationAccessPending =>
      'The previous change has no confirmed result. Retry with the same request.';

  @override
  String get organizationAccessResume => 'Check change result';

  @override
  String get organizationAccessPreviewStale =>
      'Visibility changed. Open a new preview.';

  @override
  String get organizationLeaderConfirm =>
      'A leader sees all organization projects and their finances, including future projects. Editing remains controlled by separate permissions.';

  @override
  String get localSpaceConnectionChoose =>
      'Select existing local spaces. Review the account, server and contents before uploading.';

  @override
  String get localSpaceConnectionPreview =>
      'The listed spaces and their records will be connected. Signing in did not enable uploading. Invite members separately in space settings.';

  @override
  String localSpaceConnectionCounts(int records, int gardens) {
    String _temp0 = intl.Intl.pluralLogic(
      records,
      locale: localeName,
      other: '$records records',
      one: '$records record',
    );
    String _temp1 = intl.Intl.pluralLogic(
      gardens,
      locale: localeName,
      other: '$gardens gardens',
      one: '$gardens garden',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get localSpaceConnectionOtherAccount =>
      'The space is linked to another account. Moving it to a new identity requires a separate review.';

  @override
  String get localSpaceConnectionUnsupported =>
      'The server does not yet support uploading this content. The data remains on this device.';

  @override
  String get financeMembershipRead =>
      'Read access from membership · no extra editing';

  @override
  String get financeMembershipReadDescription =>
      'Members see all finances of their project. Here you grant only extra editing access; read access follows membership and leader roles.';

  @override
  String get privateSyncSourceDefault =>
      'This option connects the default personal space. Select households and organizations separately.';

  @override
  String get localFinanceRecoveryIncomplete =>
      'The finance view is incomplete. Some transfers and linked payments remain only in the original backup.';

  @override
  String localSpaceConnectionProjectCounts(
    int tasks,
    int finances,
    int people,
    int accounts,
  ) {
    return '$tasks tasks · $finances financial records · $people people · $accounts accounts';
  }

  @override
  String get offlineRecoveryAction => 'Continue locally';

  @override
  String get offlineRecoveryIntro =>
      'Create new local spaces from the available backup contents. Viewing and editing do not require the old server. Review the contents and limits before confirming.';

  @override
  String get offlineRecoveryArchive =>
      'The original encrypted backup retains its source, pending server work, history and permissions. Some information is not converted into new editable records.';

  @override
  String get offlineRecoveryNoServerAccess =>
      'The new local copy does not grant access to the old server or make you a manager of the original shared spaces.';

  @override
  String get offlineRecoveryFinanceUnavailable =>
      'Finances without known read permission are excluded from the local copy.';

  @override
  String get offlineRecoveryBlocked =>
      'Content with confirmed revoked access remains blocked. Disconnecting does not unlock it.';

  @override
  String get offlineRecoveryNothingAvailable =>
      'This backup has no content available for recovery into a local space.';

  @override
  String get offlineRecoveryAcknowledge =>
      'I understand the limits and want to create new local copies.';

  @override
  String get offlineRecoverySuccess =>
      'Local spaces are ready. Select them above; the original encrypted backup is preserved.';

  @override
  String get paymentPaidPersonally => 'I paid personally';

  @override
  String get paymentMyAccount => 'My account or card';

  @override
  String get paymentChooseAccount => 'Choose an account';

  @override
  String get paymentNeedsPersonalAccount =>
      'First add your account or card in the same currency in your personal space.';

  @override
  String get paymentPaidAt => 'Date of personal payment';

  @override
  String get paymentExpectRefund => 'I expect reimbursement';

  @override
  String get paymentExpectRefundYes => 'Yes, I expect reimbursement';

  @override
  String get paymentExpectRefundNo => 'No reimbursement expected';

  @override
  String get paymentHouseholdInclusion => 'Include in household view';

  @override
  String get paymentNoHousehold => 'Do not include in a household';

  @override
  String get paymentSourceExpenseOnly =>
      'The expense stays in the organization. The selected account records the payment; other personal transactions are not shared.';

  @override
  String get paymentRecord => 'Record personal payment';

  @override
  String get paymentLinkedPayments => 'Personal payments and reimbursements';

  @override
  String get paymentLinkedExpense => 'Payment for an organization';

  @override
  String get paymentRemaining => 'Remaining reimbursement';

  @override
  String get paymentCashBurden => 'Cash burden after reimbursements';

  @override
  String get paymentNoRefundExpected => 'No reimbursement is expected.';

  @override
  String get paymentRefundAction => 'Record reimbursement';

  @override
  String paymentRefundDescription(String amount) {
    return 'Remaining amount: $amount. Reimbursement reduces the payment burden and does not create new income.';
  }

  @override
  String get paymentRefundReceived => 'Reimbursement';

  @override
  String get paymentRefundPaid => 'Reimbursement paid';

  @override
  String get paymentRefundAt => 'Reimbursement date';

  @override
  String get paymentRefundTooHigh =>
      'The amount exceeds the remaining reimbursement.';

  @override
  String get paymentRefundAfterPayment =>
      'Reimbursement cannot precede the personal payment.';

  @override
  String get paymentPending =>
      'The payment is saved. Synchronization across the linked spaces is pending.';

  @override
  String get paymentWaitingSource =>
      'The payment is saved locally. Explicitly connect the organization before sharing it.';

  @override
  String get paymentBlocked =>
      'Synchronization was rejected. The data is preserved; these amounts are not confirmed totals.';

  @override
  String get paymentSourceRemoved => 'Payment history';

  @override
  String get paymentSourceRemovedDescription =>
      'The original shared record is unavailable. Retained payments and reimbursements are history, not evidence of current access or a new receivable.';

  @override
  String get paymentProjectionDescription =>
      'Personal payment view. The expense remains in the organization; reimbursement is not new income.';

  @override
  String get paymentRetry => 'Retry synchronization';

  @override
  String get paymentRefresh => 'Refresh linked payments';

  @override
  String get paymentIncompleteBalance =>
      'A complete account balance also needs linked payment information.';

  @override
  String get paymentAlreadyLinked =>
      'This expense already has a linked personal payment.';

  @override
  String paymentPublicationCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count linked payments',
      one: '$count linked payment',
    );
    return '$_temp0';
  }

  @override
  String get paymentPersonalDisplay => 'Personal payment';

  @override
  String get deletionLinkedFinancialFacts =>
      'Linked payments and reimbursements';

  @override
  String get deletionLinkedFinancialRetention =>
      'Keeping or transferring a space retains shared payment and reimbursement amounts, dates and historical references. Private projections and account links are removed. This cannot erase copies already downloaded.';

  @override
  String deletionLinkedScopeCounts(
    String scope,
    int retained,
    int deleted,
    int refunds,
  ) {
    return '$scope: $retained payments if kept; $deleted payments if deleted; $refunds approved reimbursements.';
  }

  @override
  String get deletionRetainedExpenseResolution =>
      'Retain the shared expense and approved payment and reimbursement history, removing my personal notes and title.';

  @override
  String get deletionPrivatePaymentProjections =>
      'Private payment projections to remove';

  @override
  String get deletionSharedPaymentReceipts => 'Already shared payment history';

  @override
  String get deletionLinkedUnavailableScope => 'Previously shared space';

  @override
  String get spaceFinanceIntro => 'Income, expenses and planned costs.';

  @override
  String get spaceLocalShort => 'Local';

  @override
  String get spaceConnectedShort => 'Connected';

  @override
  String get emailInviteTitle => 'Invite by email';

  @override
  String get emailInviteDescription =>
      'The person receives an invitation link and code. They can create an account later and choose whether to join.';

  @override
  String get emailInviteSend => 'Send invitation';

  @override
  String emailInviteQueued(String email) {
    return 'The invitation for $email is ready to be sent.';
  }

  @override
  String get emailInviteUnsupported =>
      'This server does not support email invitations yet. Ask its administrator to update FamilyHub and configure email. Existing invitation codes can still be accepted.';

  @override
  String get emailInviteInvalidEmail => 'Enter a valid email address.';

  @override
  String get emailInvitePendingTitle =>
      'An invitation is waiting for your decision';

  @override
  String emailInviteFrom(String name) {
    return 'Invited by $name';
  }

  @override
  String emailInviteFor(String email) {
    return 'Invitation for $email';
  }

  @override
  String get emailInviteExplicit =>
      'Signing in or creating an account does not join the space. Accept the invitation explicitly to open it.';

  @override
  String get emailInviteSignIn =>
      'First sign in or create an account. Your invitation stays saved.';

  @override
  String get emailInviteExistingAccount =>
      'An account already exists for this email address. Sign in to that account; your invitation stays saved.';

  @override
  String get emailInviteWrongAccount =>
      'This invitation is for another email address. Sign in to the correct account or verify its email address first.';

  @override
  String get emailInviteDismiss => 'Remove saved invitation';

  @override
  String get emailInviteAccepted => 'Invitation accepted. The space is open.';

  @override
  String accountSignedIn(String username) {
    return 'You are signed in as $username.';
  }

  @override
  String get emailInviteCreateAccount => 'Create an account';

  @override
  String get emailInviteHaveAccount => 'I already have an account';

  @override
  String accountCreatedInvitationSignInRequired(String username) {
    return 'Account $username has been created. Sign in, then accept your saved invitation.';
  }

  @override
  String get emailInviteUsernameUnavailable =>
      'This username is already taken. Choose another name or sign in to your account.';

  @override
  String get accountPasswordTooShort =>
      'Your password must contain at least 12 characters.';

  @override
  String get syncStatusTitle => 'Synchronization';

  @override
  String get syncStatusDetails => 'Synchronization details';

  @override
  String get syncStatusSynced => 'Synced';

  @override
  String get syncStatusUnknown => 'Synchronization is not confirmed yet';

  @override
  String get syncStatusPending => 'Changes are waiting to sync';

  @override
  String get syncStatusOffline => 'Server is unreachable';

  @override
  String get syncStatusProblem => 'Synchronization needs your attention';

  @override
  String get syncStatusDeviceOnly => 'Local to this device';

  @override
  String get syncStatusHistorical =>
      'Previously synced; current state not yet checked';

  @override
  String get syncStatusLastSuccess => 'Last successful data sync';

  @override
  String get syncStatusLastAttempt => 'Last data sync attempt';

  @override
  String get syncStatusNeverAttempted => 'No attempt has been recorded';

  @override
  String get syncStatusNotConfirmed => 'Not confirmed yet';

  @override
  String get syncStatusLastError => 'Error';

  @override
  String get syncStatusPendingCount => 'Pending changes';

  @override
  String get syncStatusConflictsCount => 'Conflicting changes';

  @override
  String get syncStatusBlockedCount => 'Blocked changes';

  @override
  String get syncStatusAccountScope =>
      'The status, times and change counts cover this account and all its spaces.';

  @override
  String get syncStatusLocalScope =>
      'This status covers local work on this device.';

  @override
  String get syncStatusServerChanged =>
      'The server identity has changed. Your local data is preserved; reconnection needs to be checked.';

  @override
  String get sharingInviteScope => 'Invitation scope';

  @override
  String get sharingInviteWholeSpace => 'Whole space';

  @override
  String get sharingInviteProjectOnly => 'Project only';

  @override
  String get sharingInviteSpaceDescription =>
      'Whole space: shared content and finances, plus all current and future projects.';

  @override
  String get sharingInviteProjectDescription =>
      'Only this project: tasks, events, notifications and finances. No membership in the parent space.';

  @override
  String get sharingRecordMemberDescription =>
      'Can create records, edit and delete their own records, edit assigned tasks, and check shopping items. Deleting someone else’s records requires the owner. Finance permissions are separate.';

  @override
  String get sharingRecordViewerDescription =>
      'Can view shared content, edit and delete their own records, edit assigned tasks, and check shopping items. Cannot create records or delete someone else’s records. Finance permissions are separate.';

  @override
  String get sharingRecordOwnerDescription =>
      'The owner can edit and delete all records in this scope. Finance permissions are separate.';

  @override
  String get sharingRecordAccessReviewDescription =>
      'Members gain access to shared content and current and future projects. They can create records, edit and delete their own records, edit assigned tasks, and check shopping items. Finance permissions and access management are granted separately. Project-only members retain their project scope. Old pending invitations will be revoked.';

  @override
  String get sharingMemberFullDescription =>
      'Full access: create, edit and delete content and finances, manage settings and invitations, and invite or remove members. Ownership stays protected.';

  @override
  String get sharingViewerDescription =>
      'View content and finances. No editing, deleting or management.';

  @override
  String get sharingLegacySpaceDescription =>
      'This space uses older access rules. Membership does not yet include all projects and finances. The owner can review and confirm the new sharing model in Space settings.';

  @override
  String get sharingLegacyProjectDescription =>
      'This invitation uses older project access rules. Finance permissions follow the current server settings.';

  @override
  String get sharingScopedUnsupported =>
      'The server does not yet support separate whole-space and project-only invitations. An administrator must update FamilyHub; existing data and access remain available.';

  @override
  String get sharingScopeUpgradeRequired =>
      'Before inviting someone to the whole space, the owner must review and confirm the new sharing model in Space settings.';

  @override
  String get sharingAccessReview => 'Review space sharing';

  @override
  String get sharingAccessReviewDescription =>
      'Space members will gain access to all its content and finances, including all existing and future projects. Members can also edit, delete, invite others and manage members. People invited only to a project retain their project scope. Review additional access before confirming. Old pending invitations will be revoked.';

  @override
  String get sharingAccessCurrent =>
      'Space membership includes all shared content and finances, and all its existing and future projects. A project-only invitation applies only to that project.';

  @override
  String get sharingAccessApply => 'Confirm space sharing';

  @override
  String get sharingAccessSourceSpace => 'Space membership';

  @override
  String get sharingAccessSourceProject => 'Project membership';

  @override
  String get sharingAccessReadWrite => 'Read, edit and manage';

  @override
  String get sharingProjectSharingReview => 'Review project-only sharing';

  @override
  String get sharingProjectSharingDescription =>
      'The project and its linked records will gain a separate sharing scope. Existing household members retain access. New invitations apply only to this project and do not expose other household content.';

  @override
  String get sharingProjectSharingApply => 'Enable project sharing';

  @override
  String get sharingProjectSharingBlocked =>
      'This project has finance or other links to content outside the project. Resolve those links before sharing it separately; inviting someone to the entire household does not replace a project-only invitation.';

  @override
  String get sharingProjectSharingAction => 'Share project only';

  @override
  String get sharingProjectMembersInherited =>
      'Access through membership in the whole space';

  @override
  String get sharingProjectNewVisibility =>
      'All space members can see this project. You can invite additional collaborators to this project only, without exposing other space content.';

  @override
  String sharingProjectSharingCounts(int records, int finances, int reminders) {
    return 'Records: $records · finance records: $finances · reminders: $reminders';
  }

  @override
  String sharingAccessRevokedInvitations(int count) {
    return 'Pending invitations to revoke: $count';
  }

  @override
  String get sharingProjectSharingPending =>
      'First synchronize pending changes in this space and resolve conflicts, then review project sharing again.';

  @override
  String get sharingProjectDirectRemoval =>
      'Remove direct membership in this project? Access from membership in the whole space remains while the person is a member of that space.';

  @override
  String get sharingRemoveProjectMembership =>
      'Remove direct project membership';

  @override
  String get sharingBlockSingleRoot =>
      'This shared project contains multiple projects or has no project root. It must represent a single project before changing sharing.';

  @override
  String get sharingBlockRecordUpgrade =>
      'The project uses an older record format. Synchronize its update first.';

  @override
  String get sharingBlockUnrelatedContent =>
      'The space includes tasks or events outside this project. Review their assignment before sharing the project separately.';

  @override
  String get sharingBlockAccount =>
      'A financial account is also used by records outside this project. Review its finance links before sharing the project separately.';

  @override
  String get sharingBlockPerson =>
      'A person is also linked to content outside this project. Review related people and assignments before sharing the project separately.';

  @override
  String get sharingBlockRecurrence =>
      'A recurring finance rule is also used by records outside this project. Review recurring entries before sharing the project separately.';

  @override
  String get sharingBlockTransfer =>
      'A finance transfer links this project to content outside it. Review the related accounts and transfers before sharing the project separately.';

  @override
  String get sharingBlockLinkedPayment =>
      'A linked payment includes additional finance records. Review payment links before sharing the project separately.';

  @override
  String get sharingBlockCollision =>
      'A separate space already exists for this project. Refresh the space list and check its existing sharing.';

  @override
  String get moderationReportContent => 'Report content';

  @override
  String get moderationReportUser => 'Report user';

  @override
  String get moderationReportReason => 'Reason';

  @override
  String get moderationReportDetails => 'Details (optional)';

  @override
  String get moderationReportPrivacy =>
      'This report goes only to the administrator of your selected server. TriparNA does not receive it. Only the data shown below, your account identity, the reason and details are sent. No account token or entire workspace is included.';

  @override
  String moderationRecipient(String recipient, String host) {
    return 'Recipient: $recipient · $host';
  }

  @override
  String get moderationReportedData => 'Data included in this report';

  @override
  String get moderationSendReport => 'Send report';

  @override
  String get moderationReportSent =>
      'The server administrator received your report.';

  @override
  String get moderationReportRetry =>
      'Delivery could not be confirmed. Retry sends the same report once; your reason and details are kept unchanged.';

  @override
  String get moderationReasonHarassment => 'Harassment or bullying';

  @override
  String get moderationReasonHate => 'Hate speech';

  @override
  String get moderationReasonSexual => 'Sexual content';

  @override
  String get moderationReasonViolence => 'Violence or threats';

  @override
  String get moderationReasonIllegal => 'Illegal content';

  @override
  String get moderationReasonSpam => 'Spam or deception';

  @override
  String get moderationReasonPrivacy => 'Privacy violation';

  @override
  String get moderationReasonOther => 'Other';

  @override
  String get moderationDetailsLimit =>
      'Details can contain at most 2,000 UTF-8 bytes. Shorten the text.';

  @override
  String get moderationUpgradeRequired =>
      'Reporting and sharing rules require FamilyHub 0.12.0 or later on your selected server. Ask its administrator to upgrade. Local use, reading and backups remain available.';

  @override
  String get moderationOffline =>
      'Reporting requires a connection to your selected server. Your local data and unsent changes remain available. Try again when the server is reachable.';

  @override
  String get moderationPreviewStale =>
      'The reported content or your access has changed. Close this form and open a new report to review the current data.';

  @override
  String get moderationPolicyTitle => 'Rules for working together';

  @override
  String get moderationPolicyDescription =>
      'Before adding or changing shared content, accept this server’s rules. Your personal space stays private.';

  @override
  String get moderationPolicyCheckbox =>
      'I accept the collaboration rules for this server.';

  @override
  String get moderationPolicyAccept => 'Accept rules';

  @override
  String get moderationPolicyAccepted =>
      'You have already accepted these rules.';

  @override
  String get moderationPolicySaveAgain =>
      'Rules accepted. Save again to send this change.';

  @override
  String get moderationPolicyRequired =>
      'Accept this server’s shared-content rules before sending shared changes. Local drafts remain saved.';

  @override
  String get moderationRetention =>
      'Report details are removed 180 days after review is closed. Open reports remain available for review. The administrator may restrict access to the selected shared space; your personal account remains.';

  @override
  String get moderationRecordIdentifier => 'Record identifier';

  @override
  String get moderationAccountIdentifier => 'Account identifier';

  @override
  String get moderationReportedType => 'Reported type';

  @override
  String get moderationMoreActions => 'More actions';

  @override
  String get ideasTitle => 'Ideas';

  @override
  String get ideasAdd => 'New idea';

  @override
  String get ideasEmpty =>
      'Keep your ideas together. Add a note, photo or drawing.';

  @override
  String get ideasSearch => 'Search ideas';

  @override
  String get ideasUntitled => 'Untitled idea';

  @override
  String get ideasSelect => 'Select and move';

  @override
  String get ideasPan => 'Pan and zoom';

  @override
  String get ideasText => 'Text';

  @override
  String get ideasSticky => 'Sticky note';

  @override
  String get ideasPhoto => 'Add photo';

  @override
  String get ideasPen => 'Pen';

  @override
  String get ideasHighlighter => 'Highlighter';

  @override
  String get ideasEraser => 'Eraser';

  @override
  String get ideasLine => 'Line';

  @override
  String get ideasArrow => 'Arrow';

  @override
  String get ideasRectangle => 'Rectangle';

  @override
  String get ideasEllipse => 'Ellipse';

  @override
  String get ideasUndo => 'Undo';

  @override
  String get ideasRedo => 'Redo';

  @override
  String get ideasRotate => 'Rotate selected element';

  @override
  String get ideasSize => 'Size';

  @override
  String get ideasColor => 'Ink colour';

  @override
  String get ideasWidth => 'Line width';

  @override
  String get ideasDraft =>
      'Draft saved on this device. Save publishes the completed idea.';

  @override
  String get ideasDraftError =>
      'Draft could not be saved. Keep the editor open and try again.';

  @override
  String get ideasReadOnly =>
      'Viewing only. Editing is unavailable in this space.';

  @override
  String get ideasMissingPhoto => 'Photo unavailable on this device';

  @override
  String get ideasPhotoError => 'Choose a JPEG or PNG photo up to 20 MB.';

  @override
  String get ideasDeleteElement => 'Delete selected element';

  @override
  String get ideasEditText => 'Edit text';

  @override
  String get ideasHelp =>
      'Select to move or resize. Draw on a photo to attach marks to it. Use Pan to zoom with two fingers or the mouse wheel.';

  @override
  String get ideasProject => 'Project (optional)';

  @override
  String get ideasNoProject => 'Without project';

  @override
  String get ideasDeleteConfirm => 'Delete this idea?';

  @override
  String get ideasDraftResume => 'Resume local draft';

  @override
  String get ideasResetView => 'Fit board';

  @override
  String get ideasAttachNote => 'Add note beside selected photo';

  @override
  String get ideasRefreshPhotos => 'Download missing photos';

  @override
  String get ideasSaveError =>
      'The idea could not be saved. Your draft is kept on this device.';

  @override
  String get ideasCanvasLabel => 'Idea board';

  @override
  String get ideasElements => 'Elements';

  @override
  String get ideasDraftHint => 'Save confirms changes in the selected space.';

  @override
  String get ideasDraftPending => 'Saving draft on this device…';

  @override
  String get ideasDrafts => 'Local drafts';

  @override
  String get ideasReportDescription =>
      'This report includes the complete board, its notes, drawings and the photos shown here. Pan and zoom to inspect it before sending.';

  @override
  String get ideasReportUnavailable =>
      'The complete board preview could not be loaded. The report cannot be sent until its photos have been reviewed.';

  @override
  String get ideasUnsupported =>
      'Your server needs FamilyHub 0.13.0 or later to share ideas and photos. Local drafts remain available.';

  @override
  String get deletionPrivateIdeaAssets => 'Private idea photos removed';

  @override
  String get deletionStagedIdeaAssets =>
      'Idea photos awaiting publication removed';

  @override
  String get inboxIdeaCreated => 'A new idea was shared';

  @override
  String get inboxIdeaChanged => 'A shared idea was updated';

  @override
  String get ideasPhotoLimit => 'An idea can include up to 20 photos.';

  @override
  String get ideasConflictPhotos =>
      'Load missing photos before choosing a version. Viewing the comparison does not change the board.';

  @override
  String get ideasCountLabel => 'Ideas';

  @override
  String get ideaDraftsCountLabel => 'Idea drafts';

  @override
  String get ideasLocalSeparate =>
      'This board remains local to this device. Personal sync uses another workspace. You can view and back up this board here; it is not published automatically.';

  @override
  String get organizerPulse => 'Pulse';

  @override
  String get organizerPlanner => 'Planner';

  @override
  String get organizerSpace => 'Space';

  @override
  String get organizerMoreAccount => 'Account and spaces';

  @override
  String get organizerMoreTools => 'Settings and data';

  @override
  String get organizerMoreHelp => 'Help';

  @override
  String get organizerBackups => 'Backups';

  @override
  String get organizerSpaceIntro =>
      'Projects, resources and everything you look after.';

  @override
  String get organizerPlannerIntro => 'From a first idea to getting it done.';

  @override
  String get organizerMoreIntro => 'Make Jivie work for you.';

  @override
  String get organizerUtripIntro =>
      'Today, what’s next and projects in progress.';

  @override
  String get organizerUpcomingWeek => 'Next 7 days';

  @override
  String get organizerTodayEvents => 'Today’s events';

  @override
  String get organizerOngoingProjects => 'Projects in progress';

  @override
  String get organizerNoTodayEvents => 'No events planned for today.';

  @override
  String get organizerNoUpcomingEvents => 'The next 7 days are clear.';

  @override
  String get organizerNoOngoingProjects =>
      'Your open projects will appear here.';

  @override
  String get organizerUtripTasks => 'Coming up';

  @override
  String get organizerUtripNoTasks => 'No open tasks for today.';

  @override
  String get organizerBack => 'Back';

  @override
  String get organizerProjectsHint => 'Plans you’re bringing to life.';

  @override
  String get organizerFinancesHint => 'Accounts, spending and income.';

  @override
  String get organizerShoppingHint => 'Lists for your next shop.';

  @override
  String get organizerGardenHint => 'Beds, plantings and seasons.';

  @override
  String get organizerPeopleHint => 'People in your space.';

  @override
  String get guideSpaceBody =>
      'Space brings together projects and finances. In a household, you’ll also find shopping lists, your garden and people. Your garden keeps its beds and seasons, and finances can stand on their own without a project.';

  @override
  String organizerCalendarScheduledCount(int count) {
    return '$count scheduled items';
  }

  @override
  String get desktopMenuFile => 'File';

  @override
  String get desktopMenuEdit => 'Edit';

  @override
  String get desktopMenuView => 'View';

  @override
  String get desktopMenuWindow => 'Window';

  @override
  String get desktopNew => 'New…';

  @override
  String get desktopSearch => 'Search…';

  @override
  String get desktopBack => 'Back';

  @override
  String get desktopUndo => 'Undo';

  @override
  String get desktopRedo => 'Redo';

  @override
  String get desktopCut => 'Cut';

  @override
  String get desktopCopy => 'Copy';

  @override
  String get desktopPaste => 'Paste';

  @override
  String get desktopSelectAll => 'Select all';

  @override
  String get desktopSearchHint =>
      'Search tasks, events, projects, finances and ideas';

  @override
  String get desktopSearchEmpty => 'No matching records. Try another word.';

  @override
  String get desktopSearchPrompt => 'Find a record in your available spaces.';

  @override
  String get desktopToggleSidebar => 'Show or hide sidebar';

  @override
  String get desktopResizeSidebar => 'Resize sidebar';

  @override
  String get desktopResizeInspector => 'Resize details';

  @override
  String get desktopFinishEditing =>
      'Save or cancel the open form before changing spaces.';

  @override
  String get reminderSettingsTitle => 'Reminder settings';

  @override
  String get notificationAllSpaces => 'All spaces';

  @override
  String get notificationAllSpacesDescription =>
      'Change one option for every currently available space, project and notification type.';

  @override
  String get notificationIndividualDescription =>
      'Expand a space or project to adjust its options. Other spaces keep their settings.';

  @override
  String get notificationSpacesAndProjects => 'Spaces and projects';

  @override
  String get notificationSound => 'Sound';

  @override
  String get notificationPush => 'Device notifications (push)';

  @override
  String get notificationDeviceDelivery => 'Notifications on this device';

  @override
  String get notificationMixed => 'Enabled in some places, disabled in others.';

  @override
  String get notificationLocalSpace => 'Local · settings for this device';

  @override
  String get notificationSharedSpace => 'Synced · settings for your account';

  @override
  String get notificationTypes => 'Individual notification types';

  @override
  String get notificationServerRequired => 'Email requires a connected server.';

  @override
  String get notificationNoSpaces => 'No spaces are available.';

  @override
  String get notificationThisDevice => 'Delivery on this device';

  @override
  String get notificationDeviceDescription =>
      'Display and sound also require system permission. Remote delivery requires a registered device.';

  @override
  String get passwordShow => 'Show password';

  @override
  String get passwordHide => 'Hide password';

  @override
  String get projectCalendarEmptyDay =>
      'No tasks in this project for this day.';

  @override
  String get gardenSceneTitle => 'My garden';

  @override
  String get gardenSceneEditLayout => 'Edit layout';

  @override
  String get gardenSceneView => 'Garden view';

  @override
  String get gardenSceneBeds => 'Beds and history';

  @override
  String get gardenSceneHelp =>
      'Select a bed for plantings and history. Pinch or use the buttons to zoom.';

  @override
  String get gardenPhysicalWidth => 'Garden width';

  @override
  String get gardenPhysicalHeight => 'Garden length';

  @override
  String get gardenPhysicalHelp =>
      'Enter the approximate size in meters. Bed measurements and gaps are calculated from the layout.';

  @override
  String get gardenPhysicalRequired => 'Enter a number from 0.1 to 10,000 m.';

  @override
  String get gardenPhysicalUnknown => 'Scale not set yet';

  @override
  String get gardenMetricGeometryHelp =>
      'Position and size in meters from the top left of the garden.';

  @override
  String get gardenMetricGeometryError =>
      'Enter a valid measurement within the garden.';

  @override
  String get gardenApproximateSize => 'Approximate size';

  @override
  String get gardenBedSpacing => 'Gap to other beds';

  @override
  String get gardenPlantSpacing => 'Plant spacing';

  @override
  String get gardenPlantSpacingError =>
      'Enter spacing from 1 to 1,000 cm or leave blank.';

  @override
  String get gardenIllustration => 'Plant illustration';

  @override
  String get gardenCropGeneric => 'Other plant';

  @override
  String get gardenCropCarrot => 'Carrot';

  @override
  String get gardenCropTomato => 'Tomato';

  @override
  String get gardenCropLettuce => 'Lettuce';

  @override
  String get gardenCropCabbage => 'Cabbage';

  @override
  String get gardenCropOnion => 'Onion';

  @override
  String get gardenCropPepper => 'Pepper';

  @override
  String get gardenCropPumpkin => 'Pumpkin';

  @override
  String get gardenCropBean => 'Bean';

  @override
  String get gardenVisualGrowthDays => 'Days to show a full-grown plant';

  @override
  String get gardenVisualGrowthError => 'Enter from 1 to 730 days.';

  @override
  String get gardenVisualGrowthHelp =>
      'Growth is an illustration based on the entered planting or sowing date and chosen days. It does not predict maturity or yield.';

  @override
  String get gardenHarvestAction => 'Mark harvested';

  @override
  String get gardenHarvested => 'Harvested';

  @override
  String get gardenHarvestUndo => 'Return to growing';

  @override
  String get gardenHarvestError =>
      'The harvest date cannot precede sowing or planting. Check the planting dates first.';

  @override
  String get gardenEmptyBed => 'Empty bed';

  @override
  String get gardenSceneEditHint =>
      'Move beds or drag their corners to resize. Use Edit for precise measurements.';

  @override
  String get gardenSceneDraft => 'Unsaved changes';

  @override
  String get ideasFontSizeIncrease => 'Increase text size';

  @override
  String get ideasFontSizeDecrease => 'Decrease text size';

  @override
  String get ideasArchived => 'Archived';

  @override
  String get reminderScheduleMode => 'Remind me';

  @override
  String get reminderAbsolute => 'At a chosen date and time';

  @override
  String get reminderAtDeadline => 'At the deadline';

  @override
  String get reminderHourBefore => '1 hour before the deadline';

  @override
  String get reminderDayBefore => '1 day before the deadline';

  @override
  String get reminderRelativeExplanation =>
      'Moves with the task deadline. Completing the task or removing its deadline cancels the reminder.';

  @override
  String get localTaskReminderTitle => 'Task reminder on this device';

  @override
  String get scopeLifecycleMenu => 'Space settings';

  @override
  String get spaceArchiveAction => 'Archive space';

  @override
  String get spaceRestoreAction => 'Restore space';

  @override
  String get spaceDeleteAction => 'Permanently delete space';

  @override
  String get scopeDeleteTitle => 'Delete permanently';

  @override
  String get scopeDeleteDescription =>
      'This space or project and the contents listed below will be deleted. This cannot be undone. Accounts, sign-in and other spaces are kept.';

  @override
  String scopeDeleteCounts(
    int projects,
    int tasks,
    int events,
    int ideas,
    int photos,
    int finance,
    int other,
  ) {
    return 'Projects: $projects · Tasks: $tasks · Events: $events\nIdeas: $ideas · Photos: $photos · Finances: $finance · Other: $other';
  }

  @override
  String get scopeDeleteBlocked =>
      'Deletion is blocked by linked financial data outside this scope or a descendant project with a different owner. Resolve the link or ownership first.';

  @override
  String get scopeDeletePreviewChanged =>
      'Contents changed. Open the deletion preview again.';

  @override
  String get scopeOwnerTransferRequired =>
      'This member owns a descendant project. Transfer project ownership before removing them.';

  @override
  String get scopeRemoveMemberDescendants =>
      'The member loses access to this space and every project inside it, including directly shared projects. Their account and other spaces are kept. Existing invitations in this scope will be revoked.';

  @override
  String get scopeDeletedDescription =>
      'This space or project was deleted. You can export your own unsent drafts.';

  @override
  String get scopeArchivedSection => 'Archived';

  @override
  String scopeDeleteLocalExtras(int gardens, int drafts) {
    return 'Gardens: $gardens · Idea drafts: $drafts';
  }

  @override
  String get notificationChanged => 'Change from notification';

  @override
  String get notificationShoppingRemoved =>
      'Change: an item was removed from this list.';

  @override
  String get localSpacePublicationPending =>
      'This space is still being connected. Finish connecting it, then manage it on the server.';

  @override
  String get spacePickerExpandProjects => 'Expand projects';

  @override
  String get spacePickerCollapseProjects => 'Collapse projects';

  @override
  String get spacePickerSpaces => 'Spaces';

  @override
  String get spacePickerSharedWithMe => 'Shared with me';

  @override
  String get spacePickerDirectProject => 'Directly shared project';

  @override
  String get spacePickerSearch => 'Find a space or project';

  @override
  String get spacePickerNoResults => 'No matching spaces or projects.';

  @override
  String get sharingOpenDrafts => 'Open unsent work';

  @override
  String get sharingRecoveryReviewDescription =>
      'Review your own local drafts and photos. You can copy the records; this review does not restore access or send anything.';

  @override
  String get sharingRecoveryInvalid => 'Unable to open the unsent work file.';

  @override
  String get moderationRulesPermission =>
      'Only share content you have permission to share.';

  @override
  String get moderationRulesRespect =>
      'Do not post harassment, threats, hateful, sexually explicit, violent or illegal content, spam, or other people’s personal information without authorization.';

  @override
  String get moderationRulesReport =>
      'You can report inappropriate content to this server’s administrator.';

  @override
  String get moderationRulesFull => 'Full rules';

  @override
  String get moderationRulesViewOnly => 'Just look around for now';

  @override
  String get moderationRulesAcceptContinue => 'Accept rules and continue';

  @override
  String get spaceFlowCloud => 'Sync with cloud';

  @override
  String get spaceFlowCloudDescription =>
      'This space will be available on your other devices using the same account. Invite others to give them access.';

  @override
  String get spaceFlowSignInCreate => 'Sign in to sync';

  @override
  String get spaceFlowCreateUnknown =>
      'Creation has not been confirmed. Try again. Details stay the same to prevent duplicates.';

  @override
  String get spaceFlowRecipient => 'Email or existing username';

  @override
  String get spaceFlowRecipientInvalid =>
      'Enter a valid email or existing username.';

  @override
  String get spaceFlowInAppSent =>
      'The invitation is waiting in the recipient’s account.';

  @override
  String get spaceFlowFullAccess => 'Full access';

  @override
  String get spaceFlowViewOnly => 'View only';

  @override
  String get spaceFlowMoreOptions => 'Access options';

  @override
  String get spaceFlowResend => 'Send again';

  @override
  String get spaceFlowResendConfirm =>
      'The previous link will stop working. A new invitation with a new expiry will be created.';

  @override
  String get spaceFlowRecipientUnavailable =>
      'This recipient cannot be invited. Check the username.';

  @override
  String get spaceFlowUsernameUnsupported =>
      'This server does not yet support invitations by existing username. Use an email.';

  @override
  String get spaceFlowSend => 'Send';

  @override
  String get invitationFlowTitle => 'Invitation';

  @override
  String get invitationFlowOpen => 'Open invitation';

  @override
  String get invitationFlowLinkOrCode => 'Invitation link or code';

  @override
  String get invitationFlowPasteHelp =>
      'Paste the link from your invitation. If you have just installed the app, you can also return to your email and open the invitation again.';

  @override
  String get invitationFlowCodeServer => 'Server when entering only a code';

  @override
  String get invitationFlowJoinProject => 'Join project';

  @override
  String get invitationFlowJoinSpace => 'Join space';

  @override
  String get invitationFlowAgreeAccept => 'Agree and accept invitation';

  @override
  String get invitationFlowDecline => 'Decline invitation';

  @override
  String get invitationFlowDeclined => 'Invitation declined.';

  @override
  String get sharingInvitationDeclined => 'Invitation declined';

  @override
  String get invitationFlowPrepareAccount => 'Prepare account';

  @override
  String get invitationFlowContentVisibility =>
      'Content you add to this space will be visible to the inviter and other members according to their permissions.';

  @override
  String get invitationFlowAccessVerificationPending =>
      'Invitation accepted. Access has not been verified yet. Check access again to continue.';

  @override
  String get invitationFlowOtherAccount => 'Use another account';

  @override
  String get invitationFlowDifferentServer =>
      'You are signed in to another server. Continue by signing in to the server for this invitation.';

  @override
  String get invitationFlowSignInToJoin =>
      'Sign in or create an account. Then decide whether to join.';

  @override
  String get invitationFlowBackToPreview => 'Back to invitation';

  @override
  String get invitationFlowFirstLaunch =>
      'Have an email link or a code? Continue here to the space you were invited to.';

  @override
  String invitationFlowInvitationTo(String name) {
    return 'Invitation to $name';
  }

  @override
  String get invitationFlowViewOnly => 'View only';

  @override
  String get invitationFlowFullAccess => 'Full access';

  @override
  String get invitationFlowPersonalStaysPrivate =>
      'You join only this invited space. Your local personal data is not shared by joining.';

  @override
  String get spaceFlowShare => 'Share space';

  @override
  String get spaceFlowPendingCreation => 'Cloud creation is still pending';

  @override
  String get spaceFlowPendingCreationDescription =>
      'The previous creation has not been confirmed. Resume it or create another local space. Your pending cloud creation stays saved.';

  @override
  String get spaceFlowCreateOtherLocal => 'Create another local space';

  @override
  String get spaceFlowResumeCreate => 'Resume creation';

  @override
  String get spaceFlowLocalOnlyPending =>
      'This new space will be local. You can resume creating the previous cloud space later.';

  @override
  String get invitationFlowStepsWriter => 'Account · Join · Rules';

  @override
  String get invitationFlowStepsViewer => 'Account · Join';

  @override
  String get invitationFlowJoinedOpen =>
      'You have joined. If the space has not opened yet, try opening it again.';

  @override
  String get invitationFlowOpenSpace => 'Open space';

  @override
  String get invitationFlowUsernameRule =>
      '3–64 characters: letters A–Z, numbers, dot, hyphen or underscore.';

  @override
  String get invitationFlowNameRule =>
      'The name is too long. Use a shorter name.';

  @override
  String get spaceFlowCreateOtherAccount =>
      'Use the original account to continue. You can also create another local space.';

  @override
  String get financeProjectOverview => 'Project overview';

  @override
  String get financeProjectMovementDescription =>
      'Only this project’s income and expenses are shown. The account belongs to its space; its full balance is not shown here.';

  @override
  String get financeParentAccount => 'Parent space account';

  @override
  String get financeLegacyProjectAccount => 'Legacy project account';

  @override
  String get financeManageParentAccounts => 'Space accounts';

  @override
  String get financeParentAccountRequired =>
      'Create new accounts in the parent space. Managing its accounts requires access to the space’s finances.';

  @override
  String get financeParentUpgradeRequired =>
      'Upgrade the server to use a parent space account. Existing project finances remain available.';

  @override
  String get financeProjectFilter => 'Project';

  @override
  String get financeAllProjects => 'All projects and space';

  @override
  String get financeSpaceOnly => 'No project';

  @override
  String get financeChooseEntryScope => 'Where does this transaction belong?';

  @override
  String get financeParentSnapshotsIncomplete =>
      'The project finance overview is incomplete. Full account balances will appear after all permitted projects have synced.';

  @override
  String get financeAccountChoicesUnavailable =>
      'Space accounts are not available yet. Connect and refresh the project.';

  @override
  String get financeEntryAccountsLoading =>
      'Preparing accounts. You can already edit the entry.';

  @override
  String get financeEntryAccountsUnavailable =>
      'Accounts cannot be refreshed right now. Your draft and cached accounts are preserved.';

  @override
  String get financeProjectMovement => 'Project movement';

  @override
  String get financeViewTotalsDescription =>
      'Totals reflect the selected filters and posted entries. Transfers between accounts are not new income or expenses.';

  @override
  String get financeFilteredMovement => 'Income and expense overview';

  @override
  String get recoverySetupTitle => 'Add a recovery key';

  @override
  String get recoveryInstallationScope =>
      'Recovery for this entire installation';

  @override
  String get recoveryInstallationExplanation =>
      'This file, together with a copy of this device’s encrypted data, can unlock all profiles stored here, including local data and signed-out accounts. It is different from an account recovery file.';

  @override
  String get recoveryFileWarning =>
      'Keep the file outside this device. Anyone with the file and a data copy can read the data. Do not send it to support. The file alone cannot recover data that were never copied.';

  @override
  String get recoveryShareFile => 'Send using your own app';

  @override
  String get recoverySaveFile => 'Save recovery file';

  @override
  String get recoverySelectSavedFile => 'Choose the saved file';

  @override
  String get recoveryExternalVerification =>
      'Select the file you saved using the file picker. The app verifies it locally before changing your data. Returning from a save or share dialog does not confirm a safe copy.';

  @override
  String get recoveryProtectDevice => 'Encrypt local database';

  @override
  String get recoveryProtectingDevice =>
      'Encrypting the local database. Keep the app open. A restart safely resumes the same process.';

  @override
  String get recoveryLockedExplanation =>
      'The key for the existing data is unavailable. Choose this installation’s recovery file. Your existing data will be kept. An account password cannot unlock this installation.';

  @override
  String get recoveryUnlockInstallation => 'Unlock this installation';

  @override
  String get recoveryCleanupPending =>
      'Encrypted data are ready. Removing old unencrypted copies is unfinished; device protection is not complete yet.';

  @override
  String get recoveryRetry => 'Try again';

  @override
  String get recoveryContinue => 'Continue to local data';

  @override
  String get recoveryUnsupported =>
      'This platform cannot open protected data yet. Existing data are kept. Use a supported installed app to prepare or restore protection.';

  @override
  String get recoveryOperationFailed =>
      'The step could not be completed. Your existing data are kept. Check that you selected the correct file and try again.';

  @override
  String get recoveryLocalProtectionOnly =>
      'This encrypts the app’s local database on this device. Previously exported or temporary copies are not automatically protected. Protection of shared spaces is prepared separately; saving this file does not enable it.';

  @override
  String get recoveryCheckingDevice => 'Checking local storage…';

  @override
  String get recoveryHistoricalExportsLabel => 'Copies';

  @override
  String get recoveryCleanupLabel => 'Cleanup unfinished';

  @override
  String get recoveryBrowserUnprotected => 'Browser data unprotected';

  @override
  String get recoveryBrowserContinue =>
      'Open existing browser data for use or export';

  @override
  String get accountRecoveryTitle => 'Prepare account recovery';

  @override
  String get accountRecoveryScope => 'This account only';

  @override
  String get recoveryCombinedScope => 'One recovery file';

  @override
  String get recoveryCombinedExplanation =>
      'Save one file to unlock this installation and recover this account’s encryption keys. It is not a copy of your data or recovery for other accounts. Keep it outside this device and do not send it to support. After the file is saved, preparation continues automatically. If interrupted, you can resume here.';

  @override
  String get recoveryCombinedPreparing =>
      'Preparing account protection. You can close this step and resume later.';

  @override
  String get accountRecoveryExplanation =>
      'This file restores this account’s encryption keys. It does not contain your installation key, other profiles, or a copy of your data. Keep it outside this device and do not send it to support.';

  @override
  String get accountRecoveryPreview =>
      'Manage the account keys and recovery file for this device. Keep the recovery file safe; it can restore access to encrypted account data. Protection of each connected space is checked separately.';

  @override
  String get accountRecoveryUnavailable =>
      'Connected account protection setup is currently unavailable. Local data and pending changes are preserved; the server may need an upgrade.';

  @override
  String get accountRecoveryReady =>
      'Account keys are prepared on this device. Check the protection status of each connected space separately.';

  @override
  String get accountRecoveryLocked =>
      'Sign-in does not unlock account keys. Choose this account’s recovery file to approve this device. The account password alone cannot restore encrypted content.';

  @override
  String get accountRecoveryVerify =>
      'Choose saved account file and prepare keys';

  @override
  String get accountRecoveryResume => 'Check and resume the pending request';

  @override
  String get accountRecoveryFailed =>
      'The step did not finish. Your existing data and pending work are kept. Check the file, connection and email verification, then try again.';

  @override
  String get accountRecoveryManualShare =>
      'After saving, you can attach this file in your own mail app. Access to that mailbox can also grant access to the recovery file.';

  @override
  String get accountRecoveryRebase =>
      'Choose the account recovery file to retry a confirmed conflict';

  @override
  String get cryptoConnectionPending =>
      'Protection for the connected account is not ready. Local data and pending changes are preserved. Finish encryption setup before sending changes; the server may need an upgrade.';

  @override
  String get notificationPrivateReminder => 'You have a reminder in Jivie.';

  @override
  String get cryptoDevicesTitle => 'Approved devices';

  @override
  String get cryptoDevicePairingExplanation =>
      'Transfer the public request directly between your devices. On an approved device, approve only the request from the device in front of you. Then transfer the confirmation card back.';

  @override
  String get cryptoDeviceApproved => 'Approved';

  @override
  String get cryptoDeviceRevoked => 'Revoked';

  @override
  String get cryptoShowPublicIdentity => 'Show public verification card';

  @override
  String get cryptoCreateDeviceRequest =>
      'Create approval request for this device';

  @override
  String get cryptoPastePublicCard => 'Paste the other device’s public card';

  @override
  String get cryptoApproveExactDevice => 'Approve this exact device';

  @override
  String get cryptoAcceptDeviceConfirmation => 'Verify approval for my device';

  @override
  String get cryptoPublicCardExplanation =>
      'This card contains only public keys and comparison evidence. Transfer it directly to the other device or person through a channel you trust.';

  @override
  String get cryptoCopyPublicCard => 'Copy public card';

  @override
  String get cryptoHistoryPendingExplanation =>
      'Device approval does not prove that old history is complete. Sharing and sending also wait for verified space keys.';

  @override
  String get cryptoVerifyContactExplanation =>
      'Ask the person for their public card directly through a known channel or in person. We verify their identity and current approved devices. A card supplied only by the server is insufficient.';

  @override
  String get cryptoContactVerified => 'Identity verified.';

  @override
  String get cryptoCompareContact => 'Compare and verify identity';

  @override
  String get cryptoMigrationTitle => 'Protect connected data';

  @override
  String get cryptoMigrationPendingContributors =>
      'Waiting for authorized contributors to verify their data and keys.';

  @override
  String get cryptoMigrationPreparing =>
      'Preparing protected transfer. Pending changes are preserved.';

  @override
  String get cryptoMigrationVerifying =>
      'Verifying the protected copy and recovery.';

  @override
  String get cryptoMigrationLocalAvailable =>
      'Local data is available. Sending waits until protection setup is complete.';

  @override
  String get cryptoMigrationContinue => 'Continue protection setup';

  @override
  String get cryptoMigrationRetry => 'Retry verification';

  @override
  String get cryptoReplaceRecoveryTitle => 'Replace recovery file';

  @override
  String get cryptoReplaceRecoveryExplanation =>
      'Use this if the previous file may have reached someone else. In a fresh sign-in, select the previous file, save the new one and open it again. Confirming replacement revokes all previous devices and replaces the recovery keys. Other people must verify your identity again, and connected spaces need new protection keys before more changes can be sent.';

  @override
  String get cryptoKeepBothRecoveryFiles =>
      'Keep both files until the app confirms the replacement is complete. Verifying the new file alone does not make the old one obsolete.';

  @override
  String get cryptoSaveNewRecoveryFile =>
      'Select previous file and save new file';

  @override
  String get cryptoImportNewRecoveryFile => 'Reopen the newly saved file';

  @override
  String get cryptoRecoveryReplacementComplete =>
      'Replacement confirmed. The previous file cannot authorize future changes or access new keys. Previously copied old data cannot be revoked.';

  @override
  String get cryptoMigrationNoScopes =>
      'There are no connected spaces available to prepare. Your local data remains available.';

  @override
  String get cryptoMigrationArchiving =>
      'Preserving and encrypting the existing data.';

  @override
  String get cryptoMigrationComplete =>
      'New connected changes are encrypted in transit and at rest on the server. Previous server copies are still retained; their deletion date has not been confirmed.';

  @override
  String cryptoMigrationContributorCount(int count) {
    return 'Waiting for $count contributors.';
  }

  @override
  String cryptoMigrationUnavailableCount(int count) {
    return '$count contributors are currently unavailable.';
  }

  @override
  String get cryptoMigrationSpace => 'Connected space';

  @override
  String get cryptoMigrationWaitingHelp =>
      'Another owner needs to open the updated app and finish their part. You can keep using your local data and return here later.';

  @override
  String get cryptoMigrationUnavailableHelp =>
      'A required owner is unavailable. Ask them to update and open Jivie, then retry. Existing data is kept.';

  @override
  String get cryptoMigrationBlockedHelp =>
      'Preparation needs attention before it can continue. Retry after checking the connection and account access; your data is kept.';

  @override
  String get cryptoMigrationReviewTitle => 'Review existing data';

  @override
  String get cryptoMigrationReviewExplanation =>
      'Confirm preparation of this existing data together with the other owners. Connected changes stay queued until protection is verified. Original data and local edits are kept.';

  @override
  String cryptoMigrationReviewCounts(int rows, int files) {
    return '$rows saved rows and $files files.';
  }

  @override
  String get cryptoMigrationConsent => 'Confirm this data';

  @override
  String get cryptoRevokeDevice => 'Revoke device';

  @override
  String get cryptoRevokeDeviceExplanation =>
      'This device will lose permission to receive future keys. Connected spaces need new protection keys before sending more changes. Existing local data is kept.';

  @override
  String get cryptoRecoveryRevokeTitle => 'Recover this account?';

  @override
  String get cryptoRecoveryRevokeExplanation =>
      'Recovery with this file revokes all previously approved devices. Connected spaces need new protection keys before sending further changes. To add a device while keeping the others, use approval from an existing device instead. Existing data is kept.';

  @override
  String get cryptoRecoveryRevokeConfirm =>
      'Recover account and revoke previous devices';

  @override
  String get cryptoScopeRecoveryTitle => 'Restore connected space';

  @override
  String get cryptoScopeRecoveryExplanation =>
      'Your file can unlock the saved data. The server may provide an older snapshot, and the file alone cannot prove that nothing is missing. Review the available data before accepting it as the starting point. Original evidence is kept, and new changes will use new protection keys.';

  @override
  String get cryptoScopeRecoveryPending =>
      'This space cannot continue yet. Check the connection and account approval; another authorized owner or finance reader may need to finish their part. Existing data is kept.';

  @override
  String get cryptoScopeRecoveryComplete =>
      'The reviewed starting point and new protection keys are confirmed. Existing copied data cannot be withdrawn from a previous device.';

  @override
  String get cryptoScopeRecoveryImport =>
      'Import account recovery file and review';

  @override
  String cryptoScopeRecoveryCount(String domain, int count) {
    return '$domain: $count saved records';
  }

  @override
  String get cryptoScopeContent => 'Other data';

  @override
  String get cryptoScopeDeleted => 'Deleted record';

  @override
  String get cryptoScopeNextPreview => 'Next saved records';

  @override
  String get cryptoScopeAcceptCandidate =>
      'I reviewed the available data and accept this snapshot as the starting point. It may not contain the latest changes.';

  @override
  String get cryptoScopeConfirmRecovery =>
      'Accept snapshot and renew protection';

  @override
  String get cryptoReviewConnectedSpace => 'Review space protection';

  @override
  String get cryptoFinanceContributionTitle => 'Prepare financial protection';

  @override
  String get cryptoFinanceContributionExplanation =>
      'An authorized finance reader prepares the financial keys. Owners without finance access receive only the confirmation needed to finish; they do not receive your financial keys or records.';

  @override
  String get cryptoFinanceContributionPending =>
      'Preparation is waiting for an authorized finance reader or the owner. Check access and the connection, then retry.';

  @override
  String get cryptoFinanceNoRequests =>
      'There are no financial preparation requests available to you.';

  @override
  String get cryptoFinanceReviewRequest => 'Review financial preparation';

  @override
  String get cryptoFinanceWaitingOwner =>
      'Your signed preparation is saved. The owner can now continue. After they prepare the space, finish sharing its financial keys here.';

  @override
  String get cryptoFinanceFinishContribution => 'Finish financial protection';

  @override
  String get cryptoFinanceAcceptContribution =>
      'I reviewed the available financial data and approve preparing its protection. The starting snapshot may be older.';

  @override
  String get cryptoFinanceApproveContribution =>
      'Approve financial preparation';

  @override
  String get cryptoReplaceRecoveryConfirm =>
      'Replace recovery keys and revoke previous devices';

  @override
  String get cryptoKeyContributionTitle => 'Approve new space keys';

  @override
  String get cryptoKeyContributionExplanation =>
      'When ownership or finance access changes, the authorized recipients prepare their own keys. A previous owner who leaves does not receive the new keys. Preparation is saved and can continue after reopening.';

  @override
  String get cryptoKeyContributionEmpty =>
      'There are no key approval requests available to you.';

  @override
  String get cryptoKeyContributionOffer => 'Prepare my new key';

  @override
  String get cryptoKeyContributionSign => 'Approve the complete proposal';

  @override
  String get cryptoKeyContributionPublish => 'Finish sharing my keys';

  @override
  String get cryptoKeyContributionAcceptOwner =>
      'Accept ownership and checked keys';

  @override
  String get cryptoKeyContributionPending =>
      'Preparation is waiting for another authorized member or the owner. Refresh to continue the same proposal.';

  @override
  String get cryptoScopeManageMembers => 'Members and ownership transfer';

  @override
  String get cryptoScopeMember => 'Member';

  @override
  String get cryptoScopeOwner => 'Owner';

  @override
  String get cryptoScopeViewer => 'Viewer';

  @override
  String get cryptoScopeRemoveMember => 'Remove access';

  @override
  String get cryptoScopeTransferExplanation =>
      'The new owner must prepare a new key and accept the transfer in their app. A finance reader approves financial keys separately. New connected changes wait until preparation finishes; local data remains available.';

  @override
  String get cryptoScopeResumePreparation => 'Continue saved preparation';

  @override
  String get cryptoScopeCancelPreparation => 'Cancel this proposal';

  @override
  String get cryptoRebindLocalDevice =>
      'Use approved keys already on this device';

  @override
  String get cryptoScopeReviewLocal => 'Review data already on this device';

  @override
  String get cryptoEmailVerificationRequired =>
      'Verify your email address before entering connected account data. Local use remains available.';

  @override
  String get cryptoInvitationPendingKeys =>
      'Invitation accepted. The sender can finish granting access in their app. You can check access again or keep working locally.';

  @override
  String get cryptoInvitationVerifyCreator =>
      'Review the invitation, then join when you are ready. The app checks the account’s protection automatically.';

  @override
  String get cryptoUnavailableSpace => 'Unavailable space';

  @override
  String get cryptoUnavailableTitle => 'Keep unavailable spaces';

  @override
  String get cryptoUnavailableExplanation =>
      'These previously used spaces are currently unavailable. Their upgrade and protection are not confirmed. Local data and unsent changes remain available for viewing and export; this confirmation grants no access.';

  @override
  String get cryptoUnavailableConfirm => 'I understand; keep local data';

  @override
  String get cryptoContinueLocally => 'Continue locally';

  @override
  String get cryptoInvitationGrantTitle => 'Confirm access';

  @override
  String get cryptoInvitationGrantExplanation =>
      'The recipient accepted the invitation. Review their permissions, then confirm access.';

  @override
  String get cryptoInvitationGrantConfirm => 'Confirm access';

  @override
  String get accountRecoveryV2Pending =>
      'First save and verify this account’s recovery file. Then finish protection for connected spaces. Existing server copies remain until their removal is separately confirmed.';

  @override
  String get accountRecoveryV2Prepared =>
      'Account recovery and this device’s keys are ready. The next step checks each space’s protection; unfinished spaces retain local data and queued changes.';

  @override
  String get financeAuditUnknownTime => 'Change time unknown';

  @override
  String get financeAuditAuthorTime => 'Time reported by the author';

  @override
  String get cryptoRestoreTitle => 'Verify restored backup';

  @override
  String get cryptoRestoreExplanation =>
      'We check all retained backups and confirmed identities. Imported changes are not sent automatically. Local data and drafts remain preserved.';

  @override
  String get cryptoRestoreCompareIdentities =>
      'First compare member identities through a trusted channel.';

  @override
  String get cryptoRestoreHistoryPending =>
      'Some history needs review by the space owner. The server snapshot may be older; original evidence remains preserved.';

  @override
  String get cryptoRestoreVerify => 'Verify retained backups';

  @override
  String get cryptoRestoreConfirm => 'Confirm verified evidence';

  @override
  String get cryptoRestoreKeys => 'Import recovery file for viewing';

  @override
  String get cryptoRestoreComplete =>
      'Evidence is verified. Imported requests remain separate until you explicitly resume your work.';

  @override
  String cryptoRestoreCounts(int backups, int scopes, int records) {
    return 'Backups: $backups · spaces: $scopes · records: $records';
  }

  @override
  String get cryptoRestoreDraft => 'Recovered local file';

  @override
  String get preservedFilesTitle => 'Preserved device files';

  @override
  String get preservedFilesExplanation =>
      'These are old imported or exported copies from this installation. They may belong to different accounts and are not automatically included in the selected account’s backup. Select one file and save an encrypted copy, or explicitly save its original bytes without additional encryption. Unidentified files and copies larger than 64 MiB remain on the device; this view does not confirm their removal or contents. Opening a copy installs or sends nothing.';

  @override
  String get preservedFilesReview =>
      'I selected this file and authorize exporting its contents, including data from another account on this device.';

  @override
  String get preservedFilesSaveOriginal => 'Save original file';

  @override
  String get preservedFilesOpen => 'Open an encrypted preserved file';

  @override
  String get preservedFilesEmpty => 'No preserved files in this page.';

  @override
  String get preservedFilesNext => 'Next files';

  @override
  String get recoveryHistoricalExportsRetained =>
      'Some old files exceed the safe transfer limit or could not be safely identified. They remain on the device; protection of those copies is not confirmed. Preserved files are available in Settings.';

  @override
  String get backupPendingFilesNeedAccess =>
      'Connect and verify access to the spaces containing pending files, then retry the backup. Without verified access, duplicate copies cannot be safely combined within the size limit. Original data and pending work remain on this device.';

  @override
  String get deletionCryptoRetention =>
      'Shared encrypted records and their exact signed history remain available to other members. Encrypted historical backups and key wrappers inside old signatures may remain. Your login, devices and private recovery access are removed. Existing copies cannot be erased. Shared spaces stay read-only until a remaining authorized manager changes the keys. Frozen migration sources may also remain until their separately reviewed cleanup.';

  @override
  String get deletionCryptoPreserve => 'Keep shared history; remove my access';

  @override
  String get deletionCryptoDeletePrivate =>
      'Delete this wholly private encrypted space';

  @override
  String get deletionCryptoChoose =>
      'Choose what happens to this encrypted space';

  @override
  String get deletionCryptoScope => 'Encrypted space';

  @override
  String get deletionWithoutKeys => 'Delete account without recovery keys';

  @override
  String get deletionWithoutKeysExplanation =>
      'You can review account deletion using your password and, if enabled, a verification code. A recovery file is not required.';

  @override
  String get deletionCryptoAcknowledge =>
      'I understand that my login and private access will be removed permanently, while other members retain shared encrypted history and existing copies.';

  @override
  String get scopeDeleteCryptoRetention =>
      'Active data and access are removed. Signed history, earlier backups and frozen migration sources may remain. This does not erase keys or copies already held by other members.';

  @override
  String get accountRecoveryScopesPending =>
      'Account access is restored. Some spaces or saved recovery work still need verification. Recovered data is kept. Select your recovery file again to continue; device approval will not be repeated.';

  @override
  String get accountRecoveryScopesRetry => 'Continue restoring spaces';

  @override
  String get accountRecoveryUseRecovered => 'Open recovered spaces';

  @override
  String get hostingDisclosureTitle => 'Hosting and trust';

  @override
  String get hostingOperatorNotProvided =>
      'The server has not provided an operator name.';

  @override
  String hostingOperatorSupplied(String name) {
    return 'Operator (supplied by this server): $name';
  }

  @override
  String hostingContactSupplied(String contact) {
    return 'Contact (supplied by this server): $contact';
  }

  @override
  String get hostingTrustExplanation =>
      'The operator manages accounts and connects users. By continuing, you trust it to identify users correctly. With E2EE, content is unlocked on devices; the app alerts you to an unexpected identity change.';

  @override
  String get cryptoSharingIdentityChanged =>
      'The account identity changed or does not match the saved trust. Access is blocked for protection. Verify the person and hosting through a known channel before continuing.';

  @override
  String get cryptoSharingCheckAccess => 'Check access';

  @override
  String get cryptoSharingAccessLabel => 'Access';

  @override
  String get cryptoSharingFinanceWrite => 'Finances: view and edit';

  @override
  String get cryptoSharingFinanceRead => 'Finances: view only';

  @override
  String get cryptoSharingFinanceNone => 'No access to finances';

  @override
  String get cryptoSharingManageAccess => 'Can manage member access.';

  @override
  String get cryptoSharingExistingContent => 'Existing content included';

  @override
  String get cryptoSharingContent => 'Content';

  @override
  String get hostingOperatorUnavailable =>
      'Operator information is unavailable.';

  @override
  String get cryptoSharingFinishInheritedProjects => 'Finish project access';

  @override
  String get cryptoSharingProjectsPending =>
      'Access to the space is confirmed. Project access is still being prepared. Continue in Pending approvals.';

  @override
  String get cryptoSharingAccessChanged =>
      'Access to the space or projects changed. Review the permissions again before continuing.';

  @override
  String get organizerSettingsDescription =>
      'Appearance, reminders, backups and protection for local and connected spaces.';

  @override
  String get moderationPolicyUnknown =>
      'Acceptance status has not been checked. Open the rules to check it.';

  @override
  String get financePlanAllAccountsNetChange =>
      'This view combines net changes in the selected currency. Account opening balances are excluded; select an account to see its projected balance.';

  @override
  String get financePlanOpeningBalanceLabel => 'Opening balance';

  @override
  String get cryptoMigrationReviewDescription =>
      'Review the protection status of the connected spaces listed below. Available actions depend on each space’s verified state.';

  @override
  String get cryptoMigrationReviewReady =>
      'No further preparation steps are listed for the available spaces. Check and finish to verify account protection.';

  @override
  String get cryptoMigrationLocalPreserved =>
      'Your local data remains available. Each connected space has its own protection status.';

  @override
  String get cryptoMigrationFinishReview => 'Check and finish';

  @override
  String get sharingRedirectRejected =>
      'The app rejected a server redirect. Local changes remain on this device. Check the configured server address.';

  @override
  String get sharingProjectMembersAction => 'Sharing and members';

  @override
  String sharingMemberNameUnavailable(String accountId) {
    return 'Name unavailable · $accountId';
  }

  @override
  String get sharingProjectMembershipUnavailable =>
      'Membership for this project is not ready yet. Finish synchronizing the project first.';

  @override
  String get cryptoInvitationTargetUnavailable =>
      'Encrypted invitation. The name becomes visible after the owner confirms access.';

  @override
  String get cryptoInvitationSenderUnavailable => 'Sender details unavailable';

  @override
  String get cryptoInvitationReview => 'Review invitation';

  @override
  String get cryptoInvitationAcceptedNeedsApproval =>
      'Invitation accepted — confirm access';

  @override
  String get cryptoInvitationContentAccess =>
      'This shares existing content and future changes according to the permissions above.';

  @override
  String get cryptoInvitationAcceptanceUnavailable =>
      'This device cannot verify the saved acceptance. Open the invitation on the device where you accepted it. Your local data is preserved.';

  @override
  String get sharingInvitationNewAccountAccess =>
      'If the recipient creates a new account, access can be completed after acceptance when you next use the app. If your confirmation is needed, open the invitation in Notifications or Sharing and members.';

  @override
  String get organizerNewerVersion =>
      'A newer version is available. Your draft is preserved.';

  @override
  String get organizerFinanceChoicesLoading =>
      'Preparing cost accounts. You can already edit and save the task.';

  @override
  String get organizerFinanceChoicesUnavailable =>
      'Cost accounts are currently unavailable. You can still edit the task.';

  @override
  String get recordEditForbidden =>
      'The space owner or author can edit this record; an assigned user can also edit a task.';

  @override
  String get recordDeleteForbidden =>
      'The space owner or author can delete this record.';

  @override
  String get recordAssignmentForbidden =>
      'The space owner or author can change the task assignment.';

  @override
  String get sharingRestoreRecord => 'Restore';

  @override
  String get sharingRestorePairedPending =>
      'This record is linked to a task cost, or its financial links could not be verified. Restore was not completed. Your draft is retained.';

  @override
  String get sharingRestoreBlobPending =>
      'This restore needs a new large encrypted upload. Restore was not completed. Your draft is retained.';

  @override
  String get sharingRestoreTablePending =>
      'This deleted table cannot obtain the editing lease required for restore. Restore was not completed. Your draft is retained.';

  @override
  String get sharingRestoreHistoryPending =>
      'Restore is waiting for verified history or server support. Your draft is retained.';

  @override
  String get sharingRestoreForbidden =>
      'Only the space owner or original author can restore this record. Your draft is retained.';

  @override
  String get cryptoProtectionCatalogChanged =>
      'Connected spaces have changed. You can review protection later.';

  @override
  String get cryptoProtectionChecking => 'Checking protection status.';

  @override
  String get cryptoProtectionUnavailable =>
      'Protection review is currently unavailable. Try again later.';

  @override
  String get cryptoProtectionReview => 'Review';

  @override
  String get cryptoProtectionRetry => 'Check again';

  @override
  String get cryptoProtectionDetails => 'Protection details';

  @override
  String get cryptoProtectionBackToApp => 'Back to app';

  @override
  String get organizerDraftSharingUnavailable =>
      'Sharing is unavailable. You can finish your draft in this open form. Copy any changes you need before closing.';

  @override
  String get sharingCheckAllAccess => 'Check all access';

  @override
  String get sharingCheckingAllAccess => 'Checking access…';

  @override
  String sharingAccessReviewResult(
    int available,
    int restored,
    int revoked,
    int unresolved,
  ) {
    return 'Check complete. Available spaces: $available. Restored access: $restored. Confirmed revocations: $revoked. Still unverified: $unresolved.';
  }

  @override
  String get sharingRecipientSearchHint =>
      'Type at least 2 characters of a name or username, or enter an exact email address.';

  @override
  String get sharingRecipientSearchEmpty => 'No matching users on this server.';

  @override
  String get sharingRecipientSearchFailed =>
      'Search is unavailable. You can still enter an exact username or email address.';

  @override
  String get syncStatusChecked => 'Account changes checked';

  @override
  String get syncStatusLastChangeCheckSuccess => 'Last successful change check';

  @override
  String get syncStatusLastChangeCheckAttempt => 'Last change check attempt';

  @override
  String get organizerReviewLatest => 'Review latest changes';

  @override
  String get organizerDraftCompareTitle => 'Review task changes';

  @override
  String get organizerDraftCompareHelp =>
      'Review the original, your draft and the latest version. Choose which version to keep for each conflict.';

  @override
  String get organizerDraftBase => 'Original';

  @override
  String get organizerDraftMine => 'My draft';

  @override
  String get organizerDraftLatest => 'Latest';

  @override
  String get organizerDraftApply => 'Apply to draft';

  @override
  String get organizerDraftReviewStale =>
      'The task or access changed during review. Your draft is preserved. Review the latest changes again.';

  @override
  String get organizerDraftAssignment => 'Project and people';

  @override
  String get organizerDraftSchedule => 'Schedule';

  @override
  String get organizerDraftPlanning => 'Planning details';

  @override
  String get organizerDraftCompletion => 'Completion';

  @override
  String get organizerDraftTimer => 'Timer';

  @override
  String get organizerDraftCost => 'Task cost';

  @override
  String get organizerDraftPreviouslyPosted => 'Previously posted';

  @override
  String get inviteReviewLink => 'Invitation link';

  @override
  String get inviteReviewCodeOption => 'Enter a code and server instead';

  @override
  String get inviteReviewCode => 'Invitation code';

  @override
  String get inviteReviewVisibility =>
      'Content you add is visible to members according to their permissions. You can view members in the space settings.';

  @override
  String get recoveryReviewLocalBrief =>
      'This file helps unlock the encrypted data from this installation. Keep it somewhere safe, outside this device.';

  @override
  String get recoveryReviewAccountBrief =>
      'This file helps you regain access if you lose your password and device. Keep it somewhere safe, outside this device.';

  @override
  String get recoveryReviewDetailsTitle => 'What the recovery file does';

  @override
  String get recoveryReviewReadMore => 'Read more here';

  @override
  String get recoveryReviewBackupExplanation =>
      'The file contains keys, not a copy of your entries or attachments. To restore content, you also need the encrypted data from the server or a separate backup. Keep the file private; anyone who has it may be able to unlock those data.';

  @override
  String get emailLinkReviewTitle => 'Confirm email';

  @override
  String get emailLinkReviewDescription =>
      'Confirm this email address for your current account. This does not accept an invitation.';

  @override
  String get emailLinkReviewWrongAccount =>
      'This link belongs to another account or server. Open Jivie with the account that requested this email. Your current account will stay signed in.';

  @override
  String get emailLinkReviewManualTitle => 'Enter the code from your email';

  @override
  String get emailLinkReviewManualDescription =>
      'Open the latest Jivie email and follow its confirmation link, or paste its one-time code here.';

  @override
  String get autoInviteReviewProgress => 'Enabling access …';

  @override
  String get autoInviteReviewCompleted => 'Access enabled';

  @override
  String get autoInviteReviewPending =>
      'Access approval is still pending. The invitation is saved. Check again when a connection is available.';

  @override
  String get emailLinkReviewRefresh => 'Check email status';

  @override
  String get emailLinkReviewCardTitle => 'Email address';

  @override
  String get recoveryCheckTitle => 'Check recovery file';

  @override
  String get recoveryCheckDescription =>
      'Check whether a saved file unlocks this account’s keys. Recovery does not start and devices stay signed in.';

  @override
  String get recoveryCheckScope =>
      'This check does not test installation recovery or a data backup, even with a combined file. Keep the file private.';

  @override
  String get recoveryCheckSuccess =>
      'The selected file unlocks this account’s keys. No recovery was performed. Installation recovery and data were not tested.';

  @override
  String get recoveryCheckCancelled =>
      'File selection cancelled. No file was checked.';

  @override
  String get recoveryCheckProgress =>
      'Selecting or checking the recovery file…';

  @override
  String get recoveryCheckUnavailable =>
      'This account file check is currently unavailable. Existing keys and data are preserved.';

  @override
  String get recoveryCheckSessionChanged =>
      'Your session changed or expired. Sign in to the intended account and choose the file again.';

  @override
  String get recoveryCheckSyncRequired =>
      'Account protection has changed. Sync your data, then choose the file again to check it.';

  @override
  String get recoveryCheckIdentity =>
      'The file could not be verified against the trusted account keys. It may be an older file. Sync your data and check the current account recovery file.';

  @override
  String get recoveryCheckNetwork =>
      'The check needs a connection to your account server. Check your connection and try again.';

  @override
  String get recoveryCheckInvalidFile =>
      'This is not a valid recovery file for this account and server, or the file is damaged. Choose the correct account file.';

  @override
  String get recoveryCheckFailed =>
      'The recovery file could not be checked. Existing keys and data are preserved. Try again later.';

  @override
  String get recoveryCheckCiphertext =>
      'The server’s account recovery material could not be verified. No recovery was performed. Try again later; if this continues, contact your server administrator without sending the recovery file.';

  @override
  String get accountPasswordChange => 'Change password';

  @override
  String get accountCurrentPassword => 'Current password';

  @override
  String get accountPasswordChangeDescription =>
      'Enter your current password and a new one. This device stays signed in, and your encryption keys stay the same. Other devices will need to sign in again.';

  @override
  String get accountPasswordChanged =>
      'Password changed. This device stays signed in.';

  @override
  String get accountPasswordChangeUnsupported =>
      'Password changes from account settings require a server update.';

  @override
  String get accountCurrentPasswordWrong =>
      'The current password or two-factor code is incorrect. Your session stays active.';

  @override
  String get accountSignedInReset => 'Forgot your password? Send email';

  @override
  String get accountSignedInResetWarning =>
      'Email reset is a separate option for this account. Confirming its code signs out all devices, including this one. Keep your recovery file: a password reset does not restore encryption keys or data.';

  @override
  String get accountResetWrongAccount =>
      'This reset code is for a different account or server. Nothing was changed.';

  @override
  String get accountPasswordChangeUncertain =>
      'Confirmation could not be received. Your password may already have changed. Try the new password on another device or use email reset. This device stays signed in.';

  @override
  String get syncHeldRequestsExplanation =>
      'Held requests are still unconfirmed. Choose “Sync now” to check them again. If they remain held, open Error details and copy the safe reason code.';

  @override
  String get syncCommandReceiptPending =>
      'The server outcome of an existing sync request could not be confirmed. Local data and the original request are retained. Choose “Sync now” to check the confirmation again.';

  @override
  String get syncHeldInventoryLimit =>
      'The safe limit for checking held requests was reached. Existing requests and data are retained; sync is not confirmed. Copy the error details for review.';

  @override
  String get syncPaymentQuarantined =>
      'A linked payment is held because its verification is incomplete. It remains separate from the sync request checks. Existing entries are retained; copy the error details for review.';

  @override
  String get syncCommandRejected =>
      'The server rejected an existing sync request. Sync is not confirmed. Existing data and the recorded outcome are retained; copy the error details for review.';

  @override
  String get syncScopeRotationRequired =>
      'This space needs its encryption key update to finish before sync can continue. Review account protection. Local data and queued changes are retained.';

  @override
  String get syncHeldPreviousReasonCaution =>
      'A reason retained from an earlier held request describes that earlier attempt. It does not by itself confirm the current cause or that the required protection update is still unfinished.';

  @override
  String get pushNoticeGeneric => 'New notification';

  @override
  String get pushNoticeOpenDetails => 'Open Jivie to view details.';

  @override
  String get pushNoticeTaskAssigned => 'Task assigned to you';

  @override
  String get pushNoticeTaskCreated => 'Task added';

  @override
  String get pushNoticeTaskUpdated => 'Task updated';

  @override
  String get pushNoticeTaskCompleted => 'Task completed';

  @override
  String get pushNoticeTaskDeleted => 'Task deleted';

  @override
  String get pushNoticeEventAssigned => 'Event assigned to you';

  @override
  String get pushNoticeEventCreated => 'Event added';

  @override
  String get pushNoticeEventUpdated => 'Event updated';

  @override
  String get pushNoticeEventDeleted => 'Event deleted';

  @override
  String get pushNoticeProjectCreated => 'Project added';

  @override
  String get pushNoticeProjectUpdated => 'Project updated';

  @override
  String get pushNoticeProjectDeleted => 'Project deleted';

  @override
  String get pushNoticeShoppingListCreated => 'Shopping list added';

  @override
  String get pushNoticeShoppingListUpdated => 'Shopping list updated';

  @override
  String get pushNoticeShoppingListDeleted => 'Shopping list deleted';

  @override
  String get pushNoticeShoppingItemCreated => 'Item added to shopping list';

  @override
  String get pushNoticeShoppingItemUpdated => 'Shopping item updated';

  @override
  String get pushNoticeShoppingItemChecked => 'Item marked as bought';

  @override
  String get pushNoticeShoppingItemDeleted => 'Item removed from shopping list';

  @override
  String get pushNoticeIdeaCreated => 'Idea added';

  @override
  String get pushNoticeIdeaUpdated => 'Idea updated';

  @override
  String get pushNoticeIdeaDeleted => 'Idea deleted';

  @override
  String get pushNoticeFinanceAccountCreated => 'Financial account added';

  @override
  String get pushNoticeFinanceAccountUpdated => 'Financial account updated';

  @override
  String get pushNoticeFinanceAccountDeleted => 'Financial account deleted';

  @override
  String get pushNoticeFinanceEntryCreated => 'Financial entry added';

  @override
  String get pushNoticeFinanceEntryUpdated => 'Financial entry updated';

  @override
  String get pushNoticeFinanceEntryDeleted => 'Financial entry deleted';

  @override
  String get pushNoticePersonalFinanceEntryCreated => 'Financial entry added';

  @override
  String get pushNoticePersonalFinanceEntryUpdated => 'Financial entry updated';

  @override
  String get pushNoticePersonalFinanceEntryDeleted => 'Financial entry deleted';

  @override
  String get pushNoticeFinanceTransferCreated => 'Account transfer added';

  @override
  String get pushNoticeFinanceTransferUpdated => 'Account transfer updated';

  @override
  String get pushNoticeFinanceTransferDeleted => 'Account transfer deleted';

  @override
  String get pushNoticeReminderDue => 'Reminder';

  @override
  String get pushNoticeInvitationAccepted => 'Invitation accepted';

  @override
  String get pushNoticeMemberJoined => 'New space member';

  @override
  String get reminderNoticeTask => 'Task reminder';

  @override
  String get reminderNoticeTaskDue => 'Task due';

  @override
  String get reminderNoticeTaskBeforeDue => 'Task due soon';

  @override
  String get reminderNoticeEvent => 'Event reminder';

  @override
  String get reminderNoticeEventStart => 'Event starting';

  @override
  String get reminderNoticeFinance => 'Financial reminder';

  @override
  String get reminderNoticeSnoozed => 'Snoozed reminder';

  @override
  String get financeOverviewTitle => 'Overview';

  @override
  String get financeOverviewList => 'All entries';

  @override
  String get financeOverviewPlanning => 'Plan & accounts';

  @override
  String get financeOverviewFilters => 'Filters';

  @override
  String get financeOverviewAccounts => 'Accounts';

  @override
  String get financeOverviewIncome => 'Income';

  @override
  String get financeOverviewExpense => 'Expenses';

  @override
  String get financeOverviewHelp => 'About this overview';

  @override
  String get financeOverviewHelpBody =>
      'The overview covers six months before the selected month, that month, and six months after it. Whole year covers all twelve months of the selected year. Expand a month for its entries or collapse a year for its summary. Year totals cover only the displayed months.\n\nIncome and expenses include posted and dated planned entries. The planned portion is shown separately; monthly rules can contribute estimates that have not been saved as entries. Undated entries are kept separate.\n\nClosing balance includes account opening balances and all known cash movements through the end of the period. It is labelled expected for open and future periods, or when it includes planned movements. Without complete data or suitable opening balances, the period net change is shown instead of an account balance.\n\nTransfers between accounts are neither income nor expenses. Currencies are always shown separately.';

  @override
  String get financeOverviewPrevious => 'Previous six months';

  @override
  String get financeOverviewNext => 'Next six months';

  @override
  String get financeOverviewCurrent => 'Current month';

  @override
  String get financeOverviewClosing => 'Closing balance';

  @override
  String get financeOverviewExpectedClosing => 'Expected balance';

  @override
  String get financeOverviewNetChange => 'Net change';

  @override
  String get financeOverviewExpectedNetChange => 'Expected net change';

  @override
  String get financeOverviewPlannedPart => 'Of which planned';

  @override
  String get financeOverviewIncomplete => 'Incomplete overview';

  @override
  String get financeOverviewUndated => 'Undated';

  @override
  String get financeOverviewEmptyMonth => 'No entries this month.';

  @override
  String get financeOverviewPartialYear => 'Displayed months';

  @override
  String get financeOverviewEstimate => 'Monthly rule estimate';

  @override
  String get financeOverviewDetailsHelp => 'Balance, activity and plan';

  @override
  String get financeOverviewUnknownBalance => 'Balance unavailable';

  @override
  String get financeOverviewRollingRange => '±6 months';

  @override
  String get financeOverviewCalendarYear => 'Whole year';

  @override
  String get financeOverviewPreviousYear => 'Previous year';

  @override
  String get financeOverviewNextYear => 'Next year';

  @override
  String get financeOverviewCurrentYear => 'Current year';

  @override
  String get gardenPlayDefaultName => 'My garden';

  @override
  String get gardenPlayExplore => 'Explore';

  @override
  String get gardenPlayDraw => 'Bed';

  @override
  String get gardenPlayPlant => 'Plant';

  @override
  String get gardenPlayDrawHint => 'Drag across the garden to draw a bed.';

  @override
  String get gardenPlayPlantHint =>
      'Tap a bed for a plant, or drag to plant a row.';

  @override
  String get gardenPlayExploreHint =>
      'Tap a bed or plant. Drag the selection to move it.';

  @override
  String get gardenPlaySaved => 'Saved on this device';

  @override
  String get gardenPlaySaving => 'Saving…';

  @override
  String get gardenPlayUntouched => 'Draw your first bed';

  @override
  String get gardenPlayPending => 'Changes are not saved yet';

  @override
  String get gardenPlayRetry => 'Try saving again';

  @override
  String get gardenPlayRedo => 'Redo';

  @override
  String get gardenPlayDetails => 'Details';

  @override
  String get gardenPlayDone => 'Done';

  @override
  String get gardenPlayPlan => 'Planning';

  @override
  String get gardenPlayPlantedToday => 'Planted today';

  @override
  String get gardenPlayPlantHere => 'Place in the centre';

  @override
  String get gardenPlayAddBed => 'Add a bed in the centre';

  @override
  String get gardenPlayCollection => 'My garden journal';

  @override
  String get gardenPlayFirstBed => 'First bed';

  @override
  String get gardenPlayFirstPlant => 'First planting';

  @override
  String get gardenPlayFirstHarvest => 'First harvest';

  @override
  String get gardenPlayVariety => 'A varied garden';

  @override
  String get gardenPlayVarietyHint => 'Three different planted crops';

  @override
  String get gardenPlayAchievementLocked => 'Still growing';

  @override
  String get gardenPlayAchievementUnlocked => 'Earned';

  @override
  String get gardenPlayNextBed => 'Start with a bed. Draw on the empty garden.';

  @override
  String get gardenPlayNextPlant => 'Your bed is ready for its first plant.';

  @override
  String get gardenPlayNextHarvest =>
      'Your garden is growing. Record the harvest when you pick it.';

  @override
  String get gardenPlayGrowing => 'Your garden has a story to tell.';

  @override
  String get gardenPlayCollectionEmpty =>
      'Crops you mark as actually planted appear here.';

  @override
  String get gardenPlaySavedHelp =>
      'Each completed action is saved on this device. A shared garden syncs in the background. Undo saves a new change.';

  @override
  String get gardenPlayUnavailable =>
      'This garden is no longer accessible in the current space.';

  @override
  String get gardenPlayConflict =>
      'The garden changed while you were editing. Your changes are kept; automatic saving has stopped.';

  @override
  String get gardenPlayReload => 'Open the latest saved version';

  @override
  String get gardenPlayDiscardBody =>
      'Unsaved changes will be discarded. Continue?';

  @override
  String get gardenPlayNewSeason => 'Add a year';

  @override
  String get gardenPlayCopySeason => 'Copy as a plan';

  @override
  String get gardenPlayNoPlantSelected =>
      'Choose a crop and place it in a bed.';

  @override
  String get gardenPlayAppearance =>
      'Your garden blossoms as you reach milestones.';

  @override
  String get gardenPlayPlantCount => 'Plantings';

  @override
  String get gardenPlayRow => 'Row';

  @override
  String get gardenPlayPoint => 'Plant';

  @override
  String get gardenPlayPlanHelp =>
      'A plan stays planned. “Planted today” records today’s date.';

  @override
  String get gardenPlayAutosaveDetails =>
      'Valid entries are saved automatically.';

  @override
  String get gardenPlayGeometryShared =>
      'The bed layout is shared across years; plantings belong to individual seasons.';

  @override
  String get gardenPlayDuplicate => 'Duplicate bed';

  @override
  String get gardenPlayCopySuffix => 'copy';

  @override
  String get gardenPlayCustomYear => 'Season year';

  @override
  String get gardenPlayInvalidField =>
      'Correct the highlighted entry before continuing.';

  @override
  String get gardenPlayPlanNotice => 'Planting plan';

  @override
  String get gardenPlayAdded => 'Planting added';

  @override
  String get gardenPlayHarvestRecorded => 'Harvest recorded';
}
