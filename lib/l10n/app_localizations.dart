import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_sl.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('sl'),
  ];

  /// No description provided for @documentsTables.
  ///
  /// In en, this message translates to:
  /// **'Tables'**
  String get documentsTables;

  /// No description provided for @documentsAttachments.
  ///
  /// In en, this message translates to:
  /// **'Attachments'**
  String get documentsAttachments;

  /// No description provided for @documentsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This space does not have this feature enabled yet.'**
  String get documentsUnavailable;

  /// No description provided for @documentsContextChanged.
  ///
  /// In en, this message translates to:
  /// **'This view is no longer current. Return to the space and reopen it. Your draft stays on this device.'**
  String get documentsContextChanged;

  /// No description provided for @routeError.
  ///
  /// In en, this message translates to:
  /// **'Route error'**
  String get routeError;

  /// No description provided for @unknownError.
  ///
  /// In en, this message translates to:
  /// **'Unknown error'**
  String get unknownError;

  /// No description provided for @projects.
  ///
  /// In en, this message translates to:
  /// **'Projects'**
  String get projects;

  /// No description provided for @refresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refresh;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get active;

  /// No description provided for @deleteProject.
  ///
  /// In en, this message translates to:
  /// **'Delete project'**
  String get deleteProject;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @createProject.
  ///
  /// In en, this message translates to:
  /// **'Create project'**
  String get createProject;

  /// No description provided for @projectName.
  ///
  /// In en, this message translates to:
  /// **'Project name'**
  String get projectName;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @stop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get stop;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @appLanguage.
  ///
  /// In en, this message translates to:
  /// **'App language'**
  String get appLanguage;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @serverURL.
  ///
  /// In en, this message translates to:
  /// **'Server URL'**
  String get serverURL;

  /// No description provided for @username.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get username;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @tasks.
  ///
  /// In en, this message translates to:
  /// **'Tasks'**
  String get tasks;

  /// No description provided for @planned.
  ///
  /// In en, this message translates to:
  /// **'Planned'**
  String get planned;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @month.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get month;

  /// No description provided for @closing.
  ///
  /// In en, this message translates to:
  /// **'Closing'**
  String get closing;

  /// No description provided for @source.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get source;

  /// No description provided for @enabled.
  ///
  /// In en, this message translates to:
  /// **'Enabled'**
  String get enabled;

  /// No description provided for @category.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get category;

  /// No description provided for @amount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amount;

  /// No description provided for @deleteTask.
  ///
  /// In en, this message translates to:
  /// **'Delete task?'**
  String get deleteTask;

  /// No description provided for @task.
  ///
  /// In en, this message translates to:
  /// **'Task'**
  String get task;

  /// No description provided for @themeMode.
  ///
  /// In en, this message translates to:
  /// **'Theme mode'**
  String get themeMode;

  /// No description provided for @systemTheme.
  ///
  /// In en, this message translates to:
  /// **'System theme'**
  String get systemTheme;

  /// No description provided for @lightTheme.
  ///
  /// In en, this message translates to:
  /// **'Light theme'**
  String get lightTheme;

  /// No description provided for @darkTheme.
  ///
  /// In en, this message translates to:
  /// **'Dark theme'**
  String get darkTheme;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @type.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get type;

  /// No description provided for @url.
  ///
  /// In en, this message translates to:
  /// **'URL'**
  String get url;

  /// No description provided for @title.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get title;

  /// No description provided for @expense.
  ///
  /// In en, this message translates to:
  /// **'Expense'**
  String get expense;

  /// No description provided for @export.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get export;

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// No description provided for @project.
  ///
  /// In en, this message translates to:
  /// **'Project'**
  String get project;

  /// No description provided for @open.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get open;

  /// No description provided for @createTask.
  ///
  /// In en, this message translates to:
  /// **'Create task'**
  String get createTask;

  /// No description provided for @amountMustBeAValidNumber.
  ///
  /// In en, this message translates to:
  /// **'Amount must be a valid number.'**
  String get amountMustBeAValidNumber;

  /// No description provided for @position.
  ///
  /// In en, this message translates to:
  /// **'Position {position}'**
  String position(Object position);

  /// No description provided for @organizerAppName.
  ///
  /// In en, this message translates to:
  /// **'Jivie'**
  String get organizerAppName;

  /// No description provided for @jivieAbout.
  ///
  /// In en, this message translates to:
  /// **'About Jivie'**
  String get jivieAbout;

  /// No description provided for @jivieDescription.
  ///
  /// In en, this message translates to:
  /// **'A free personal and family organizer for tasks, plans, shopping and finances. Create and edit personal data on your device without an account or connection. Enable synchronization and sharing when you choose.'**
  String get jivieDescription;

  /// No description provided for @organizerToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get organizerToday;

  /// No description provided for @organizerPlans.
  ///
  /// In en, this message translates to:
  /// **'Plans'**
  String get organizerPlans;

  /// No description provided for @organizerShopping.
  ///
  /// In en, this message translates to:
  /// **'Shopping'**
  String get organizerShopping;

  /// No description provided for @organizerMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get organizerMore;

  /// No description provided for @organizerCalendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get organizerCalendar;

  /// No description provided for @organizerProjects.
  ///
  /// In en, this message translates to:
  /// **'Projects'**
  String get organizerProjects;

  /// No description provided for @organizerFinances.
  ///
  /// In en, this message translates to:
  /// **'Finances'**
  String get organizerFinances;

  /// No description provided for @organizerHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get organizerHome;

  /// No description provided for @organizerSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get organizerSettings;

  /// No description provided for @organizerLocalOnly.
  ///
  /// In en, this message translates to:
  /// **'Saved on this device'**
  String get organizerLocalOnly;

  /// No description provided for @organizerLocalDescription.
  ///
  /// In en, this message translates to:
  /// **'Tasks and plans live on this device. No account needed.'**
  String get organizerLocalDescription;

  /// No description provided for @organizerTodayIntro.
  ///
  /// In en, this message translates to:
  /// **'Room for what matters today.'**
  String get organizerTodayIntro;

  /// No description provided for @organizerNextEvent.
  ///
  /// In en, this message translates to:
  /// **'Next on your calendar'**
  String get organizerNextEvent;

  /// No description provided for @organizerNoEvents.
  ///
  /// In en, this message translates to:
  /// **'Your calendar is empty.'**
  String get organizerNoEvents;

  /// No description provided for @organizerNoEventsDescription.
  ///
  /// In en, this message translates to:
  /// **'Add an event to keep your next step in sight.'**
  String get organizerNoEventsDescription;

  /// No description provided for @organizerNextTasks.
  ///
  /// In en, this message translates to:
  /// **'Next steps'**
  String get organizerNextTasks;

  /// No description provided for @organizerNoTasks.
  ///
  /// In en, this message translates to:
  /// **'Start with one task.'**
  String get organizerNoTasks;

  /// No description provided for @organizerNoTasksDescription.
  ///
  /// In en, this message translates to:
  /// **'Small tasks, bigger plans. Everything in its place.'**
  String get organizerNoTasksDescription;

  /// No description provided for @organizerAddTask.
  ///
  /// In en, this message translates to:
  /// **'Add task'**
  String get organizerAddTask;

  /// No description provided for @organizerEditTask.
  ///
  /// In en, this message translates to:
  /// **'Edit task'**
  String get organizerEditTask;

  /// No description provided for @organizerAddEvent.
  ///
  /// In en, this message translates to:
  /// **'Add event'**
  String get organizerAddEvent;

  /// No description provided for @organizerEditEvent.
  ///
  /// In en, this message translates to:
  /// **'Edit event'**
  String get organizerEditEvent;

  /// No description provided for @organizerAddProject.
  ///
  /// In en, this message translates to:
  /// **'New project'**
  String get organizerAddProject;

  /// No description provided for @organizerEditProject.
  ///
  /// In en, this message translates to:
  /// **'Edit project'**
  String get organizerEditProject;

  /// No description provided for @organizerNoProjects.
  ///
  /// In en, this message translates to:
  /// **'What would you like to plan?'**
  String get organizerNoProjects;

  /// No description provided for @organizerNoProjectsDescription.
  ///
  /// In en, this message translates to:
  /// **'Create a project for a trip, renovation or everyday tasks.'**
  String get organizerNoProjectsDescription;

  /// No description provided for @organizerShoppingShortcut.
  ///
  /// In en, this message translates to:
  /// **'Open shopping lists'**
  String get organizerShoppingShortcut;

  /// No description provided for @organizerShoppingIntro.
  ///
  /// In en, this message translates to:
  /// **'Write down what you need. Check it off when it is in your basket.'**
  String get organizerShoppingIntro;

  /// No description provided for @organizerAddList.
  ///
  /// In en, this message translates to:
  /// **'New list'**
  String get organizerAddList;

  /// No description provided for @organizerEditList.
  ///
  /// In en, this message translates to:
  /// **'Edit list'**
  String get organizerEditList;

  /// No description provided for @organizerNoLists.
  ///
  /// In en, this message translates to:
  /// **'A list for your next shop.'**
  String get organizerNoLists;

  /// No description provided for @organizerNoListsDescription.
  ///
  /// In en, this message translates to:
  /// **'Create a list and add the first thing you need.'**
  String get organizerNoListsDescription;

  /// No description provided for @organizerAddItem.
  ///
  /// In en, this message translates to:
  /// **'Add item'**
  String get organizerAddItem;

  /// No description provided for @organizerEditItem.
  ///
  /// In en, this message translates to:
  /// **'Edit item'**
  String get organizerEditItem;

  /// No description provided for @organizerItemHint.
  ///
  /// In en, this message translates to:
  /// **'What do you need?'**
  String get organizerItemHint;

  /// No description provided for @organizerQuantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get organizerQuantity;

  /// No description provided for @organizerBought.
  ///
  /// In en, this message translates to:
  /// **'Purchased'**
  String get organizerBought;

  /// No description provided for @organizerEmptyList.
  ///
  /// In en, this message translates to:
  /// **'There are no items on this list yet.'**
  String get organizerEmptyList;

  /// No description provided for @organizerTasks.
  ///
  /// In en, this message translates to:
  /// **'Tasks'**
  String get organizerTasks;

  /// No description provided for @organizerAllTasks.
  ///
  /// In en, this message translates to:
  /// **'All tasks'**
  String get organizerAllTasks;

  /// No description provided for @organizerNoProject.
  ///
  /// In en, this message translates to:
  /// **'No project'**
  String get organizerNoProject;

  /// No description provided for @organizerCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get organizerCompleted;

  /// No description provided for @organizerTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get organizerTitle;

  /// No description provided for @organizerNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get organizerNotes;

  /// No description provided for @organizerDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get organizerDescription;

  /// No description provided for @organizerRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a title.'**
  String get organizerRequired;

  /// No description provided for @organizerSaveError.
  ///
  /// In en, this message translates to:
  /// **'Could not save the change. Please try again.'**
  String get organizerSaveError;

  /// No description provided for @organizerLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not open local data.'**
  String get organizerLoadError;

  /// No description provided for @organizerRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get organizerRetry;

  /// No description provided for @organizerNoDate.
  ///
  /// In en, this message translates to:
  /// **'No due date'**
  String get organizerNoDate;

  /// No description provided for @organizerRemoveDate.
  ///
  /// In en, this message translates to:
  /// **'Remove date'**
  String get organizerRemoveDate;

  /// No description provided for @organizerUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get organizerUpcoming;

  /// No description provided for @organizerCalendarIntro.
  ///
  /// In en, this message translates to:
  /// **'Events and task deadlines in one place.'**
  String get organizerCalendarIntro;

  /// No description provided for @organizerAddFinance.
  ///
  /// In en, this message translates to:
  /// **'Add entry'**
  String get organizerAddFinance;

  /// No description provided for @organizerEditFinance.
  ///
  /// In en, this message translates to:
  /// **'Edit entry'**
  String get organizerEditFinance;

  /// No description provided for @organizerNoFinance.
  ///
  /// In en, this message translates to:
  /// **'Your overview starts with the first entry.'**
  String get organizerNoFinance;

  /// No description provided for @organizerIncome.
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get organizerIncome;

  /// No description provided for @organizerExpense.
  ///
  /// In en, this message translates to:
  /// **'Expense'**
  String get organizerExpense;

  /// No description provided for @organizerCurrency.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get organizerCurrency;

  /// No description provided for @organizerInvalidMoney.
  ///
  /// In en, this message translates to:
  /// **'Enter a positive amount with at most two decimal places.'**
  String get organizerInvalidMoney;

  /// No description provided for @organizerBackup.
  ///
  /// In en, this message translates to:
  /// **'Backup'**
  String get organizerBackup;

  /// No description provided for @organizerBackupDescription.
  ///
  /// In en, this message translates to:
  /// **'Export local records to a JSON file or restore them from a backup. The file is not encrypted; store it in a safe place.'**
  String get organizerBackupDescription;

  /// No description provided for @organizerExport.
  ///
  /// In en, this message translates to:
  /// **'Export backup'**
  String get organizerExport;

  /// No description provided for @organizerImport.
  ///
  /// In en, this message translates to:
  /// **'Restore backup'**
  String get organizerImport;

  /// No description provided for @organizerRestoreWarning.
  ///
  /// In en, this message translates to:
  /// **'Restoring adds records from the backup. If the backup contains records that already exist, the entire import is rejected. Export your current backup first.'**
  String get organizerRestoreWarning;

  /// No description provided for @organizerRestoreConfirm.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get organizerRestoreConfirm;

  /// No description provided for @organizerRestored.
  ///
  /// In en, this message translates to:
  /// **'Local data restored.'**
  String get organizerRestored;

  /// No description provided for @organizerHomeIntro.
  ///
  /// In en, this message translates to:
  /// **'Organize home plans with projects and tasks in your personal space.'**
  String get organizerHomeIntro;

  /// No description provided for @organizerDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete this entry?'**
  String get organizerDeleteConfirm;

  /// No description provided for @organizerDeleteProjectNote.
  ///
  /// In en, this message translates to:
  /// **'Tasks, events and finance entries are kept without a project.'**
  String get organizerDeleteProjectNote;

  /// No description provided for @organizerProjectProgress.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} completed'**
  String organizerProjectProgress(int done, int total);

  /// No description provided for @organizerShoppingCount.
  ///
  /// In en, this message translates to:
  /// **'{count} items on your lists'**
  String organizerShoppingCount(int count);

  /// No description provided for @organizerNoMatchingTasks.
  ///
  /// In en, this message translates to:
  /// **'There are no tasks in this project yet.'**
  String get organizerNoMatchingTasks;

  /// No description provided for @organizerPersonal.
  ///
  /// In en, this message translates to:
  /// **'Personal'**
  String get organizerPersonal;

  /// No description provided for @organizerSystemLanguage.
  ///
  /// In en, this message translates to:
  /// **'Device language'**
  String get organizerSystemLanguage;

  /// No description provided for @organizerWithoutDate.
  ///
  /// In en, this message translates to:
  /// **'Without a deadline'**
  String get organizerWithoutDate;

  /// No description provided for @organizerHomeProjects.
  ///
  /// In en, this message translates to:
  /// **'Home projects'**
  String get organizerHomeProjects;

  /// No description provided for @organizerProjectArea.
  ///
  /// In en, this message translates to:
  /// **'Area'**
  String get organizerProjectArea;

  /// No description provided for @organizerPersonalArea.
  ///
  /// In en, this message translates to:
  /// **'Personal'**
  String get organizerPersonalArea;

  /// No description provided for @organizerHomeArea.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get organizerHomeArea;

  /// No description provided for @organizerConflict.
  ///
  /// In en, this message translates to:
  /// **'The record changed or the backup contains existing records. Open the latest version of the record; a conflicting import is rejected.'**
  String get organizerConflict;

  /// No description provided for @organizerInvalidData.
  ///
  /// In en, this message translates to:
  /// **'The data is invalid or the backup format is unsupported.'**
  String get organizerInvalidData;

  /// No description provided for @secureStorageUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Secure storage is unavailable. Credentials were not saved; check this device’s secure storage settings.'**
  String get secureStorageUnavailable;

  /// No description provided for @secureConnectionRequired.
  ///
  /// In en, this message translates to:
  /// **'Use HTTPS. HTTP is allowed only for an explicit local development connection.'**
  String get secureConnectionRequired;

  /// No description provided for @localDevelopmentConnection.
  ///
  /// In en, this message translates to:
  /// **'Local development connection (HTTP on this computer)'**
  String get localDevelopmentConnection;

  /// No description provided for @sharingAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get sharingAccount;

  /// No description provided for @sharingIntro.
  ///
  /// In en, this message translates to:
  /// **'Personal data stays on this device. Connect an account when you want to use shared lists and projects.'**
  String get sharingIntro;

  /// No description provided for @sharingPersonal.
  ///
  /// In en, this message translates to:
  /// **'Personal'**
  String get sharingPersonal;

  /// No description provided for @sharingShared.
  ///
  /// In en, this message translates to:
  /// **'Shared'**
  String get sharingShared;

  /// No description provided for @sharingConnect.
  ///
  /// In en, this message translates to:
  /// **'Connect for sharing'**
  String get sharingConnect;

  /// No description provided for @sharingLogin.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get sharingLogin;

  /// No description provided for @sharingLoginAction.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get sharingLoginAction;

  /// No description provided for @sharingHaveInvite.
  ///
  /// In en, this message translates to:
  /// **'I have an invitation'**
  String get sharingHaveInvite;

  /// No description provided for @sharingInvitationCode.
  ///
  /// In en, this message translates to:
  /// **'Invitation code'**
  String get sharingInvitationCode;

  /// No description provided for @sharingInvitationHint.
  ///
  /// In en, this message translates to:
  /// **'Paste the code sent by the person you want to collaborate with.'**
  String get sharingInvitationHint;

  /// No description provided for @sharingPreviewInvite.
  ///
  /// In en, this message translates to:
  /// **'Check invitation'**
  String get sharingPreviewInvite;

  /// No description provided for @sharingAcceptInvite.
  ///
  /// In en, this message translates to:
  /// **'Accept invitation'**
  String get sharingAcceptInvite;

  /// No description provided for @sharingRegisterAction.
  ///
  /// In en, this message translates to:
  /// **'Create account and accept'**
  String get sharingRegisterAction;

  /// No description provided for @sharingDisplayName.
  ///
  /// In en, this message translates to:
  /// **'Display name'**
  String get sharingDisplayName;

  /// No description provided for @sharingConfirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get sharingConfirmPassword;

  /// No description provided for @sharingPasswordMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match.'**
  String get sharingPasswordMismatch;

  /// No description provided for @sharingTwoFactorCode.
  ///
  /// In en, this message translates to:
  /// **'Two-factor authentication code'**
  String get sharingTwoFactorCode;

  /// No description provided for @sharingDeviceName.
  ///
  /// In en, this message translates to:
  /// **'This device’s name'**
  String get sharingDeviceName;

  /// No description provided for @sharingCreateSpace.
  ///
  /// In en, this message translates to:
  /// **'New shared space'**
  String get sharingCreateSpace;

  /// No description provided for @sharingSpaceName.
  ///
  /// In en, this message translates to:
  /// **'Space name'**
  String get sharingSpaceName;

  /// No description provided for @sharingScopeType.
  ///
  /// In en, this message translates to:
  /// **'Space type'**
  String get sharingScopeType;

  /// No description provided for @sharingHousehold.
  ///
  /// In en, this message translates to:
  /// **'Household'**
  String get sharingHousehold;

  /// No description provided for @sharingProject.
  ///
  /// In en, this message translates to:
  /// **'Project'**
  String get sharingProject;

  /// No description provided for @sharingScopeDescription.
  ///
  /// In en, this message translates to:
  /// **'In this version you share lists, projects, and tasks. Shared finances will follow in the finance redesign.'**
  String get sharingScopeDescription;

  /// No description provided for @sharingNoSpaces.
  ///
  /// In en, this message translates to:
  /// **'No shared spaces yet.'**
  String get sharingNoSpaces;

  /// No description provided for @sharingChooseSpace.
  ///
  /// In en, this message translates to:
  /// **'Choose a shared space'**
  String get sharingChooseSpace;

  /// No description provided for @sharingMembers.
  ///
  /// In en, this message translates to:
  /// **'Members'**
  String get sharingMembers;

  /// No description provided for @sharingOwner.
  ///
  /// In en, this message translates to:
  /// **'Owner'**
  String get sharingOwner;

  /// No description provided for @sharingViewer.
  ///
  /// In en, this message translates to:
  /// **'Can view'**
  String get sharingViewer;

  /// No description provided for @sharingRole.
  ///
  /// In en, this message translates to:
  /// **'Role'**
  String get sharingRole;

  /// No description provided for @sharingInvitePerson.
  ///
  /// In en, this message translates to:
  /// **'Invite someone'**
  String get sharingInvitePerson;

  /// No description provided for @sharingInvitationResent.
  ///
  /// In en, this message translates to:
  /// **'Invitation sent again'**
  String get sharingInvitationResent;

  /// No description provided for @sharingInvitations.
  ///
  /// In en, this message translates to:
  /// **'Invitations'**
  String get sharingInvitations;

  /// No description provided for @sharingRevokeInvite.
  ///
  /// In en, this message translates to:
  /// **'Revoke invitation'**
  String get sharingRevokeInvite;

  /// No description provided for @sharingRemoveMember.
  ///
  /// In en, this message translates to:
  /// **'Remove member'**
  String get sharingRemoveMember;

  /// No description provided for @sharingRemoveMemberConfirm.
  ///
  /// In en, this message translates to:
  /// **'Once removed, this member can no longer access this space. Previously downloaded copies cannot be erased remotely.'**
  String get sharingRemoveMemberConfirm;

  /// No description provided for @sharingSyncNow.
  ///
  /// In en, this message translates to:
  /// **'Sync now'**
  String get sharingSyncNow;

  /// No description provided for @sharingSyncing.
  ///
  /// In en, this message translates to:
  /// **'Syncing …'**
  String get sharingSyncing;

  /// No description provided for @sharingPending.
  ///
  /// In en, this message translates to:
  /// **'Waiting to sync'**
  String get sharingPending;

  /// No description provided for @sharingConflicts.
  ///
  /// In en, this message translates to:
  /// **'Changes need a decision'**
  String get sharingConflicts;

  /// No description provided for @sharingConflictDescription.
  ///
  /// In en, this message translates to:
  /// **'The same record also changed elsewhere. Compare both versions and choose which to keep.'**
  String get sharingConflictDescription;

  /// No description provided for @sharingLocalVersion.
  ///
  /// In en, this message translates to:
  /// **'On this device'**
  String get sharingLocalVersion;

  /// No description provided for @sharingRemoteVersion.
  ///
  /// In en, this message translates to:
  /// **'On the server'**
  String get sharingRemoteVersion;

  /// No description provided for @sharingKeepLocal.
  ///
  /// In en, this message translates to:
  /// **'Keep my version'**
  String get sharingKeepLocal;

  /// No description provided for @sharingKeepRemote.
  ///
  /// In en, this message translates to:
  /// **'Keep server version'**
  String get sharingKeepRemote;

  /// No description provided for @sharingAccessRevoked.
  ///
  /// In en, this message translates to:
  /// **'Access was revoked. Pending changes have not been sent.'**
  String get sharingAccessRevoked;

  /// No description provided for @sharingUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This server does not support the required sharing features yet.'**
  String get sharingUnsupported;

  /// No description provided for @sharingOperationFailed.
  ///
  /// In en, this message translates to:
  /// **'The action failed. Check the connection and try again.'**
  String get sharingOperationFailed;

  /// No description provided for @sharingRetiredInvitation.
  ///
  /// In en, this message translates to:
  /// **'This invitation was issued for read-only access. Ask for a new invitation to join as a member.'**
  String get sharingRetiredInvitation;

  /// No description provided for @sharingInvalidInvite.
  ///
  /// In en, this message translates to:
  /// **'The invitation is invalid, expired, or already used.'**
  String get sharingInvalidInvite;

  /// No description provided for @sharingAccountChanged.
  ///
  /// In en, this message translates to:
  /// **'The account is still loading or the sign-in changed. Reopen the action once the account is ready.'**
  String get sharingAccountChanged;

  /// No description provided for @sharingSessionExpired.
  ///
  /// In en, this message translates to:
  /// **'Your session expired. Sign in again; personal data stays on this device.'**
  String get sharingSessionExpired;

  /// No description provided for @sharingPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'You do not have permission for this action.'**
  String get sharingPermissionDenied;

  /// No description provided for @sharingNoSharedListsDescription.
  ///
  /// In en, this message translates to:
  /// **'Create a list to collaborate. Personal lists are not shared automatically.'**
  String get sharingNoSharedListsDescription;

  /// No description provided for @sharingCreateSharedList.
  ///
  /// In en, this message translates to:
  /// **'New shared list'**
  String get sharingCreateSharedList;

  /// No description provided for @sharingReadOnly.
  ///
  /// In en, this message translates to:
  /// **'Read only'**
  String get sharingReadOnly;

  /// No description provided for @sharingNoMembers.
  ///
  /// In en, this message translates to:
  /// **'No member information available.'**
  String get sharingNoMembers;

  /// No description provided for @sharingNoInvitations.
  ///
  /// In en, this message translates to:
  /// **'No active invitations.'**
  String get sharingNoInvitations;

  /// No description provided for @sharingGoToAccount.
  ///
  /// In en, this message translates to:
  /// **'Open account and sharing'**
  String get sharingGoToAccount;

  /// No description provided for @sharingConnectBeforeShared.
  ///
  /// In en, this message translates to:
  /// **'Connect an account or accept an invitation to use shared lists.'**
  String get sharingConnectBeforeShared;

  /// No description provided for @sharingMember.
  ///
  /// In en, this message translates to:
  /// **'Member'**
  String get sharingMember;

  /// No description provided for @sharingRequired.
  ///
  /// In en, this message translates to:
  /// **'Complete this field.'**
  String get sharingRequired;

  /// No description provided for @sharingSaveDrafts.
  ///
  /// In en, this message translates to:
  /// **'Save my unsynced changes'**
  String get sharingSaveDrafts;

  /// No description provided for @sharingSaveDraftsDescription.
  ///
  /// In en, this message translates to:
  /// **'The export contains your pending shared changes, without credentials. The JSON file is not encrypted.'**
  String get sharingSaveDraftsDescription;

  /// No description provided for @sharingCopyAction.
  ///
  /// In en, this message translates to:
  /// **'Create a shared copy'**
  String get sharingCopyAction;

  /// No description provided for @sharingCopyDone.
  ///
  /// In en, this message translates to:
  /// **'Shared copy created. Your personal original is unchanged.'**
  String get sharingCopyDone;

  /// No description provided for @sharingCopyDescription.
  ///
  /// In en, this message translates to:
  /// **'This version copies only this list or the project with its tasks. Finances and events are not transferred in this action. Later edits to the personal original are not sent to the shared copy.'**
  String get sharingCopyDescription;

  /// No description provided for @sharingLoginNeedsOtp.
  ///
  /// In en, this message translates to:
  /// **'Enter the code from your two-factor authentication app.'**
  String get sharingLoginNeedsOtp;

  /// No description provided for @sharingInvalidCredentials.
  ///
  /// In en, this message translates to:
  /// **'Sign-in failed. Check your username, password, and any two-factor code.'**
  String get sharingInvalidCredentials;

  /// No description provided for @sharingSelectDestination.
  ///
  /// In en, this message translates to:
  /// **'Where should the shared copy be created?'**
  String get sharingSelectDestination;

  /// No description provided for @sharingPendingSignOut.
  ///
  /// In en, this message translates to:
  /// **'The shared view will be hidden after signing out. Personal data remains. Unsynced shared changes are not sent under another account; you can export them before signing out.'**
  String get sharingPendingSignOut;

  /// No description provided for @sharingResumeBlocked.
  ///
  /// In en, this message translates to:
  /// **'Resume syncing my changes'**
  String get sharingResumeBlocked;

  /// No description provided for @sharingResumeBlockedDescription.
  ///
  /// In en, this message translates to:
  /// **'Access has been restored. Previously blocked changes are sent only when you explicitly resume syncing.'**
  String get sharingResumeBlockedDescription;

  /// No description provided for @sharingOfflineSignOut.
  ///
  /// In en, this message translates to:
  /// **'Signed out on this device. Server session revocation could not be confirmed; that session remains valid until revoked or expired.'**
  String get sharingOfflineSignOut;

  /// No description provided for @sharingExpires.
  ///
  /// In en, this message translates to:
  /// **'Expires'**
  String get sharingExpires;

  /// No description provided for @sharingAccepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get sharingAccepted;

  /// No description provided for @sharingRevoked.
  ///
  /// In en, this message translates to:
  /// **'Revoked'**
  String get sharingRevoked;

  /// No description provided for @sharingExpired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get sharingExpired;

  /// No description provided for @sharingSessionEnds.
  ///
  /// In en, this message translates to:
  /// **'Session expires'**
  String get sharingSessionEnds;

  /// No description provided for @sharingConflictsButton.
  ///
  /// In en, this message translates to:
  /// **'Review changes'**
  String get sharingConflictsButton;

  /// No description provided for @sharingDeletedVersion.
  ///
  /// In en, this message translates to:
  /// **'This version is absent or the record has been deleted.'**
  String get sharingDeletedVersion;

  /// No description provided for @sharingNetworkError.
  ///
  /// In en, this message translates to:
  /// **'Connection unavailable. Unsynced changes stay on this device; try syncing again.'**
  String get sharingNetworkError;

  /// No description provided for @sharingSessionRevoked.
  ///
  /// In en, this message translates to:
  /// **'This device’s session was revoked. Sign in again; unsynced changes are not sent under another account.'**
  String get sharingSessionRevoked;

  /// No description provided for @sharingStorageUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Durable storage for shared data is unavailable. The action was not confirmed; check this device’s storage and try again.'**
  String get sharingStorageUnavailable;

  /// No description provided for @sharingInvalidServer.
  ///
  /// In en, this message translates to:
  /// **'Check the server address. Use HTTPS for a normal connection.'**
  String get sharingInvalidServer;

  /// No description provided for @sharingRateLimited.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Wait a while, then try again.'**
  String get sharingRateLimited;

  /// No description provided for @sharingUnsupportedAuth.
  ///
  /// In en, this message translates to:
  /// **'This sign-in method is not supported. Use a supported local user account on the server for sharing.'**
  String get sharingUnsupportedAuth;

  /// No description provided for @sharingIncompatibleServer.
  ///
  /// In en, this message translates to:
  /// **'The server version is not compatible with sharing in this app. Check the server plugin; local data stays on this device.'**
  String get sharingIncompatibleServer;

  /// No description provided for @sharingValidationError.
  ///
  /// In en, this message translates to:
  /// **'The data is invalid. Check your input and try again.'**
  String get sharingValidationError;

  /// No description provided for @sharingBlockedDescription.
  ///
  /// In en, this message translates to:
  /// **'These changes are blocked because access was revoked. You can export them. Restored access requires an explicit choice to resume them.'**
  String get sharingBlockedDescription;

  /// No description provided for @sharingAdvancedLogin.
  ///
  /// In en, this message translates to:
  /// **'Additional sign-in options'**
  String get sharingAdvancedLogin;

  /// No description provided for @sharingMoreDetails.
  ///
  /// In en, this message translates to:
  /// **'Record details'**
  String get sharingMoreDetails;

  /// No description provided for @sharingNoConflicts.
  ///
  /// In en, this message translates to:
  /// **'No changes need a decision.'**
  String get sharingNoConflicts;

  /// No description provided for @sharingRefreshMembers.
  ///
  /// In en, this message translates to:
  /// **'Refresh members'**
  String get sharingRefreshMembers;

  /// No description provided for @sharingDeletedConflict.
  ///
  /// In en, this message translates to:
  /// **'This record was deleted on the server. You can save your version in an export; accepting the server state does not restore it.'**
  String get sharingDeletedConflict;

  /// No description provided for @sharingRelatedConflict.
  ///
  /// In en, this message translates to:
  /// **'Related records have changed. First save your version, accept the server state, and review related records. You can then explicitly create a copy or choose deletion again.'**
  String get sharingRelatedConflict;

  /// No description provided for @sharingStaleEditor.
  ///
  /// In en, this message translates to:
  /// **'This record changed while you were editing it. Close the editor and open the latest version; you can copy your text first.'**
  String get sharingStaleEditor;

  /// No description provided for @sharingInvalidResponse.
  ///
  /// In en, this message translates to:
  /// **'The app could not process the data for this operation. Local changes remain on this device. Check for an app update; if the problem continues, contact support.'**
  String get sharingInvalidResponse;

  /// No description provided for @sharingRequestMismatch.
  ///
  /// In en, this message translates to:
  /// **'The server rejected a repeated request with different content. Save your changes in an export and review the state; do not blindly resend the request.'**
  String get sharingRequestMismatch;

  /// No description provided for @planningAssignees.
  ///
  /// In en, this message translates to:
  /// **'Assigned to'**
  String get planningAssignees;

  /// No description provided for @planningUnassigned.
  ///
  /// In en, this message translates to:
  /// **'Not assigned yet'**
  String get planningUnassigned;

  /// No description provided for @planningFormerMember.
  ///
  /// In en, this message translates to:
  /// **'Former member'**
  String get planningFormerMember;

  /// No description provided for @planningSchedule.
  ///
  /// In en, this message translates to:
  /// **'Planned schedule'**
  String get planningSchedule;

  /// No description provided for @planningStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get planningStart;

  /// No description provided for @planningEnd.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get planningEnd;

  /// No description provided for @planningDue.
  ///
  /// In en, this message translates to:
  /// **'Due'**
  String get planningDue;

  /// No description provided for @planningCreatedBy.
  ///
  /// In en, this message translates to:
  /// **'Created by'**
  String get planningCreatedBy;

  /// No description provided for @planningInvalidSchedule.
  ///
  /// In en, this message translates to:
  /// **'The end cannot be before the start.'**
  String get planningInvalidSchedule;

  /// No description provided for @planningSharedToday.
  ///
  /// In en, this message translates to:
  /// **'Today in this shared space'**
  String get planningSharedToday;

  /// No description provided for @planningTimeline.
  ///
  /// In en, this message translates to:
  /// **'Timeline'**
  String get planningTimeline;

  /// No description provided for @planningNoAgenda.
  ///
  /// In en, this message translates to:
  /// **'There are no shared scheduled items for this day.'**
  String get planningNoAgenda;

  /// No description provided for @planningNoTimeline.
  ///
  /// In en, this message translates to:
  /// **'Add a schedule to a task or project to see the timeline.'**
  String get planningNoTimeline;

  /// No description provided for @planningAllPeople.
  ///
  /// In en, this message translates to:
  /// **'Everyone'**
  String get planningAllPeople;

  /// No description provided for @planningNoTime.
  ///
  /// In en, this message translates to:
  /// **'No schedule'**
  String get planningNoTime;

  /// No description provided for @planningPreviousDay.
  ///
  /// In en, this message translates to:
  /// **'Previous day'**
  String get planningPreviousDay;

  /// No description provided for @planningNextDay.
  ///
  /// In en, this message translates to:
  /// **'Next day'**
  String get planningNextDay;

  /// No description provided for @financeMinorUnits.
  ///
  /// In en, this message translates to:
  /// **'minor units'**
  String get financeMinorUnits;

  /// No description provided for @financeUnspecifiedPerson.
  ///
  /// In en, this message translates to:
  /// **'Not specified'**
  String get financeUnspecifiedPerson;

  /// No description provided for @financeUnavailableAccount.
  ///
  /// In en, this message translates to:
  /// **'Account unavailable'**
  String get financeUnavailableAccount;

  /// No description provided for @financePosted.
  ///
  /// In en, this message translates to:
  /// **'Posted'**
  String get financePosted;

  /// No description provided for @financePlanned.
  ///
  /// In en, this message translates to:
  /// **'Planned'**
  String get financePlanned;

  /// No description provided for @financeAddTransfer.
  ///
  /// In en, this message translates to:
  /// **'Add transfer'**
  String get financeAddTransfer;

  /// No description provided for @financeTransfer.
  ///
  /// In en, this message translates to:
  /// **'Transfer'**
  String get financeTransfer;

  /// No description provided for @financeInternalTransfer.
  ///
  /// In en, this message translates to:
  /// **'Transfer between accounts'**
  String get financeInternalTransfer;

  /// No description provided for @financeAddAccount.
  ///
  /// In en, this message translates to:
  /// **'Add account'**
  String get financeAddAccount;

  /// No description provided for @financeNoAccounts.
  ///
  /// In en, this message translates to:
  /// **'Create the first financial account in this space.'**
  String get financeNoAccounts;

  /// No description provided for @financeAccounts.
  ///
  /// In en, this message translates to:
  /// **'Financial accounts'**
  String get financeAccounts;

  /// No description provided for @financeAccount.
  ///
  /// In en, this message translates to:
  /// **'Financial account'**
  String get financeAccount;

  /// No description provided for @financeAllAccounts.
  ///
  /// In en, this message translates to:
  /// **'All accounts'**
  String get financeAllAccounts;

  /// No description provided for @financePayerRecipient.
  ///
  /// In en, this message translates to:
  /// **'Payer / recipient'**
  String get financePayerRecipient;

  /// No description provided for @financeEnteredBy.
  ///
  /// In en, this message translates to:
  /// **'Entered by'**
  String get financeEnteredBy;

  /// No description provided for @financeStatus.
  ///
  /// In en, this message translates to:
  /// **'Entry status'**
  String get financeStatus;

  /// No description provided for @financeAllStatuses.
  ///
  /// In en, this message translates to:
  /// **'All statuses'**
  String get financeAllStatuses;

  /// No description provided for @financeNoMatchingEntries.
  ///
  /// In en, this message translates to:
  /// **'No entries match these filters.'**
  String get financeNoMatchingEntries;

  /// No description provided for @financeCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get financeCategory;

  /// No description provided for @financePayer.
  ///
  /// In en, this message translates to:
  /// **'Payer'**
  String get financePayer;

  /// No description provided for @financeRecipient.
  ///
  /// In en, this message translates to:
  /// **'Recipient'**
  String get financeRecipient;

  /// No description provided for @financeJointAccount.
  ///
  /// In en, this message translates to:
  /// **'Joint account'**
  String get financeJointAccount;

  /// No description provided for @financeAudit.
  ///
  /// In en, this message translates to:
  /// **'Change history'**
  String get financeAudit;

  /// No description provided for @financeScopeTotals.
  ///
  /// In en, this message translates to:
  /// **'Entire financial space'**
  String get financeScopeTotals;

  /// No description provided for @financeTransfersExcluded.
  ///
  /// In en, this message translates to:
  /// **'Totals include posted entries. Transfers between accounts are not new income or expenses. The filters below apply to the table.'**
  String get financeTransfersExcluded;

  /// No description provided for @financeSharedAccountsDescription.
  ///
  /// In en, this message translates to:
  /// **'These accounts are shared in this space. Private local accounts are not connected automatically.'**
  String get financeSharedAccountsDescription;

  /// No description provided for @financeDate.
  ///
  /// In en, this message translates to:
  /// **'Date and time'**
  String get financeDate;

  /// No description provided for @planningAllProjects.
  ///
  /// In en, this message translates to:
  /// **'All projects'**
  String get planningAllProjects;

  /// No description provided for @inboxDeviceReminder.
  ///
  /// In en, this message translates to:
  /// **'It is time for your reminder. Open the app for details.'**
  String get inboxDeviceReminder;

  /// No description provided for @inboxDeviceEventReminder.
  ///
  /// In en, this message translates to:
  /// **'Your event is approaching. Open the app for details.'**
  String get inboxDeviceEventReminder;

  /// No description provided for @inboxTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get inboxTitle;

  /// No description provided for @inboxForMe.
  ///
  /// In en, this message translates to:
  /// **'For me'**
  String get inboxForMe;

  /// No description provided for @inboxInSharedSpace.
  ///
  /// In en, this message translates to:
  /// **'In a shared space'**
  String get inboxInSharedSpace;

  /// No description provided for @inboxAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get inboxAll;

  /// No description provided for @inboxRead.
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get inboxRead;

  /// No description provided for @inboxUnread.
  ///
  /// In en, this message translates to:
  /// **'Unread'**
  String get inboxUnread;

  /// No description provided for @inboxPushDeviceDeliveryInactive.
  ///
  /// In en, this message translates to:
  /// **'These preferences apply to registered devices. Push delivery on this device is currently inactive.'**
  String get inboxPushDeviceDeliveryInactive;

  /// No description provided for @inboxMarkAllRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all as read'**
  String get inboxMarkAllRead;

  /// No description provided for @inboxMarkRead.
  ///
  /// In en, this message translates to:
  /// **'Mark as read'**
  String get inboxMarkRead;

  /// No description provided for @inboxMarkUnread.
  ///
  /// In en, this message translates to:
  /// **'Mark as unread'**
  String get inboxMarkUnread;

  /// No description provided for @inboxEmpty.
  ///
  /// In en, this message translates to:
  /// **'There are no notifications in this view yet.'**
  String get inboxEmpty;

  /// No description provided for @inboxSettings.
  ///
  /// In en, this message translates to:
  /// **'Notification settings'**
  String get inboxSettings;

  /// No description provided for @inboxDeviceSettings.
  ///
  /// In en, this message translates to:
  /// **'Reminders on this device'**
  String get inboxDeviceSettings;

  /// No description provided for @inboxDevicePrivacy.
  ///
  /// In en, this message translates to:
  /// **'System notifications show a generic reminder only. Open the app for details. Enabling applies to personal and accessible shared reminders on this device.'**
  String get inboxDevicePrivacy;

  /// No description provided for @inboxDeviceEnable.
  ///
  /// In en, this message translates to:
  /// **'Enable system reminders'**
  String get inboxDeviceEnable;

  /// No description provided for @inboxSound.
  ///
  /// In en, this message translates to:
  /// **'Sound'**
  String get inboxSound;

  /// No description provided for @inboxDeviceUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Timed system notifications are not supported here. The in-app notification center remains available.'**
  String get inboxDeviceUnsupported;

  /// No description provided for @inboxDeviceDenied.
  ///
  /// In en, this message translates to:
  /// **'System permission is not enabled. Change it in device settings and return to the app.'**
  String get inboxDeviceDenied;

  /// No description provided for @inboxDeviceGranted.
  ///
  /// In en, this message translates to:
  /// **'Device permission is enabled.'**
  String get inboxDeviceGranted;

  /// No description provided for @inboxDeviceUnknown.
  ///
  /// In en, this message translates to:
  /// **'System permission status has not been confirmed yet.'**
  String get inboxDeviceUnknown;

  /// No description provided for @inboxDeviceError.
  ///
  /// In en, this message translates to:
  /// **'System reminders could not be prepared. Check device permissions and try again; your data remains saved.'**
  String get inboxDeviceError;

  /// No description provided for @inboxDeviceInexact.
  ///
  /// In en, this message translates to:
  /// **'Android may deliver the notification later, especially in battery-saving mode.'**
  String get inboxDeviceInexact;

  /// No description provided for @inboxDeviceLimit.
  ///
  /// In en, this message translates to:
  /// **'{count} later reminders are waiting. The nearest 60 are scheduled; the list is replenished when the app opens or refreshes.'**
  String inboxDeviceLimit(int count);

  /// No description provided for @inboxDeviceScheduled.
  ///
  /// In en, this message translates to:
  /// **'Scheduled reminders: {count}.'**
  String inboxDeviceScheduled(int count);

  /// No description provided for @inboxDeleted.
  ///
  /// In en, this message translates to:
  /// **'The source record was deleted.'**
  String get inboxDeleted;

  /// No description provided for @inboxNeedsConnection.
  ///
  /// In en, this message translates to:
  /// **'A connection is needed to verify access and open this notification.'**
  String get inboxNeedsConnection;

  /// No description provided for @inboxWrongAccount.
  ///
  /// In en, this message translates to:
  /// **'This notification belongs to another account. Sign in with the correct account.'**
  String get inboxWrongAccount;

  /// No description provided for @inboxOfflineView.
  ///
  /// In en, this message translates to:
  /// **'Offline · last accessible copy. Current server permissions cannot be checked.'**
  String get inboxOfflineView;

  /// No description provided for @inboxPersonalReminders.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Reminder for {count} task} other{Reminders for {count} tasks}}'**
  String inboxPersonalReminders(int count);

  /// No description provided for @inboxTasksAssigned.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} task was assigned to you} other{{count} tasks were assigned to you}}'**
  String inboxTasksAssigned(int count);

  /// No description provided for @inboxTaskCreated.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} task was added} other{{count} tasks were added}}'**
  String inboxTaskCreated(int count);

  /// No description provided for @inboxEventCreated.
  ///
  /// In en, this message translates to:
  /// **'An event was added'**
  String get inboxEventCreated;

  /// No description provided for @inboxEventAssigned.
  ///
  /// In en, this message translates to:
  /// **'An event was assigned to you'**
  String get inboxEventAssigned;

  /// No description provided for @inboxShoppingListCreated.
  ///
  /// In en, this message translates to:
  /// **'A shopping list was added'**
  String get inboxShoppingListCreated;

  /// No description provided for @inboxShoppingItemsCreated.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} item was added} other{{count} items were added}}'**
  String inboxShoppingItemsCreated(int count);

  /// No description provided for @inboxRecordUpdated.
  ///
  /// In en, this message translates to:
  /// **'A record was updated'**
  String get inboxRecordUpdated;

  /// No description provided for @inboxRecordDeleted.
  ///
  /// In en, this message translates to:
  /// **'A record was deleted'**
  String get inboxRecordDeleted;

  /// No description provided for @inboxTaskCompleted.
  ///
  /// In en, this message translates to:
  /// **'A task was completed'**
  String get inboxTaskCompleted;

  /// No description provided for @inboxShoppingChecked.
  ///
  /// In en, this message translates to:
  /// **'An item was marked as bought'**
  String get inboxShoppingChecked;

  /// No description provided for @inboxFinanceChanged.
  ///
  /// In en, this message translates to:
  /// **'A shared finance change'**
  String get inboxFinanceChanged;

  /// No description provided for @inboxProjectChanged.
  ///
  /// In en, this message translates to:
  /// **'A project change'**
  String get inboxProjectChanged;

  /// No description provided for @inboxReminderDue.
  ///
  /// In en, this message translates to:
  /// **'It is time for a reminder'**
  String get inboxReminderDue;

  /// No description provided for @inboxSharedPreferencesUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This server does not support notification preferences yet.'**
  String get inboxSharedPreferencesUnavailable;

  /// No description provided for @planningFullDay.
  ///
  /// In en, this message translates to:
  /// **'Full shared day'**
  String get planningFullDay;

  /// No description provided for @sharingView.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get sharingView;

  /// No description provided for @financeAccountOverview.
  ///
  /// In en, this message translates to:
  /// **'Account overview'**
  String get financeAccountOverview;

  /// No description provided for @financeEditAccount.
  ///
  /// In en, this message translates to:
  /// **'Edit account'**
  String get financeEditAccount;

  /// No description provided for @financeOpeningBalance.
  ///
  /// In en, this message translates to:
  /// **'Opening balance'**
  String get financeOpeningBalance;

  /// No description provided for @financeDeleteAccountDescription.
  ///
  /// In en, this message translates to:
  /// **'You can delete an account when it has no linked entries or transfers.'**
  String get financeDeleteAccountDescription;

  /// No description provided for @financeEditEntry.
  ///
  /// In en, this message translates to:
  /// **'Edit financial entry'**
  String get financeEditEntry;

  /// No description provided for @financeAccountCurrencyAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount in selected account currency'**
  String get financeAccountCurrencyAmount;

  /// No description provided for @financeEditTransfer.
  ///
  /// In en, this message translates to:
  /// **'Edit transfer'**
  String get financeEditTransfer;

  /// No description provided for @financeTransferDescription.
  ///
  /// In en, this message translates to:
  /// **'A transfer moves funds between shared accounts in the same currency within this space. It does not count as income or expense.'**
  String get financeTransferDescription;

  /// No description provided for @financeFromAccount.
  ///
  /// In en, this message translates to:
  /// **'From account'**
  String get financeFromAccount;

  /// No description provided for @financeToAccount.
  ///
  /// In en, this message translates to:
  /// **'To account'**
  String get financeToAccount;

  /// No description provided for @financeInvalidTransfer.
  ///
  /// In en, this message translates to:
  /// **'Choose two different accounts in the same currency.'**
  String get financeInvalidTransfer;

  /// No description provided for @financeNoAudit.
  ///
  /// In en, this message translates to:
  /// **'No financial audit yet.'**
  String get financeNoAudit;

  /// No description provided for @financeRevision.
  ///
  /// In en, this message translates to:
  /// **'Revision'**
  String get financeRevision;

  /// No description provided for @financeBefore.
  ///
  /// In en, this message translates to:
  /// **'Before change'**
  String get financeBefore;

  /// No description provided for @financeAfter.
  ///
  /// In en, this message translates to:
  /// **'After change'**
  String get financeAfter;

  /// No description provided for @financeEnable.
  ///
  /// In en, this message translates to:
  /// **'Enable shared finances'**
  String get financeEnable;

  /// No description provided for @financeDisabled.
  ///
  /// In en, this message translates to:
  /// **'Finances are not enabled in this space yet.'**
  String get financeDisabled;

  /// No description provided for @financeNoAccess.
  ///
  /// In en, this message translates to:
  /// **'You do not have finance access in this space. The owner can grant viewing or editing rights.'**
  String get financeNoAccess;

  /// No description provided for @financePermissions.
  ///
  /// In en, this message translates to:
  /// **'Finance access'**
  String get financePermissions;

  /// No description provided for @financeGrantNone.
  ///
  /// In en, this message translates to:
  /// **'No access'**
  String get financeGrantNone;

  /// No description provided for @financeGrantRead.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get financeGrantRead;

  /// No description provided for @financeGrantWrite.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get financeGrantWrite;

  /// No description provided for @financeLoadingSnapshot.
  ///
  /// In en, this message translates to:
  /// **'Preparing the complete financial overview.'**
  String get financeLoadingSnapshot;

  /// No description provided for @financeUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This server does not support shared finances yet.'**
  String get financeUnsupported;

  /// No description provided for @financeDisable.
  ///
  /// In en, this message translates to:
  /// **'Disable finances'**
  String get financeDisable;

  /// No description provided for @financeDisableDescription.
  ///
  /// In en, this message translates to:
  /// **'Finances will be hidden from members. Records and my unsynced changes are retained.'**
  String get financeDisableDescription;

  /// No description provided for @financePending.
  ///
  /// In en, this message translates to:
  /// **'Financial changes are waiting to sync.'**
  String get financePending;

  /// No description provided for @financeBlocked.
  ///
  /// In en, this message translates to:
  /// **'Financial changes are blocked. Save a copy before resolving access.'**
  String get financeBlocked;

  /// No description provided for @financeConflicts.
  ///
  /// In en, this message translates to:
  /// **'Conflicting financial changes'**
  String get financeConflicts;

  /// No description provided for @inboxPreferencesDescription.
  ///
  /// In en, this message translates to:
  /// **'Preferences apply to the selected shared space and notification type. System reminders on this device are a separate setting.'**
  String get inboxPreferencesDescription;

  /// No description provided for @inboxChannelInApp.
  ///
  /// In en, this message translates to:
  /// **'In notification center'**
  String get inboxChannelInApp;

  /// No description provided for @inboxChannelSound.
  ///
  /// In en, this message translates to:
  /// **'Reminder sound'**
  String get inboxChannelSound;

  /// No description provided for @inboxChannelPush.
  ///
  /// In en, this message translates to:
  /// **'Remote system notifications'**
  String get inboxChannelPush;

  /// No description provided for @inboxChannelEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get inboxChannelEmail;

  /// No description provided for @inboxChannelUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This channel is unavailable on this server.'**
  String get inboxChannelUnavailable;

  /// No description provided for @inboxPreferencesUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This server does not support notification preferences yet.'**
  String get inboxPreferencesUnsupported;

  /// No description provided for @inboxCategoryTasks.
  ///
  /// In en, this message translates to:
  /// **'Tasks and plans'**
  String get inboxCategoryTasks;

  /// No description provided for @inboxCategoryShopping.
  ///
  /// In en, this message translates to:
  /// **'Shopping'**
  String get inboxCategoryShopping;

  /// No description provided for @inboxCategoryMembers.
  ///
  /// In en, this message translates to:
  /// **'Members'**
  String get inboxCategoryMembers;

  /// No description provided for @inboxCategoryReminders.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get inboxCategoryReminders;

  /// No description provided for @inboxCategoryFinance.
  ///
  /// In en, this message translates to:
  /// **'Finances'**
  String get inboxCategoryFinance;

  /// No description provided for @financeHolder.
  ///
  /// In en, this message translates to:
  /// **'Account holder'**
  String get financeHolder;

  /// No description provided for @inboxScope.
  ///
  /// In en, this message translates to:
  /// **'Shared space'**
  String get inboxScope;

  /// No description provided for @inboxCategoryEvents.
  ///
  /// In en, this message translates to:
  /// **'Events'**
  String get inboxCategoryEvents;

  /// No description provided for @inboxJoinedScope.
  ///
  /// In en, this message translates to:
  /// **'You joined the space'**
  String get inboxJoinedScope;

  /// No description provided for @financeUnsupportedCurrency.
  ///
  /// In en, this message translates to:
  /// **'Editing this currency is not supported yet. The amount remains preserved in minor units.'**
  String get financeUnsupportedCurrency;

  /// No description provided for @financeTotalBalance.
  ///
  /// In en, this message translates to:
  /// **'Total balance'**
  String get financeTotalBalance;

  /// No description provided for @inboxPushCategoriesNone.
  ///
  /// In en, this message translates to:
  /// **'No remote notification types are selected for “{space}”.'**
  String inboxPushCategoriesNone(String space);

  /// No description provided for @inboxPushCategoriesSelected.
  ///
  /// In en, this message translates to:
  /// **'Space “{space}”: {count, plural, one{1 remote notification type selected.} other{{count} remote notification types selected.}}'**
  String inboxPushCategoriesSelected(String space, int count);

  /// No description provided for @inboxPushCategoriesDescription.
  ///
  /// In en, this message translates to:
  /// **'Push notifications are enabled by default for all types in a space. You can turn individual types off below. Delivery to a device requires explicitly enabling and registering that device.'**
  String get inboxPushCategoriesDescription;

  /// No description provided for @remotePushRegistrationOnly.
  ///
  /// In en, this message translates to:
  /// **'Registration connects this device to your account. Push notifications are enabled by default; you can turn individual types off in the space notification settings.'**
  String get remotePushRegistrationOnly;

  /// No description provided for @remoteReminderTitle.
  ///
  /// In en, this message translates to:
  /// **'Remote reminder'**
  String get remoteReminderTitle;

  /// No description provided for @remoteReminderDescription.
  ///
  /// In en, this message translates to:
  /// **'This reminder is only for your account. The server saves it in your inbox; phone or email delivery depends on your settings and connection.'**
  String get remoteReminderDescription;

  /// No description provided for @remoteReminderRecipients.
  ///
  /// In en, this message translates to:
  /// **'Reminder recipients'**
  String get remoteReminderRecipients;

  /// No description provided for @remoteReminderRecipientsSelf.
  ///
  /// In en, this message translates to:
  /// **'Only you'**
  String get remoteReminderRecipientsSelf;

  /// No description provided for @remoteReminderRecipientsTaskAssignees.
  ///
  /// In en, this message translates to:
  /// **'You and assignees at reminder time'**
  String get remoteReminderRecipientsTaskAssignees;

  /// No description provided for @remoteReminderTaskRecipientsDescription.
  ///
  /// In en, this message translates to:
  /// **'You and whoever is assigned to the task at reminder time receive the reminder. If nobody is assigned, only you receive it. Phone or email delivery depends on each recipient’s settings.'**
  String get remoteReminderTaskRecipientsDescription;

  /// No description provided for @remoteReminderDate.
  ///
  /// In en, this message translates to:
  /// **'Reminder date'**
  String get remoteReminderDate;

  /// No description provided for @remoteReminderTime.
  ///
  /// In en, this message translates to:
  /// **'Reminder time'**
  String get remoteReminderTime;

  /// No description provided for @remoteReminderAdd.
  ///
  /// In en, this message translates to:
  /// **'Add remote reminder'**
  String get remoteReminderAdd;

  /// No description provided for @remoteReminderEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit remote reminder'**
  String get remoteReminderEdit;

  /// No description provided for @remoteReminderCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel reminder'**
  String get remoteReminderCancel;

  /// No description provided for @remoteReminderQueued.
  ///
  /// In en, this message translates to:
  /// **'Waiting for server confirmation. Delivery is not confirmed yet.'**
  String get remoteReminderQueued;

  /// No description provided for @remoteReminderScheduled.
  ///
  /// In en, this message translates to:
  /// **'The schedule is saved on the server.'**
  String get remoteReminderScheduled;

  /// No description provided for @remoteReminderDelivered.
  ///
  /// In en, this message translates to:
  /// **'The reminder was added to your inbox.'**
  String get remoteReminderDelivered;

  /// No description provided for @remoteReminderCancelled.
  ///
  /// In en, this message translates to:
  /// **'The reminder is cancelled.'**
  String get remoteReminderCancelled;

  /// No description provided for @remoteReminderBlocked.
  ///
  /// In en, this message translates to:
  /// **'The change was not accepted. Check your access and refresh the data.'**
  String get remoteReminderBlocked;

  /// No description provided for @remoteReminderFuture.
  ///
  /// In en, this message translates to:
  /// **'Choose a future time.'**
  String get remoteReminderFuture;

  /// No description provided for @remoteReminderUnavailable.
  ///
  /// In en, this message translates to:
  /// **'A remote reminder is unavailable for this record.'**
  String get remoteReminderUnavailable;

  /// No description provided for @remoteReminderSaved.
  ///
  /// In en, this message translates to:
  /// **'The reminder is saved on this device and waiting for the server.'**
  String get remoteReminderSaved;

  /// No description provided for @remoteReminderCancelQueued.
  ///
  /// In en, this message translates to:
  /// **'Cancellation is saved on this device and waiting for the server.'**
  String get remoteReminderCancelQueued;

  /// No description provided for @remotePushTitle.
  ///
  /// In en, this message translates to:
  /// **'Remote notifications on this device'**
  String get remotePushTitle;

  /// No description provided for @remotePushPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Notifications show generic text. Content opens only after checking the account and access.'**
  String get remotePushPrivacy;

  /// No description provided for @remotePushEnable.
  ///
  /// In en, this message translates to:
  /// **'Enable remote notifications'**
  String get remotePushEnable;

  /// No description provided for @remotePushUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Remote notifications are prepared for Android and iPhone. Use the inbox on this platform.'**
  String get remotePushUnsupported;

  /// No description provided for @remotePushUnconfigured.
  ///
  /// In en, this message translates to:
  /// **'This build has no Firebase configuration yet. The inbox and local reminders remain available.'**
  String get remotePushUnconfigured;

  /// No description provided for @remotePushInvalidConfiguration.
  ///
  /// In en, this message translates to:
  /// **'Notification configuration does not match this app. An updated installation is required.'**
  String get remotePushInvalidConfiguration;

  /// No description provided for @remotePushNeedsAccount.
  ///
  /// In en, this message translates to:
  /// **'Sign in to receive remote notifications. Personal use remains available without an account.'**
  String get remotePushNeedsAccount;

  /// No description provided for @remotePushDisabled.
  ///
  /// In en, this message translates to:
  /// **'Remote notifications on this device are disabled.'**
  String get remotePushDisabled;

  /// No description provided for @remotePushPreparing.
  ///
  /// In en, this message translates to:
  /// **'Preparing permission and device registration…'**
  String get remotePushPreparing;

  /// No description provided for @remotePushDenied.
  ///
  /// In en, this message translates to:
  /// **'Notifications are blocked by the system. Enable them in device settings and try again.'**
  String get remotePushDenied;

  /// No description provided for @remotePushWaitingApns.
  ///
  /// In en, this message translates to:
  /// **'Waiting for Apple to register this device. Check the connection and push-enabled signing.'**
  String get remotePushWaitingApns;

  /// No description provided for @remotePushRegistered.
  ///
  /// In en, this message translates to:
  /// **'This device is registered. Choose notification types for each shared space.'**
  String get remotePushRegistered;

  /// No description provided for @remotePushOffline.
  ///
  /// In en, this message translates to:
  /// **'Registration is waiting for a connection. App changes remain saved.'**
  String get remotePushOffline;

  /// No description provided for @remotePushServerUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The server has no compatible remote notification configuration. The inbox remains available.'**
  String get remotePushServerUnavailable;

  /// No description provided for @remotePushProjectMismatch.
  ///
  /// In en, this message translates to:
  /// **'The app and server use different Firebase projects. This device is not registered.'**
  String get remotePushProjectMismatch;

  /// No description provided for @remotePushCleanupRequired.
  ///
  /// In en, this message translates to:
  /// **'The previous device registration could not be removed. Retry before enabling another account.'**
  String get remotePushCleanupRequired;

  /// No description provided for @remotePushError.
  ///
  /// In en, this message translates to:
  /// **'Remote notifications could not be prepared. Retry; the inbox remains available.'**
  String get remotePushError;

  /// No description provided for @remotePushRetry.
  ///
  /// In en, this message translates to:
  /// **'Check notifications again'**
  String get remotePushRetry;

  /// No description provided for @remotePushLoginForOpen.
  ///
  /// In en, this message translates to:
  /// **'Sign in to the account that received this notification.'**
  String get remotePushLoginForOpen;

  /// No description provided for @setupTitle.
  ///
  /// In en, this message translates to:
  /// **'How would you like to start?'**
  String get setupTitle;

  /// No description provided for @setupIntro.
  ///
  /// In en, this message translates to:
  /// **'Choose how you want to use Jivie. You can change how you use the app in settings later.'**
  String get setupIntro;

  /// No description provided for @setupHint.
  ///
  /// In en, this message translates to:
  /// **'Your personal space already works without an account. Optionally connect your devices or create a shared home.'**
  String get setupHint;

  /// No description provided for @setupChoose.
  ///
  /// In en, this message translates to:
  /// **'Choose your starting point'**
  String get setupChoose;

  /// No description provided for @setupDeviceOnly.
  ///
  /// In en, this message translates to:
  /// **'Only on this device'**
  String get setupDeviceOnly;

  /// No description provided for @setupDeviceOnlyDescription.
  ///
  /// In en, this message translates to:
  /// **'No account or server. Protect your data with a backup.'**
  String get setupDeviceOnlyDescription;

  /// No description provided for @setupPrivateDevices.
  ///
  /// In en, this message translates to:
  /// **'Connect my devices'**
  String get setupPrivateDevices;

  /// No description provided for @setupPrivateDevicesDescription.
  ///
  /// In en, this message translates to:
  /// **'Private synchronization of my data. Enable upload separately after signing in.'**
  String get setupPrivateDevicesDescription;

  /// No description provided for @setupHousehold.
  ///
  /// In en, this message translates to:
  /// **'Shared home'**
  String get setupHousehold;

  /// No description provided for @setupHouseholdDescription.
  ///
  /// In en, this message translates to:
  /// **'Create a home and invite another person. Your personal space stays separate.'**
  String get setupHouseholdDescription;

  /// No description provided for @setupOpen.
  ///
  /// In en, this message translates to:
  /// **'Getting started'**
  String get setupOpen;

  /// No description provided for @inviteOpenTitle.
  ///
  /// In en, this message translates to:
  /// **'Open invitation'**
  String get inviteOpenTitle;

  /// No description provided for @inviteOpenWarning.
  ///
  /// In en, this message translates to:
  /// **'Check the server address. Invitations are not accepted automatically; preview it first.'**
  String get inviteOpenWarning;

  /// No description provided for @inviteOpenContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue to invitation'**
  String get inviteOpenContinue;

  /// No description provided for @inviteLinkInvalid.
  ///
  /// In en, this message translates to:
  /// **'This link is not a valid invitation. You can enter the server and code manually in the app.'**
  String get inviteLinkInvalid;

  /// No description provided for @accountFirstTitle.
  ///
  /// In en, this message translates to:
  /// **'First account with a code'**
  String get accountFirstTitle;

  /// No description provided for @accountFirstDescription.
  ///
  /// In en, this message translates to:
  /// **'The server operator provides a one-use setup code. This creates a regular user account. Once the first account exists, others join by invitation.'**
  String get accountFirstDescription;

  /// No description provided for @accountBootstrapCode.
  ///
  /// In en, this message translates to:
  /// **'Operator setup code'**
  String get accountBootstrapCode;

  /// No description provided for @accountCreate.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get accountCreate;

  /// No description provided for @accountCreatedSignedIn.
  ///
  /// In en, this message translates to:
  /// **'Your account is created. You are signed in as {username}.'**
  String accountCreatedSignedIn(String username);

  /// No description provided for @accountCreatedSignInRequired.
  ///
  /// In en, this message translates to:
  /// **'Account {username} is created, but sign-in could not be saved on this device. Sign in with this username and the password you chose. Do not use the setup code or invitation again.'**
  String accountCreatedSignInRequired(String username);

  /// No description provided for @accountEmailConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Your email address is verified.'**
  String get accountEmailConfirmed;

  /// No description provided for @accountSessionAutoRenew.
  ///
  /// In en, this message translates to:
  /// **'Sign-in on this device renews automatically while you use the app.'**
  String get accountSessionAutoRenew;

  /// No description provided for @accountPasswordRule.
  ///
  /// In en, this message translates to:
  /// **'Password must contain 12 to 72 bytes.'**
  String get accountPasswordRule;

  /// No description provided for @accountForgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password'**
  String get accountForgotPassword;

  /// No description provided for @accountResetRequestDescription.
  ///
  /// In en, this message translates to:
  /// **'A code is sent only to an already verified email address. For privacy, we do not reveal whether a username exists.'**
  String get accountResetRequestDescription;

  /// No description provided for @accountSendReset.
  ///
  /// In en, this message translates to:
  /// **'Request recovery code'**
  String get accountSendReset;

  /// No description provided for @accountResetGeneric.
  ///
  /// In en, this message translates to:
  /// **'If this account supports recovery, a code was sent to its verified address.'**
  String get accountResetGeneric;

  /// No description provided for @accountResetConfirm.
  ///
  /// In en, this message translates to:
  /// **'I have a recovery code'**
  String get accountResetConfirm;

  /// No description provided for @accountResetConfirmDescription.
  ///
  /// In en, this message translates to:
  /// **'Enter the received code and a new password. Two-factor accounts also require a TOTP code. Sign in again afterward; old device sessions are revoked.'**
  String get accountResetConfirmDescription;

  /// No description provided for @accountEmailCode.
  ///
  /// In en, this message translates to:
  /// **'Email code'**
  String get accountEmailCode;

  /// No description provided for @accountResetPassword.
  ///
  /// In en, this message translates to:
  /// **'Reset password'**
  String get accountResetPassword;

  /// No description provided for @accountResetDone.
  ///
  /// In en, this message translates to:
  /// **'Password reset. Sign in with the new password.'**
  String get accountResetDone;

  /// No description provided for @accountEmailTitle.
  ///
  /// In en, this message translates to:
  /// **'Email and account recovery'**
  String get accountEmailTitle;

  /// No description provided for @accountEmailNone.
  ///
  /// In en, this message translates to:
  /// **'No email address is set yet.'**
  String get accountEmailNone;

  /// No description provided for @accountEmailVerified.
  ///
  /// In en, this message translates to:
  /// **'Verified address'**
  String get accountEmailVerified;

  /// No description provided for @accountEmailUnverified.
  ///
  /// In en, this message translates to:
  /// **'Address is not verified yet'**
  String get accountEmailUnverified;

  /// No description provided for @accountEmailPending.
  ///
  /// In en, this message translates to:
  /// **'Awaiting verification'**
  String get accountEmailPending;

  /// No description provided for @accountEmailChange.
  ///
  /// In en, this message translates to:
  /// **'Set or change email'**
  String get accountEmailChange;

  /// No description provided for @accountEmailRequestDescription.
  ///
  /// In en, this message translates to:
  /// **'Confirm your password again and TOTP if required. Your current verified address stays active until you verify the new one.'**
  String get accountEmailRequestDescription;

  /// No description provided for @accountEmail.
  ///
  /// In en, this message translates to:
  /// **'Email address'**
  String get accountEmail;

  /// No description provided for @accountEmailSend.
  ///
  /// In en, this message translates to:
  /// **'Send verification code'**
  String get accountEmailSend;

  /// No description provided for @accountEmailConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm email code'**
  String get accountEmailConfirm;

  /// No description provided for @accountEmailSent.
  ///
  /// In en, this message translates to:
  /// **'A verification code was requested. Enter it after receiving the email.'**
  String get accountEmailSent;

  /// No description provided for @accountEmailUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The server has not configured account security email yet.'**
  String get accountEmailUnavailable;

  /// No description provided for @accountCodeInvalid.
  ///
  /// In en, this message translates to:
  /// **'The code is invalid, expired or already used. Request a new one.'**
  String get accountCodeInvalid;

  /// No description provided for @accountEnrollmentUnavailable.
  ///
  /// In en, this message translates to:
  /// **'First-account setup is no longer available here. Sign in or use an invitation.'**
  String get accountEnrollmentUnavailable;

  /// No description provided for @planningPhases.
  ///
  /// In en, this message translates to:
  /// **'Phases and milestones'**
  String get planningPhases;

  /// No description provided for @planningAddPhase.
  ///
  /// In en, this message translates to:
  /// **'Add phase'**
  String get planningAddPhase;

  /// No description provided for @planningPhaseTitle.
  ///
  /// In en, this message translates to:
  /// **'Phase name'**
  String get planningPhaseTitle;

  /// No description provided for @planningMilestone.
  ///
  /// In en, this message translates to:
  /// **'Milestone'**
  String get planningMilestone;

  /// No description provided for @planningRemovePhase.
  ///
  /// In en, this message translates to:
  /// **'Remove phase'**
  String get planningRemovePhase;

  /// No description provided for @planningNoPhase.
  ///
  /// In en, this message translates to:
  /// **'No phase'**
  String get planningNoPhase;

  /// No description provided for @planningEstimateMinutes.
  ///
  /// In en, this message translates to:
  /// **'Estimated work in minutes'**
  String get planningEstimateMinutes;

  /// No description provided for @planningAvailabilityMinutes.
  ///
  /// In en, this message translates to:
  /// **'Available minutes'**
  String get planningAvailabilityMinutes;

  /// No description provided for @planningAvailabilityPeriod.
  ///
  /// In en, this message translates to:
  /// **'Availability period'**
  String get planningAvailabilityPeriod;

  /// No description provided for @planningPerDay.
  ///
  /// In en, this message translates to:
  /// **'Per day'**
  String get planningPerDay;

  /// No description provided for @planningPerWeek.
  ///
  /// In en, this message translates to:
  /// **'Per week'**
  String get planningPerWeek;

  /// No description provided for @planningTimerStart.
  ///
  /// In en, this message translates to:
  /// **'Start timer'**
  String get planningTimerStart;

  /// No description provided for @planningTimerPause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get planningTimerPause;

  /// No description provided for @planningElapsed.
  ///
  /// In en, this message translates to:
  /// **'Elapsed time'**
  String get planningElapsed;

  /// No description provided for @planningRemaining.
  ///
  /// In en, this message translates to:
  /// **'Remaining time'**
  String get planningRemaining;

  /// No description provided for @planningEstimated.
  ///
  /// In en, this message translates to:
  /// **'Estimated time'**
  String get planningEstimated;

  /// No description provided for @planningCalendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar dates'**
  String get planningCalendar;

  /// No description provided for @taskCostTitle.
  ///
  /// In en, this message translates to:
  /// **'Task cost'**
  String get taskCostTitle;

  /// No description provided for @taskCostEnabled.
  ///
  /// In en, this message translates to:
  /// **'Add cost'**
  String get taskCostEnabled;

  /// No description provided for @taskCostPaid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get taskCostPaid;

  /// No description provided for @taskCostPlanned.
  ///
  /// In en, this message translates to:
  /// **'Planned'**
  String get taskCostPlanned;

  /// No description provided for @taskCostAccount.
  ///
  /// In en, this message translates to:
  /// **'Financial account'**
  String get taskCostAccount;

  /// No description provided for @taskCostUnassignedAccount.
  ///
  /// In en, this message translates to:
  /// **'No account selected'**
  String get taskCostUnassignedAccount;

  /// No description provided for @taskCostPayer.
  ///
  /// In en, this message translates to:
  /// **'Payer'**
  String get taskCostPayer;

  /// No description provided for @taskCostRecipient.
  ///
  /// In en, this message translates to:
  /// **'Recipient'**
  String get taskCostRecipient;

  /// No description provided for @taskCostNoDue.
  ///
  /// In en, this message translates to:
  /// **'Without a task due date, the cost has no planned date.'**
  String get taskCostNoDue;

  /// No description provided for @taskCostDetachHint.
  ///
  /// In en, this message translates to:
  /// **'Removing the link preserves the financial entry.'**
  String get taskCostDetachHint;

  /// No description provided for @spacePickerTitle.
  ///
  /// In en, this message translates to:
  /// **'Space'**
  String get spacePickerTitle;

  /// No description provided for @organizationTitle.
  ///
  /// In en, this message translates to:
  /// **'Organization'**
  String get organizationTitle;

  /// No description provided for @organizationProjects.
  ///
  /// In en, this message translates to:
  /// **'Organization projects'**
  String get organizationProjects;

  /// No description provided for @organizationCreateProject.
  ///
  /// In en, this message translates to:
  /// **'Add organization project'**
  String get organizationCreateProject;

  /// No description provided for @organizationAccessDescription.
  ///
  /// In en, this message translates to:
  /// **'A whole-space invitation includes all its content, finances and projects, including future projects. A project-only invitation includes only that project. Members can also edit, delete, invite others and manage members within their scope.'**
  String get organizationAccessDescription;

  /// No description provided for @peopleTitle.
  ///
  /// In en, this message translates to:
  /// **'People'**
  String get peopleTitle;

  /// No description provided for @peopleAdd.
  ///
  /// In en, this message translates to:
  /// **'Add person'**
  String get peopleAdd;

  /// No description provided for @peopleName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get peopleName;

  /// No description provided for @peopleNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get peopleNotes;

  /// No description provided for @peopleArchive.
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get peopleArchive;

  /// No description provided for @peopleRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get peopleRestore;

  /// No description provided for @peopleWithoutAccountDescription.
  ///
  /// In en, this message translates to:
  /// **'A person profile has no login or access rights.'**
  String get peopleWithoutAccountDescription;

  /// No description provided for @peopleEmpty.
  ///
  /// In en, this message translates to:
  /// **'Add people whose tasks you want to manage.'**
  String get peopleEmpty;

  /// No description provided for @peopleArchived.
  ///
  /// In en, this message translates to:
  /// **'Archived person'**
  String get peopleArchived;

  /// No description provided for @financePlanTitle.
  ///
  /// In en, this message translates to:
  /// **'Monthly plan'**
  String get financePlanTitle;

  /// No description provided for @financePlanWizard.
  ///
  /// In en, this message translates to:
  /// **'Set up a financial plan'**
  String get financePlanWizard;

  /// No description provided for @financePlanDescription.
  ///
  /// In en, this message translates to:
  /// **'Estimates stay expected until you confirm actual receipt or payment.'**
  String get financePlanDescription;

  /// No description provided for @financePlanLocal.
  ///
  /// In en, this message translates to:
  /// **'The plan is saved on this device and in portable backups.'**
  String get financePlanLocal;

  /// No description provided for @financePlanPrivate.
  ///
  /// In en, this message translates to:
  /// **'The plan is saved in your selected private space with sync enabled.'**
  String get financePlanPrivate;

  /// No description provided for @financePlanUpgrade.
  ///
  /// In en, this message translates to:
  /// **'Planning in a synced space requires the newer server finance contract.'**
  String get financePlanUpgrade;

  /// No description provided for @financePlanMonthEnd.
  ///
  /// In en, this message translates to:
  /// **'If the day does not exist in a month, its last day is used.'**
  String get financePlanMonthEnd;

  /// No description provided for @financePlanWeekend.
  ///
  /// In en, this message translates to:
  /// **'Weekend salary checks occur on Friday and Monday for the same income. Holidays are not adjusted automatically.'**
  String get financePlanWeekend;

  /// No description provided for @financePlanSalary.
  ///
  /// In en, this message translates to:
  /// **'When do you expect your monthly salary?'**
  String get financePlanSalary;

  /// No description provided for @financePlanNoSalary.
  ///
  /// In en, this message translates to:
  /// **'No regular salary'**
  String get financePlanNoSalary;

  /// No description provided for @financePlanLoan.
  ///
  /// In en, this message translates to:
  /// **'Do you have a loan?'**
  String get financePlanLoan;

  /// No description provided for @financePlanLoanPrincipal.
  ///
  /// In en, this message translates to:
  /// **'Total loan amount (optional)'**
  String get financePlanLoanPrincipal;

  /// No description provided for @financePlanInstallment.
  ///
  /// In en, this message translates to:
  /// **'Estimated monthly installment'**
  String get financePlanInstallment;

  /// No description provided for @financePlanCard.
  ///
  /// In en, this message translates to:
  /// **'Do you have a deferred payment card?'**
  String get financePlanCard;

  /// No description provided for @financePlanCardEstimate.
  ///
  /// In en, this message translates to:
  /// **'Estimated monthly settlement'**
  String get financePlanCardEstimate;

  /// No description provided for @financePlanOtherIncome.
  ///
  /// In en, this message translates to:
  /// **'Other monthly income'**
  String get financePlanOtherIncome;

  /// No description provided for @financePlanOtherExpenses.
  ///
  /// In en, this message translates to:
  /// **'Monthly expenses'**
  String get financePlanOtherExpenses;

  /// No description provided for @financePlanAddIncome.
  ///
  /// In en, this message translates to:
  /// **'Add income'**
  String get financePlanAddIncome;

  /// No description provided for @financePlanAddExpense.
  ///
  /// In en, this message translates to:
  /// **'Add expense'**
  String get financePlanAddExpense;

  /// No description provided for @financePlanEstimatedAmount.
  ///
  /// In en, this message translates to:
  /// **'Estimated amount'**
  String get financePlanEstimatedAmount;

  /// No description provided for @financePlanDay.
  ///
  /// In en, this message translates to:
  /// **'Day of month'**
  String get financePlanDay;

  /// No description provided for @financePlanFirstDate.
  ///
  /// In en, this message translates to:
  /// **'First expected date'**
  String get financePlanFirstDate;

  /// No description provided for @financePlanSalaryLabel.
  ///
  /// In en, this message translates to:
  /// **'Salary'**
  String get financePlanSalaryLabel;

  /// No description provided for @financePlanLoanLabel.
  ///
  /// In en, this message translates to:
  /// **'Loan installment'**
  String get financePlanLoanLabel;

  /// No description provided for @financePlanCardLabel.
  ///
  /// In en, this message translates to:
  /// **'Card settlement'**
  String get financePlanCardLabel;

  /// No description provided for @financePlanReview.
  ///
  /// In en, this message translates to:
  /// **'Review plan'**
  String get financePlanReview;

  /// No description provided for @financePlanSave.
  ///
  /// In en, this message translates to:
  /// **'Save plan'**
  String get financePlanSave;

  /// No description provided for @financePlanRules.
  ///
  /// In en, this message translates to:
  /// **'Monthly recurrences'**
  String get financePlanRules;

  /// No description provided for @financePlanAddRule.
  ///
  /// In en, this message translates to:
  /// **'Add monthly rule'**
  String get financePlanAddRule;

  /// No description provided for @financePlanEditRule.
  ///
  /// In en, this message translates to:
  /// **'Edit monthly rule'**
  String get financePlanEditRule;

  /// No description provided for @financePlanRuleActive.
  ///
  /// In en, this message translates to:
  /// **'Rule is active'**
  String get financePlanRuleActive;

  /// No description provided for @financePlanReminders.
  ///
  /// In en, this message translates to:
  /// **'Reminders for this plan'**
  String get financePlanReminders;

  /// No description provided for @financePlanReminderTime.
  ///
  /// In en, this message translates to:
  /// **'Reminder time'**
  String get financePlanReminderTime;

  /// No description provided for @financePlanReminderOptIn.
  ///
  /// In en, this message translates to:
  /// **'This does not enable phone permission. Enable device reminders in notification settings.'**
  String get financePlanReminderOptIn;

  /// No description provided for @financePlanSalaryQuestion.
  ///
  /// In en, this message translates to:
  /// **'Have you received your salary?'**
  String get financePlanSalaryQuestion;

  /// No description provided for @financePlanConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm actual amount'**
  String get financePlanConfirm;

  /// No description provided for @financePlanActualAmount.
  ///
  /// In en, this message translates to:
  /// **'Actual amount'**
  String get financePlanActualAmount;

  /// No description provided for @financePlanActualDate.
  ///
  /// In en, this message translates to:
  /// **'Receipt or payment date'**
  String get financePlanActualDate;

  /// No description provided for @financePlanConfirmed.
  ///
  /// In en, this message translates to:
  /// **'The actual amount is confirmed.'**
  String get financePlanConfirmed;

  /// No description provided for @financePlanForecast.
  ///
  /// In en, this message translates to:
  /// **'Forecast by date'**
  String get financePlanForecast;

  /// No description provided for @financePlanNetChange.
  ///
  /// In en, this message translates to:
  /// **'Expected net change'**
  String get financePlanNetChange;

  /// No description provided for @financePlanProjectedBalance.
  ///
  /// In en, this message translates to:
  /// **'Projected balance'**
  String get financePlanProjectedBalance;

  /// No description provided for @financePlanOpeningBalance.
  ///
  /// In en, this message translates to:
  /// **'Opening balance (optional)'**
  String get financePlanOpeningBalance;

  /// No description provided for @financePlanOpeningDate.
  ///
  /// In en, this message translates to:
  /// **'Opening balance at the start of day'**
  String get financePlanOpeningDate;

  /// No description provided for @financePlanNoOpening.
  ///
  /// In en, this message translates to:
  /// **'No opening balance is set; net change is shown.'**
  String get financePlanNoOpening;

  /// No description provided for @financePlanUndated.
  ///
  /// In en, this message translates to:
  /// **'Undated entries are excluded from the dated forecast.'**
  String get financePlanUndated;

  /// No description provided for @financePlanSymbolicAccount.
  ///
  /// In en, this message translates to:
  /// **'This is a named ledger account; it does not move money or connect to a bank.'**
  String get financePlanSymbolicAccount;

  /// No description provided for @financePlanEmpty.
  ///
  /// In en, this message translates to:
  /// **'No dated entries in the selected period.'**
  String get financePlanEmpty;

  /// No description provided for @financePlanRuleType.
  ///
  /// In en, this message translates to:
  /// **'Recurrence type'**
  String get financePlanRuleType;

  /// No description provided for @financePlanBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get financePlanBack;

  /// No description provided for @financePlanNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get financePlanNext;

  /// No description provided for @financePlanDateNeeded.
  ///
  /// In en, this message translates to:
  /// **'Choose a date.'**
  String get financePlanDateNeeded;

  /// No description provided for @financePlanNoItems.
  ///
  /// In en, this message translates to:
  /// **'No additional entries.'**
  String get financePlanNoItems;

  /// No description provided for @financePlanAccountName.
  ///
  /// In en, this message translates to:
  /// **'Financial account name'**
  String get financePlanAccountName;

  /// No description provided for @financePlanAccountArchived.
  ///
  /// In en, this message translates to:
  /// **'Archived account'**
  String get financePlanAccountArchived;

  /// No description provided for @financePlanReminderBody.
  ///
  /// In en, this message translates to:
  /// **'Have you received your salary? Open the expected income and confirm the actual amount.'**
  String get financePlanReminderBody;

  /// No description provided for @peopleTaskSubjects.
  ///
  /// In en, this message translates to:
  /// **'Who this task concerns'**
  String get peopleTaskSubjects;

  /// No description provided for @financePlanYes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get financePlanYes;

  /// No description provided for @financePlanNo.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get financePlanNo;

  /// No description provided for @financePlanRecordedChange.
  ///
  /// In en, this message translates to:
  /// **'Recorded net change'**
  String get financePlanRecordedChange;

  /// No description provided for @financePairedConflict.
  ///
  /// In en, this message translates to:
  /// **'Review the task and cost conflict in finances.'**
  String get financePairedConflict;

  /// No description provided for @deletionDetachOrganization.
  ///
  /// In en, this message translates to:
  /// **'Keep this project as an independent space when the organization is deleted. Its members and finances remain unchanged.'**
  String get deletionDetachOrganization;

  /// No description provided for @financePlanIncomeQuestion.
  ///
  /// In en, this message translates to:
  /// **'Have you received this income?'**
  String get financePlanIncomeQuestion;

  /// No description provided for @financePlanExpenseQuestion.
  ///
  /// In en, this message translates to:
  /// **'Has this obligation been paid?'**
  String get financePlanExpenseQuestion;

  /// No description provided for @financePlanIncomeReminderBody.
  ///
  /// In en, this message translates to:
  /// **'Have you received this income? Open the expected entry and confirm the actual amount.'**
  String get financePlanIncomeReminderBody;

  /// No description provided for @financePlanExpenseReminderBody.
  ///
  /// In en, this message translates to:
  /// **'Has this obligation been paid? Open the planned entry and confirm the actual amount.'**
  String get financePlanExpenseReminderBody;

  /// No description provided for @financePlanManageRule.
  ///
  /// In en, this message translates to:
  /// **'Manage a recurring entry through its monthly rule. Disabling the rule stops future entries and preserves confirmed history.'**
  String get financePlanManageRule;

  /// No description provided for @scopeArchivedProjects.
  ///
  /// In en, this message translates to:
  /// **'Archived projects'**
  String get scopeArchivedProjects;

  /// No description provided for @scopeArchivedDescription.
  ///
  /// In en, this message translates to:
  /// **'This project is archived. Data and financial history remain available according to your permissions; tasks do not contribute to the daily overview or reminders.'**
  String get scopeArchivedDescription;

  /// No description provided for @peopleCopyDescription.
  ///
  /// In en, this message translates to:
  /// **'Related person profiles (names and notes) will also be copied into the selected space.'**
  String get peopleCopyDescription;

  /// No description provided for @financePlanPrincipalOnlyLoan.
  ///
  /// In en, this message translates to:
  /// **'The total loan amount can only be entered for a loan installment.'**
  String get financePlanPrincipalOnlyLoan;

  /// No description provided for @financePlanOpeningUndated.
  ///
  /// In en, this message translates to:
  /// **'No reference date'**
  String get financePlanOpeningUndated;

  /// No description provided for @planningInvalidMinutes.
  ///
  /// In en, this message translates to:
  /// **'Enter a positive number of minutes, up to {max}.'**
  String planningInvalidMinutes(int max);

  /// No description provided for @taskCostSelectAccount.
  ///
  /// In en, this message translates to:
  /// **'Choose a financial account.'**
  String get taskCostSelectAccount;

  /// No description provided for @financeDuplicateOccurrence.
  ///
  /// In en, this message translates to:
  /// **'Another device already created the canonical entry for this month. Your local version is kept for comparison; the same income or expense is not counted twice.'**
  String get financeDuplicateOccurrence;

  /// No description provided for @financePairedTaskReview.
  ///
  /// In en, this message translates to:
  /// **'Linked task: these changes and the cost will be reviewed together.'**
  String get financePairedTaskReview;

  /// No description provided for @privateSyncTitle.
  ///
  /// In en, this message translates to:
  /// **'My devices'**
  String get privateSyncTitle;

  /// No description provided for @privateSyncDescription.
  ///
  /// In en, this message translates to:
  /// **'A private space for this account only. Other people cannot be invited.'**
  String get privateSyncDescription;

  /// No description provided for @privateSyncOff.
  ///
  /// In en, this message translates to:
  /// **'Personal data currently stays on this device. Signing in does not upload it automatically.'**
  String get privateSyncOff;

  /// No description provided for @privateSyncReview.
  ///
  /// In en, this message translates to:
  /// **'Review before enabling'**
  String get privateSyncReview;

  /// No description provided for @privateSyncEnable.
  ///
  /// In en, this message translates to:
  /// **'Enable private synchronization'**
  String get privateSyncEnable;

  /// No description provided for @privateSyncUploadWarning.
  ///
  /// In en, this message translates to:
  /// **'This uploads the reviewed personal records, including personal finances, to your account’s private space. Server synchronization is not a backup.'**
  String get privateSyncUploadWarning;

  /// No description provided for @privateSyncRemoteCount.
  ///
  /// In en, this message translates to:
  /// **'Existing records in private space'**
  String get privateSyncRemoteCount;

  /// No description provided for @privateSyncOn.
  ///
  /// In en, this message translates to:
  /// **'Private synchronization is enabled.'**
  String get privateSyncOn;

  /// No description provided for @privateSyncPaused.
  ///
  /// In en, this message translates to:
  /// **'Synchronization is paused. Local work remains saved.'**
  String get privateSyncPaused;

  /// No description provided for @privateSyncPause.
  ///
  /// In en, this message translates to:
  /// **'Pause synchronization'**
  String get privateSyncPause;

  /// No description provided for @privateSyncResume.
  ///
  /// In en, this message translates to:
  /// **'Resume synchronization'**
  String get privateSyncResume;

  /// No description provided for @privateSyncUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Private synchronization requires sign-in and a supported server.'**
  String get privateSyncUnavailable;

  /// No description provided for @privateSyncIssue.
  ///
  /// In en, this message translates to:
  /// **'Resolve incompatible or conflicting records before enabling. Personal data stays on this device.'**
  String get privateSyncIssue;

  /// No description provided for @backupTitle.
  ///
  /// In en, this message translates to:
  /// **'Encrypted backup'**
  String get backupTitle;

  /// No description provided for @backupDescription.
  ///
  /// In en, this message translates to:
  /// **'A password protects this copy of personal records, settings and authorized shared work. Credentials are excluded. This does not add encryption to the active database.'**
  String get backupDescription;

  /// No description provided for @backupCreate.
  ///
  /// In en, this message translates to:
  /// **'Create backup'**
  String get backupCreate;

  /// No description provided for @backupRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore backup'**
  String get backupRestore;

  /// No description provided for @backupPassword.
  ///
  /// In en, this message translates to:
  /// **'Backup password'**
  String get backupPassword;

  /// No description provided for @backupPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'The password is not saved. If you forget it, we cannot open the backup.'**
  String get backupPasswordHint;

  /// No description provided for @backupPasswordRule.
  ///
  /// In en, this message translates to:
  /// **'Use at least 12 characters and no more than 1024 UTF-8 bytes.'**
  String get backupPasswordRule;

  /// No description provided for @backupPrepare.
  ///
  /// In en, this message translates to:
  /// **'Prepare encrypted backup'**
  String get backupPrepare;

  /// No description provided for @backupPrepareFailed.
  ///
  /// In en, this message translates to:
  /// **'The encrypted backup could not be prepared from the data on this device.'**
  String get backupPrepareFailed;

  /// No description provided for @backupPick.
  ///
  /// In en, this message translates to:
  /// **'Choose encrypted backup'**
  String get backupPick;

  /// No description provided for @backupOpen.
  ///
  /// In en, this message translates to:
  /// **'Open and review backup'**
  String get backupOpen;

  /// No description provided for @backupReview.
  ///
  /// In en, this message translates to:
  /// **'Content review'**
  String get backupReview;

  /// No description provided for @backupSave.
  ///
  /// In en, this message translates to:
  /// **'Save backup file'**
  String get backupSave;

  /// No description provided for @backupSaved.
  ///
  /// In en, this message translates to:
  /// **'Backup file saved.'**
  String get backupSaved;

  /// No description provided for @backupCreatedAt.
  ///
  /// In en, this message translates to:
  /// **'Created'**
  String get backupCreatedAt;

  /// No description provided for @backupScopes.
  ///
  /// In en, this message translates to:
  /// **'Server spaces in backup'**
  String get backupScopes;

  /// No description provided for @backupPersonalContent.
  ///
  /// In en, this message translates to:
  /// **'Personal local records'**
  String get backupPersonalContent;

  /// No description provided for @backupLocalSpaces.
  ///
  /// In en, this message translates to:
  /// **'Other local spaces'**
  String get backupLocalSpaces;

  /// No description provided for @backupRetainedLocalSpaces.
  ///
  /// In en, this message translates to:
  /// **'Retained local originals of connected spaces'**
  String get backupRetainedLocalSpaces;

  /// No description provided for @backupRetainedLocalExplanation.
  ///
  /// In en, this message translates to:
  /// **'These are local records from before connection. They may overlap with downloaded records and are not additional shared content.'**
  String get backupRetainedLocalExplanation;

  /// No description provided for @backupStandaloneFinanceLimit.
  ///
  /// In en, this message translates to:
  /// **'When continuing locally without the server, some financial transfers and linked payments remain in the original encrypted backup; they are not activated as a complete local finance view.'**
  String get backupStandaloneFinanceLimit;

  /// No description provided for @backupDownloadedContent.
  ///
  /// In en, this message translates to:
  /// **'Downloaded server records'**
  String get backupDownloadedContent;

  /// No description provided for @backupPrivateSpaces.
  ///
  /// In en, this message translates to:
  /// **'Private personal spaces'**
  String get backupPrivateSpaces;

  /// No description provided for @backupSharedSpaces.
  ///
  /// In en, this message translates to:
  /// **'Shared spaces'**
  String get backupSharedSpaces;

  /// No description provided for @backupNoRecords.
  ///
  /// In en, this message translates to:
  /// **'Records'**
  String get backupNoRecords;

  /// No description provided for @backupLinkedPaymentContent.
  ///
  /// In en, this message translates to:
  /// **'Linked payment records'**
  String get backupLinkedPaymentContent;

  /// No description provided for @backupPaymentEvents.
  ///
  /// In en, this message translates to:
  /// **'Payments'**
  String get backupPaymentEvents;

  /// No description provided for @backupPaymentProjections.
  ///
  /// In en, this message translates to:
  /// **'Personal and household payment views'**
  String get backupPaymentProjections;

  /// No description provided for @backupPaymentCashMovements.
  ///
  /// In en, this message translates to:
  /// **'Reimbursement cash movements'**
  String get backupPaymentCashMovements;

  /// No description provided for @backupPendingPayments.
  ///
  /// In en, this message translates to:
  /// **'Of these, pending linked payments'**
  String get backupPendingPayments;

  /// No description provided for @backupBlockedOperations.
  ///
  /// In en, this message translates to:
  /// **'Of these, blocked or conflicting work'**
  String get backupBlockedOperations;

  /// No description provided for @backupDeletedRecords.
  ///
  /// In en, this message translates to:
  /// **'Retained record deletions'**
  String get backupDeletedRecords;

  /// No description provided for @backupScheduledReminders.
  ///
  /// In en, this message translates to:
  /// **'Server reminders'**
  String get backupScheduledReminders;

  /// No description provided for @backupFinanceTransfers.
  ///
  /// In en, this message translates to:
  /// **'Transfers between financial accounts'**
  String get backupFinanceTransfers;

  /// No description provided for @backupCountsExplanation.
  ///
  /// In en, this message translates to:
  /// **'Counts show the content stored in the backup. Downloaded records are initially kept separately after restoration; their count does not confirm activation or a complete finance view.'**
  String get backupCountsExplanation;

  /// No description provided for @backupPaymentCountsExplanation.
  ///
  /// In en, this message translates to:
  /// **'A payment and its personal or household views are separate records of the same event. Their counts do not represent additional expenses or income.'**
  String get backupPaymentCountsExplanation;

  /// No description provided for @backupPending.
  ///
  /// In en, this message translates to:
  /// **'Unsent operations in backup'**
  String get backupPending;

  /// No description provided for @backupCredentialsExcluded.
  ///
  /// In en, this message translates to:
  /// **'Passwords, device sessions and notification tokens are excluded.'**
  String get backupCredentialsExcluded;

  /// No description provided for @backupRemoteQuarantine.
  ///
  /// In en, this message translates to:
  /// **'Restored shared work stays protected and separate. After signing in to the matching account, review it and explicitly allow recovery; nothing is sent automatically.'**
  String get backupRemoteQuarantine;

  /// No description provided for @backupMerge.
  ///
  /// In en, this message translates to:
  /// **'Merge with personal records'**
  String get backupMerge;

  /// No description provided for @backupReplace.
  ///
  /// In en, this message translates to:
  /// **'Replace personal records'**
  String get backupReplace;

  /// No description provided for @backupMergeDescription.
  ///
  /// In en, this message translates to:
  /// **'Add missing personal records. Different content with the same ID rejects the entire merge.'**
  String get backupMergeDescription;

  /// No description provided for @backupReplaceDescription.
  ///
  /// In en, this message translates to:
  /// **'The backup replaces current personal records. Save a current backup first.'**
  String get backupReplaceDescription;

  /// No description provided for @backupRestoreConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm restore'**
  String get backupRestoreConfirm;

  /// No description provided for @backupRestored.
  ///
  /// In en, this message translates to:
  /// **'Backup restored. Shared work is not sent automatically.'**
  String get backupRestored;

  /// No description provided for @backupWrongPassword.
  ///
  /// In en, this message translates to:
  /// **'The password is incorrect or the backup is damaged. Data was not changed.'**
  String get backupWrongPassword;

  /// No description provided for @backupUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This backup version cannot be opened. Use a compatible app.'**
  String get backupUnsupported;

  /// No description provided for @backupChanged.
  ///
  /// In en, this message translates to:
  /// **'This preview is no longer current. Prepare the backup again or review the contents before restoring.'**
  String get backupChanged;

  /// No description provided for @backupRecoveryTitle.
  ///
  /// In en, this message translates to:
  /// **'Restored shared work'**
  String get backupRecoveryTitle;

  /// No description provided for @backupRecoveryReview.
  ///
  /// In en, this message translates to:
  /// **'Review restored work'**
  String get backupRecoveryReview;

  /// No description provided for @backupRecoveryResume.
  ///
  /// In en, this message translates to:
  /// **'Allow restored work to resume'**
  String get backupRecoveryResume;

  /// No description provided for @backupRecoveryBlocked.
  ///
  /// In en, this message translates to:
  /// **'This work requires the matching account and current access. The copy remains protected.'**
  String get backupRecoveryBlocked;

  /// No description provided for @backupRecoveryNone.
  ///
  /// In en, this message translates to:
  /// **'No restored shared-work packages.'**
  String get backupRecoveryNone;

  /// No description provided for @backupReadError.
  ///
  /// In en, this message translates to:
  /// **'The backup could not be opened or saved. Try again.'**
  String get backupReadError;

  /// No description provided for @backupShoppingItems.
  ///
  /// In en, this message translates to:
  /// **'Shopping items'**
  String get backupShoppingItems;

  /// No description provided for @backupOtherRecords.
  ///
  /// In en, this message translates to:
  /// **'Other records'**
  String get backupOtherRecords;

  /// No description provided for @backupSaveCancelled.
  ///
  /// In en, this message translates to:
  /// **'Saving cancelled. The file was not saved.'**
  String get backupSaveCancelled;

  /// No description provided for @backupDownloadStarted.
  ///
  /// In en, this message translates to:
  /// **'Backup download started. Check your browser downloads.'**
  String get backupDownloadStarted;

  /// No description provided for @backupSourceAccount.
  ///
  /// In en, this message translates to:
  /// **'Backup account'**
  String get backupSourceAccount;

  /// No description provided for @backupSourceServer.
  ///
  /// In en, this message translates to:
  /// **'Backup server'**
  String get backupSourceServer;

  /// No description provided for @backupLocalOnly.
  ///
  /// In en, this message translates to:
  /// **'Device only'**
  String get backupLocalOnly;

  /// No description provided for @backupAccountMatches.
  ///
  /// In en, this message translates to:
  /// **'Personal records can be restored locally. Resuming shared work checks the account and permissions again.'**
  String get backupAccountMatches;

  /// No description provided for @backupCompleteness.
  ///
  /// In en, this message translates to:
  /// **'The backup includes personal content, other local spaces, permitted downloaded records, financial records and unsynced work. Server data that has not been downloaded to this device is excluded. Reminder snoozes apply only on this device and are not included.'**
  String get backupCompleteness;

  /// No description provided for @backupTooLarge.
  ///
  /// In en, this message translates to:
  /// **'The backup is too large for a safe transfer. Your data was not changed.'**
  String get backupTooLarge;

  /// No description provided for @backupMergeConflict.
  ///
  /// In en, this message translates to:
  /// **'The backup contains different content with an existing ID. Merge was rejected; your data was not changed.'**
  String get backupMergeConflict;

  /// No description provided for @privateSyncLocalPending.
  ///
  /// In en, this message translates to:
  /// **'New local records are awaiting your review.'**
  String get privateSyncLocalPending;

  /// No description provided for @backupRecoveryReady.
  ///
  /// In en, this message translates to:
  /// **'Ready to review and resume'**
  String get backupRecoveryReady;

  /// No description provided for @backupLegacyJson.
  ///
  /// In en, this message translates to:
  /// **'Legacy unencrypted JSON export'**
  String get backupLegacyJson;

  /// No description provided for @backupIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Some cached spaces in this backup are incomplete. They need to sync again after restoration.'**
  String get backupIncomplete;

  /// No description provided for @backupArchiveReview.
  ///
  /// In en, this message translates to:
  /// **'Separate unlocked backup preview. These records do not enter the active account until you explicitly resume permitted work.'**
  String get backupArchiveReview;

  /// No description provided for @backupCached.
  ///
  /// In en, this message translates to:
  /// **'Cached record; no pending change'**
  String get backupCached;

  /// No description provided for @backupSettingsRetry.
  ///
  /// In en, this message translates to:
  /// **'Restored settings have not been applied yet. Your records are preserved; try again.'**
  String get backupSettingsRetry;

  /// No description provided for @privateFinanceIncomplete.
  ///
  /// In en, this message translates to:
  /// **'The private financial view has not fully downloaded. Visible records and pending changes are preserved; totals appear after a complete sync.'**
  String get privateFinanceIncomplete;

  /// No description provided for @guideTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Jivie'**
  String get guideTitle;

  /// No description provided for @guideOpen.
  ///
  /// In en, this message translates to:
  /// **'A quick guide to Jivie'**
  String get guideOpen;

  /// No description provided for @guideLocalTitle.
  ///
  /// In en, this message translates to:
  /// **'Start on your device'**
  String get guideLocalTitle;

  /// No description provided for @guideLocalBody.
  ///
  /// In en, this message translates to:
  /// **'Start with a task or event in your personal space. Create households and organizations without an account; select a household for shopping lists, gardens and people. Data stays on your device; explicitly enable connection and synchronization.'**
  String get guideLocalBody;

  /// No description provided for @guideTodayBody.
  ///
  /// In en, this message translates to:
  /// **'Pulse brings together today’s events, the next seven days and projects in progress. Tap an item to open it, or follow a link to your full calendar, tasks or projects.'**
  String get guideTodayBody;

  /// No description provided for @guidePlansBody.
  ///
  /// In en, this message translates to:
  /// **'Switch between Tasks, Calendar and Ideas in Planner. Write down an idea, sketch it or add a photo, then plan the next steps. The space selected at the top determines whose content you’re working with.'**
  String get guidePlansBody;

  /// No description provided for @guideShoppingBody.
  ///
  /// In en, this message translates to:
  /// **'A household has its own shopping lists, gardens and people. Add items and mark purchases. Existing personal lists and gardens remain available; choose a household before assigning them.'**
  String get guideShoppingBody;

  /// No description provided for @guideMoreBody.
  ///
  /// In en, this message translates to:
  /// **'More is home to your account, settings, backups and help. Manage members and invitations in Space settings. Local work doesn’t need an account; connecting and sharing content are always your choice.'**
  String get guideMoreBody;

  /// No description provided for @guideSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get guideSkip;

  /// No description provided for @guideBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get guideBack;

  /// No description provided for @guideNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get guideNext;

  /// No description provided for @guideDone.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get guideDone;

  /// No description provided for @guideProgress.
  ///
  /// In en, this message translates to:
  /// **'{step} of {total}'**
  String guideProgress(int step, int total);

  /// No description provided for @deletionAccountSettings.
  ///
  /// In en, this message translates to:
  /// **'Account settings'**
  String get deletionAccountSettings;

  /// No description provided for @deletionTitle.
  ///
  /// In en, this message translates to:
  /// **'Permanently delete account'**
  String get deletionTitle;

  /// No description provided for @deletionLocalOnly.
  ///
  /// In en, this message translates to:
  /// **'You are using local mode. There is no server account to delete. Local work stays on your device.'**
  String get deletionLocalOnly;

  /// No description provided for @deletionWarning.
  ///
  /// In en, this message translates to:
  /// **'Deletion affects the displayed account on this self-hosted server, including the same Kanboard account. It is permanent. Copies already obtained by other members cannot be recalled.'**
  String get deletionWarning;

  /// No description provided for @deletionPreview.
  ///
  /// In en, this message translates to:
  /// **'Review account deletion'**
  String get deletionPreview;

  /// No description provided for @deletionLocalConsequences.
  ///
  /// In en, this message translates to:
  /// **'Deletion also removes this account’s private SYNCED data, its local server copy, pending changes, reminders, sync binding and staged recovery work. Independent personal data in the local workspace remains. Synced data is not automatically copied back to local mode.'**
  String get deletionLocalConsequences;

  /// No description provided for @deletionExportLimit.
  ///
  /// In en, this message translates to:
  /// **'An encrypted .vsakdan backup is not a complete Kanboard or attachment archive. It cannot resume this account’s server work after deletion. To retain private synced personal records for standalone use, use the explicit JSON export below. Contact the administrator for a full Kanboard archive before deleting.'**
  String get deletionExportLimit;

  /// No description provided for @deletionImpact.
  ///
  /// In en, this message translates to:
  /// **'Server impact'**
  String get deletionImpact;

  /// No description provided for @deletionSharedRemains.
  ///
  /// In en, this message translates to:
  /// **'shared space remains'**
  String get deletionSharedRemains;

  /// No description provided for @deletionBlocked.
  ///
  /// In en, this message translates to:
  /// **'Resolve the requirements below before deletion, then review the impact again.'**
  String get deletionBlocked;

  /// No description provided for @deletionAcknowledge.
  ///
  /// In en, this message translates to:
  /// **'I understand the permanent deletion of this account, its synced data and the described effects on shared work.'**
  String get deletionAcknowledge;

  /// No description provided for @deletionTypeDelete.
  ///
  /// In en, this message translates to:
  /// **'Type DELETE to confirm'**
  String get deletionTypeDelete;

  /// No description provided for @deletionConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete permanently'**
  String get deletionConfirm;

  /// No description provided for @deletionUnknown.
  ///
  /// In en, this message translates to:
  /// **'Deletion is not confirmed. The connection was interrupted or the response was inconclusive. Check the status of this same request in Account settings; your password is not stored.'**
  String get deletionUnknown;

  /// No description provided for @deletionNotConfirmed.
  ///
  /// In en, this message translates to:
  /// **'The server has not confirmed deletion. The account may still be active. Retry with the same decisions and a fresh password/TOTP.'**
  String get deletionNotConfirmed;

  /// No description provided for @deletionSuccess.
  ///
  /// In en, this message translates to:
  /// **'The server confirmed deletion. You can continue in local mode.'**
  String get deletionSuccess;

  /// No description provided for @deletionCheckStatus.
  ///
  /// In en, this message translates to:
  /// **'Check deletion status'**
  String get deletionCheckStatus;

  /// No description provided for @deletionUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This server does not support account deletion in Jivie. Its administrator must enable deletion. Deletion cannot be confirmed offline.'**
  String get deletionUnavailable;

  /// No description provided for @deletionStale.
  ///
  /// In en, this message translates to:
  /// **'Data has changed. Review the impact again and confirm your decisions.'**
  String get deletionStale;

  /// No description provided for @deletionPersonalScopes.
  ///
  /// In en, this message translates to:
  /// **'Private spaces to delete'**
  String get deletionPersonalScopes;

  /// No description provided for @deletionPersonalRecords.
  ///
  /// In en, this message translates to:
  /// **'Private records to delete'**
  String get deletionPersonalRecords;

  /// No description provided for @deletionPersonalFinance.
  ///
  /// In en, this message translates to:
  /// **'Private finance records to delete'**
  String get deletionPersonalFinance;

  /// No description provided for @deletionMemberships.
  ///
  /// In en, this message translates to:
  /// **'Memberships to remove'**
  String get deletionMemberships;

  /// No description provided for @deletionDevices.
  ///
  /// In en, this message translates to:
  /// **'Devices and sessions to revoke'**
  String get deletionDevices;

  /// No description provided for @deletionPush.
  ///
  /// In en, this message translates to:
  /// **'Push registrations to remove'**
  String get deletionPush;

  /// No description provided for @deletionEmailTokens.
  ///
  /// In en, this message translates to:
  /// **'Email codes to revoke'**
  String get deletionEmailTokens;

  /// No description provided for @deletionRelatedData.
  ///
  /// In en, this message translates to:
  /// **'Related records to remove'**
  String get deletionRelatedData;

  /// No description provided for @deletionOwnedScopes.
  ///
  /// In en, this message translates to:
  /// **'Choose a new owner for the shared space'**
  String get deletionOwnedScopes;

  /// No description provided for @deletionLastAdmin.
  ///
  /// In en, this message translates to:
  /// **'Assign another Kanboard administrator first'**
  String get deletionLastAdmin;

  /// No description provided for @deletionContributions.
  ///
  /// In en, this message translates to:
  /// **'Resolve your contributions and their shared references'**
  String get deletionContributions;

  /// No description provided for @deletionStructure.
  ///
  /// In en, this message translates to:
  /// **'Keep only a generic structure for other members’ records. The original name and owner are removed; a finance account retains its currency and opening balance. My entries are deleted and shared totals may change.'**
  String get deletionStructure;

  /// No description provided for @deletionSharedRecordsDeleted.
  ///
  /// In en, this message translates to:
  /// **'Own shared records to delete'**
  String get deletionSharedRecordsDeleted;

  /// No description provided for @deletionSharedRecordsUpdated.
  ///
  /// In en, this message translates to:
  /// **'Shared records to detach'**
  String get deletionSharedRecordsUpdated;

  /// No description provided for @deletionSharedFinanceDeleted.
  ///
  /// In en, this message translates to:
  /// **'Own shared finance records to delete'**
  String get deletionSharedFinanceDeleted;

  /// No description provided for @deletionSharedFinanceUpdated.
  ///
  /// In en, this message translates to:
  /// **'Shared finance records to detach'**
  String get deletionSharedFinanceUpdated;

  /// No description provided for @deletionLegacyTasks.
  ///
  /// In en, this message translates to:
  /// **'Own Kanboard tasks to delete'**
  String get deletionLegacyTasks;

  /// No description provided for @deletionLegacyComments.
  ///
  /// In en, this message translates to:
  /// **'Own Kanboard comments to delete'**
  String get deletionLegacyComments;

  /// No description provided for @deletionLegacyFiles.
  ///
  /// In en, this message translates to:
  /// **'Own Kanboard attachments to delete'**
  String get deletionLegacyFiles;

  /// No description provided for @deletionAssignedTasks.
  ///
  /// In en, this message translates to:
  /// **'Kanboard tasks to unassign'**
  String get deletionAssignedTasks;

  /// No description provided for @deletionAssignedSubtasks.
  ///
  /// In en, this message translates to:
  /// **'Kanboard subtasks to unassign'**
  String get deletionAssignedSubtasks;

  /// No description provided for @deletionLegacyPrivate.
  ///
  /// In en, this message translates to:
  /// **'Resolve the private Kanboard project first'**
  String get deletionLegacyPrivate;

  /// No description provided for @deletionServerCleanup.
  ///
  /// In en, this message translates to:
  /// **'The account and database records have been removed. The server is still deleting attachments; check status until completion is confirmed.'**
  String get deletionServerCleanup;

  /// No description provided for @deletionRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry the same request'**
  String get deletionRetry;

  /// No description provided for @deletionRetryReview.
  ///
  /// In en, this message translates to:
  /// **'This retry uses the same decisions and the same preview below. Enter your password and TOTP again. If the preview is stale, the server rejects deletion and requires a new review.'**
  String get deletionRetryReview;

  /// No description provided for @deletionDeleteOwnedScope.
  ///
  /// In en, this message translates to:
  /// **'Permanently delete this space and its content too'**
  String get deletionDeleteOwnedScope;

  /// No description provided for @deletionUnnamedStructure.
  ///
  /// In en, this message translates to:
  /// **'Shared structure without permission to view details'**
  String get deletionUnnamedStructure;

  /// No description provided for @deletionRetainedEdits.
  ///
  /// In en, this message translates to:
  /// **'Server records created by your account are deleted. Records created by others remain, including your edits to their content. Your identity references are removed; individual field edits cannot be separated by author.'**
  String get deletionRetainedEdits;

  /// No description provided for @jiviePrivacyLink.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get jiviePrivacyLink;

  /// No description provided for @jivieHelpLink.
  ///
  /// In en, this message translates to:
  /// **'Help and support'**
  String get jivieHelpLink;

  /// No description provided for @jivieDeletionLink.
  ///
  /// In en, this message translates to:
  /// **'Account deletion website'**
  String get jivieDeletionLink;

  /// No description provided for @jivieLinkFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open the link.'**
  String get jivieLinkFailed;

  /// No description provided for @deletionSpaceDeleted.
  ///
  /// In en, this message translates to:
  /// **'This shared space and its content will be permanently deleted.'**
  String get deletionSpaceDeleted;

  /// No description provided for @deletionCancelPending.
  ///
  /// In en, this message translates to:
  /// **'Cancel pending request'**
  String get deletionCancelPending;

  /// No description provided for @deletionCancelled.
  ///
  /// In en, this message translates to:
  /// **'The server confirmed cancellation. This request can no longer delete the account. Review the impact again to delete it.'**
  String get deletionCancelled;

  /// No description provided for @deletionLegacyLocal.
  ///
  /// In en, this message translates to:
  /// **'Locally stored data from earlier application versions remain on this device. This action does not remove them.'**
  String get deletionLegacyLocal;

  /// No description provided for @deletionPersonalExport.
  ///
  /// In en, this message translates to:
  /// **'Export personal data for local recovery'**
  String get deletionPersonalExport;

  /// No description provided for @deletionJsonWarning.
  ///
  /// In en, this message translates to:
  /// **'This standalone copy contains currently accessible personal records, including private synced records. JSON is not encrypted; save it securely. It contains no shared work, sessions or sync bindings. After deletion, explicitly import it in local mode through Settings. Do not upload recovered data to another account without your explicit choice.'**
  String get deletionJsonWarning;

  /// No description provided for @gardenTitle.
  ///
  /// In en, this message translates to:
  /// **'Garden'**
  String get gardenTitle;

  /// No description provided for @gardenIntro.
  ///
  /// In en, this message translates to:
  /// **'Keep planting notes and arrange beds, plants or other areas by hand.'**
  String get gardenIntro;

  /// No description provided for @gardenLocalOnly.
  ///
  /// In en, this message translates to:
  /// **'On this device · no sync or sharing'**
  String get gardenLocalOnly;

  /// No description provided for @gardenNew.
  ///
  /// In en, this message translates to:
  /// **'New garden'**
  String get gardenNew;

  /// No description provided for @gardenName.
  ///
  /// In en, this message translates to:
  /// **'Garden name'**
  String get gardenName;

  /// No description provided for @gardenNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a garden name.'**
  String get gardenNameRequired;

  /// No description provided for @gardenEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your first garden'**
  String get gardenEmptyTitle;

  /// No description provided for @gardenEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Name your garden, add notes and draw its layout. You can edit everything without an account or connection.'**
  String get gardenEmptyBody;

  /// No description provided for @gardenLayout.
  ///
  /// In en, this message translates to:
  /// **'Layout'**
  String get gardenLayout;

  /// No description provided for @gardenSelectTool.
  ///
  /// In en, this message translates to:
  /// **'Select / move'**
  String get gardenSelectTool;

  /// No description provided for @gardenDrawTool.
  ///
  /// In en, this message translates to:
  /// **'Draw area'**
  String get gardenDrawTool;

  /// No description provided for @gardenUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo layout change'**
  String get gardenUndo;

  /// No description provided for @gardenDrawHelp.
  ///
  /// In en, this message translates to:
  /// **'Drag from one corner to another to draw a rectangular area.'**
  String get gardenDrawHelp;

  /// No description provided for @gardenSelectHelp.
  ///
  /// In en, this message translates to:
  /// **'Tap a bed to select it. Drag it to move or drag a corner handle to resize. The form remains available in the list.'**
  String get gardenSelectHelp;

  /// No description provided for @gardenCanvasDescription.
  ///
  /// In en, this message translates to:
  /// **'Garden layout sketch. Areas can also be edited in the list.'**
  String get gardenCanvasDescription;

  /// No description provided for @gardenSketchDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'This is a layout sketch, without a physical scale or real distances. Confirm your changes with Save.'**
  String get gardenSketchDisclaimer;

  /// No description provided for @gardenAreas.
  ///
  /// In en, this message translates to:
  /// **'Areas'**
  String get gardenAreas;

  /// No description provided for @gardenAreaListHelp.
  ///
  /// In en, this message translates to:
  /// **'You can also add and edit areas using a form, without drawing.'**
  String get gardenAreaListHelp;

  /// No description provided for @gardenAddArea.
  ///
  /// In en, this message translates to:
  /// **'Add area'**
  String get gardenAddArea;

  /// No description provided for @gardenNoAreas.
  ///
  /// In en, this message translates to:
  /// **'No areas yet. Draw the first one or add it using the form.'**
  String get gardenNoAreas;

  /// No description provided for @gardenEditArea.
  ///
  /// In en, this message translates to:
  /// **'Edit area'**
  String get gardenEditArea;

  /// No description provided for @gardenAreaLabel.
  ///
  /// In en, this message translates to:
  /// **'What goes here?'**
  String get gardenAreaLabel;

  /// No description provided for @gardenLabelRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter an area label.'**
  String get gardenLabelRequired;

  /// No description provided for @gardenPositionX.
  ///
  /// In en, this message translates to:
  /// **'From left'**
  String get gardenPositionX;

  /// No description provided for @gardenPositionY.
  ///
  /// In en, this message translates to:
  /// **'From top'**
  String get gardenPositionY;

  /// No description provided for @gardenWidth.
  ///
  /// In en, this message translates to:
  /// **'Width'**
  String get gardenWidth;

  /// No description provided for @gardenHeight.
  ///
  /// In en, this message translates to:
  /// **'Height'**
  String get gardenHeight;

  /// No description provided for @gardenGeometryHelp.
  ///
  /// In en, this message translates to:
  /// **'Position and size are percentages of the whole sketch.'**
  String get gardenGeometryHelp;

  /// No description provided for @gardenNumberError.
  ///
  /// In en, this message translates to:
  /// **'Enter 0–100; size must be greater than 0.'**
  String get gardenNumberError;

  /// No description provided for @gardenGeometryError.
  ///
  /// In en, this message translates to:
  /// **'The whole area must stay inside the sketch. Reduce its size or adjust its position.'**
  String get gardenGeometryError;

  /// No description provided for @gardenUnsavedTitle.
  ///
  /// In en, this message translates to:
  /// **'Unsaved changes'**
  String get gardenUnsavedTitle;

  /// No description provided for @gardenUnsavedBody.
  ///
  /// In en, this message translates to:
  /// **'Your garden changes have not been saved. Leaving the editor discards them.'**
  String get gardenUnsavedBody;

  /// No description provided for @gardenKeepEditing.
  ///
  /// In en, this message translates to:
  /// **'Keep editing'**
  String get gardenKeepEditing;

  /// No description provided for @gardenDiscard.
  ///
  /// In en, this message translates to:
  /// **'Discard changes'**
  String get gardenDiscard;

  /// No description provided for @gardenSaveError.
  ///
  /// In en, this message translates to:
  /// **'Could not save changes. Your draft is still open. Try again; if the saved garden changed, reopen it.'**
  String get gardenSaveError;

  /// No description provided for @gardenEditConflict.
  ///
  /// In en, this message translates to:
  /// **'The garden changed while you were editing it. Saving is blocked to preserve the newer version. Your changes are still in the open editor.'**
  String get gardenEditConflict;

  /// No description provided for @gardenDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete garden?'**
  String get gardenDeleteTitle;

  /// No description provided for @gardenDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'The garden “{name}”, its notes and all areas will be deleted from this device.'**
  String gardenDeleteBody(String name);

  /// No description provided for @gardenDefaultArea.
  ///
  /// In en, this message translates to:
  /// **'Area {number}'**
  String gardenDefaultArea(int number);

  /// No description provided for @gardenAreaCount.
  ///
  /// In en, this message translates to:
  /// **'{count} areas'**
  String gardenAreaCount(int count);

  /// No description provided for @financePlanPendingEntries.
  ///
  /// In en, this message translates to:
  /// **'Unconfirmed entries'**
  String get financePlanPendingEntries;

  /// No description provided for @financePlanPendingDescription.
  ///
  /// In en, this message translates to:
  /// **'All expected income and expenses, including undated entries and entries beyond the forecast. Open an entry to confirm the actual amount.'**
  String get financePlanPendingDescription;

  /// No description provided for @financePlanUndatedEntry.
  ///
  /// In en, this message translates to:
  /// **'No date set'**
  String get financePlanUndatedEntry;

  /// No description provided for @financePlanForecastPeriod.
  ///
  /// In en, this message translates to:
  /// **'Dated entries through {date}, showing the closing total for each day.'**
  String financePlanForecastPeriod(String date);

  /// No description provided for @organizerMenuOpen.
  ///
  /// In en, this message translates to:
  /// **'Open menu'**
  String get organizerMenuOpen;

  /// No description provided for @organizerMenuClose.
  ///
  /// In en, this message translates to:
  /// **'Close menu'**
  String get organizerMenuClose;

  /// No description provided for @planningCapacityTitle.
  ///
  /// In en, this message translates to:
  /// **'Approximate duration'**
  String get planningCapacityTitle;

  /// No description provided for @planningCapacityRule.
  ///
  /// In en, this message translates to:
  /// **'We use remaining estimated work and assume tasks are done in sequence. A task uses its own availability, otherwise the project’s; tasks share project capacity. Weekly capacity is averaged over seven days. This is an approximate amount of time, not a promised date; weekends and actual working days are not scheduled.'**
  String get planningCapacityRule;

  /// No description provided for @planningCapacityDuration.
  ///
  /// In en, this message translates to:
  /// **'Approximate duration in days: {days}'**
  String planningCapacityDuration(String days);

  /// No description provided for @planningCapacityMissingEstimates.
  ///
  /// In en, this message translates to:
  /// **'Open tasks without an effort estimate: {count}.'**
  String planningCapacityMissingEstimates(int count);

  /// No description provided for @planningCapacityMissingAvailability.
  ///
  /// In en, this message translates to:
  /// **'Open tasks without daily or weekly availability: {count}.'**
  String planningCapacityMissingAvailability(int count);

  /// No description provided for @planningCapacityNoTasks.
  ///
  /// In en, this message translates to:
  /// **'No tasks to estimate duration.'**
  String get planningCapacityNoTasks;

  /// No description provided for @planningCapacityComplete.
  ///
  /// In en, this message translates to:
  /// **'All tasks are complete.'**
  String get planningCapacityComplete;

  /// No description provided for @organizationProjectPreview.
  ///
  /// In en, this message translates to:
  /// **'Organization: {name}'**
  String organizationProjectPreview(String name);

  /// No description provided for @organizationProjectInitialVisibility.
  ///
  /// In en, this message translates to:
  /// **'Initially only the creator can access this project. Other organization members and external collaborators gain access only through an explicit project invitation.'**
  String get organizationProjectInitialVisibility;

  /// No description provided for @organizationProjectCreated.
  ///
  /// In en, this message translates to:
  /// **'Project created. You can now invite collaborators or open the project.'**
  String get organizationProjectCreated;

  /// No description provided for @organizationProjectOpen.
  ///
  /// In en, this message translates to:
  /// **'Open project'**
  String get organizationProjectOpen;

  /// No description provided for @reminderSnooze.
  ///
  /// In en, this message translates to:
  /// **'Snooze reminder'**
  String get reminderSnooze;

  /// No description provided for @reminderSnooze15Minutes.
  ///
  /// In en, this message translates to:
  /// **'In 15 minutes'**
  String get reminderSnooze15Minutes;

  /// No description provided for @reminderSnooze1Hour.
  ///
  /// In en, this message translates to:
  /// **'In one hour'**
  String get reminderSnooze1Hour;

  /// No description provided for @reminderSnoozeTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow at this time'**
  String get reminderSnoozeTomorrow;

  /// No description provided for @reminderSnoozeChooseTime.
  ///
  /// In en, this message translates to:
  /// **'Choose date and time'**
  String get reminderSnoozeChooseTime;

  /// No description provided for @reminderSnoozeSaved.
  ///
  /// In en, this message translates to:
  /// **'Reminder snoozed.'**
  String get reminderSnoozeSaved;

  /// No description provided for @reminderSnoozeFutureRequired.
  ///
  /// In en, this message translates to:
  /// **'Choose a future time.'**
  String get reminderSnoozeFutureRequired;

  /// No description provided for @financeSourceTask.
  ///
  /// In en, this message translates to:
  /// **'Linked task: {title}'**
  String financeSourceTask(String title);

  /// No description provided for @financeSourceProject.
  ///
  /// In en, this message translates to:
  /// **'Project: {title}'**
  String financeSourceProject(String title);

  /// No description provided for @financeSourceUnlinked.
  ///
  /// In en, this message translates to:
  /// **'No linked task'**
  String get financeSourceUnlinked;

  /// No description provided for @financeSourceUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The linked task is no longer available.'**
  String get financeSourceUnavailable;

  /// No description provided for @financeAccountUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The financial account is no longer available.'**
  String get financeAccountUnavailable;

  /// No description provided for @financeNoFilterResults.
  ///
  /// In en, this message translates to:
  /// **'No entries for the selected account.'**
  String get financeNoFilterResults;

  /// No description provided for @reminderSnoozeDeviceOnly.
  ///
  /// In en, this message translates to:
  /// **'Snoozing applies on this device. The task or payment due date stays the same.'**
  String get reminderSnoozeDeviceOnly;

  /// No description provided for @guideMenuTitle.
  ///
  /// In en, this message translates to:
  /// **'Menu and settings'**
  String get guideMenuTitle;

  /// No description provided for @spacePickerCreateAction.
  ///
  /// In en, this message translates to:
  /// **'New space'**
  String get spacePickerCreateAction;

  /// No description provided for @spacePickerNewSpace.
  ///
  /// In en, this message translates to:
  /// **'+ New space'**
  String get spacePickerNewSpace;

  /// No description provided for @spacePickerSharedProject.
  ///
  /// In en, this message translates to:
  /// **'Shared project'**
  String get spacePickerSharedProject;

  /// No description provided for @gardenSeason.
  ///
  /// In en, this message translates to:
  /// **'Season'**
  String get gardenSeason;

  /// No description provided for @gardenNewSeason.
  ///
  /// In en, this message translates to:
  /// **'New season'**
  String get gardenNewSeason;

  /// No description provided for @gardenNoSeasons.
  ///
  /// In en, this message translates to:
  /// **'Start with a new season. Your existing bed layout is preserved.'**
  String get gardenNoSeasons;

  /// No description provided for @gardenSeasonYear.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get gardenSeasonYear;

  /// No description provided for @gardenSeasonYearError.
  ///
  /// In en, this message translates to:
  /// **'Enter a new year between 1900 and 9999.'**
  String get gardenSeasonYearError;

  /// No description provided for @gardenSeasonEmpty.
  ///
  /// In en, this message translates to:
  /// **'Empty season'**
  String get gardenSeasonEmpty;

  /// No description provided for @gardenSeasonCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy crops from season'**
  String get gardenSeasonCopy;

  /// No description provided for @gardenSeasonCopyHelp.
  ///
  /// In en, this message translates to:
  /// **'Copied crops form a new plan with new entries and no dates. Actual plantings and history in the source season are preserved.'**
  String get gardenSeasonCopyHelp;

  /// No description provided for @gardenSharedGeometry.
  ///
  /// In en, this message translates to:
  /// **'The bed layout is shared across seasons. Moving or resizing a bed applies to every year; crops and dates belong to individual seasons.'**
  String get gardenSharedGeometry;

  /// No description provided for @gardenPanTool.
  ///
  /// In en, this message translates to:
  /// **'Pan / zoom'**
  String get gardenPanTool;

  /// No description provided for @gardenPanHelp.
  ///
  /// In en, this message translates to:
  /// **'Drag to pan and pinch or use the buttons to zoom. Choose Select / move to edit beds.'**
  String get gardenPanHelp;

  /// No description provided for @gardenZoomIn.
  ///
  /// In en, this message translates to:
  /// **'Zoom in'**
  String get gardenZoomIn;

  /// No description provided for @gardenZoomOut.
  ///
  /// In en, this message translates to:
  /// **'Zoom out'**
  String get gardenZoomOut;

  /// No description provided for @gardenResetView.
  ///
  /// In en, this message translates to:
  /// **'Fit plan'**
  String get gardenResetView;

  /// No description provided for @gardenBed.
  ///
  /// In en, this message translates to:
  /// **'Bed'**
  String get gardenBed;

  /// No description provided for @gardenZone.
  ///
  /// In en, this message translates to:
  /// **'Other area'**
  String get gardenZone;

  /// No description provided for @gardenAreaKind.
  ///
  /// In en, this message translates to:
  /// **'Area type'**
  String get gardenAreaKind;

  /// No description provided for @gardenArchiveArea.
  ///
  /// In en, this message translates to:
  /// **'Retire bed'**
  String get gardenArchiveArea;

  /// No description provided for @gardenRestoreArea.
  ///
  /// In en, this message translates to:
  /// **'Restore bed'**
  String get gardenRestoreArea;

  /// No description provided for @gardenArchivedArea.
  ///
  /// In en, this message translates to:
  /// **'Retired bed · history preserved'**
  String get gardenArchivedArea;

  /// No description provided for @gardenSelectBed.
  ///
  /// In en, this message translates to:
  /// **'Select a bed on the plan or in the list.'**
  String get gardenSelectBed;

  /// No description provided for @gardenSeasonPlantings.
  ///
  /// In en, this message translates to:
  /// **'Crops in selected season'**
  String get gardenSeasonPlantings;

  /// No description provided for @gardenNoPlantings.
  ///
  /// In en, this message translates to:
  /// **'This bed has no crops in the selected season yet.'**
  String get gardenNoPlantings;

  /// No description provided for @gardenAddPlanting.
  ///
  /// In en, this message translates to:
  /// **'Add crop'**
  String get gardenAddPlanting;

  /// No description provided for @gardenEditPlanting.
  ///
  /// In en, this message translates to:
  /// **'Edit crop'**
  String get gardenEditPlanting;

  /// No description provided for @gardenCrop.
  ///
  /// In en, this message translates to:
  /// **'Crop'**
  String get gardenCrop;

  /// No description provided for @gardenCropRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a crop.'**
  String get gardenCropRequired;

  /// No description provided for @gardenVariety.
  ///
  /// In en, this message translates to:
  /// **'Variety'**
  String get gardenVariety;

  /// No description provided for @gardenFamily.
  ///
  /// In en, this message translates to:
  /// **'Plant family'**
  String get gardenFamily;

  /// No description provided for @gardenFamilyHelp.
  ///
  /// In en, this message translates to:
  /// **'Choose a known family or enter your own. We do not infer a family from the crop name.'**
  String get gardenFamilyHelp;

  /// No description provided for @gardenPlantingPlanned.
  ///
  /// In en, this message translates to:
  /// **'Planned'**
  String get gardenPlantingPlanned;

  /// No description provided for @gardenPlantingActual.
  ///
  /// In en, this message translates to:
  /// **'Actual planting'**
  String get gardenPlantingActual;

  /// No description provided for @gardenPlantingStatus.
  ///
  /// In en, this message translates to:
  /// **'Planting status'**
  String get gardenPlantingStatus;

  /// No description provided for @gardenSowDate.
  ///
  /// In en, this message translates to:
  /// **'Sowing'**
  String get gardenSowDate;

  /// No description provided for @gardenPlantDate.
  ///
  /// In en, this message translates to:
  /// **'Planting'**
  String get gardenPlantDate;

  /// No description provided for @gardenHarvestDate.
  ///
  /// In en, this message translates to:
  /// **'Harvest'**
  String get gardenHarvestDate;

  /// No description provided for @gardenChooseDate.
  ///
  /// In en, this message translates to:
  /// **'Choose date'**
  String get gardenChooseDate;

  /// No description provided for @gardenClearDate.
  ///
  /// In en, this message translates to:
  /// **'Clear date'**
  String get gardenClearDate;

  /// No description provided for @gardenPlantingDatesError.
  ///
  /// In en, this message translates to:
  /// **'Dates must follow the order sowing, planting, harvest.'**
  String get gardenPlantingDatesError;

  /// No description provided for @gardenHistory.
  ///
  /// In en, this message translates to:
  /// **'Bed history'**
  String get gardenHistory;

  /// No description provided for @gardenNoHistory.
  ///
  /// In en, this message translates to:
  /// **'No seasons have been recorded for this bed yet.'**
  String get gardenNoHistory;

  /// No description provided for @gardenRotationInfo.
  ///
  /// In en, this message translates to:
  /// **'We compare entered known families with actual plantings on the same bed during the previous three years. An unknown family or missing history does not mean the rotation is suitable.'**
  String get gardenRotationInfo;

  /// No description provided for @gardenRotationRepeated.
  ///
  /// In en, this message translates to:
  /// **'The same recorded family {family} was planted in this bed in {years}.'**
  String gardenRotationRepeated(String family, String years);

  /// No description provided for @gardenDetails.
  ///
  /// In en, this message translates to:
  /// **'Garden name and notes'**
  String get gardenDetails;

  /// No description provided for @gardenSeasonNotes.
  ///
  /// In en, this message translates to:
  /// **'Season notes'**
  String get gardenSeasonNotes;

  /// No description provided for @gardenDeletePlanting.
  ///
  /// In en, this message translates to:
  /// **'Delete crop?'**
  String get gardenDeletePlanting;

  /// No description provided for @gardenDeletePlantingBody.
  ///
  /// In en, this message translates to:
  /// **'The selected crop entry will be removed from this season.'**
  String get gardenDeletePlantingBody;

  /// No description provided for @gardenDeleteSeason.
  ///
  /// In en, this message translates to:
  /// **'Delete season?'**
  String get gardenDeleteSeason;

  /// No description provided for @gardenDeleteSeasonBody.
  ///
  /// In en, this message translates to:
  /// **'The selected season’s plantings and notes will be removed. The bed layout is preserved.'**
  String get gardenDeleteSeasonBody;

  /// No description provided for @gardenDeleteSeasonAction.
  ///
  /// In en, this message translates to:
  /// **'Delete season'**
  String get gardenDeleteSeasonAction;

  /// No description provided for @gardenConfirmDraft.
  ///
  /// In en, this message translates to:
  /// **'After closing this form, save the garden too.'**
  String get gardenConfirmDraft;

  /// No description provided for @gardenSave.
  ///
  /// In en, this message translates to:
  /// **'Save garden'**
  String get gardenSave;

  /// No description provided for @gardenUndoPreserved.
  ///
  /// In en, this message translates to:
  /// **'The bed with plantings is preserved as retired. Its history is available in the list.'**
  String get gardenUndoPreserved;

  /// No description provided for @gardenFamilySolanaceae.
  ///
  /// In en, this message translates to:
  /// **'Nightshades (Solanaceae)'**
  String get gardenFamilySolanaceae;

  /// No description provided for @gardenFamilyFabaceae.
  ///
  /// In en, this message translates to:
  /// **'Legumes (Fabaceae)'**
  String get gardenFamilyFabaceae;

  /// No description provided for @gardenFamilyBrassicaceae.
  ///
  /// In en, this message translates to:
  /// **'Brassicas (Brassicaceae)'**
  String get gardenFamilyBrassicaceae;

  /// No description provided for @gardenFamilyApiaceae.
  ///
  /// In en, this message translates to:
  /// **'Umbellifers (Apiaceae)'**
  String get gardenFamilyApiaceae;

  /// No description provided for @gardenFamilyAsteraceae.
  ///
  /// In en, this message translates to:
  /// **'Composites (Asteraceae)'**
  String get gardenFamilyAsteraceae;

  /// No description provided for @gardenFamilyCucurbitaceae.
  ///
  /// In en, this message translates to:
  /// **'Cucurbits (Cucurbitaceae)'**
  String get gardenFamilyCucurbitaceae;

  /// No description provided for @gardenFamilyAmaryllidaceae.
  ///
  /// In en, this message translates to:
  /// **'Amaryllis family (Amaryllidaceae)'**
  String get gardenFamilyAmaryllidaceae;

  /// No description provided for @gardenFamilyAmaranthaceae.
  ///
  /// In en, this message translates to:
  /// **'Amaranths (Amaranthaceae)'**
  String get gardenFamilyAmaranthaceae;

  /// No description provided for @gardenFamilyPoaceae.
  ///
  /// In en, this message translates to:
  /// **'Grasses (Poaceae)'**
  String get gardenFamilyPoaceae;

  /// No description provided for @allSpacesSources.
  ///
  /// In en, this message translates to:
  /// **'Space overview'**
  String get allSpacesSources;

  /// No description provided for @allSpacesTitle.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get allSpacesTitle;

  /// No description provided for @allSpacesDescription.
  ///
  /// In en, this message translates to:
  /// **'Your personal space and all accessible shared spaces. Every entry keeps its source.'**
  String get allSpacesDescription;

  /// No description provided for @allSpacesEmpty.
  ///
  /// In en, this message translates to:
  /// **'There are no entries in this view yet.'**
  String get allSpacesEmpty;

  /// No description provided for @allSpacesChooseTarget.
  ///
  /// In en, this message translates to:
  /// **'Choose a space to add to'**
  String get allSpacesChooseTarget;

  /// No description provided for @allSpacesChooseTargetDescription.
  ///
  /// In en, this message translates to:
  /// **'Open the intended space and add the entry there.'**
  String get allSpacesChooseTargetDescription;

  /// No description provided for @allSpacesOpenSource.
  ///
  /// In en, this message translates to:
  /// **'Open source space'**
  String get allSpacesOpenSource;

  /// No description provided for @allSpacesAdd.
  ///
  /// In en, this message translates to:
  /// **'Add to a space'**
  String get allSpacesAdd;

  /// No description provided for @allSpacesFinanceDescription.
  ///
  /// In en, this message translates to:
  /// **'Currency summaries include posted income and expenses from permitted, complete data. Transfers are not income or expenses.'**
  String get allSpacesFinanceDescription;

  /// No description provided for @allSpacesFinanceIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Some spaces do not yet have a complete finance snapshot. Totals include only complete sources.'**
  String get allSpacesFinanceIncomplete;

  /// No description provided for @allSpacesAllDates.
  ///
  /// In en, this message translates to:
  /// **'All dates'**
  String get allSpacesAllDates;

  /// No description provided for @allSpacesTodayEmpty.
  ///
  /// In en, this message translates to:
  /// **'No open tasks, events or expected payments for today.'**
  String get allSpacesTodayEmpty;

  /// No description provided for @organizerPressBackAgainToExit.
  ///
  /// In en, this message translates to:
  /// **'Press back again to exit'**
  String get organizerPressBackAgainToExit;

  /// No description provided for @spaceSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Space settings'**
  String get spaceSettingsTitle;

  /// No description provided for @spaceSettingsChoose.
  ///
  /// In en, this message translates to:
  /// **'Choose a shared space to manage members and invitations.'**
  String get spaceSettingsChoose;

  /// No description provided for @spaceSettingsConnect.
  ///
  /// In en, this message translates to:
  /// **'Connect an account to manage shared spaces.'**
  String get spaceSettingsConnect;

  /// No description provided for @spaceSettingsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This space is currently unavailable. Choose another shared space.'**
  String get spaceSettingsUnavailable;

  /// No description provided for @localSpaceDescription.
  ///
  /// In en, this message translates to:
  /// **'This device stores the space and its records. You explicitly enable connection and sharing later.'**
  String get localSpaceDescription;

  /// No description provided for @localSpaceState.
  ///
  /// In en, this message translates to:
  /// **'Local · not synchronized'**
  String get localSpaceState;

  /// No description provided for @localSpaceAddress.
  ///
  /// In en, this message translates to:
  /// **'Address (optional)'**
  String get localSpaceAddress;

  /// No description provided for @localSpaceRename.
  ///
  /// In en, this message translates to:
  /// **'Edit space'**
  String get localSpaceRename;

  /// No description provided for @localSpaceMembersDescription.
  ///
  /// In en, this message translates to:
  /// **'People are a record of persons. Account access and invitations require a server connection for the space.'**
  String get localSpaceMembersDescription;

  /// No description provided for @localSpaceLinkAction.
  ///
  /// In en, this message translates to:
  /// **'Connect and synchronize'**
  String get localSpaceLinkAction;

  /// No description provided for @legacyLocalDescription.
  ///
  /// In en, this message translates to:
  /// **'These records remain on this device. Choose a household before moving them; connecting a server does not automatically share them.'**
  String get legacyLocalDescription;

  /// No description provided for @localSpaceMoveToHousehold.
  ///
  /// In en, this message translates to:
  /// **'Assign to household'**
  String get localSpaceMoveToHousehold;

  /// No description provided for @localSpaceMovePreview.
  ///
  /// In en, this message translates to:
  /// **'Move “{name}” to household “{household}”? The data becomes part of this space. If you later enable sharing, its permissions apply.'**
  String localSpaceMovePreview(String name, String household);

  /// No description provided for @localSpaceChooseHousehold.
  ///
  /// In en, this message translates to:
  /// **'Choose a household'**
  String get localSpaceChooseHousehold;

  /// No description provided for @localSpaceNoHouseholds.
  ///
  /// In en, this message translates to:
  /// **'First create a local household using the space picker.'**
  String get localSpaceNoHouseholds;

  /// No description provided for @localSpaceOfflineWork.
  ///
  /// In en, this message translates to:
  /// **'Your data remains on this device. Local work continues; invitations and server permission changes require a connection.'**
  String get localSpaceOfflineWork;

  /// No description provided for @organizationLeader.
  ///
  /// In en, this message translates to:
  /// **'Organization leader'**
  String get organizationLeader;

  /// No description provided for @organizationLeaderGrant.
  ///
  /// In en, this message translates to:
  /// **'Grant leader role'**
  String get organizationLeaderGrant;

  /// No description provided for @organizationLeaderRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove leader role'**
  String get organizationLeaderRemove;

  /// No description provided for @organizationProjectFinanceVisibility.
  ///
  /// In en, this message translates to:
  /// **'Accepting this invitation includes access to all finances of this project. Private finances in other spaces remain separate.'**
  String get organizationProjectFinanceVisibility;

  /// No description provided for @localSpaceCreate.
  ///
  /// In en, this message translates to:
  /// **'Create space'**
  String get localSpaceCreate;

  /// No description provided for @organizationAccessReview.
  ///
  /// In en, this message translates to:
  /// **'Review project finance visibility'**
  String get organizationAccessReview;

  /// No description provided for @organizationAccessReviewDescription.
  ///
  /// In en, this message translates to:
  /// **'Project members will see all of their project finances. Organization leaders will see all existing and future projects and finances. Review who gains broader access before confirming.'**
  String get organizationAccessReviewDescription;

  /// No description provided for @organizationAccessApply.
  ///
  /// In en, this message translates to:
  /// **'Confirm new visibility'**
  String get organizationAccessApply;

  /// No description provided for @organizationAccessCurrent.
  ///
  /// In en, this message translates to:
  /// **'Members see all finances of their projects. Leaders see all organization projects and their finances.'**
  String get organizationAccessCurrent;

  /// No description provided for @organizationAccessNoReaders.
  ///
  /// In en, this message translates to:
  /// **'No one gains additional access in this project.'**
  String get organizationAccessNoReaders;

  /// No description provided for @organizationAccessPending.
  ///
  /// In en, this message translates to:
  /// **'The previous change has no confirmed result. Retry with the same request.'**
  String get organizationAccessPending;

  /// No description provided for @organizationAccessResume.
  ///
  /// In en, this message translates to:
  /// **'Check change result'**
  String get organizationAccessResume;

  /// No description provided for @organizationAccessPreviewStale.
  ///
  /// In en, this message translates to:
  /// **'Visibility changed. Open a new preview.'**
  String get organizationAccessPreviewStale;

  /// No description provided for @organizationLeaderConfirm.
  ///
  /// In en, this message translates to:
  /// **'A leader sees all organization projects and their finances, including future projects. Editing remains controlled by separate permissions.'**
  String get organizationLeaderConfirm;

  /// No description provided for @localSpaceConnectionChoose.
  ///
  /// In en, this message translates to:
  /// **'Select existing local spaces. Review the account, server and contents before uploading.'**
  String get localSpaceConnectionChoose;

  /// No description provided for @localSpaceConnectionPreview.
  ///
  /// In en, this message translates to:
  /// **'The listed spaces and their records will be connected. Signing in did not enable uploading. Invite members separately in space settings.'**
  String get localSpaceConnectionPreview;

  /// No description provided for @localSpaceConnectionCounts.
  ///
  /// In en, this message translates to:
  /// **'{records, plural, one{{records} record} other{{records} records}} · {gardens, plural, one{{gardens} garden} other{{gardens} gardens}}'**
  String localSpaceConnectionCounts(int records, int gardens);

  /// No description provided for @localSpaceConnectionOtherAccount.
  ///
  /// In en, this message translates to:
  /// **'The space is linked to another account. Moving it to a new identity requires a separate review.'**
  String get localSpaceConnectionOtherAccount;

  /// No description provided for @localSpaceConnectionUnsupported.
  ///
  /// In en, this message translates to:
  /// **'The server does not yet support uploading this content. The data remains on this device.'**
  String get localSpaceConnectionUnsupported;

  /// No description provided for @financeMembershipRead.
  ///
  /// In en, this message translates to:
  /// **'Read access from membership · no extra editing'**
  String get financeMembershipRead;

  /// No description provided for @financeMembershipReadDescription.
  ///
  /// In en, this message translates to:
  /// **'Members see all finances of their project. Here you grant only extra editing access; read access follows membership and leader roles.'**
  String get financeMembershipReadDescription;

  /// No description provided for @privateSyncSourceDefault.
  ///
  /// In en, this message translates to:
  /// **'This option connects the default personal space. Select households and organizations separately.'**
  String get privateSyncSourceDefault;

  /// No description provided for @localFinanceRecoveryIncomplete.
  ///
  /// In en, this message translates to:
  /// **'The finance view is incomplete. Some transfers and linked payments remain only in the original backup.'**
  String get localFinanceRecoveryIncomplete;

  /// No description provided for @localSpaceConnectionProjectCounts.
  ///
  /// In en, this message translates to:
  /// **'{tasks} tasks · {finances} financial records · {people} people · {accounts} accounts'**
  String localSpaceConnectionProjectCounts(
    int tasks,
    int finances,
    int people,
    int accounts,
  );

  /// No description provided for @offlineRecoveryAction.
  ///
  /// In en, this message translates to:
  /// **'Continue locally'**
  String get offlineRecoveryAction;

  /// No description provided for @offlineRecoveryIntro.
  ///
  /// In en, this message translates to:
  /// **'Create new local spaces from the available backup contents. Viewing and editing do not require the old server. Review the contents and limits before confirming.'**
  String get offlineRecoveryIntro;

  /// No description provided for @offlineRecoveryArchive.
  ///
  /// In en, this message translates to:
  /// **'The original encrypted backup retains its source, pending server work, history and permissions. Some information is not converted into new editable records.'**
  String get offlineRecoveryArchive;

  /// No description provided for @offlineRecoveryNoServerAccess.
  ///
  /// In en, this message translates to:
  /// **'The new local copy does not grant access to the old server or make you a manager of the original shared spaces.'**
  String get offlineRecoveryNoServerAccess;

  /// No description provided for @offlineRecoveryFinanceUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Finances without known read permission are excluded from the local copy.'**
  String get offlineRecoveryFinanceUnavailable;

  /// No description provided for @offlineRecoveryBlocked.
  ///
  /// In en, this message translates to:
  /// **'Content with confirmed revoked access remains blocked. Disconnecting does not unlock it.'**
  String get offlineRecoveryBlocked;

  /// No description provided for @offlineRecoveryNothingAvailable.
  ///
  /// In en, this message translates to:
  /// **'This backup has no content available for recovery into a local space.'**
  String get offlineRecoveryNothingAvailable;

  /// No description provided for @offlineRecoveryAcknowledge.
  ///
  /// In en, this message translates to:
  /// **'I understand the limits and want to create new local copies.'**
  String get offlineRecoveryAcknowledge;

  /// No description provided for @offlineRecoverySuccess.
  ///
  /// In en, this message translates to:
  /// **'Local spaces are ready. Select them above; the original encrypted backup is preserved.'**
  String get offlineRecoverySuccess;

  /// No description provided for @paymentPaidPersonally.
  ///
  /// In en, this message translates to:
  /// **'I paid personally'**
  String get paymentPaidPersonally;

  /// No description provided for @paymentMyAccount.
  ///
  /// In en, this message translates to:
  /// **'My account or card'**
  String get paymentMyAccount;

  /// No description provided for @paymentChooseAccount.
  ///
  /// In en, this message translates to:
  /// **'Choose an account'**
  String get paymentChooseAccount;

  /// No description provided for @paymentNeedsPersonalAccount.
  ///
  /// In en, this message translates to:
  /// **'First add your account or card in the same currency in your personal space.'**
  String get paymentNeedsPersonalAccount;

  /// No description provided for @paymentPaidAt.
  ///
  /// In en, this message translates to:
  /// **'Date of personal payment'**
  String get paymentPaidAt;

  /// No description provided for @paymentExpectRefund.
  ///
  /// In en, this message translates to:
  /// **'I expect reimbursement'**
  String get paymentExpectRefund;

  /// No description provided for @paymentExpectRefundYes.
  ///
  /// In en, this message translates to:
  /// **'Yes, I expect reimbursement'**
  String get paymentExpectRefundYes;

  /// No description provided for @paymentExpectRefundNo.
  ///
  /// In en, this message translates to:
  /// **'No reimbursement expected'**
  String get paymentExpectRefundNo;

  /// No description provided for @paymentHouseholdInclusion.
  ///
  /// In en, this message translates to:
  /// **'Include in household view'**
  String get paymentHouseholdInclusion;

  /// No description provided for @paymentNoHousehold.
  ///
  /// In en, this message translates to:
  /// **'Do not include in a household'**
  String get paymentNoHousehold;

  /// No description provided for @paymentSourceExpenseOnly.
  ///
  /// In en, this message translates to:
  /// **'The expense stays in the organization. The selected account records the payment; other personal transactions are not shared.'**
  String get paymentSourceExpenseOnly;

  /// No description provided for @paymentRecord.
  ///
  /// In en, this message translates to:
  /// **'Record personal payment'**
  String get paymentRecord;

  /// No description provided for @paymentLinkedPayments.
  ///
  /// In en, this message translates to:
  /// **'Personal payments and reimbursements'**
  String get paymentLinkedPayments;

  /// No description provided for @paymentLinkedExpense.
  ///
  /// In en, this message translates to:
  /// **'Payment for an organization'**
  String get paymentLinkedExpense;

  /// No description provided for @paymentRemaining.
  ///
  /// In en, this message translates to:
  /// **'Remaining reimbursement'**
  String get paymentRemaining;

  /// No description provided for @paymentCashBurden.
  ///
  /// In en, this message translates to:
  /// **'Cash burden after reimbursements'**
  String get paymentCashBurden;

  /// No description provided for @paymentNoRefundExpected.
  ///
  /// In en, this message translates to:
  /// **'No reimbursement is expected.'**
  String get paymentNoRefundExpected;

  /// No description provided for @paymentRefundAction.
  ///
  /// In en, this message translates to:
  /// **'Record reimbursement'**
  String get paymentRefundAction;

  /// No description provided for @paymentRefundDescription.
  ///
  /// In en, this message translates to:
  /// **'Remaining amount: {amount}. Reimbursement reduces the payment burden and does not create new income.'**
  String paymentRefundDescription(String amount);

  /// No description provided for @paymentRefundReceived.
  ///
  /// In en, this message translates to:
  /// **'Reimbursement'**
  String get paymentRefundReceived;

  /// No description provided for @paymentRefundPaid.
  ///
  /// In en, this message translates to:
  /// **'Reimbursement paid'**
  String get paymentRefundPaid;

  /// No description provided for @paymentRefundAt.
  ///
  /// In en, this message translates to:
  /// **'Reimbursement date'**
  String get paymentRefundAt;

  /// No description provided for @paymentRefundTooHigh.
  ///
  /// In en, this message translates to:
  /// **'The amount exceeds the remaining reimbursement.'**
  String get paymentRefundTooHigh;

  /// No description provided for @paymentRefundAfterPayment.
  ///
  /// In en, this message translates to:
  /// **'Reimbursement cannot precede the personal payment.'**
  String get paymentRefundAfterPayment;

  /// No description provided for @paymentPending.
  ///
  /// In en, this message translates to:
  /// **'The payment is saved. Synchronization across the linked spaces is pending.'**
  String get paymentPending;

  /// No description provided for @paymentWaitingSource.
  ///
  /// In en, this message translates to:
  /// **'The payment is saved locally. Explicitly connect the organization before sharing it.'**
  String get paymentWaitingSource;

  /// No description provided for @paymentBlocked.
  ///
  /// In en, this message translates to:
  /// **'Synchronization was rejected. The data is preserved; these amounts are not confirmed totals.'**
  String get paymentBlocked;

  /// No description provided for @paymentSourceRemoved.
  ///
  /// In en, this message translates to:
  /// **'Payment history'**
  String get paymentSourceRemoved;

  /// No description provided for @paymentSourceRemovedDescription.
  ///
  /// In en, this message translates to:
  /// **'The original shared record is unavailable. Retained payments and reimbursements are history, not evidence of current access or a new receivable.'**
  String get paymentSourceRemovedDescription;

  /// No description provided for @paymentProjectionDescription.
  ///
  /// In en, this message translates to:
  /// **'Personal payment view. The expense remains in the organization; reimbursement is not new income.'**
  String get paymentProjectionDescription;

  /// No description provided for @paymentRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry synchronization'**
  String get paymentRetry;

  /// No description provided for @paymentRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh linked payments'**
  String get paymentRefresh;

  /// No description provided for @paymentIncompleteBalance.
  ///
  /// In en, this message translates to:
  /// **'A complete account balance also needs linked payment information.'**
  String get paymentIncompleteBalance;

  /// No description provided for @paymentAlreadyLinked.
  ///
  /// In en, this message translates to:
  /// **'This expense already has a linked personal payment.'**
  String get paymentAlreadyLinked;

  /// No description provided for @paymentPublicationCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} linked payment} other{{count} linked payments}}'**
  String paymentPublicationCount(int count);

  /// No description provided for @paymentPersonalDisplay.
  ///
  /// In en, this message translates to:
  /// **'Personal payment'**
  String get paymentPersonalDisplay;

  /// No description provided for @deletionLinkedFinancialFacts.
  ///
  /// In en, this message translates to:
  /// **'Linked payments and reimbursements'**
  String get deletionLinkedFinancialFacts;

  /// No description provided for @deletionLinkedFinancialRetention.
  ///
  /// In en, this message translates to:
  /// **'Keeping or transferring a space retains shared payment and reimbursement amounts, dates and historical references. Private projections and account links are removed. This cannot erase copies already downloaded.'**
  String get deletionLinkedFinancialRetention;

  /// No description provided for @deletionLinkedScopeCounts.
  ///
  /// In en, this message translates to:
  /// **'{scope}: {retained} payments if kept; {deleted} payments if deleted; {refunds} approved reimbursements.'**
  String deletionLinkedScopeCounts(
    String scope,
    int retained,
    int deleted,
    int refunds,
  );

  /// No description provided for @deletionRetainedExpenseResolution.
  ///
  /// In en, this message translates to:
  /// **'Retain the shared expense and approved payment and reimbursement history, removing my personal notes and title.'**
  String get deletionRetainedExpenseResolution;

  /// No description provided for @deletionPrivatePaymentProjections.
  ///
  /// In en, this message translates to:
  /// **'Private payment projections to remove'**
  String get deletionPrivatePaymentProjections;

  /// No description provided for @deletionSharedPaymentReceipts.
  ///
  /// In en, this message translates to:
  /// **'Already shared payment history'**
  String get deletionSharedPaymentReceipts;

  /// No description provided for @deletionLinkedUnavailableScope.
  ///
  /// In en, this message translates to:
  /// **'Previously shared space'**
  String get deletionLinkedUnavailableScope;

  /// No description provided for @spaceFinanceIntro.
  ///
  /// In en, this message translates to:
  /// **'Income, expenses and planned costs.'**
  String get spaceFinanceIntro;

  /// No description provided for @spaceLocalShort.
  ///
  /// In en, this message translates to:
  /// **'Local'**
  String get spaceLocalShort;

  /// No description provided for @spaceConnectedShort.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get spaceConnectedShort;

  /// No description provided for @emailInviteTitle.
  ///
  /// In en, this message translates to:
  /// **'Invite by email'**
  String get emailInviteTitle;

  /// No description provided for @emailInviteDescription.
  ///
  /// In en, this message translates to:
  /// **'The person receives an invitation link and code. They can create an account later and choose whether to join.'**
  String get emailInviteDescription;

  /// No description provided for @emailInviteSend.
  ///
  /// In en, this message translates to:
  /// **'Send invitation'**
  String get emailInviteSend;

  /// No description provided for @emailInviteQueued.
  ///
  /// In en, this message translates to:
  /// **'The invitation for {email} is ready to be sent.'**
  String emailInviteQueued(String email);

  /// No description provided for @emailInviteUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This server does not support email invitations yet. Ask its administrator to update FamilyHub and configure email. Existing invitation codes can still be accepted.'**
  String get emailInviteUnsupported;

  /// No description provided for @emailInviteInvalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address.'**
  String get emailInviteInvalidEmail;

  /// No description provided for @emailInvitePendingTitle.
  ///
  /// In en, this message translates to:
  /// **'An invitation is waiting for your decision'**
  String get emailInvitePendingTitle;

  /// No description provided for @emailInviteFrom.
  ///
  /// In en, this message translates to:
  /// **'Invited by {name}'**
  String emailInviteFrom(String name);

  /// No description provided for @emailInviteFor.
  ///
  /// In en, this message translates to:
  /// **'Invitation for {email}'**
  String emailInviteFor(String email);

  /// No description provided for @emailInviteExplicit.
  ///
  /// In en, this message translates to:
  /// **'Signing in or creating an account does not join the space. Accept the invitation explicitly to open it.'**
  String get emailInviteExplicit;

  /// No description provided for @emailInviteSignIn.
  ///
  /// In en, this message translates to:
  /// **'First sign in or create an account. Your invitation stays saved.'**
  String get emailInviteSignIn;

  /// No description provided for @emailInviteExistingAccount.
  ///
  /// In en, this message translates to:
  /// **'An account already exists for this email address. Sign in to that account; your invitation stays saved.'**
  String get emailInviteExistingAccount;

  /// No description provided for @emailInviteWrongAccount.
  ///
  /// In en, this message translates to:
  /// **'This invitation is for another email address. Sign in to the correct account or verify its email address first.'**
  String get emailInviteWrongAccount;

  /// No description provided for @emailInviteDismiss.
  ///
  /// In en, this message translates to:
  /// **'Remove saved invitation'**
  String get emailInviteDismiss;

  /// No description provided for @emailInviteAccepted.
  ///
  /// In en, this message translates to:
  /// **'Invitation accepted. The space is open.'**
  String get emailInviteAccepted;

  /// No description provided for @accountSignedIn.
  ///
  /// In en, this message translates to:
  /// **'You are signed in as {username}.'**
  String accountSignedIn(String username);

  /// No description provided for @emailInviteCreateAccount.
  ///
  /// In en, this message translates to:
  /// **'Create an account'**
  String get emailInviteCreateAccount;

  /// No description provided for @emailInviteHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'I already have an account'**
  String get emailInviteHaveAccount;

  /// No description provided for @accountCreatedInvitationSignInRequired.
  ///
  /// In en, this message translates to:
  /// **'Account {username} has been created. Sign in, then accept your saved invitation.'**
  String accountCreatedInvitationSignInRequired(String username);

  /// No description provided for @emailInviteUsernameUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This username is already taken. Choose another name or sign in to your account.'**
  String get emailInviteUsernameUnavailable;

  /// No description provided for @accountPasswordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Your password must contain at least 12 characters.'**
  String get accountPasswordTooShort;

  /// No description provided for @syncStatusTitle.
  ///
  /// In en, this message translates to:
  /// **'Synchronization'**
  String get syncStatusTitle;

  /// No description provided for @syncStatusDetails.
  ///
  /// In en, this message translates to:
  /// **'Synchronization details'**
  String get syncStatusDetails;

  /// No description provided for @syncStatusSynced.
  ///
  /// In en, this message translates to:
  /// **'Synced'**
  String get syncStatusSynced;

  /// No description provided for @syncStatusUnknown.
  ///
  /// In en, this message translates to:
  /// **'Synchronization is not confirmed yet'**
  String get syncStatusUnknown;

  /// No description provided for @syncStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Changes are waiting to sync'**
  String get syncStatusPending;

  /// No description provided for @syncStatusOffline.
  ///
  /// In en, this message translates to:
  /// **'Server is unreachable'**
  String get syncStatusOffline;

  /// No description provided for @syncStatusProblem.
  ///
  /// In en, this message translates to:
  /// **'Synchronization needs your attention'**
  String get syncStatusProblem;

  /// No description provided for @syncStatusDeviceOnly.
  ///
  /// In en, this message translates to:
  /// **'Local to this device'**
  String get syncStatusDeviceOnly;

  /// No description provided for @syncStatusHistorical.
  ///
  /// In en, this message translates to:
  /// **'Previously synced; current state not yet checked'**
  String get syncStatusHistorical;

  /// No description provided for @syncStatusLastSuccess.
  ///
  /// In en, this message translates to:
  /// **'Last successful data sync'**
  String get syncStatusLastSuccess;

  /// No description provided for @syncStatusLastAttempt.
  ///
  /// In en, this message translates to:
  /// **'Last data sync attempt'**
  String get syncStatusLastAttempt;

  /// No description provided for @syncStatusNeverAttempted.
  ///
  /// In en, this message translates to:
  /// **'No attempt has been recorded'**
  String get syncStatusNeverAttempted;

  /// No description provided for @syncStatusNotConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Not confirmed yet'**
  String get syncStatusNotConfirmed;

  /// No description provided for @syncStatusLastError.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get syncStatusLastError;

  /// No description provided for @syncStatusPendingCount.
  ///
  /// In en, this message translates to:
  /// **'Pending changes'**
  String get syncStatusPendingCount;

  /// No description provided for @syncStatusConflictsCount.
  ///
  /// In en, this message translates to:
  /// **'Conflicting changes'**
  String get syncStatusConflictsCount;

  /// No description provided for @syncStatusBlockedCount.
  ///
  /// In en, this message translates to:
  /// **'Blocked changes'**
  String get syncStatusBlockedCount;

  /// No description provided for @syncStatusAccountScope.
  ///
  /// In en, this message translates to:
  /// **'The status, times and change counts cover this account and all its spaces.'**
  String get syncStatusAccountScope;

  /// No description provided for @syncStatusLocalScope.
  ///
  /// In en, this message translates to:
  /// **'This status covers local work on this device.'**
  String get syncStatusLocalScope;

  /// No description provided for @syncStatusServerChanged.
  ///
  /// In en, this message translates to:
  /// **'The server identity has changed. Your local data is preserved; reconnection needs to be checked.'**
  String get syncStatusServerChanged;

  /// No description provided for @sharingInviteScope.
  ///
  /// In en, this message translates to:
  /// **'Invitation scope'**
  String get sharingInviteScope;

  /// No description provided for @sharingInviteWholeSpace.
  ///
  /// In en, this message translates to:
  /// **'Whole space'**
  String get sharingInviteWholeSpace;

  /// No description provided for @sharingInviteProjectOnly.
  ///
  /// In en, this message translates to:
  /// **'Project only'**
  String get sharingInviteProjectOnly;

  /// No description provided for @sharingInviteSpaceDescription.
  ///
  /// In en, this message translates to:
  /// **'Whole space: shared content and finances, plus all current and future projects.'**
  String get sharingInviteSpaceDescription;

  /// No description provided for @sharingInviteProjectDescription.
  ///
  /// In en, this message translates to:
  /// **'Only this project: tasks, events, notifications and finances. No membership in the parent space.'**
  String get sharingInviteProjectDescription;

  /// No description provided for @sharingRecordMemberDescription.
  ///
  /// In en, this message translates to:
  /// **'Can create records, edit and delete their own records, edit assigned tasks, and check shopping items. Deleting someone else’s records requires the owner. Finance permissions are separate.'**
  String get sharingRecordMemberDescription;

  /// No description provided for @sharingRecordViewerDescription.
  ///
  /// In en, this message translates to:
  /// **'Can view shared content, edit and delete their own records, edit assigned tasks, and check shopping items. Cannot create records or delete someone else’s records. Finance permissions are separate.'**
  String get sharingRecordViewerDescription;

  /// No description provided for @sharingRecordOwnerDescription.
  ///
  /// In en, this message translates to:
  /// **'The owner can edit and delete all records in this scope. Finance permissions are separate.'**
  String get sharingRecordOwnerDescription;

  /// No description provided for @sharingRecordAccessReviewDescription.
  ///
  /// In en, this message translates to:
  /// **'Members gain access to shared content and current and future projects. They can create records, edit and delete their own records, edit assigned tasks, and check shopping items. Finance permissions and access management are granted separately. Project-only members retain their project scope. Old pending invitations will be revoked.'**
  String get sharingRecordAccessReviewDescription;

  /// No description provided for @sharingMemberFullDescription.
  ///
  /// In en, this message translates to:
  /// **'Full access: create, edit and delete content and finances, manage settings and invitations, and invite or remove members. Ownership stays protected.'**
  String get sharingMemberFullDescription;

  /// No description provided for @sharingViewerDescription.
  ///
  /// In en, this message translates to:
  /// **'View content and finances. No editing, deleting or management.'**
  String get sharingViewerDescription;

  /// No description provided for @sharingLegacySpaceDescription.
  ///
  /// In en, this message translates to:
  /// **'This space uses older access rules. Membership does not yet include all projects and finances. The owner can review and confirm the new sharing model in Space settings.'**
  String get sharingLegacySpaceDescription;

  /// No description provided for @sharingLegacyProjectDescription.
  ///
  /// In en, this message translates to:
  /// **'This invitation uses older project access rules. Finance permissions follow the current server settings.'**
  String get sharingLegacyProjectDescription;

  /// No description provided for @sharingScopedUnsupported.
  ///
  /// In en, this message translates to:
  /// **'The server does not yet support separate whole-space and project-only invitations. An administrator must update FamilyHub; existing data and access remain available.'**
  String get sharingScopedUnsupported;

  /// No description provided for @sharingScopeUpgradeRequired.
  ///
  /// In en, this message translates to:
  /// **'Before inviting someone to the whole space, the owner must review and confirm the new sharing model in Space settings.'**
  String get sharingScopeUpgradeRequired;

  /// No description provided for @sharingAccessReview.
  ///
  /// In en, this message translates to:
  /// **'Review space sharing'**
  String get sharingAccessReview;

  /// No description provided for @sharingAccessReviewDescription.
  ///
  /// In en, this message translates to:
  /// **'Space members will gain access to all its content and finances, including all existing and future projects. Members can also edit, delete, invite others and manage members. People invited only to a project retain their project scope. Review additional access before confirming. Old pending invitations will be revoked.'**
  String get sharingAccessReviewDescription;

  /// No description provided for @sharingAccessCurrent.
  ///
  /// In en, this message translates to:
  /// **'Space membership includes all shared content and finances, and all its existing and future projects. A project-only invitation applies only to that project.'**
  String get sharingAccessCurrent;

  /// No description provided for @sharingAccessApply.
  ///
  /// In en, this message translates to:
  /// **'Confirm space sharing'**
  String get sharingAccessApply;

  /// No description provided for @sharingAccessSourceSpace.
  ///
  /// In en, this message translates to:
  /// **'Space membership'**
  String get sharingAccessSourceSpace;

  /// No description provided for @sharingAccessSourceProject.
  ///
  /// In en, this message translates to:
  /// **'Project membership'**
  String get sharingAccessSourceProject;

  /// No description provided for @sharingAccessReadWrite.
  ///
  /// In en, this message translates to:
  /// **'Read, edit and manage'**
  String get sharingAccessReadWrite;

  /// No description provided for @sharingProjectSharingReview.
  ///
  /// In en, this message translates to:
  /// **'Review project-only sharing'**
  String get sharingProjectSharingReview;

  /// No description provided for @sharingProjectSharingDescription.
  ///
  /// In en, this message translates to:
  /// **'The project and its linked records will gain a separate sharing scope. Existing household members retain access. New invitations apply only to this project and do not expose other household content.'**
  String get sharingProjectSharingDescription;

  /// No description provided for @sharingProjectSharingApply.
  ///
  /// In en, this message translates to:
  /// **'Enable project sharing'**
  String get sharingProjectSharingApply;

  /// No description provided for @sharingProjectSharingBlocked.
  ///
  /// In en, this message translates to:
  /// **'This project has finance or other links to content outside the project. Resolve those links before sharing it separately; inviting someone to the entire household does not replace a project-only invitation.'**
  String get sharingProjectSharingBlocked;

  /// No description provided for @sharingProjectSharingAction.
  ///
  /// In en, this message translates to:
  /// **'Share project only'**
  String get sharingProjectSharingAction;

  /// No description provided for @sharingProjectMembersInherited.
  ///
  /// In en, this message translates to:
  /// **'Access through membership in the whole space'**
  String get sharingProjectMembersInherited;

  /// No description provided for @sharingProjectNewVisibility.
  ///
  /// In en, this message translates to:
  /// **'All space members can see this project. You can invite additional collaborators to this project only, without exposing other space content.'**
  String get sharingProjectNewVisibility;

  /// No description provided for @sharingProjectSharingCounts.
  ///
  /// In en, this message translates to:
  /// **'Records: {records} · finance records: {finances} · reminders: {reminders}'**
  String sharingProjectSharingCounts(int records, int finances, int reminders);

  /// No description provided for @sharingAccessRevokedInvitations.
  ///
  /// In en, this message translates to:
  /// **'Pending invitations to revoke: {count}'**
  String sharingAccessRevokedInvitations(int count);

  /// No description provided for @sharingProjectSharingPending.
  ///
  /// In en, this message translates to:
  /// **'First synchronize pending changes in this space and resolve conflicts, then review project sharing again.'**
  String get sharingProjectSharingPending;

  /// No description provided for @sharingProjectDirectRemoval.
  ///
  /// In en, this message translates to:
  /// **'Remove direct membership in this project? Access from membership in the whole space remains while the person is a member of that space.'**
  String get sharingProjectDirectRemoval;

  /// No description provided for @sharingRemoveProjectMembership.
  ///
  /// In en, this message translates to:
  /// **'Remove direct project membership'**
  String get sharingRemoveProjectMembership;

  /// No description provided for @sharingBlockSingleRoot.
  ///
  /// In en, this message translates to:
  /// **'This shared project contains multiple projects or has no project root. It must represent a single project before changing sharing.'**
  String get sharingBlockSingleRoot;

  /// No description provided for @sharingBlockRecordUpgrade.
  ///
  /// In en, this message translates to:
  /// **'The project uses an older record format. Synchronize its update first.'**
  String get sharingBlockRecordUpgrade;

  /// No description provided for @sharingBlockUnrelatedContent.
  ///
  /// In en, this message translates to:
  /// **'The space includes tasks or events outside this project. Review their assignment before sharing the project separately.'**
  String get sharingBlockUnrelatedContent;

  /// No description provided for @sharingBlockAccount.
  ///
  /// In en, this message translates to:
  /// **'A financial account is also used by records outside this project. Review its finance links before sharing the project separately.'**
  String get sharingBlockAccount;

  /// No description provided for @sharingBlockPerson.
  ///
  /// In en, this message translates to:
  /// **'A person is also linked to content outside this project. Review related people and assignments before sharing the project separately.'**
  String get sharingBlockPerson;

  /// No description provided for @sharingBlockRecurrence.
  ///
  /// In en, this message translates to:
  /// **'A recurring finance rule is also used by records outside this project. Review recurring entries before sharing the project separately.'**
  String get sharingBlockRecurrence;

  /// No description provided for @sharingBlockTransfer.
  ///
  /// In en, this message translates to:
  /// **'A finance transfer links this project to content outside it. Review the related accounts and transfers before sharing the project separately.'**
  String get sharingBlockTransfer;

  /// No description provided for @sharingBlockLinkedPayment.
  ///
  /// In en, this message translates to:
  /// **'A linked payment includes additional finance records. Review payment links before sharing the project separately.'**
  String get sharingBlockLinkedPayment;

  /// No description provided for @sharingBlockCollision.
  ///
  /// In en, this message translates to:
  /// **'A separate space already exists for this project. Refresh the space list and check its existing sharing.'**
  String get sharingBlockCollision;

  /// No description provided for @moderationReportContent.
  ///
  /// In en, this message translates to:
  /// **'Report content'**
  String get moderationReportContent;

  /// No description provided for @moderationReportUser.
  ///
  /// In en, this message translates to:
  /// **'Report user'**
  String get moderationReportUser;

  /// No description provided for @moderationReportReason.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get moderationReportReason;

  /// No description provided for @moderationReportDetails.
  ///
  /// In en, this message translates to:
  /// **'Details (optional)'**
  String get moderationReportDetails;

  /// No description provided for @moderationReportPrivacy.
  ///
  /// In en, this message translates to:
  /// **'This report goes only to the administrator of your selected server. TriparNA does not receive it. Only the data shown below, your account identity, the reason and details are sent. No account token or entire workspace is included.'**
  String get moderationReportPrivacy;

  /// No description provided for @moderationRecipient.
  ///
  /// In en, this message translates to:
  /// **'Recipient: {recipient} · {host}'**
  String moderationRecipient(String recipient, String host);

  /// No description provided for @moderationReportedData.
  ///
  /// In en, this message translates to:
  /// **'Data included in this report'**
  String get moderationReportedData;

  /// No description provided for @moderationSendReport.
  ///
  /// In en, this message translates to:
  /// **'Send report'**
  String get moderationSendReport;

  /// No description provided for @moderationReportSent.
  ///
  /// In en, this message translates to:
  /// **'The server administrator received your report.'**
  String get moderationReportSent;

  /// No description provided for @moderationReportRetry.
  ///
  /// In en, this message translates to:
  /// **'Delivery could not be confirmed. Retry sends the same report once; your reason and details are kept unchanged.'**
  String get moderationReportRetry;

  /// No description provided for @moderationReasonHarassment.
  ///
  /// In en, this message translates to:
  /// **'Harassment or bullying'**
  String get moderationReasonHarassment;

  /// No description provided for @moderationReasonHate.
  ///
  /// In en, this message translates to:
  /// **'Hate speech'**
  String get moderationReasonHate;

  /// No description provided for @moderationReasonSexual.
  ///
  /// In en, this message translates to:
  /// **'Sexual content'**
  String get moderationReasonSexual;

  /// No description provided for @moderationReasonViolence.
  ///
  /// In en, this message translates to:
  /// **'Violence or threats'**
  String get moderationReasonViolence;

  /// No description provided for @moderationReasonIllegal.
  ///
  /// In en, this message translates to:
  /// **'Illegal content'**
  String get moderationReasonIllegal;

  /// No description provided for @moderationReasonSpam.
  ///
  /// In en, this message translates to:
  /// **'Spam or deception'**
  String get moderationReasonSpam;

  /// No description provided for @moderationReasonPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy violation'**
  String get moderationReasonPrivacy;

  /// No description provided for @moderationReasonOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get moderationReasonOther;

  /// No description provided for @moderationDetailsLimit.
  ///
  /// In en, this message translates to:
  /// **'Details can contain at most 2,000 UTF-8 bytes. Shorten the text.'**
  String get moderationDetailsLimit;

  /// No description provided for @moderationUpgradeRequired.
  ///
  /// In en, this message translates to:
  /// **'Reporting and sharing rules require FamilyHub 0.12.0 or later on your selected server. Ask its administrator to upgrade. Local use, reading and backups remain available.'**
  String get moderationUpgradeRequired;

  /// No description provided for @moderationOffline.
  ///
  /// In en, this message translates to:
  /// **'Reporting requires a connection to your selected server. Your local data and unsent changes remain available. Try again when the server is reachable.'**
  String get moderationOffline;

  /// No description provided for @moderationPreviewStale.
  ///
  /// In en, this message translates to:
  /// **'The reported content or your access has changed. Close this form and open a new report to review the current data.'**
  String get moderationPreviewStale;

  /// No description provided for @moderationPolicyTitle.
  ///
  /// In en, this message translates to:
  /// **'Rules for working together'**
  String get moderationPolicyTitle;

  /// No description provided for @moderationPolicyDescription.
  ///
  /// In en, this message translates to:
  /// **'Before adding or changing shared content, accept this server’s rules. Your personal space stays private.'**
  String get moderationPolicyDescription;

  /// No description provided for @moderationPolicyCheckbox.
  ///
  /// In en, this message translates to:
  /// **'I accept the collaboration rules for this server.'**
  String get moderationPolicyCheckbox;

  /// No description provided for @moderationPolicyAccept.
  ///
  /// In en, this message translates to:
  /// **'Accept rules'**
  String get moderationPolicyAccept;

  /// No description provided for @moderationPolicyAccepted.
  ///
  /// In en, this message translates to:
  /// **'You have already accepted these rules.'**
  String get moderationPolicyAccepted;

  /// No description provided for @moderationPolicySaveAgain.
  ///
  /// In en, this message translates to:
  /// **'Rules accepted. Save again to send this change.'**
  String get moderationPolicySaveAgain;

  /// No description provided for @moderationPolicyRequired.
  ///
  /// In en, this message translates to:
  /// **'Accept this server’s shared-content rules before sending shared changes. Local drafts remain saved.'**
  String get moderationPolicyRequired;

  /// No description provided for @moderationRetention.
  ///
  /// In en, this message translates to:
  /// **'Report details are removed 180 days after review is closed. Open reports remain available for review. The administrator may restrict access to the selected shared space; your personal account remains.'**
  String get moderationRetention;

  /// No description provided for @moderationRecordIdentifier.
  ///
  /// In en, this message translates to:
  /// **'Record identifier'**
  String get moderationRecordIdentifier;

  /// No description provided for @moderationAccountIdentifier.
  ///
  /// In en, this message translates to:
  /// **'Account identifier'**
  String get moderationAccountIdentifier;

  /// No description provided for @moderationReportedType.
  ///
  /// In en, this message translates to:
  /// **'Reported type'**
  String get moderationReportedType;

  /// No description provided for @moderationMoreActions.
  ///
  /// In en, this message translates to:
  /// **'More actions'**
  String get moderationMoreActions;

  /// No description provided for @ideasTitle.
  ///
  /// In en, this message translates to:
  /// **'Ideas'**
  String get ideasTitle;

  /// No description provided for @ideasAdd.
  ///
  /// In en, this message translates to:
  /// **'New idea'**
  String get ideasAdd;

  /// No description provided for @ideasEmpty.
  ///
  /// In en, this message translates to:
  /// **'Keep your ideas together. Add a note, photo or drawing.'**
  String get ideasEmpty;

  /// No description provided for @ideasSearch.
  ///
  /// In en, this message translates to:
  /// **'Search ideas'**
  String get ideasSearch;

  /// No description provided for @ideasUntitled.
  ///
  /// In en, this message translates to:
  /// **'Untitled idea'**
  String get ideasUntitled;

  /// No description provided for @ideasSelect.
  ///
  /// In en, this message translates to:
  /// **'Select and move'**
  String get ideasSelect;

  /// No description provided for @ideasPan.
  ///
  /// In en, this message translates to:
  /// **'Pan and zoom'**
  String get ideasPan;

  /// No description provided for @ideasText.
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get ideasText;

  /// No description provided for @ideasSticky.
  ///
  /// In en, this message translates to:
  /// **'Sticky note'**
  String get ideasSticky;

  /// No description provided for @ideasPhoto.
  ///
  /// In en, this message translates to:
  /// **'Add photo'**
  String get ideasPhoto;

  /// No description provided for @ideasPen.
  ///
  /// In en, this message translates to:
  /// **'Pen'**
  String get ideasPen;

  /// No description provided for @ideasHighlighter.
  ///
  /// In en, this message translates to:
  /// **'Highlighter'**
  String get ideasHighlighter;

  /// No description provided for @ideasEraser.
  ///
  /// In en, this message translates to:
  /// **'Eraser'**
  String get ideasEraser;

  /// No description provided for @ideasLine.
  ///
  /// In en, this message translates to:
  /// **'Line'**
  String get ideasLine;

  /// No description provided for @ideasArrow.
  ///
  /// In en, this message translates to:
  /// **'Arrow'**
  String get ideasArrow;

  /// No description provided for @ideasRectangle.
  ///
  /// In en, this message translates to:
  /// **'Rectangle'**
  String get ideasRectangle;

  /// No description provided for @ideasEllipse.
  ///
  /// In en, this message translates to:
  /// **'Ellipse'**
  String get ideasEllipse;

  /// No description provided for @ideasUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get ideasUndo;

  /// No description provided for @ideasRedo.
  ///
  /// In en, this message translates to:
  /// **'Redo'**
  String get ideasRedo;

  /// No description provided for @ideasRotate.
  ///
  /// In en, this message translates to:
  /// **'Rotate selected element'**
  String get ideasRotate;

  /// No description provided for @ideasSize.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get ideasSize;

  /// No description provided for @ideasColor.
  ///
  /// In en, this message translates to:
  /// **'Ink colour'**
  String get ideasColor;

  /// No description provided for @ideasWidth.
  ///
  /// In en, this message translates to:
  /// **'Line width'**
  String get ideasWidth;

  /// No description provided for @ideasDraft.
  ///
  /// In en, this message translates to:
  /// **'Draft saved on this device. Save publishes the completed idea.'**
  String get ideasDraft;

  /// No description provided for @ideasDraftError.
  ///
  /// In en, this message translates to:
  /// **'Draft could not be saved. Keep the editor open and try again.'**
  String get ideasDraftError;

  /// No description provided for @ideasReadOnly.
  ///
  /// In en, this message translates to:
  /// **'Viewing only. Editing is unavailable in this space.'**
  String get ideasReadOnly;

  /// No description provided for @ideasMissingPhoto.
  ///
  /// In en, this message translates to:
  /// **'Photo unavailable on this device'**
  String get ideasMissingPhoto;

  /// No description provided for @ideasPhotoError.
  ///
  /// In en, this message translates to:
  /// **'Choose a JPEG or PNG photo up to 20 MB.'**
  String get ideasPhotoError;

  /// No description provided for @ideasDeleteElement.
  ///
  /// In en, this message translates to:
  /// **'Delete selected element'**
  String get ideasDeleteElement;

  /// No description provided for @ideasEditText.
  ///
  /// In en, this message translates to:
  /// **'Edit text'**
  String get ideasEditText;

  /// No description provided for @ideasHelp.
  ///
  /// In en, this message translates to:
  /// **'Select to move or resize. Draw on a photo to attach marks to it. Use Pan to zoom with two fingers or the mouse wheel.'**
  String get ideasHelp;

  /// No description provided for @ideasProject.
  ///
  /// In en, this message translates to:
  /// **'Project (optional)'**
  String get ideasProject;

  /// No description provided for @ideasNoProject.
  ///
  /// In en, this message translates to:
  /// **'Without project'**
  String get ideasNoProject;

  /// No description provided for @ideasDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete this idea?'**
  String get ideasDeleteConfirm;

  /// No description provided for @ideasDraftResume.
  ///
  /// In en, this message translates to:
  /// **'Resume local draft'**
  String get ideasDraftResume;

  /// No description provided for @ideasResetView.
  ///
  /// In en, this message translates to:
  /// **'Fit board'**
  String get ideasResetView;

  /// No description provided for @ideasAttachNote.
  ///
  /// In en, this message translates to:
  /// **'Add note beside selected photo'**
  String get ideasAttachNote;

  /// No description provided for @ideasRefreshPhotos.
  ///
  /// In en, this message translates to:
  /// **'Download missing photos'**
  String get ideasRefreshPhotos;

  /// No description provided for @ideasSaveError.
  ///
  /// In en, this message translates to:
  /// **'The idea could not be saved. Your draft is kept on this device.'**
  String get ideasSaveError;

  /// No description provided for @ideasCanvasLabel.
  ///
  /// In en, this message translates to:
  /// **'Idea board'**
  String get ideasCanvasLabel;

  /// No description provided for @ideasElements.
  ///
  /// In en, this message translates to:
  /// **'Elements'**
  String get ideasElements;

  /// No description provided for @ideasDraftHint.
  ///
  /// In en, this message translates to:
  /// **'Save confirms changes in the selected space.'**
  String get ideasDraftHint;

  /// No description provided for @ideasDraftPending.
  ///
  /// In en, this message translates to:
  /// **'Saving draft on this device…'**
  String get ideasDraftPending;

  /// No description provided for @ideasDrafts.
  ///
  /// In en, this message translates to:
  /// **'Local drafts'**
  String get ideasDrafts;

  /// No description provided for @ideasReportDescription.
  ///
  /// In en, this message translates to:
  /// **'This report includes the complete board, its notes, drawings and the photos shown here. Pan and zoom to inspect it before sending.'**
  String get ideasReportDescription;

  /// No description provided for @ideasReportUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The complete board preview could not be loaded. The report cannot be sent until its photos have been reviewed.'**
  String get ideasReportUnavailable;

  /// No description provided for @ideasUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Your server needs FamilyHub 0.13.0 or later to share ideas and photos. Local drafts remain available.'**
  String get ideasUnsupported;

  /// No description provided for @deletionPrivateIdeaAssets.
  ///
  /// In en, this message translates to:
  /// **'Private idea photos removed'**
  String get deletionPrivateIdeaAssets;

  /// No description provided for @deletionStagedIdeaAssets.
  ///
  /// In en, this message translates to:
  /// **'Idea photos awaiting publication removed'**
  String get deletionStagedIdeaAssets;

  /// No description provided for @inboxIdeaCreated.
  ///
  /// In en, this message translates to:
  /// **'A new idea was shared'**
  String get inboxIdeaCreated;

  /// No description provided for @inboxIdeaChanged.
  ///
  /// In en, this message translates to:
  /// **'A shared idea was updated'**
  String get inboxIdeaChanged;

  /// No description provided for @ideasPhotoLimit.
  ///
  /// In en, this message translates to:
  /// **'An idea can include up to 20 photos.'**
  String get ideasPhotoLimit;

  /// No description provided for @ideasConflictPhotos.
  ///
  /// In en, this message translates to:
  /// **'Load missing photos before choosing a version. Viewing the comparison does not change the board.'**
  String get ideasConflictPhotos;

  /// No description provided for @ideasCountLabel.
  ///
  /// In en, this message translates to:
  /// **'Ideas'**
  String get ideasCountLabel;

  /// No description provided for @ideaDraftsCountLabel.
  ///
  /// In en, this message translates to:
  /// **'Idea drafts'**
  String get ideaDraftsCountLabel;

  /// No description provided for @ideasLocalSeparate.
  ///
  /// In en, this message translates to:
  /// **'This board remains local to this device. Personal sync uses another workspace. You can view and back up this board here; it is not published automatically.'**
  String get ideasLocalSeparate;

  /// No description provided for @organizerPulse.
  ///
  /// In en, this message translates to:
  /// **'Pulse'**
  String get organizerPulse;

  /// No description provided for @organizerPlanner.
  ///
  /// In en, this message translates to:
  /// **'Planner'**
  String get organizerPlanner;

  /// No description provided for @organizerSpace.
  ///
  /// In en, this message translates to:
  /// **'Space'**
  String get organizerSpace;

  /// No description provided for @organizerMoreAccount.
  ///
  /// In en, this message translates to:
  /// **'Account and spaces'**
  String get organizerMoreAccount;

  /// No description provided for @organizerMoreTools.
  ///
  /// In en, this message translates to:
  /// **'Settings and data'**
  String get organizerMoreTools;

  /// No description provided for @organizerMoreHelp.
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get organizerMoreHelp;

  /// No description provided for @organizerBackups.
  ///
  /// In en, this message translates to:
  /// **'Backups'**
  String get organizerBackups;

  /// No description provided for @organizerSpaceIntro.
  ///
  /// In en, this message translates to:
  /// **'Projects, resources and everything you look after.'**
  String get organizerSpaceIntro;

  /// No description provided for @organizerPlannerIntro.
  ///
  /// In en, this message translates to:
  /// **'From a first idea to getting it done.'**
  String get organizerPlannerIntro;

  /// No description provided for @organizerMoreIntro.
  ///
  /// In en, this message translates to:
  /// **'Make Jivie work for you.'**
  String get organizerMoreIntro;

  /// No description provided for @organizerUtripIntro.
  ///
  /// In en, this message translates to:
  /// **'Today, what’s next and projects in progress.'**
  String get organizerUtripIntro;

  /// No description provided for @organizerUpcomingWeek.
  ///
  /// In en, this message translates to:
  /// **'Next 7 days'**
  String get organizerUpcomingWeek;

  /// No description provided for @organizerTodayEvents.
  ///
  /// In en, this message translates to:
  /// **'Today’s events'**
  String get organizerTodayEvents;

  /// No description provided for @organizerOngoingProjects.
  ///
  /// In en, this message translates to:
  /// **'Projects in progress'**
  String get organizerOngoingProjects;

  /// No description provided for @organizerNoTodayEvents.
  ///
  /// In en, this message translates to:
  /// **'No events planned for today.'**
  String get organizerNoTodayEvents;

  /// No description provided for @organizerNoUpcomingEvents.
  ///
  /// In en, this message translates to:
  /// **'The next 7 days are clear.'**
  String get organizerNoUpcomingEvents;

  /// No description provided for @organizerNoOngoingProjects.
  ///
  /// In en, this message translates to:
  /// **'Your open projects will appear here.'**
  String get organizerNoOngoingProjects;

  /// No description provided for @organizerUtripTasks.
  ///
  /// In en, this message translates to:
  /// **'Coming up'**
  String get organizerUtripTasks;

  /// No description provided for @organizerUtripNoTasks.
  ///
  /// In en, this message translates to:
  /// **'No open tasks for today.'**
  String get organizerUtripNoTasks;

  /// No description provided for @organizerBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get organizerBack;

  /// No description provided for @organizerProjectsHint.
  ///
  /// In en, this message translates to:
  /// **'Plans you’re bringing to life.'**
  String get organizerProjectsHint;

  /// No description provided for @organizerFinancesHint.
  ///
  /// In en, this message translates to:
  /// **'Accounts, spending and income.'**
  String get organizerFinancesHint;

  /// No description provided for @organizerShoppingHint.
  ///
  /// In en, this message translates to:
  /// **'Lists for your next shop.'**
  String get organizerShoppingHint;

  /// No description provided for @organizerGardenHint.
  ///
  /// In en, this message translates to:
  /// **'Beds, plantings and seasons.'**
  String get organizerGardenHint;

  /// No description provided for @organizerPeopleHint.
  ///
  /// In en, this message translates to:
  /// **'People in your space.'**
  String get organizerPeopleHint;

  /// No description provided for @guideSpaceBody.
  ///
  /// In en, this message translates to:
  /// **'Space brings together projects and finances. In a household, you’ll also find shopping lists, your garden and people. Your garden keeps its beds and seasons, and finances can stand on their own without a project.'**
  String get guideSpaceBody;

  /// No description provided for @organizerCalendarScheduledCount.
  ///
  /// In en, this message translates to:
  /// **'{count} scheduled items'**
  String organizerCalendarScheduledCount(int count);

  /// No description provided for @desktopMenuFile.
  ///
  /// In en, this message translates to:
  /// **'File'**
  String get desktopMenuFile;

  /// No description provided for @desktopMenuEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get desktopMenuEdit;

  /// No description provided for @desktopMenuView.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get desktopMenuView;

  /// No description provided for @desktopMenuWindow.
  ///
  /// In en, this message translates to:
  /// **'Window'**
  String get desktopMenuWindow;

  /// No description provided for @desktopNew.
  ///
  /// In en, this message translates to:
  /// **'New…'**
  String get desktopNew;

  /// No description provided for @desktopSearch.
  ///
  /// In en, this message translates to:
  /// **'Search…'**
  String get desktopSearch;

  /// No description provided for @desktopBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get desktopBack;

  /// No description provided for @desktopUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get desktopUndo;

  /// No description provided for @desktopRedo.
  ///
  /// In en, this message translates to:
  /// **'Redo'**
  String get desktopRedo;

  /// No description provided for @desktopCut.
  ///
  /// In en, this message translates to:
  /// **'Cut'**
  String get desktopCut;

  /// No description provided for @desktopCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get desktopCopy;

  /// No description provided for @desktopPaste.
  ///
  /// In en, this message translates to:
  /// **'Paste'**
  String get desktopPaste;

  /// No description provided for @desktopSelectAll.
  ///
  /// In en, this message translates to:
  /// **'Select all'**
  String get desktopSelectAll;

  /// No description provided for @desktopSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search tasks, events, projects, finances and ideas'**
  String get desktopSearchHint;

  /// No description provided for @desktopSearchEmpty.
  ///
  /// In en, this message translates to:
  /// **'No matching records. Try another word.'**
  String get desktopSearchEmpty;

  /// No description provided for @desktopSearchPrompt.
  ///
  /// In en, this message translates to:
  /// **'Find a record in your available spaces.'**
  String get desktopSearchPrompt;

  /// No description provided for @desktopToggleSidebar.
  ///
  /// In en, this message translates to:
  /// **'Show or hide sidebar'**
  String get desktopToggleSidebar;

  /// No description provided for @desktopResizeSidebar.
  ///
  /// In en, this message translates to:
  /// **'Resize sidebar'**
  String get desktopResizeSidebar;

  /// No description provided for @desktopResizeInspector.
  ///
  /// In en, this message translates to:
  /// **'Resize details'**
  String get desktopResizeInspector;

  /// No description provided for @desktopFinishEditing.
  ///
  /// In en, this message translates to:
  /// **'Save or cancel the open form before changing spaces.'**
  String get desktopFinishEditing;

  /// No description provided for @reminderSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Reminder settings'**
  String get reminderSettingsTitle;

  /// No description provided for @notificationAllSpaces.
  ///
  /// In en, this message translates to:
  /// **'All spaces'**
  String get notificationAllSpaces;

  /// No description provided for @notificationAllSpacesDescription.
  ///
  /// In en, this message translates to:
  /// **'Change one option for every currently available space, project and notification type.'**
  String get notificationAllSpacesDescription;

  /// No description provided for @notificationIndividualDescription.
  ///
  /// In en, this message translates to:
  /// **'Expand a space or project to adjust its options. Other spaces keep their settings.'**
  String get notificationIndividualDescription;

  /// No description provided for @notificationSpacesAndProjects.
  ///
  /// In en, this message translates to:
  /// **'Spaces and projects'**
  String get notificationSpacesAndProjects;

  /// No description provided for @notificationSound.
  ///
  /// In en, this message translates to:
  /// **'Sound'**
  String get notificationSound;

  /// No description provided for @notificationPush.
  ///
  /// In en, this message translates to:
  /// **'Device notifications (push)'**
  String get notificationPush;

  /// No description provided for @notificationDeviceDelivery.
  ///
  /// In en, this message translates to:
  /// **'Notifications on this device'**
  String get notificationDeviceDelivery;

  /// No description provided for @notificationMixed.
  ///
  /// In en, this message translates to:
  /// **'Enabled in some places, disabled in others.'**
  String get notificationMixed;

  /// No description provided for @notificationLocalSpace.
  ///
  /// In en, this message translates to:
  /// **'Local · settings for this device'**
  String get notificationLocalSpace;

  /// No description provided for @notificationSharedSpace.
  ///
  /// In en, this message translates to:
  /// **'Synced · settings for your account'**
  String get notificationSharedSpace;

  /// No description provided for @notificationTypes.
  ///
  /// In en, this message translates to:
  /// **'Individual notification types'**
  String get notificationTypes;

  /// No description provided for @notificationServerRequired.
  ///
  /// In en, this message translates to:
  /// **'Email requires a connected server.'**
  String get notificationServerRequired;

  /// No description provided for @notificationNoSpaces.
  ///
  /// In en, this message translates to:
  /// **'No spaces are available.'**
  String get notificationNoSpaces;

  /// No description provided for @notificationThisDevice.
  ///
  /// In en, this message translates to:
  /// **'Delivery on this device'**
  String get notificationThisDevice;

  /// No description provided for @notificationDeviceDescription.
  ///
  /// In en, this message translates to:
  /// **'Display and sound also require system permission. Remote delivery requires a registered device.'**
  String get notificationDeviceDescription;

  /// No description provided for @passwordShow.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get passwordShow;

  /// No description provided for @passwordHide.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get passwordHide;

  /// No description provided for @projectCalendarEmptyDay.
  ///
  /// In en, this message translates to:
  /// **'No tasks in this project for this day.'**
  String get projectCalendarEmptyDay;

  /// No description provided for @gardenSceneTitle.
  ///
  /// In en, this message translates to:
  /// **'My garden'**
  String get gardenSceneTitle;

  /// No description provided for @gardenSceneEditLayout.
  ///
  /// In en, this message translates to:
  /// **'Edit layout'**
  String get gardenSceneEditLayout;

  /// No description provided for @gardenSceneView.
  ///
  /// In en, this message translates to:
  /// **'Garden view'**
  String get gardenSceneView;

  /// No description provided for @gardenSceneBeds.
  ///
  /// In en, this message translates to:
  /// **'Beds and history'**
  String get gardenSceneBeds;

  /// No description provided for @gardenSceneHelp.
  ///
  /// In en, this message translates to:
  /// **'Select a bed for plantings and history. Pinch or use the buttons to zoom.'**
  String get gardenSceneHelp;

  /// No description provided for @gardenPhysicalWidth.
  ///
  /// In en, this message translates to:
  /// **'Garden width'**
  String get gardenPhysicalWidth;

  /// No description provided for @gardenPhysicalHeight.
  ///
  /// In en, this message translates to:
  /// **'Garden length'**
  String get gardenPhysicalHeight;

  /// No description provided for @gardenPhysicalHelp.
  ///
  /// In en, this message translates to:
  /// **'Enter the approximate size in meters. Bed measurements and gaps are calculated from the layout.'**
  String get gardenPhysicalHelp;

  /// No description provided for @gardenPhysicalRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a number from 0.1 to 10,000 m.'**
  String get gardenPhysicalRequired;

  /// No description provided for @gardenPhysicalUnknown.
  ///
  /// In en, this message translates to:
  /// **'Scale not set yet'**
  String get gardenPhysicalUnknown;

  /// No description provided for @gardenMetricGeometryHelp.
  ///
  /// In en, this message translates to:
  /// **'Position and size in meters from the top left of the garden.'**
  String get gardenMetricGeometryHelp;

  /// No description provided for @gardenMetricGeometryError.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid measurement within the garden.'**
  String get gardenMetricGeometryError;

  /// No description provided for @gardenApproximateSize.
  ///
  /// In en, this message translates to:
  /// **'Approximate size'**
  String get gardenApproximateSize;

  /// No description provided for @gardenBedSpacing.
  ///
  /// In en, this message translates to:
  /// **'Gap to other beds'**
  String get gardenBedSpacing;

  /// No description provided for @gardenPlantSpacing.
  ///
  /// In en, this message translates to:
  /// **'Plant spacing'**
  String get gardenPlantSpacing;

  /// No description provided for @gardenPlantSpacingError.
  ///
  /// In en, this message translates to:
  /// **'Enter spacing from 1 to 1,000 cm or leave blank.'**
  String get gardenPlantSpacingError;

  /// No description provided for @gardenIllustration.
  ///
  /// In en, this message translates to:
  /// **'Plant illustration'**
  String get gardenIllustration;

  /// No description provided for @gardenCropGeneric.
  ///
  /// In en, this message translates to:
  /// **'Other plant'**
  String get gardenCropGeneric;

  /// No description provided for @gardenCropCarrot.
  ///
  /// In en, this message translates to:
  /// **'Carrot'**
  String get gardenCropCarrot;

  /// No description provided for @gardenCropTomato.
  ///
  /// In en, this message translates to:
  /// **'Tomato'**
  String get gardenCropTomato;

  /// No description provided for @gardenCropLettuce.
  ///
  /// In en, this message translates to:
  /// **'Lettuce'**
  String get gardenCropLettuce;

  /// No description provided for @gardenCropCabbage.
  ///
  /// In en, this message translates to:
  /// **'Cabbage'**
  String get gardenCropCabbage;

  /// No description provided for @gardenCropOnion.
  ///
  /// In en, this message translates to:
  /// **'Onion'**
  String get gardenCropOnion;

  /// No description provided for @gardenCropPepper.
  ///
  /// In en, this message translates to:
  /// **'Pepper'**
  String get gardenCropPepper;

  /// No description provided for @gardenCropPumpkin.
  ///
  /// In en, this message translates to:
  /// **'Pumpkin'**
  String get gardenCropPumpkin;

  /// No description provided for @gardenCropBean.
  ///
  /// In en, this message translates to:
  /// **'Bean'**
  String get gardenCropBean;

  /// No description provided for @gardenVisualGrowthDays.
  ///
  /// In en, this message translates to:
  /// **'Days to show a full-grown plant'**
  String get gardenVisualGrowthDays;

  /// No description provided for @gardenVisualGrowthError.
  ///
  /// In en, this message translates to:
  /// **'Enter from 1 to 730 days.'**
  String get gardenVisualGrowthError;

  /// No description provided for @gardenVisualGrowthHelp.
  ///
  /// In en, this message translates to:
  /// **'Growth is an illustration based on the entered planting or sowing date and chosen days. It does not predict maturity or yield.'**
  String get gardenVisualGrowthHelp;

  /// No description provided for @gardenHarvestAction.
  ///
  /// In en, this message translates to:
  /// **'Mark harvested'**
  String get gardenHarvestAction;

  /// No description provided for @gardenHarvested.
  ///
  /// In en, this message translates to:
  /// **'Harvested'**
  String get gardenHarvested;

  /// No description provided for @gardenHarvestUndo.
  ///
  /// In en, this message translates to:
  /// **'Return to growing'**
  String get gardenHarvestUndo;

  /// No description provided for @gardenHarvestError.
  ///
  /// In en, this message translates to:
  /// **'The harvest date cannot precede sowing or planting. Check the planting dates first.'**
  String get gardenHarvestError;

  /// No description provided for @gardenEmptyBed.
  ///
  /// In en, this message translates to:
  /// **'Empty bed'**
  String get gardenEmptyBed;

  /// No description provided for @gardenSceneEditHint.
  ///
  /// In en, this message translates to:
  /// **'Move beds or drag their corners to resize. Use Edit for precise measurements.'**
  String get gardenSceneEditHint;

  /// No description provided for @gardenSceneDraft.
  ///
  /// In en, this message translates to:
  /// **'Unsaved changes'**
  String get gardenSceneDraft;

  /// No description provided for @ideasFontSizeIncrease.
  ///
  /// In en, this message translates to:
  /// **'Increase text size'**
  String get ideasFontSizeIncrease;

  /// No description provided for @ideasFontSizeDecrease.
  ///
  /// In en, this message translates to:
  /// **'Decrease text size'**
  String get ideasFontSizeDecrease;

  /// No description provided for @ideasArchived.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get ideasArchived;

  /// No description provided for @reminderScheduleMode.
  ///
  /// In en, this message translates to:
  /// **'Remind me'**
  String get reminderScheduleMode;

  /// No description provided for @reminderAbsolute.
  ///
  /// In en, this message translates to:
  /// **'At a chosen date and time'**
  String get reminderAbsolute;

  /// No description provided for @reminderAtDeadline.
  ///
  /// In en, this message translates to:
  /// **'At the deadline'**
  String get reminderAtDeadline;

  /// No description provided for @reminderHourBefore.
  ///
  /// In en, this message translates to:
  /// **'1 hour before the deadline'**
  String get reminderHourBefore;

  /// No description provided for @reminderDayBefore.
  ///
  /// In en, this message translates to:
  /// **'1 day before the deadline'**
  String get reminderDayBefore;

  /// No description provided for @reminderRelativeExplanation.
  ///
  /// In en, this message translates to:
  /// **'Moves with the task deadline. Completing the task or removing its deadline cancels the reminder.'**
  String get reminderRelativeExplanation;

  /// No description provided for @localTaskReminderTitle.
  ///
  /// In en, this message translates to:
  /// **'Task reminder on this device'**
  String get localTaskReminderTitle;

  /// No description provided for @scopeLifecycleMenu.
  ///
  /// In en, this message translates to:
  /// **'Space settings'**
  String get scopeLifecycleMenu;

  /// No description provided for @spaceArchiveAction.
  ///
  /// In en, this message translates to:
  /// **'Archive space'**
  String get spaceArchiveAction;

  /// No description provided for @spaceRestoreAction.
  ///
  /// In en, this message translates to:
  /// **'Restore space'**
  String get spaceRestoreAction;

  /// No description provided for @spaceDeleteAction.
  ///
  /// In en, this message translates to:
  /// **'Permanently delete space'**
  String get spaceDeleteAction;

  /// No description provided for @scopeDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete permanently'**
  String get scopeDeleteTitle;

  /// No description provided for @scopeDeleteDescription.
  ///
  /// In en, this message translates to:
  /// **'This space or project and the contents listed below will be deleted. This cannot be undone. Accounts, sign-in and other spaces are kept.'**
  String get scopeDeleteDescription;

  /// No description provided for @scopeDeleteCounts.
  ///
  /// In en, this message translates to:
  /// **'Projects: {projects} · Tasks: {tasks} · Events: {events}\nIdeas: {ideas} · Photos: {photos} · Finances: {finance} · Other: {other}'**
  String scopeDeleteCounts(
    int projects,
    int tasks,
    int events,
    int ideas,
    int photos,
    int finance,
    int other,
  );

  /// No description provided for @scopeDeleteBlocked.
  ///
  /// In en, this message translates to:
  /// **'Deletion is blocked by linked financial data outside this scope or a descendant project with a different owner. Resolve the link or ownership first.'**
  String get scopeDeleteBlocked;

  /// No description provided for @scopeDeletePreviewChanged.
  ///
  /// In en, this message translates to:
  /// **'Contents changed. Open the deletion preview again.'**
  String get scopeDeletePreviewChanged;

  /// No description provided for @scopeOwnerTransferRequired.
  ///
  /// In en, this message translates to:
  /// **'This member owns a descendant project. Transfer project ownership before removing them.'**
  String get scopeOwnerTransferRequired;

  /// No description provided for @scopeRemoveMemberDescendants.
  ///
  /// In en, this message translates to:
  /// **'The member loses access to this space and every project inside it, including directly shared projects. Their account and other spaces are kept. Existing invitations in this scope will be revoked.'**
  String get scopeRemoveMemberDescendants;

  /// No description provided for @scopeDeletedDescription.
  ///
  /// In en, this message translates to:
  /// **'This space or project was deleted. You can export your own unsent drafts.'**
  String get scopeDeletedDescription;

  /// No description provided for @scopeArchivedSection.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get scopeArchivedSection;

  /// No description provided for @scopeDeleteLocalExtras.
  ///
  /// In en, this message translates to:
  /// **'Gardens: {gardens} · Idea drafts: {drafts}'**
  String scopeDeleteLocalExtras(int gardens, int drafts);

  /// No description provided for @notificationChanged.
  ///
  /// In en, this message translates to:
  /// **'Change from notification'**
  String get notificationChanged;

  /// No description provided for @notificationShoppingRemoved.
  ///
  /// In en, this message translates to:
  /// **'Change: an item was removed from this list.'**
  String get notificationShoppingRemoved;

  /// No description provided for @localSpacePublicationPending.
  ///
  /// In en, this message translates to:
  /// **'This space is still being connected. Finish connecting it, then manage it on the server.'**
  String get localSpacePublicationPending;

  /// No description provided for @spacePickerExpandProjects.
  ///
  /// In en, this message translates to:
  /// **'Expand projects'**
  String get spacePickerExpandProjects;

  /// No description provided for @spacePickerCollapseProjects.
  ///
  /// In en, this message translates to:
  /// **'Collapse projects'**
  String get spacePickerCollapseProjects;

  /// No description provided for @spacePickerSpaces.
  ///
  /// In en, this message translates to:
  /// **'Spaces'**
  String get spacePickerSpaces;

  /// No description provided for @spacePickerSharedWithMe.
  ///
  /// In en, this message translates to:
  /// **'Shared with me'**
  String get spacePickerSharedWithMe;

  /// No description provided for @spacePickerDirectProject.
  ///
  /// In en, this message translates to:
  /// **'Directly shared project'**
  String get spacePickerDirectProject;

  /// No description provided for @spacePickerSearch.
  ///
  /// In en, this message translates to:
  /// **'Find a space or project'**
  String get spacePickerSearch;

  /// No description provided for @spacePickerNoResults.
  ///
  /// In en, this message translates to:
  /// **'No matching spaces or projects.'**
  String get spacePickerNoResults;

  /// No description provided for @sharingOpenDrafts.
  ///
  /// In en, this message translates to:
  /// **'Open unsent work'**
  String get sharingOpenDrafts;

  /// No description provided for @sharingRecoveryReviewDescription.
  ///
  /// In en, this message translates to:
  /// **'Review your own local drafts and photos. You can copy the records; this review does not restore access or send anything.'**
  String get sharingRecoveryReviewDescription;

  /// No description provided for @sharingRecoveryInvalid.
  ///
  /// In en, this message translates to:
  /// **'Unable to open the unsent work file.'**
  String get sharingRecoveryInvalid;

  /// No description provided for @moderationRulesPermission.
  ///
  /// In en, this message translates to:
  /// **'Only share content you have permission to share.'**
  String get moderationRulesPermission;

  /// No description provided for @moderationRulesRespect.
  ///
  /// In en, this message translates to:
  /// **'Do not post harassment, threats, hateful, sexually explicit, violent or illegal content, spam, or other people’s personal information without authorization.'**
  String get moderationRulesRespect;

  /// No description provided for @moderationRulesReport.
  ///
  /// In en, this message translates to:
  /// **'You can report inappropriate content to this server’s administrator.'**
  String get moderationRulesReport;

  /// No description provided for @moderationRulesFull.
  ///
  /// In en, this message translates to:
  /// **'Full rules'**
  String get moderationRulesFull;

  /// No description provided for @moderationRulesViewOnly.
  ///
  /// In en, this message translates to:
  /// **'Just look around for now'**
  String get moderationRulesViewOnly;

  /// No description provided for @moderationRulesAcceptContinue.
  ///
  /// In en, this message translates to:
  /// **'Accept rules and continue'**
  String get moderationRulesAcceptContinue;

  /// No description provided for @spaceFlowCloud.
  ///
  /// In en, this message translates to:
  /// **'Sync with cloud'**
  String get spaceFlowCloud;

  /// No description provided for @spaceFlowCloudDescription.
  ///
  /// In en, this message translates to:
  /// **'This space will be available on your other devices using the same account. Invite others to give them access.'**
  String get spaceFlowCloudDescription;

  /// No description provided for @spaceFlowSignInCreate.
  ///
  /// In en, this message translates to:
  /// **'Sign in to sync'**
  String get spaceFlowSignInCreate;

  /// No description provided for @spaceFlowCreateUnknown.
  ///
  /// In en, this message translates to:
  /// **'Creation has not been confirmed. Try again. Details stay the same to prevent duplicates.'**
  String get spaceFlowCreateUnknown;

  /// No description provided for @spaceFlowRecipient.
  ///
  /// In en, this message translates to:
  /// **'Email or existing username'**
  String get spaceFlowRecipient;

  /// No description provided for @spaceFlowRecipientInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email or existing username.'**
  String get spaceFlowRecipientInvalid;

  /// No description provided for @spaceFlowInAppSent.
  ///
  /// In en, this message translates to:
  /// **'The invitation is waiting in the recipient’s account.'**
  String get spaceFlowInAppSent;

  /// No description provided for @spaceFlowFullAccess.
  ///
  /// In en, this message translates to:
  /// **'Full access'**
  String get spaceFlowFullAccess;

  /// No description provided for @spaceFlowViewOnly.
  ///
  /// In en, this message translates to:
  /// **'View only'**
  String get spaceFlowViewOnly;

  /// No description provided for @spaceFlowMoreOptions.
  ///
  /// In en, this message translates to:
  /// **'Access options'**
  String get spaceFlowMoreOptions;

  /// No description provided for @spaceFlowResend.
  ///
  /// In en, this message translates to:
  /// **'Send again'**
  String get spaceFlowResend;

  /// No description provided for @spaceFlowResendConfirm.
  ///
  /// In en, this message translates to:
  /// **'The previous link will stop working. A new invitation with a new expiry will be created.'**
  String get spaceFlowResendConfirm;

  /// No description provided for @spaceFlowRecipientUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This recipient cannot be invited. Check the username.'**
  String get spaceFlowRecipientUnavailable;

  /// No description provided for @spaceFlowUsernameUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This server does not yet support invitations by existing username. Use an email.'**
  String get spaceFlowUsernameUnsupported;

  /// No description provided for @spaceFlowSend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get spaceFlowSend;

  /// No description provided for @invitationFlowTitle.
  ///
  /// In en, this message translates to:
  /// **'Invitation'**
  String get invitationFlowTitle;

  /// No description provided for @invitationFlowOpen.
  ///
  /// In en, this message translates to:
  /// **'Open invitation'**
  String get invitationFlowOpen;

  /// No description provided for @invitationFlowLinkOrCode.
  ///
  /// In en, this message translates to:
  /// **'Invitation link or code'**
  String get invitationFlowLinkOrCode;

  /// No description provided for @invitationFlowPasteHelp.
  ///
  /// In en, this message translates to:
  /// **'Paste the link from your invitation. If you have just installed the app, you can also return to your email and open the invitation again.'**
  String get invitationFlowPasteHelp;

  /// No description provided for @invitationFlowCodeServer.
  ///
  /// In en, this message translates to:
  /// **'Server when entering only a code'**
  String get invitationFlowCodeServer;

  /// No description provided for @invitationFlowJoinProject.
  ///
  /// In en, this message translates to:
  /// **'Join project'**
  String get invitationFlowJoinProject;

  /// No description provided for @invitationFlowJoinSpace.
  ///
  /// In en, this message translates to:
  /// **'Join space'**
  String get invitationFlowJoinSpace;

  /// No description provided for @invitationFlowAgreeAccept.
  ///
  /// In en, this message translates to:
  /// **'Agree and accept invitation'**
  String get invitationFlowAgreeAccept;

  /// No description provided for @invitationFlowDecline.
  ///
  /// In en, this message translates to:
  /// **'Decline invitation'**
  String get invitationFlowDecline;

  /// No description provided for @invitationFlowDeclined.
  ///
  /// In en, this message translates to:
  /// **'Invitation declined.'**
  String get invitationFlowDeclined;

  /// No description provided for @sharingInvitationDeclined.
  ///
  /// In en, this message translates to:
  /// **'Invitation declined'**
  String get sharingInvitationDeclined;

  /// No description provided for @invitationFlowPrepareAccount.
  ///
  /// In en, this message translates to:
  /// **'Prepare account'**
  String get invitationFlowPrepareAccount;

  /// No description provided for @invitationFlowContentVisibility.
  ///
  /// In en, this message translates to:
  /// **'Content you add to this space will be visible to the inviter and other members according to their permissions.'**
  String get invitationFlowContentVisibility;

  /// No description provided for @invitationFlowAccessVerificationPending.
  ///
  /// In en, this message translates to:
  /// **'Invitation accepted. Access has not been verified yet. Check access again to continue.'**
  String get invitationFlowAccessVerificationPending;

  /// No description provided for @invitationFlowOtherAccount.
  ///
  /// In en, this message translates to:
  /// **'Use another account'**
  String get invitationFlowOtherAccount;

  /// No description provided for @invitationFlowDifferentServer.
  ///
  /// In en, this message translates to:
  /// **'You are signed in to another server. Continue by signing in to the server for this invitation.'**
  String get invitationFlowDifferentServer;

  /// No description provided for @invitationFlowSignInToJoin.
  ///
  /// In en, this message translates to:
  /// **'Sign in or create an account. Then decide whether to join.'**
  String get invitationFlowSignInToJoin;

  /// No description provided for @invitationFlowBackToPreview.
  ///
  /// In en, this message translates to:
  /// **'Back to invitation'**
  String get invitationFlowBackToPreview;

  /// No description provided for @invitationFlowFirstLaunch.
  ///
  /// In en, this message translates to:
  /// **'Have an email link or a code? Continue here to the space you were invited to.'**
  String get invitationFlowFirstLaunch;

  /// No description provided for @invitationFlowInvitationTo.
  ///
  /// In en, this message translates to:
  /// **'Invitation to {name}'**
  String invitationFlowInvitationTo(String name);

  /// No description provided for @invitationFlowViewOnly.
  ///
  /// In en, this message translates to:
  /// **'View only'**
  String get invitationFlowViewOnly;

  /// No description provided for @invitationFlowFullAccess.
  ///
  /// In en, this message translates to:
  /// **'Full access'**
  String get invitationFlowFullAccess;

  /// No description provided for @invitationFlowPersonalStaysPrivate.
  ///
  /// In en, this message translates to:
  /// **'You join only this invited space. Your local personal data is not shared by joining.'**
  String get invitationFlowPersonalStaysPrivate;

  /// No description provided for @spaceFlowShare.
  ///
  /// In en, this message translates to:
  /// **'Share space'**
  String get spaceFlowShare;

  /// No description provided for @spaceFlowPendingCreation.
  ///
  /// In en, this message translates to:
  /// **'Cloud creation is still pending'**
  String get spaceFlowPendingCreation;

  /// No description provided for @spaceFlowPendingCreationDescription.
  ///
  /// In en, this message translates to:
  /// **'The previous creation has not been confirmed. Resume it or create another local space. Your pending cloud creation stays saved.'**
  String get spaceFlowPendingCreationDescription;

  /// No description provided for @spaceFlowCreateOtherLocal.
  ///
  /// In en, this message translates to:
  /// **'Create another local space'**
  String get spaceFlowCreateOtherLocal;

  /// No description provided for @spaceFlowResumeCreate.
  ///
  /// In en, this message translates to:
  /// **'Resume creation'**
  String get spaceFlowResumeCreate;

  /// No description provided for @spaceFlowLocalOnlyPending.
  ///
  /// In en, this message translates to:
  /// **'This new space will be local. You can resume creating the previous cloud space later.'**
  String get spaceFlowLocalOnlyPending;

  /// No description provided for @invitationFlowStepsWriter.
  ///
  /// In en, this message translates to:
  /// **'Account · Join · Rules'**
  String get invitationFlowStepsWriter;

  /// No description provided for @invitationFlowStepsViewer.
  ///
  /// In en, this message translates to:
  /// **'Account · Join'**
  String get invitationFlowStepsViewer;

  /// No description provided for @invitationFlowJoinedOpen.
  ///
  /// In en, this message translates to:
  /// **'You have joined. If the space has not opened yet, try opening it again.'**
  String get invitationFlowJoinedOpen;

  /// No description provided for @invitationFlowOpenSpace.
  ///
  /// In en, this message translates to:
  /// **'Open space'**
  String get invitationFlowOpenSpace;

  /// No description provided for @invitationFlowUsernameRule.
  ///
  /// In en, this message translates to:
  /// **'3–64 characters: letters A–Z, numbers, dot, hyphen or underscore.'**
  String get invitationFlowUsernameRule;

  /// No description provided for @invitationFlowNameRule.
  ///
  /// In en, this message translates to:
  /// **'The name is too long. Use a shorter name.'**
  String get invitationFlowNameRule;

  /// No description provided for @spaceFlowCreateOtherAccount.
  ///
  /// In en, this message translates to:
  /// **'Use the original account to continue. You can also create another local space.'**
  String get spaceFlowCreateOtherAccount;

  /// No description provided for @financeProjectOverview.
  ///
  /// In en, this message translates to:
  /// **'Project overview'**
  String get financeProjectOverview;

  /// No description provided for @financeProjectMovementDescription.
  ///
  /// In en, this message translates to:
  /// **'Only this project’s income and expenses are shown. The account belongs to its space; its full balance is not shown here.'**
  String get financeProjectMovementDescription;

  /// No description provided for @financeParentAccount.
  ///
  /// In en, this message translates to:
  /// **'Parent space account'**
  String get financeParentAccount;

  /// No description provided for @financeLegacyProjectAccount.
  ///
  /// In en, this message translates to:
  /// **'Legacy project account'**
  String get financeLegacyProjectAccount;

  /// No description provided for @financeManageParentAccounts.
  ///
  /// In en, this message translates to:
  /// **'Space accounts'**
  String get financeManageParentAccounts;

  /// No description provided for @financeParentAccountRequired.
  ///
  /// In en, this message translates to:
  /// **'Create new accounts in the parent space. Managing its accounts requires access to the space’s finances.'**
  String get financeParentAccountRequired;

  /// No description provided for @financeParentUpgradeRequired.
  ///
  /// In en, this message translates to:
  /// **'Upgrade the server to use a parent space account. Existing project finances remain available.'**
  String get financeParentUpgradeRequired;

  /// No description provided for @financeProjectFilter.
  ///
  /// In en, this message translates to:
  /// **'Project'**
  String get financeProjectFilter;

  /// No description provided for @financeAllProjects.
  ///
  /// In en, this message translates to:
  /// **'All projects and space'**
  String get financeAllProjects;

  /// No description provided for @financeSpaceOnly.
  ///
  /// In en, this message translates to:
  /// **'No project'**
  String get financeSpaceOnly;

  /// No description provided for @financeChooseEntryScope.
  ///
  /// In en, this message translates to:
  /// **'Where does this transaction belong?'**
  String get financeChooseEntryScope;

  /// No description provided for @financeParentSnapshotsIncomplete.
  ///
  /// In en, this message translates to:
  /// **'The project finance overview is incomplete. Full account balances will appear after all permitted projects have synced.'**
  String get financeParentSnapshotsIncomplete;

  /// No description provided for @financeAccountChoicesUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Space accounts are not available yet. Connect and refresh the project.'**
  String get financeAccountChoicesUnavailable;

  /// No description provided for @financeEntryAccountsLoading.
  ///
  /// In en, this message translates to:
  /// **'Preparing accounts. You can already edit the entry.'**
  String get financeEntryAccountsLoading;

  /// No description provided for @financeEntryAccountsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Accounts cannot be refreshed right now. Your draft and cached accounts are preserved.'**
  String get financeEntryAccountsUnavailable;

  /// No description provided for @financeProjectMovement.
  ///
  /// In en, this message translates to:
  /// **'Project movement'**
  String get financeProjectMovement;

  /// No description provided for @financeViewTotalsDescription.
  ///
  /// In en, this message translates to:
  /// **'Totals reflect the selected filters and posted entries. Transfers between accounts are not new income or expenses.'**
  String get financeViewTotalsDescription;

  /// No description provided for @financeFilteredMovement.
  ///
  /// In en, this message translates to:
  /// **'Income and expense overview'**
  String get financeFilteredMovement;

  /// No description provided for @recoverySetupTitle.
  ///
  /// In en, this message translates to:
  /// **'Add a recovery key'**
  String get recoverySetupTitle;

  /// No description provided for @recoveryInstallationScope.
  ///
  /// In en, this message translates to:
  /// **'Recovery for this entire installation'**
  String get recoveryInstallationScope;

  /// No description provided for @recoveryInstallationExplanation.
  ///
  /// In en, this message translates to:
  /// **'This file, together with a copy of this device’s encrypted data, can unlock all profiles stored here, including local data and signed-out accounts. It is different from an account recovery file.'**
  String get recoveryInstallationExplanation;

  /// No description provided for @recoveryFileWarning.
  ///
  /// In en, this message translates to:
  /// **'Keep the file outside this device. Anyone with the file and a data copy can read the data. Do not send it to support. The file alone cannot recover data that were never copied.'**
  String get recoveryFileWarning;

  /// No description provided for @recoveryShareFile.
  ///
  /// In en, this message translates to:
  /// **'Send using your own app'**
  String get recoveryShareFile;

  /// No description provided for @recoverySaveFile.
  ///
  /// In en, this message translates to:
  /// **'Save recovery file'**
  String get recoverySaveFile;

  /// No description provided for @recoverySelectSavedFile.
  ///
  /// In en, this message translates to:
  /// **'Choose the saved file'**
  String get recoverySelectSavedFile;

  /// No description provided for @recoveryExternalVerification.
  ///
  /// In en, this message translates to:
  /// **'Select the file you saved using the file picker. The app verifies it locally before changing your data. Returning from a save or share dialog does not confirm a safe copy.'**
  String get recoveryExternalVerification;

  /// No description provided for @recoveryProtectDevice.
  ///
  /// In en, this message translates to:
  /// **'Encrypt local database'**
  String get recoveryProtectDevice;

  /// No description provided for @recoveryProtectingDevice.
  ///
  /// In en, this message translates to:
  /// **'Encrypting the local database. Keep the app open. A restart safely resumes the same process.'**
  String get recoveryProtectingDevice;

  /// No description provided for @recoveryLockedExplanation.
  ///
  /// In en, this message translates to:
  /// **'The key for the existing data is unavailable. Choose this installation’s recovery file. Your existing data will be kept. An account password cannot unlock this installation.'**
  String get recoveryLockedExplanation;

  /// No description provided for @recoveryUnlockInstallation.
  ///
  /// In en, this message translates to:
  /// **'Unlock this installation'**
  String get recoveryUnlockInstallation;

  /// No description provided for @recoveryCleanupPending.
  ///
  /// In en, this message translates to:
  /// **'Encrypted data are ready. Removing old unencrypted copies is unfinished; device protection is not complete yet.'**
  String get recoveryCleanupPending;

  /// No description provided for @recoveryRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get recoveryRetry;

  /// No description provided for @recoveryContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue to local data'**
  String get recoveryContinue;

  /// No description provided for @recoveryUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This platform cannot open protected data yet. Existing data are kept. Use a supported installed app to prepare or restore protection.'**
  String get recoveryUnsupported;

  /// No description provided for @recoveryOperationFailed.
  ///
  /// In en, this message translates to:
  /// **'The step could not be completed. Your existing data are kept. Check that you selected the correct file and try again.'**
  String get recoveryOperationFailed;

  /// No description provided for @recoveryLocalProtectionOnly.
  ///
  /// In en, this message translates to:
  /// **'This encrypts the app’s local database on this device. Previously exported or temporary copies are not automatically protected. Protection of shared spaces is prepared separately; saving this file does not enable it.'**
  String get recoveryLocalProtectionOnly;

  /// No description provided for @recoveryCheckingDevice.
  ///
  /// In en, this message translates to:
  /// **'Checking local storage…'**
  String get recoveryCheckingDevice;

  /// No description provided for @recoveryHistoricalExportsLabel.
  ///
  /// In en, this message translates to:
  /// **'Copies'**
  String get recoveryHistoricalExportsLabel;

  /// No description provided for @recoveryCleanupLabel.
  ///
  /// In en, this message translates to:
  /// **'Cleanup unfinished'**
  String get recoveryCleanupLabel;

  /// No description provided for @recoveryBrowserUnprotected.
  ///
  /// In en, this message translates to:
  /// **'Browser data unprotected'**
  String get recoveryBrowserUnprotected;

  /// No description provided for @recoveryBrowserContinue.
  ///
  /// In en, this message translates to:
  /// **'Open existing browser data for use or export'**
  String get recoveryBrowserContinue;

  /// No description provided for @accountRecoveryTitle.
  ///
  /// In en, this message translates to:
  /// **'Prepare account recovery'**
  String get accountRecoveryTitle;

  /// No description provided for @accountRecoveryScope.
  ///
  /// In en, this message translates to:
  /// **'This account only'**
  String get accountRecoveryScope;

  /// No description provided for @recoveryCombinedScope.
  ///
  /// In en, this message translates to:
  /// **'One recovery file'**
  String get recoveryCombinedScope;

  /// No description provided for @recoveryCombinedExplanation.
  ///
  /// In en, this message translates to:
  /// **'Save one file to unlock this installation and recover this account’s encryption keys. It is not a copy of your data or recovery for other accounts. Keep it outside this device and do not send it to support. After the file is saved, preparation continues automatically. If interrupted, you can resume here.'**
  String get recoveryCombinedExplanation;

  /// No description provided for @recoveryCombinedPreparing.
  ///
  /// In en, this message translates to:
  /// **'Preparing account protection. You can close this step and resume later.'**
  String get recoveryCombinedPreparing;

  /// No description provided for @accountRecoveryExplanation.
  ///
  /// In en, this message translates to:
  /// **'This file restores this account’s encryption keys. It does not contain your installation key, other profiles, or a copy of your data. Keep it outside this device and do not send it to support.'**
  String get accountRecoveryExplanation;

  /// No description provided for @accountRecoveryPreview.
  ///
  /// In en, this message translates to:
  /// **'Manage the account keys and recovery file for this device. Keep the recovery file safe; it can restore access to encrypted account data. Protection of each connected space is checked separately.'**
  String get accountRecoveryPreview;

  /// No description provided for @accountRecoveryUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Connected account protection setup is currently unavailable. Local data and pending changes are preserved; the server may need an upgrade.'**
  String get accountRecoveryUnavailable;

  /// No description provided for @accountRecoveryReady.
  ///
  /// In en, this message translates to:
  /// **'Account keys are prepared on this device. Check the protection status of each connected space separately.'**
  String get accountRecoveryReady;

  /// No description provided for @accountRecoveryLocked.
  ///
  /// In en, this message translates to:
  /// **'Sign-in does not unlock account keys. Choose this account’s recovery file to approve this device. The account password alone cannot restore encrypted content.'**
  String get accountRecoveryLocked;

  /// No description provided for @accountRecoveryVerify.
  ///
  /// In en, this message translates to:
  /// **'Choose saved account file and prepare keys'**
  String get accountRecoveryVerify;

  /// No description provided for @accountRecoveryResume.
  ///
  /// In en, this message translates to:
  /// **'Check and resume the pending request'**
  String get accountRecoveryResume;

  /// No description provided for @accountRecoveryFailed.
  ///
  /// In en, this message translates to:
  /// **'The step did not finish. Your existing data and pending work are kept. Check the file, connection and email verification, then try again.'**
  String get accountRecoveryFailed;

  /// No description provided for @accountRecoveryManualShare.
  ///
  /// In en, this message translates to:
  /// **'After saving, you can attach this file in your own mail app. Access to that mailbox can also grant access to the recovery file.'**
  String get accountRecoveryManualShare;

  /// No description provided for @accountRecoveryRebase.
  ///
  /// In en, this message translates to:
  /// **'Choose the account recovery file to retry a confirmed conflict'**
  String get accountRecoveryRebase;

  /// No description provided for @cryptoConnectionPending.
  ///
  /// In en, this message translates to:
  /// **'Protection for the connected account is not ready. Local data and pending changes are preserved. Finish encryption setup before sending changes; the server may need an upgrade.'**
  String get cryptoConnectionPending;

  /// No description provided for @notificationPrivateReminder.
  ///
  /// In en, this message translates to:
  /// **'You have a reminder in Jivie.'**
  String get notificationPrivateReminder;

  /// No description provided for @cryptoDevicesTitle.
  ///
  /// In en, this message translates to:
  /// **'Approved devices'**
  String get cryptoDevicesTitle;

  /// No description provided for @cryptoDevicePairingExplanation.
  ///
  /// In en, this message translates to:
  /// **'Transfer the public request directly between your devices. On an approved device, approve only the request from the device in front of you. Then transfer the confirmation card back.'**
  String get cryptoDevicePairingExplanation;

  /// No description provided for @cryptoDeviceApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get cryptoDeviceApproved;

  /// No description provided for @cryptoDeviceRevoked.
  ///
  /// In en, this message translates to:
  /// **'Revoked'**
  String get cryptoDeviceRevoked;

  /// No description provided for @cryptoShowPublicIdentity.
  ///
  /// In en, this message translates to:
  /// **'Show public verification card'**
  String get cryptoShowPublicIdentity;

  /// No description provided for @cryptoCreateDeviceRequest.
  ///
  /// In en, this message translates to:
  /// **'Create approval request for this device'**
  String get cryptoCreateDeviceRequest;

  /// No description provided for @cryptoPastePublicCard.
  ///
  /// In en, this message translates to:
  /// **'Paste the other device’s public card'**
  String get cryptoPastePublicCard;

  /// No description provided for @cryptoApproveExactDevice.
  ///
  /// In en, this message translates to:
  /// **'Approve this exact device'**
  String get cryptoApproveExactDevice;

  /// No description provided for @cryptoAcceptDeviceConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Verify approval for my device'**
  String get cryptoAcceptDeviceConfirmation;

  /// No description provided for @cryptoPublicCardExplanation.
  ///
  /// In en, this message translates to:
  /// **'This card contains only public keys and comparison evidence. Transfer it directly to the other device or person through a channel you trust.'**
  String get cryptoPublicCardExplanation;

  /// No description provided for @cryptoCopyPublicCard.
  ///
  /// In en, this message translates to:
  /// **'Copy public card'**
  String get cryptoCopyPublicCard;

  /// No description provided for @cryptoHistoryPendingExplanation.
  ///
  /// In en, this message translates to:
  /// **'Device approval does not prove that old history is complete. Sharing and sending also wait for verified space keys.'**
  String get cryptoHistoryPendingExplanation;

  /// No description provided for @cryptoVerifyContactExplanation.
  ///
  /// In en, this message translates to:
  /// **'Ask the person for their public card directly through a known channel or in person. We verify their identity and current approved devices. A card supplied only by the server is insufficient.'**
  String get cryptoVerifyContactExplanation;

  /// No description provided for @cryptoContactVerified.
  ///
  /// In en, this message translates to:
  /// **'Identity verified.'**
  String get cryptoContactVerified;

  /// No description provided for @cryptoCompareContact.
  ///
  /// In en, this message translates to:
  /// **'Compare and verify identity'**
  String get cryptoCompareContact;

  /// No description provided for @cryptoMigrationTitle.
  ///
  /// In en, this message translates to:
  /// **'Protect connected data'**
  String get cryptoMigrationTitle;

  /// No description provided for @cryptoMigrationPendingContributors.
  ///
  /// In en, this message translates to:
  /// **'Waiting for authorized contributors to verify their data and keys.'**
  String get cryptoMigrationPendingContributors;

  /// No description provided for @cryptoMigrationPreparing.
  ///
  /// In en, this message translates to:
  /// **'Preparing protected transfer. Pending changes are preserved.'**
  String get cryptoMigrationPreparing;

  /// No description provided for @cryptoMigrationVerifying.
  ///
  /// In en, this message translates to:
  /// **'Verifying the protected copy and recovery.'**
  String get cryptoMigrationVerifying;

  /// No description provided for @cryptoMigrationLocalAvailable.
  ///
  /// In en, this message translates to:
  /// **'Local data is available. Sending waits until protection setup is complete.'**
  String get cryptoMigrationLocalAvailable;

  /// No description provided for @cryptoMigrationContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue protection setup'**
  String get cryptoMigrationContinue;

  /// No description provided for @cryptoMigrationRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry verification'**
  String get cryptoMigrationRetry;

  /// No description provided for @cryptoReplaceRecoveryTitle.
  ///
  /// In en, this message translates to:
  /// **'Replace recovery file'**
  String get cryptoReplaceRecoveryTitle;

  /// No description provided for @cryptoReplaceRecoveryExplanation.
  ///
  /// In en, this message translates to:
  /// **'Use this if the previous file may have reached someone else. In a fresh sign-in, select the previous file, save the new one and open it again. Confirming replacement revokes all previous devices and replaces the recovery keys. Other people must verify your identity again, and connected spaces need new protection keys before more changes can be sent.'**
  String get cryptoReplaceRecoveryExplanation;

  /// No description provided for @cryptoKeepBothRecoveryFiles.
  ///
  /// In en, this message translates to:
  /// **'Keep both files until the app confirms the replacement is complete. Verifying the new file alone does not make the old one obsolete.'**
  String get cryptoKeepBothRecoveryFiles;

  /// No description provided for @cryptoSaveNewRecoveryFile.
  ///
  /// In en, this message translates to:
  /// **'Select previous file and save new file'**
  String get cryptoSaveNewRecoveryFile;

  /// No description provided for @cryptoImportNewRecoveryFile.
  ///
  /// In en, this message translates to:
  /// **'Reopen the newly saved file'**
  String get cryptoImportNewRecoveryFile;

  /// No description provided for @cryptoRecoveryReplacementComplete.
  ///
  /// In en, this message translates to:
  /// **'Replacement confirmed. The previous file cannot authorize future changes or access new keys. Previously copied old data cannot be revoked.'**
  String get cryptoRecoveryReplacementComplete;

  /// No description provided for @cryptoMigrationNoScopes.
  ///
  /// In en, this message translates to:
  /// **'There are no connected spaces available to prepare. Your local data remains available.'**
  String get cryptoMigrationNoScopes;

  /// No description provided for @cryptoMigrationArchiving.
  ///
  /// In en, this message translates to:
  /// **'Preserving and encrypting the existing data.'**
  String get cryptoMigrationArchiving;

  /// No description provided for @cryptoMigrationComplete.
  ///
  /// In en, this message translates to:
  /// **'New connected changes are encrypted in transit and at rest on the server. Previous server copies are still retained; their deletion date has not been confirmed.'**
  String get cryptoMigrationComplete;

  /// No description provided for @cryptoMigrationContributorCount.
  ///
  /// In en, this message translates to:
  /// **'Waiting for {count} contributors.'**
  String cryptoMigrationContributorCount(int count);

  /// No description provided for @cryptoMigrationUnavailableCount.
  ///
  /// In en, this message translates to:
  /// **'{count} contributors are currently unavailable.'**
  String cryptoMigrationUnavailableCount(int count);

  /// No description provided for @cryptoMigrationSpace.
  ///
  /// In en, this message translates to:
  /// **'Connected space'**
  String get cryptoMigrationSpace;

  /// No description provided for @cryptoMigrationWaitingHelp.
  ///
  /// In en, this message translates to:
  /// **'Another owner needs to open the updated app and finish their part. You can keep using your local data and return here later.'**
  String get cryptoMigrationWaitingHelp;

  /// No description provided for @cryptoMigrationUnavailableHelp.
  ///
  /// In en, this message translates to:
  /// **'A required owner is unavailable. Ask them to update and open Jivie, then retry. Existing data is kept.'**
  String get cryptoMigrationUnavailableHelp;

  /// No description provided for @cryptoMigrationBlockedHelp.
  ///
  /// In en, this message translates to:
  /// **'Preparation needs attention before it can continue. Retry after checking the connection and account access; your data is kept.'**
  String get cryptoMigrationBlockedHelp;

  /// No description provided for @cryptoMigrationReviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Review existing data'**
  String get cryptoMigrationReviewTitle;

  /// No description provided for @cryptoMigrationReviewExplanation.
  ///
  /// In en, this message translates to:
  /// **'Confirm preparation of this existing data together with the other owners. Connected changes stay queued until protection is verified. Original data and local edits are kept.'**
  String get cryptoMigrationReviewExplanation;

  /// No description provided for @cryptoMigrationReviewCounts.
  ///
  /// In en, this message translates to:
  /// **'{rows} saved rows and {files} files.'**
  String cryptoMigrationReviewCounts(int rows, int files);

  /// No description provided for @cryptoMigrationConsent.
  ///
  /// In en, this message translates to:
  /// **'Confirm this data'**
  String get cryptoMigrationConsent;

  /// No description provided for @cryptoRevokeDevice.
  ///
  /// In en, this message translates to:
  /// **'Revoke device'**
  String get cryptoRevokeDevice;

  /// No description provided for @cryptoRevokeDeviceExplanation.
  ///
  /// In en, this message translates to:
  /// **'This device will lose permission to receive future keys. Connected spaces need new protection keys before sending more changes. Existing local data is kept.'**
  String get cryptoRevokeDeviceExplanation;

  /// No description provided for @cryptoRecoveryRevokeTitle.
  ///
  /// In en, this message translates to:
  /// **'Recover this account?'**
  String get cryptoRecoveryRevokeTitle;

  /// No description provided for @cryptoRecoveryRevokeExplanation.
  ///
  /// In en, this message translates to:
  /// **'Recovery with this file revokes all previously approved devices. Connected spaces need new protection keys before sending further changes. To add a device while keeping the others, use approval from an existing device instead. Existing data is kept.'**
  String get cryptoRecoveryRevokeExplanation;

  /// No description provided for @cryptoRecoveryRevokeConfirm.
  ///
  /// In en, this message translates to:
  /// **'Recover account and revoke previous devices'**
  String get cryptoRecoveryRevokeConfirm;

  /// No description provided for @cryptoScopeRecoveryTitle.
  ///
  /// In en, this message translates to:
  /// **'Restore connected space'**
  String get cryptoScopeRecoveryTitle;

  /// No description provided for @cryptoScopeRecoveryExplanation.
  ///
  /// In en, this message translates to:
  /// **'Your file can unlock the saved data. The server may provide an older snapshot, and the file alone cannot prove that nothing is missing. Review the available data before accepting it as the starting point. Original evidence is kept, and new changes will use new protection keys.'**
  String get cryptoScopeRecoveryExplanation;

  /// No description provided for @cryptoScopeRecoveryPending.
  ///
  /// In en, this message translates to:
  /// **'This space cannot continue yet. Check the connection and account approval; another authorized owner or finance reader may need to finish their part. Existing data is kept.'**
  String get cryptoScopeRecoveryPending;

  /// No description provided for @cryptoScopeRecoveryComplete.
  ///
  /// In en, this message translates to:
  /// **'The reviewed starting point and new protection keys are confirmed. Existing copied data cannot be withdrawn from a previous device.'**
  String get cryptoScopeRecoveryComplete;

  /// No description provided for @cryptoScopeRecoveryImport.
  ///
  /// In en, this message translates to:
  /// **'Import account recovery file and review'**
  String get cryptoScopeRecoveryImport;

  /// No description provided for @cryptoScopeRecoveryCount.
  ///
  /// In en, this message translates to:
  /// **'{domain}: {count} saved records'**
  String cryptoScopeRecoveryCount(String domain, int count);

  /// No description provided for @cryptoScopeContent.
  ///
  /// In en, this message translates to:
  /// **'Other data'**
  String get cryptoScopeContent;

  /// No description provided for @cryptoScopeDeleted.
  ///
  /// In en, this message translates to:
  /// **'Deleted record'**
  String get cryptoScopeDeleted;

  /// No description provided for @cryptoScopeNextPreview.
  ///
  /// In en, this message translates to:
  /// **'Next saved records'**
  String get cryptoScopeNextPreview;

  /// No description provided for @cryptoScopeAcceptCandidate.
  ///
  /// In en, this message translates to:
  /// **'I reviewed the available data and accept this snapshot as the starting point. It may not contain the latest changes.'**
  String get cryptoScopeAcceptCandidate;

  /// No description provided for @cryptoScopeConfirmRecovery.
  ///
  /// In en, this message translates to:
  /// **'Accept snapshot and renew protection'**
  String get cryptoScopeConfirmRecovery;

  /// No description provided for @cryptoReviewConnectedSpace.
  ///
  /// In en, this message translates to:
  /// **'Review space protection'**
  String get cryptoReviewConnectedSpace;

  /// No description provided for @cryptoFinanceContributionTitle.
  ///
  /// In en, this message translates to:
  /// **'Prepare financial protection'**
  String get cryptoFinanceContributionTitle;

  /// No description provided for @cryptoFinanceContributionExplanation.
  ///
  /// In en, this message translates to:
  /// **'An authorized finance reader prepares the financial keys. Owners without finance access receive only the confirmation needed to finish; they do not receive your financial keys or records.'**
  String get cryptoFinanceContributionExplanation;

  /// No description provided for @cryptoFinanceContributionPending.
  ///
  /// In en, this message translates to:
  /// **'Preparation is waiting for an authorized finance reader or the owner. Check access and the connection, then retry.'**
  String get cryptoFinanceContributionPending;

  /// No description provided for @cryptoFinanceNoRequests.
  ///
  /// In en, this message translates to:
  /// **'There are no financial preparation requests available to you.'**
  String get cryptoFinanceNoRequests;

  /// No description provided for @cryptoFinanceReviewRequest.
  ///
  /// In en, this message translates to:
  /// **'Review financial preparation'**
  String get cryptoFinanceReviewRequest;

  /// No description provided for @cryptoFinanceWaitingOwner.
  ///
  /// In en, this message translates to:
  /// **'Your signed preparation is saved. The owner can now continue. After they prepare the space, finish sharing its financial keys here.'**
  String get cryptoFinanceWaitingOwner;

  /// No description provided for @cryptoFinanceFinishContribution.
  ///
  /// In en, this message translates to:
  /// **'Finish financial protection'**
  String get cryptoFinanceFinishContribution;

  /// No description provided for @cryptoFinanceAcceptContribution.
  ///
  /// In en, this message translates to:
  /// **'I reviewed the available financial data and approve preparing its protection. The starting snapshot may be older.'**
  String get cryptoFinanceAcceptContribution;

  /// No description provided for @cryptoFinanceApproveContribution.
  ///
  /// In en, this message translates to:
  /// **'Approve financial preparation'**
  String get cryptoFinanceApproveContribution;

  /// No description provided for @cryptoReplaceRecoveryConfirm.
  ///
  /// In en, this message translates to:
  /// **'Replace recovery keys and revoke previous devices'**
  String get cryptoReplaceRecoveryConfirm;

  /// No description provided for @cryptoKeyContributionTitle.
  ///
  /// In en, this message translates to:
  /// **'Approve new space keys'**
  String get cryptoKeyContributionTitle;

  /// No description provided for @cryptoKeyContributionExplanation.
  ///
  /// In en, this message translates to:
  /// **'When ownership or finance access changes, the authorized recipients prepare their own keys. A previous owner who leaves does not receive the new keys. Preparation is saved and can continue after reopening.'**
  String get cryptoKeyContributionExplanation;

  /// No description provided for @cryptoKeyContributionEmpty.
  ///
  /// In en, this message translates to:
  /// **'There are no key approval requests available to you.'**
  String get cryptoKeyContributionEmpty;

  /// No description provided for @cryptoKeyContributionOffer.
  ///
  /// In en, this message translates to:
  /// **'Prepare my new key'**
  String get cryptoKeyContributionOffer;

  /// No description provided for @cryptoKeyContributionSign.
  ///
  /// In en, this message translates to:
  /// **'Approve the complete proposal'**
  String get cryptoKeyContributionSign;

  /// No description provided for @cryptoKeyContributionPublish.
  ///
  /// In en, this message translates to:
  /// **'Finish sharing my keys'**
  String get cryptoKeyContributionPublish;

  /// No description provided for @cryptoKeyContributionAcceptOwner.
  ///
  /// In en, this message translates to:
  /// **'Accept ownership and checked keys'**
  String get cryptoKeyContributionAcceptOwner;

  /// No description provided for @cryptoKeyContributionPending.
  ///
  /// In en, this message translates to:
  /// **'Preparation is waiting for another authorized member or the owner. Refresh to continue the same proposal.'**
  String get cryptoKeyContributionPending;

  /// No description provided for @cryptoScopeManageMembers.
  ///
  /// In en, this message translates to:
  /// **'Members and ownership transfer'**
  String get cryptoScopeManageMembers;

  /// No description provided for @cryptoScopeMember.
  ///
  /// In en, this message translates to:
  /// **'Member'**
  String get cryptoScopeMember;

  /// No description provided for @cryptoScopeOwner.
  ///
  /// In en, this message translates to:
  /// **'Owner'**
  String get cryptoScopeOwner;

  /// No description provided for @cryptoScopeViewer.
  ///
  /// In en, this message translates to:
  /// **'Viewer'**
  String get cryptoScopeViewer;

  /// No description provided for @cryptoScopeRemoveMember.
  ///
  /// In en, this message translates to:
  /// **'Remove access'**
  String get cryptoScopeRemoveMember;

  /// No description provided for @cryptoScopeTransferExplanation.
  ///
  /// In en, this message translates to:
  /// **'The new owner must prepare a new key and accept the transfer in their app. A finance reader approves financial keys separately. New connected changes wait until preparation finishes; local data remains available.'**
  String get cryptoScopeTransferExplanation;

  /// No description provided for @cryptoScopeResumePreparation.
  ///
  /// In en, this message translates to:
  /// **'Continue saved preparation'**
  String get cryptoScopeResumePreparation;

  /// No description provided for @cryptoScopeCancelPreparation.
  ///
  /// In en, this message translates to:
  /// **'Cancel this proposal'**
  String get cryptoScopeCancelPreparation;

  /// No description provided for @cryptoRebindLocalDevice.
  ///
  /// In en, this message translates to:
  /// **'Use approved keys already on this device'**
  String get cryptoRebindLocalDevice;

  /// No description provided for @cryptoScopeReviewLocal.
  ///
  /// In en, this message translates to:
  /// **'Review data already on this device'**
  String get cryptoScopeReviewLocal;

  /// No description provided for @cryptoEmailVerificationRequired.
  ///
  /// In en, this message translates to:
  /// **'Verify your email address before entering connected account data. Local use remains available.'**
  String get cryptoEmailVerificationRequired;

  /// No description provided for @cryptoInvitationPendingKeys.
  ///
  /// In en, this message translates to:
  /// **'Invitation accepted. The sender can finish granting access in their app. You can check access again or keep working locally.'**
  String get cryptoInvitationPendingKeys;

  /// No description provided for @cryptoInvitationVerifyCreator.
  ///
  /// In en, this message translates to:
  /// **'Review the invitation, then join when you are ready. The app checks the account’s protection automatically.'**
  String get cryptoInvitationVerifyCreator;

  /// No description provided for @cryptoUnavailableSpace.
  ///
  /// In en, this message translates to:
  /// **'Unavailable space'**
  String get cryptoUnavailableSpace;

  /// No description provided for @cryptoUnavailableTitle.
  ///
  /// In en, this message translates to:
  /// **'Keep unavailable spaces'**
  String get cryptoUnavailableTitle;

  /// No description provided for @cryptoUnavailableExplanation.
  ///
  /// In en, this message translates to:
  /// **'These previously used spaces are currently unavailable. Their upgrade and protection are not confirmed. Local data and unsent changes remain available for viewing and export; this confirmation grants no access.'**
  String get cryptoUnavailableExplanation;

  /// No description provided for @cryptoUnavailableConfirm.
  ///
  /// In en, this message translates to:
  /// **'I understand; keep local data'**
  String get cryptoUnavailableConfirm;

  /// No description provided for @cryptoContinueLocally.
  ///
  /// In en, this message translates to:
  /// **'Continue locally'**
  String get cryptoContinueLocally;

  /// No description provided for @cryptoInvitationGrantTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm access'**
  String get cryptoInvitationGrantTitle;

  /// No description provided for @cryptoInvitationGrantExplanation.
  ///
  /// In en, this message translates to:
  /// **'The recipient accepted the invitation. Review their permissions, then confirm access.'**
  String get cryptoInvitationGrantExplanation;

  /// No description provided for @cryptoInvitationGrantConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm access'**
  String get cryptoInvitationGrantConfirm;

  /// No description provided for @accountRecoveryV2Pending.
  ///
  /// In en, this message translates to:
  /// **'First save and verify this account’s recovery file. Then finish protection for connected spaces. Existing server copies remain until their removal is separately confirmed.'**
  String get accountRecoveryV2Pending;

  /// No description provided for @accountRecoveryV2Prepared.
  ///
  /// In en, this message translates to:
  /// **'Account recovery and this device’s keys are ready. The next step checks each space’s protection; unfinished spaces retain local data and queued changes.'**
  String get accountRecoveryV2Prepared;

  /// No description provided for @financeAuditUnknownTime.
  ///
  /// In en, this message translates to:
  /// **'Change time unknown'**
  String get financeAuditUnknownTime;

  /// No description provided for @financeAuditAuthorTime.
  ///
  /// In en, this message translates to:
  /// **'Time reported by the author'**
  String get financeAuditAuthorTime;

  /// No description provided for @cryptoRestoreTitle.
  ///
  /// In en, this message translates to:
  /// **'Verify restored backup'**
  String get cryptoRestoreTitle;

  /// No description provided for @cryptoRestoreExplanation.
  ///
  /// In en, this message translates to:
  /// **'We check all retained backups and confirmed identities. Imported changes are not sent automatically. Local data and drafts remain preserved.'**
  String get cryptoRestoreExplanation;

  /// No description provided for @cryptoRestoreCompareIdentities.
  ///
  /// In en, this message translates to:
  /// **'First compare member identities through a trusted channel.'**
  String get cryptoRestoreCompareIdentities;

  /// No description provided for @cryptoRestoreHistoryPending.
  ///
  /// In en, this message translates to:
  /// **'Some history needs review by the space owner. The server snapshot may be older; original evidence remains preserved.'**
  String get cryptoRestoreHistoryPending;

  /// No description provided for @cryptoRestoreVerify.
  ///
  /// In en, this message translates to:
  /// **'Verify retained backups'**
  String get cryptoRestoreVerify;

  /// No description provided for @cryptoRestoreConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm verified evidence'**
  String get cryptoRestoreConfirm;

  /// No description provided for @cryptoRestoreKeys.
  ///
  /// In en, this message translates to:
  /// **'Import recovery file for viewing'**
  String get cryptoRestoreKeys;

  /// No description provided for @cryptoRestoreComplete.
  ///
  /// In en, this message translates to:
  /// **'Evidence is verified. Imported requests remain separate until you explicitly resume your work.'**
  String get cryptoRestoreComplete;

  /// No description provided for @cryptoRestoreCounts.
  ///
  /// In en, this message translates to:
  /// **'Backups: {backups} · spaces: {scopes} · records: {records}'**
  String cryptoRestoreCounts(int backups, int scopes, int records);

  /// No description provided for @cryptoRestoreDraft.
  ///
  /// In en, this message translates to:
  /// **'Recovered local file'**
  String get cryptoRestoreDraft;

  /// No description provided for @preservedFilesTitle.
  ///
  /// In en, this message translates to:
  /// **'Preserved device files'**
  String get preservedFilesTitle;

  /// No description provided for @preservedFilesExplanation.
  ///
  /// In en, this message translates to:
  /// **'These are old imported or exported copies from this installation. They may belong to different accounts and are not automatically included in the selected account’s backup. Select one file and save an encrypted copy, or explicitly save its original bytes without additional encryption. Unidentified files and copies larger than 64 MiB remain on the device; this view does not confirm their removal or contents. Opening a copy installs or sends nothing.'**
  String get preservedFilesExplanation;

  /// No description provided for @preservedFilesReview.
  ///
  /// In en, this message translates to:
  /// **'I selected this file and authorize exporting its contents, including data from another account on this device.'**
  String get preservedFilesReview;

  /// No description provided for @preservedFilesSaveOriginal.
  ///
  /// In en, this message translates to:
  /// **'Save original file'**
  String get preservedFilesSaveOriginal;

  /// No description provided for @preservedFilesOpen.
  ///
  /// In en, this message translates to:
  /// **'Open an encrypted preserved file'**
  String get preservedFilesOpen;

  /// No description provided for @preservedFilesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No preserved files in this page.'**
  String get preservedFilesEmpty;

  /// No description provided for @preservedFilesNext.
  ///
  /// In en, this message translates to:
  /// **'Next files'**
  String get preservedFilesNext;

  /// No description provided for @recoveryHistoricalExportsRetained.
  ///
  /// In en, this message translates to:
  /// **'Some old files exceed the safe transfer limit or could not be safely identified. They remain on the device; protection of those copies is not confirmed. Preserved files are available in Settings.'**
  String get recoveryHistoricalExportsRetained;

  /// No description provided for @backupPendingFilesNeedAccess.
  ///
  /// In en, this message translates to:
  /// **'Connect and verify access to the spaces containing pending files, then retry the backup. Without verified access, duplicate copies cannot be safely combined within the size limit. Original data and pending work remain on this device.'**
  String get backupPendingFilesNeedAccess;

  /// No description provided for @deletionCryptoRetention.
  ///
  /// In en, this message translates to:
  /// **'Shared encrypted records and their exact signed history remain available to other members. Encrypted historical backups and key wrappers inside old signatures may remain. Your login, devices and private recovery access are removed. Existing copies cannot be erased. Shared spaces stay read-only until a remaining authorized manager changes the keys. Frozen migration sources may also remain until their separately reviewed cleanup.'**
  String get deletionCryptoRetention;

  /// No description provided for @deletionCryptoPreserve.
  ///
  /// In en, this message translates to:
  /// **'Keep shared history; remove my access'**
  String get deletionCryptoPreserve;

  /// No description provided for @deletionCryptoDeletePrivate.
  ///
  /// In en, this message translates to:
  /// **'Delete this wholly private encrypted space'**
  String get deletionCryptoDeletePrivate;

  /// No description provided for @deletionCryptoChoose.
  ///
  /// In en, this message translates to:
  /// **'Choose what happens to this encrypted space'**
  String get deletionCryptoChoose;

  /// No description provided for @deletionCryptoScope.
  ///
  /// In en, this message translates to:
  /// **'Encrypted space'**
  String get deletionCryptoScope;

  /// No description provided for @deletionWithoutKeys.
  ///
  /// In en, this message translates to:
  /// **'Delete account without recovery keys'**
  String get deletionWithoutKeys;

  /// No description provided for @deletionWithoutKeysExplanation.
  ///
  /// In en, this message translates to:
  /// **'You can review account deletion using your password and, if enabled, a verification code. A recovery file is not required.'**
  String get deletionWithoutKeysExplanation;

  /// No description provided for @deletionCryptoAcknowledge.
  ///
  /// In en, this message translates to:
  /// **'I understand that my login and private access will be removed permanently, while other members retain shared encrypted history and existing copies.'**
  String get deletionCryptoAcknowledge;

  /// No description provided for @scopeDeleteCryptoRetention.
  ///
  /// In en, this message translates to:
  /// **'Active data and access are removed. Signed history, earlier backups and frozen migration sources may remain. This does not erase keys or copies already held by other members.'**
  String get scopeDeleteCryptoRetention;

  /// No description provided for @accountRecoveryScopesPending.
  ///
  /// In en, this message translates to:
  /// **'Account access is restored. Some spaces or saved recovery work still need verification. Recovered data is kept. Select your recovery file again to continue; device approval will not be repeated.'**
  String get accountRecoveryScopesPending;

  /// No description provided for @accountRecoveryScopesRetry.
  ///
  /// In en, this message translates to:
  /// **'Continue restoring spaces'**
  String get accountRecoveryScopesRetry;

  /// No description provided for @accountRecoveryUseRecovered.
  ///
  /// In en, this message translates to:
  /// **'Open recovered spaces'**
  String get accountRecoveryUseRecovered;

  /// No description provided for @hostingDisclosureTitle.
  ///
  /// In en, this message translates to:
  /// **'Hosting and trust'**
  String get hostingDisclosureTitle;

  /// No description provided for @hostingOperatorNotProvided.
  ///
  /// In en, this message translates to:
  /// **'The server has not provided an operator name.'**
  String get hostingOperatorNotProvided;

  /// No description provided for @hostingOperatorSupplied.
  ///
  /// In en, this message translates to:
  /// **'Operator (supplied by this server): {name}'**
  String hostingOperatorSupplied(String name);

  /// No description provided for @hostingContactSupplied.
  ///
  /// In en, this message translates to:
  /// **'Contact (supplied by this server): {contact}'**
  String hostingContactSupplied(String contact);

  /// No description provided for @hostingTrustExplanation.
  ///
  /// In en, this message translates to:
  /// **'The operator manages accounts and connects users. By continuing, you trust it to identify users correctly. With E2EE, content is unlocked on devices; the app alerts you to an unexpected identity change.'**
  String get hostingTrustExplanation;

  /// No description provided for @cryptoSharingIdentityChanged.
  ///
  /// In en, this message translates to:
  /// **'The account identity changed or does not match the saved trust. Access is blocked for protection. Verify the person and hosting through a known channel before continuing.'**
  String get cryptoSharingIdentityChanged;

  /// No description provided for @cryptoSharingCheckAccess.
  ///
  /// In en, this message translates to:
  /// **'Check access'**
  String get cryptoSharingCheckAccess;

  /// No description provided for @cryptoSharingAccessLabel.
  ///
  /// In en, this message translates to:
  /// **'Access'**
  String get cryptoSharingAccessLabel;

  /// No description provided for @cryptoSharingFinanceWrite.
  ///
  /// In en, this message translates to:
  /// **'Finances: view and edit'**
  String get cryptoSharingFinanceWrite;

  /// No description provided for @cryptoSharingFinanceRead.
  ///
  /// In en, this message translates to:
  /// **'Finances: view only'**
  String get cryptoSharingFinanceRead;

  /// No description provided for @cryptoSharingFinanceNone.
  ///
  /// In en, this message translates to:
  /// **'No access to finances'**
  String get cryptoSharingFinanceNone;

  /// No description provided for @cryptoSharingManageAccess.
  ///
  /// In en, this message translates to:
  /// **'Can manage member access.'**
  String get cryptoSharingManageAccess;

  /// No description provided for @cryptoSharingExistingContent.
  ///
  /// In en, this message translates to:
  /// **'Existing content included'**
  String get cryptoSharingExistingContent;

  /// No description provided for @cryptoSharingContent.
  ///
  /// In en, this message translates to:
  /// **'Content'**
  String get cryptoSharingContent;

  /// No description provided for @hostingOperatorUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Operator information is unavailable.'**
  String get hostingOperatorUnavailable;

  /// No description provided for @cryptoSharingFinishInheritedProjects.
  ///
  /// In en, this message translates to:
  /// **'Finish project access'**
  String get cryptoSharingFinishInheritedProjects;

  /// No description provided for @cryptoSharingProjectsPending.
  ///
  /// In en, this message translates to:
  /// **'Access to the space is confirmed. Project access is still being prepared. Continue in Pending approvals.'**
  String get cryptoSharingProjectsPending;

  /// No description provided for @cryptoSharingAccessChanged.
  ///
  /// In en, this message translates to:
  /// **'Access to the space or projects changed. Review the permissions again before continuing.'**
  String get cryptoSharingAccessChanged;

  /// No description provided for @organizerSettingsDescription.
  ///
  /// In en, this message translates to:
  /// **'Appearance, reminders, backups and protection for local and connected spaces.'**
  String get organizerSettingsDescription;

  /// No description provided for @moderationPolicyUnknown.
  ///
  /// In en, this message translates to:
  /// **'Acceptance status has not been checked. Open the rules to check it.'**
  String get moderationPolicyUnknown;

  /// No description provided for @financePlanAllAccountsNetChange.
  ///
  /// In en, this message translates to:
  /// **'This view combines net changes in the selected currency. Account opening balances are excluded; select an account to see its projected balance.'**
  String get financePlanAllAccountsNetChange;

  /// No description provided for @financePlanOpeningBalanceLabel.
  ///
  /// In en, this message translates to:
  /// **'Opening balance'**
  String get financePlanOpeningBalanceLabel;

  /// No description provided for @cryptoMigrationReviewDescription.
  ///
  /// In en, this message translates to:
  /// **'Review the protection status of the connected spaces listed below. Available actions depend on each space’s verified state.'**
  String get cryptoMigrationReviewDescription;

  /// No description provided for @cryptoMigrationReviewReady.
  ///
  /// In en, this message translates to:
  /// **'No further preparation steps are listed for the available spaces. Check and finish to verify account protection.'**
  String get cryptoMigrationReviewReady;

  /// No description provided for @cryptoMigrationLocalPreserved.
  ///
  /// In en, this message translates to:
  /// **'Your local data remains available. Each connected space has its own protection status.'**
  String get cryptoMigrationLocalPreserved;

  /// No description provided for @cryptoMigrationFinishReview.
  ///
  /// In en, this message translates to:
  /// **'Check and finish'**
  String get cryptoMigrationFinishReview;

  /// No description provided for @sharingRedirectRejected.
  ///
  /// In en, this message translates to:
  /// **'The app rejected a server redirect. Local changes remain on this device. Check the configured server address.'**
  String get sharingRedirectRejected;

  /// No description provided for @sharingProjectMembersAction.
  ///
  /// In en, this message translates to:
  /// **'Sharing and members'**
  String get sharingProjectMembersAction;

  /// No description provided for @sharingMemberNameUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Name unavailable · {accountId}'**
  String sharingMemberNameUnavailable(String accountId);

  /// No description provided for @sharingProjectMembershipUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Membership for this project is not ready yet. Finish synchronizing the project first.'**
  String get sharingProjectMembershipUnavailable;

  /// No description provided for @cryptoInvitationTargetUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Encrypted invitation. The name becomes visible after the owner confirms access.'**
  String get cryptoInvitationTargetUnavailable;

  /// No description provided for @cryptoInvitationSenderUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Sender details unavailable'**
  String get cryptoInvitationSenderUnavailable;

  /// No description provided for @cryptoInvitationReview.
  ///
  /// In en, this message translates to:
  /// **'Review invitation'**
  String get cryptoInvitationReview;

  /// No description provided for @cryptoInvitationAcceptedNeedsApproval.
  ///
  /// In en, this message translates to:
  /// **'Invitation accepted — confirm access'**
  String get cryptoInvitationAcceptedNeedsApproval;

  /// No description provided for @cryptoInvitationContentAccess.
  ///
  /// In en, this message translates to:
  /// **'This shares existing content and future changes according to the permissions above.'**
  String get cryptoInvitationContentAccess;

  /// No description provided for @cryptoInvitationAcceptanceUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This device cannot verify the saved acceptance. Open the invitation on the device where you accepted it. Your local data is preserved.'**
  String get cryptoInvitationAcceptanceUnavailable;

  /// No description provided for @sharingInvitationNewAccountAccess.
  ///
  /// In en, this message translates to:
  /// **'If the recipient creates a new account, access can be completed after acceptance when you next use the app. If your confirmation is needed, open the invitation in Notifications or Sharing and members.'**
  String get sharingInvitationNewAccountAccess;

  /// No description provided for @organizerNewerVersion.
  ///
  /// In en, this message translates to:
  /// **'A newer version is available. Your draft is preserved.'**
  String get organizerNewerVersion;

  /// No description provided for @organizerFinanceChoicesLoading.
  ///
  /// In en, this message translates to:
  /// **'Preparing cost accounts. You can already edit and save the task.'**
  String get organizerFinanceChoicesLoading;

  /// No description provided for @organizerFinanceChoicesUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Cost accounts are currently unavailable. You can still edit the task.'**
  String get organizerFinanceChoicesUnavailable;

  /// No description provided for @recordEditForbidden.
  ///
  /// In en, this message translates to:
  /// **'The space owner or author can edit this record; an assigned user can also edit a task.'**
  String get recordEditForbidden;

  /// No description provided for @recordDeleteForbidden.
  ///
  /// In en, this message translates to:
  /// **'The space owner or author can delete this record.'**
  String get recordDeleteForbidden;

  /// No description provided for @recordAssignmentForbidden.
  ///
  /// In en, this message translates to:
  /// **'The space owner or author can change the task assignment.'**
  String get recordAssignmentForbidden;

  /// No description provided for @sharingRestoreRecord.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get sharingRestoreRecord;

  /// No description provided for @sharingRestorePairedPending.
  ///
  /// In en, this message translates to:
  /// **'This record is linked to a task cost, or its financial links could not be verified. Restore was not completed. Your draft is retained.'**
  String get sharingRestorePairedPending;

  /// No description provided for @sharingRestoreBlobPending.
  ///
  /// In en, this message translates to:
  /// **'This restore needs a new large encrypted upload. Restore was not completed. Your draft is retained.'**
  String get sharingRestoreBlobPending;

  /// No description provided for @sharingRestoreTablePending.
  ///
  /// In en, this message translates to:
  /// **'This deleted table cannot obtain the editing lease required for restore. Restore was not completed. Your draft is retained.'**
  String get sharingRestoreTablePending;

  /// No description provided for @sharingRestoreHistoryPending.
  ///
  /// In en, this message translates to:
  /// **'Restore is waiting for verified history or server support. Your draft is retained.'**
  String get sharingRestoreHistoryPending;

  /// No description provided for @sharingRestoreForbidden.
  ///
  /// In en, this message translates to:
  /// **'Only the space owner or original author can restore this record. Your draft is retained.'**
  String get sharingRestoreForbidden;

  /// No description provided for @cryptoProtectionCatalogChanged.
  ///
  /// In en, this message translates to:
  /// **'Connected spaces have changed. You can review protection later.'**
  String get cryptoProtectionCatalogChanged;

  /// No description provided for @cryptoProtectionChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking protection status.'**
  String get cryptoProtectionChecking;

  /// No description provided for @cryptoProtectionUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Protection review is currently unavailable. Try again later.'**
  String get cryptoProtectionUnavailable;

  /// No description provided for @cryptoProtectionReview.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get cryptoProtectionReview;

  /// No description provided for @cryptoProtectionRetry.
  ///
  /// In en, this message translates to:
  /// **'Check again'**
  String get cryptoProtectionRetry;

  /// No description provided for @cryptoProtectionDetails.
  ///
  /// In en, this message translates to:
  /// **'Protection details'**
  String get cryptoProtectionDetails;

  /// No description provided for @cryptoProtectionBackToApp.
  ///
  /// In en, this message translates to:
  /// **'Back to app'**
  String get cryptoProtectionBackToApp;

  /// No description provided for @organizerDraftSharingUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Sharing is unavailable. You can finish your draft in this open form. Copy any changes you need before closing.'**
  String get organizerDraftSharingUnavailable;

  /// No description provided for @sharingCheckAllAccess.
  ///
  /// In en, this message translates to:
  /// **'Check all access'**
  String get sharingCheckAllAccess;

  /// No description provided for @sharingCheckingAllAccess.
  ///
  /// In en, this message translates to:
  /// **'Checking access…'**
  String get sharingCheckingAllAccess;

  /// No description provided for @sharingAccessReviewResult.
  ///
  /// In en, this message translates to:
  /// **'Check complete. Available spaces: {available}. Restored access: {restored}. Confirmed revocations: {revoked}. Still unverified: {unresolved}.'**
  String sharingAccessReviewResult(
    int available,
    int restored,
    int revoked,
    int unresolved,
  );

  /// No description provided for @sharingRecipientSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Type at least 2 characters of a name or username, or enter an exact email address.'**
  String get sharingRecipientSearchHint;

  /// No description provided for @sharingRecipientSearchEmpty.
  ///
  /// In en, this message translates to:
  /// **'No matching users on this server.'**
  String get sharingRecipientSearchEmpty;

  /// No description provided for @sharingRecipientSearchFailed.
  ///
  /// In en, this message translates to:
  /// **'Search is unavailable. You can still enter an exact username or email address.'**
  String get sharingRecipientSearchFailed;

  /// No description provided for @syncStatusChecked.
  ///
  /// In en, this message translates to:
  /// **'Account changes checked'**
  String get syncStatusChecked;

  /// No description provided for @syncStatusLastChangeCheckSuccess.
  ///
  /// In en, this message translates to:
  /// **'Last successful change check'**
  String get syncStatusLastChangeCheckSuccess;

  /// No description provided for @syncStatusLastChangeCheckAttempt.
  ///
  /// In en, this message translates to:
  /// **'Last change check attempt'**
  String get syncStatusLastChangeCheckAttempt;

  /// No description provided for @organizerReviewLatest.
  ///
  /// In en, this message translates to:
  /// **'Review latest changes'**
  String get organizerReviewLatest;

  /// No description provided for @organizerDraftCompareTitle.
  ///
  /// In en, this message translates to:
  /// **'Review task changes'**
  String get organizerDraftCompareTitle;

  /// No description provided for @organizerDraftCompareHelp.
  ///
  /// In en, this message translates to:
  /// **'Review the original, your draft and the latest version. Choose which version to keep for each conflict.'**
  String get organizerDraftCompareHelp;

  /// No description provided for @organizerDraftBase.
  ///
  /// In en, this message translates to:
  /// **'Original'**
  String get organizerDraftBase;

  /// No description provided for @organizerDraftMine.
  ///
  /// In en, this message translates to:
  /// **'My draft'**
  String get organizerDraftMine;

  /// No description provided for @organizerDraftLatest.
  ///
  /// In en, this message translates to:
  /// **'Latest'**
  String get organizerDraftLatest;

  /// No description provided for @organizerDraftApply.
  ///
  /// In en, this message translates to:
  /// **'Apply to draft'**
  String get organizerDraftApply;

  /// No description provided for @organizerDraftReviewStale.
  ///
  /// In en, this message translates to:
  /// **'The task or access changed during review. Your draft is preserved. Review the latest changes again.'**
  String get organizerDraftReviewStale;

  /// No description provided for @organizerDraftAssignment.
  ///
  /// In en, this message translates to:
  /// **'Project and people'**
  String get organizerDraftAssignment;

  /// No description provided for @organizerDraftSchedule.
  ///
  /// In en, this message translates to:
  /// **'Schedule'**
  String get organizerDraftSchedule;

  /// No description provided for @organizerDraftPlanning.
  ///
  /// In en, this message translates to:
  /// **'Planning details'**
  String get organizerDraftPlanning;

  /// No description provided for @organizerDraftCompletion.
  ///
  /// In en, this message translates to:
  /// **'Completion'**
  String get organizerDraftCompletion;

  /// No description provided for @organizerDraftTimer.
  ///
  /// In en, this message translates to:
  /// **'Timer'**
  String get organizerDraftTimer;

  /// No description provided for @organizerDraftCost.
  ///
  /// In en, this message translates to:
  /// **'Task cost'**
  String get organizerDraftCost;

  /// No description provided for @organizerDraftPreviouslyPosted.
  ///
  /// In en, this message translates to:
  /// **'Previously posted'**
  String get organizerDraftPreviouslyPosted;

  /// No description provided for @inviteReviewLink.
  ///
  /// In en, this message translates to:
  /// **'Invitation link'**
  String get inviteReviewLink;

  /// No description provided for @inviteReviewCodeOption.
  ///
  /// In en, this message translates to:
  /// **'Enter a code and server instead'**
  String get inviteReviewCodeOption;

  /// No description provided for @inviteReviewCode.
  ///
  /// In en, this message translates to:
  /// **'Invitation code'**
  String get inviteReviewCode;

  /// No description provided for @inviteReviewVisibility.
  ///
  /// In en, this message translates to:
  /// **'Content you add is visible to members according to their permissions. You can view members in the space settings.'**
  String get inviteReviewVisibility;

  /// No description provided for @recoveryReviewLocalBrief.
  ///
  /// In en, this message translates to:
  /// **'This file helps unlock the encrypted data from this installation. Keep it somewhere safe, outside this device.'**
  String get recoveryReviewLocalBrief;

  /// No description provided for @recoveryReviewAccountBrief.
  ///
  /// In en, this message translates to:
  /// **'This file helps you regain access if you lose your password and device. Keep it somewhere safe, outside this device.'**
  String get recoveryReviewAccountBrief;

  /// No description provided for @recoveryReviewDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'What the recovery file does'**
  String get recoveryReviewDetailsTitle;

  /// No description provided for @recoveryReviewReadMore.
  ///
  /// In en, this message translates to:
  /// **'Read more here'**
  String get recoveryReviewReadMore;

  /// No description provided for @recoveryReviewBackupExplanation.
  ///
  /// In en, this message translates to:
  /// **'The file contains keys, not a copy of your entries or attachments. To restore content, you also need the encrypted data from the server or a separate backup. Keep the file private; anyone who has it may be able to unlock those data.'**
  String get recoveryReviewBackupExplanation;

  /// No description provided for @emailLinkReviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm email'**
  String get emailLinkReviewTitle;

  /// No description provided for @emailLinkReviewDescription.
  ///
  /// In en, this message translates to:
  /// **'Confirm this email address for your current account. This does not accept an invitation.'**
  String get emailLinkReviewDescription;

  /// No description provided for @emailLinkReviewWrongAccount.
  ///
  /// In en, this message translates to:
  /// **'This link belongs to another account or server. Open Jivie with the account that requested this email. Your current account will stay signed in.'**
  String get emailLinkReviewWrongAccount;

  /// No description provided for @emailLinkReviewManualTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter the code from your email'**
  String get emailLinkReviewManualTitle;

  /// No description provided for @emailLinkReviewManualDescription.
  ///
  /// In en, this message translates to:
  /// **'Open the latest Jivie email and follow its confirmation link, or paste its one-time code here.'**
  String get emailLinkReviewManualDescription;

  /// No description provided for @autoInviteReviewProgress.
  ///
  /// In en, this message translates to:
  /// **'Enabling access …'**
  String get autoInviteReviewProgress;

  /// No description provided for @autoInviteReviewCompleted.
  ///
  /// In en, this message translates to:
  /// **'Access enabled'**
  String get autoInviteReviewCompleted;

  /// No description provided for @autoInviteReviewPending.
  ///
  /// In en, this message translates to:
  /// **'Access approval is still pending. The invitation is saved. Check again when a connection is available.'**
  String get autoInviteReviewPending;

  /// No description provided for @emailLinkReviewRefresh.
  ///
  /// In en, this message translates to:
  /// **'Check email status'**
  String get emailLinkReviewRefresh;

  /// No description provided for @emailLinkReviewCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Email address'**
  String get emailLinkReviewCardTitle;

  /// No description provided for @recoveryCheckTitle.
  ///
  /// In en, this message translates to:
  /// **'Check recovery file'**
  String get recoveryCheckTitle;

  /// No description provided for @recoveryCheckDescription.
  ///
  /// In en, this message translates to:
  /// **'Check whether a saved file unlocks this account’s keys. Recovery does not start and devices stay signed in.'**
  String get recoveryCheckDescription;

  /// No description provided for @recoveryCheckScope.
  ///
  /// In en, this message translates to:
  /// **'This check does not test installation recovery or a data backup, even with a combined file. Keep the file private.'**
  String get recoveryCheckScope;

  /// No description provided for @recoveryCheckSuccess.
  ///
  /// In en, this message translates to:
  /// **'The selected file unlocks this account’s keys. No recovery was performed. Installation recovery and data were not tested.'**
  String get recoveryCheckSuccess;

  /// No description provided for @recoveryCheckCancelled.
  ///
  /// In en, this message translates to:
  /// **'File selection cancelled. No file was checked.'**
  String get recoveryCheckCancelled;

  /// No description provided for @recoveryCheckProgress.
  ///
  /// In en, this message translates to:
  /// **'Selecting or checking the recovery file…'**
  String get recoveryCheckProgress;

  /// No description provided for @recoveryCheckUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This account file check is currently unavailable. Existing keys and data are preserved.'**
  String get recoveryCheckUnavailable;

  /// No description provided for @recoveryCheckSessionChanged.
  ///
  /// In en, this message translates to:
  /// **'Your session changed or expired. Sign in to the intended account and choose the file again.'**
  String get recoveryCheckSessionChanged;

  /// No description provided for @recoveryCheckSyncRequired.
  ///
  /// In en, this message translates to:
  /// **'Account protection has changed. Sync your data, then choose the file again to check it.'**
  String get recoveryCheckSyncRequired;

  /// No description provided for @recoveryCheckIdentity.
  ///
  /// In en, this message translates to:
  /// **'The file could not be verified against the trusted account keys. It may be an older file. Sync your data and check the current account recovery file.'**
  String get recoveryCheckIdentity;

  /// No description provided for @recoveryCheckNetwork.
  ///
  /// In en, this message translates to:
  /// **'The check needs a connection to your account server. Check your connection and try again.'**
  String get recoveryCheckNetwork;

  /// No description provided for @recoveryCheckInvalidFile.
  ///
  /// In en, this message translates to:
  /// **'This is not a valid recovery file for this account and server, or the file is damaged. Choose the correct account file.'**
  String get recoveryCheckInvalidFile;

  /// No description provided for @recoveryCheckFailed.
  ///
  /// In en, this message translates to:
  /// **'The recovery file could not be checked. Existing keys and data are preserved. Try again later.'**
  String get recoveryCheckFailed;

  /// No description provided for @recoveryCheckCiphertext.
  ///
  /// In en, this message translates to:
  /// **'The server’s account recovery material could not be verified. No recovery was performed. Try again later; if this continues, contact your server administrator without sending the recovery file.'**
  String get recoveryCheckCiphertext;

  /// No description provided for @accountPasswordChange.
  ///
  /// In en, this message translates to:
  /// **'Change password'**
  String get accountPasswordChange;

  /// No description provided for @accountCurrentPassword.
  ///
  /// In en, this message translates to:
  /// **'Current password'**
  String get accountCurrentPassword;

  /// No description provided for @accountPasswordChangeDescription.
  ///
  /// In en, this message translates to:
  /// **'Enter your current password and a new one. This device stays signed in, and your encryption keys stay the same. Other devices will need to sign in again.'**
  String get accountPasswordChangeDescription;

  /// No description provided for @accountPasswordChanged.
  ///
  /// In en, this message translates to:
  /// **'Password changed. This device stays signed in.'**
  String get accountPasswordChanged;

  /// No description provided for @accountPasswordChangeUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Password changes from account settings require a server update.'**
  String get accountPasswordChangeUnsupported;

  /// No description provided for @accountCurrentPasswordWrong.
  ///
  /// In en, this message translates to:
  /// **'The current password or two-factor code is incorrect. Your session stays active.'**
  String get accountCurrentPasswordWrong;

  /// No description provided for @accountSignedInReset.
  ///
  /// In en, this message translates to:
  /// **'Forgot your password? Send email'**
  String get accountSignedInReset;

  /// No description provided for @accountSignedInResetWarning.
  ///
  /// In en, this message translates to:
  /// **'Email reset is a separate option for this account. Confirming its code signs out all devices, including this one. Keep your recovery file: a password reset does not restore encryption keys or data.'**
  String get accountSignedInResetWarning;

  /// No description provided for @accountResetWrongAccount.
  ///
  /// In en, this message translates to:
  /// **'This reset code is for a different account or server. Nothing was changed.'**
  String get accountResetWrongAccount;

  /// No description provided for @accountPasswordChangeUncertain.
  ///
  /// In en, this message translates to:
  /// **'Confirmation could not be received. Your password may already have changed. Try the new password on another device or use email reset. This device stays signed in.'**
  String get accountPasswordChangeUncertain;

  /// No description provided for @syncHeldRequestsExplanation.
  ///
  /// In en, this message translates to:
  /// **'Held requests are still unconfirmed. Choose “Sync now” to check them again. If they remain held, open Error details and copy the safe reason code.'**
  String get syncHeldRequestsExplanation;

  /// No description provided for @syncCommandReceiptPending.
  ///
  /// In en, this message translates to:
  /// **'The server outcome of an existing sync request could not be confirmed. Local data and the original request are retained. Choose “Sync now” to check the confirmation again.'**
  String get syncCommandReceiptPending;

  /// No description provided for @syncHeldInventoryLimit.
  ///
  /// In en, this message translates to:
  /// **'The safe limit for checking held requests was reached. Existing requests and data are retained; sync is not confirmed. Copy the error details for review.'**
  String get syncHeldInventoryLimit;

  /// No description provided for @syncPaymentQuarantined.
  ///
  /// In en, this message translates to:
  /// **'A linked payment is held because its verification is incomplete. It remains separate from the sync request checks. Existing entries are retained; copy the error details for review.'**
  String get syncPaymentQuarantined;

  /// No description provided for @syncCommandRejected.
  ///
  /// In en, this message translates to:
  /// **'The server rejected an existing sync request. Sync is not confirmed. Existing data and the recorded outcome are retained; copy the error details for review.'**
  String get syncCommandRejected;

  /// No description provided for @syncScopeRotationRequired.
  ///
  /// In en, this message translates to:
  /// **'This space needs its encryption key update to finish before sync can continue. Review account protection. Local data and queued changes are retained.'**
  String get syncScopeRotationRequired;

  /// No description provided for @syncHeldPreviousReasonCaution.
  ///
  /// In en, this message translates to:
  /// **'A reason retained from an earlier held request describes that earlier attempt. It does not by itself confirm the current cause or that the required protection update is still unfinished.'**
  String get syncHeldPreviousReasonCaution;

  /// No description provided for @pushNoticeGeneric.
  ///
  /// In en, this message translates to:
  /// **'New notification'**
  String get pushNoticeGeneric;

  /// No description provided for @pushNoticeOpenDetails.
  ///
  /// In en, this message translates to:
  /// **'Open Jivie to view details.'**
  String get pushNoticeOpenDetails;

  /// No description provided for @pushNoticeTaskAssigned.
  ///
  /// In en, this message translates to:
  /// **'Task assigned to you'**
  String get pushNoticeTaskAssigned;

  /// No description provided for @pushNoticeTaskCreated.
  ///
  /// In en, this message translates to:
  /// **'Task added'**
  String get pushNoticeTaskCreated;

  /// No description provided for @pushNoticeTaskUpdated.
  ///
  /// In en, this message translates to:
  /// **'Task updated'**
  String get pushNoticeTaskUpdated;

  /// No description provided for @pushNoticeTaskCompleted.
  ///
  /// In en, this message translates to:
  /// **'Task completed'**
  String get pushNoticeTaskCompleted;

  /// No description provided for @pushNoticeTaskDeleted.
  ///
  /// In en, this message translates to:
  /// **'Task deleted'**
  String get pushNoticeTaskDeleted;

  /// No description provided for @pushNoticeEventAssigned.
  ///
  /// In en, this message translates to:
  /// **'Event assigned to you'**
  String get pushNoticeEventAssigned;

  /// No description provided for @pushNoticeEventCreated.
  ///
  /// In en, this message translates to:
  /// **'Event added'**
  String get pushNoticeEventCreated;

  /// No description provided for @pushNoticeEventUpdated.
  ///
  /// In en, this message translates to:
  /// **'Event updated'**
  String get pushNoticeEventUpdated;

  /// No description provided for @pushNoticeEventDeleted.
  ///
  /// In en, this message translates to:
  /// **'Event deleted'**
  String get pushNoticeEventDeleted;

  /// No description provided for @pushNoticeProjectCreated.
  ///
  /// In en, this message translates to:
  /// **'Project added'**
  String get pushNoticeProjectCreated;

  /// No description provided for @pushNoticeProjectUpdated.
  ///
  /// In en, this message translates to:
  /// **'Project updated'**
  String get pushNoticeProjectUpdated;

  /// No description provided for @pushNoticeProjectDeleted.
  ///
  /// In en, this message translates to:
  /// **'Project deleted'**
  String get pushNoticeProjectDeleted;

  /// No description provided for @pushNoticeShoppingListCreated.
  ///
  /// In en, this message translates to:
  /// **'Shopping list added'**
  String get pushNoticeShoppingListCreated;

  /// No description provided for @pushNoticeShoppingListUpdated.
  ///
  /// In en, this message translates to:
  /// **'Shopping list updated'**
  String get pushNoticeShoppingListUpdated;

  /// No description provided for @pushNoticeShoppingListDeleted.
  ///
  /// In en, this message translates to:
  /// **'Shopping list deleted'**
  String get pushNoticeShoppingListDeleted;

  /// No description provided for @pushNoticeShoppingItemCreated.
  ///
  /// In en, this message translates to:
  /// **'Item added to shopping list'**
  String get pushNoticeShoppingItemCreated;

  /// No description provided for @pushNoticeShoppingItemUpdated.
  ///
  /// In en, this message translates to:
  /// **'Shopping item updated'**
  String get pushNoticeShoppingItemUpdated;

  /// No description provided for @pushNoticeShoppingItemChecked.
  ///
  /// In en, this message translates to:
  /// **'Item marked as bought'**
  String get pushNoticeShoppingItemChecked;

  /// No description provided for @pushNoticeShoppingItemDeleted.
  ///
  /// In en, this message translates to:
  /// **'Item removed from shopping list'**
  String get pushNoticeShoppingItemDeleted;

  /// No description provided for @pushNoticeIdeaCreated.
  ///
  /// In en, this message translates to:
  /// **'Idea added'**
  String get pushNoticeIdeaCreated;

  /// No description provided for @pushNoticeIdeaUpdated.
  ///
  /// In en, this message translates to:
  /// **'Idea updated'**
  String get pushNoticeIdeaUpdated;

  /// No description provided for @pushNoticeIdeaDeleted.
  ///
  /// In en, this message translates to:
  /// **'Idea deleted'**
  String get pushNoticeIdeaDeleted;

  /// No description provided for @pushNoticeFinanceAccountCreated.
  ///
  /// In en, this message translates to:
  /// **'Financial account added'**
  String get pushNoticeFinanceAccountCreated;

  /// No description provided for @pushNoticeFinanceAccountUpdated.
  ///
  /// In en, this message translates to:
  /// **'Financial account updated'**
  String get pushNoticeFinanceAccountUpdated;

  /// No description provided for @pushNoticeFinanceAccountDeleted.
  ///
  /// In en, this message translates to:
  /// **'Financial account deleted'**
  String get pushNoticeFinanceAccountDeleted;

  /// No description provided for @pushNoticeFinanceEntryCreated.
  ///
  /// In en, this message translates to:
  /// **'Financial entry added'**
  String get pushNoticeFinanceEntryCreated;

  /// No description provided for @pushNoticeFinanceEntryUpdated.
  ///
  /// In en, this message translates to:
  /// **'Financial entry updated'**
  String get pushNoticeFinanceEntryUpdated;

  /// No description provided for @pushNoticeFinanceEntryDeleted.
  ///
  /// In en, this message translates to:
  /// **'Financial entry deleted'**
  String get pushNoticeFinanceEntryDeleted;

  /// No description provided for @pushNoticePersonalFinanceEntryCreated.
  ///
  /// In en, this message translates to:
  /// **'Financial entry added'**
  String get pushNoticePersonalFinanceEntryCreated;

  /// No description provided for @pushNoticePersonalFinanceEntryUpdated.
  ///
  /// In en, this message translates to:
  /// **'Financial entry updated'**
  String get pushNoticePersonalFinanceEntryUpdated;

  /// No description provided for @pushNoticePersonalFinanceEntryDeleted.
  ///
  /// In en, this message translates to:
  /// **'Financial entry deleted'**
  String get pushNoticePersonalFinanceEntryDeleted;

  /// No description provided for @pushNoticeFinanceTransferCreated.
  ///
  /// In en, this message translates to:
  /// **'Account transfer added'**
  String get pushNoticeFinanceTransferCreated;

  /// No description provided for @pushNoticeFinanceTransferUpdated.
  ///
  /// In en, this message translates to:
  /// **'Account transfer updated'**
  String get pushNoticeFinanceTransferUpdated;

  /// No description provided for @pushNoticeFinanceTransferDeleted.
  ///
  /// In en, this message translates to:
  /// **'Account transfer deleted'**
  String get pushNoticeFinanceTransferDeleted;

  /// No description provided for @pushNoticeReminderDue.
  ///
  /// In en, this message translates to:
  /// **'Reminder'**
  String get pushNoticeReminderDue;

  /// No description provided for @pushNoticeInvitationAccepted.
  ///
  /// In en, this message translates to:
  /// **'Invitation accepted'**
  String get pushNoticeInvitationAccepted;

  /// No description provided for @pushNoticeMemberJoined.
  ///
  /// In en, this message translates to:
  /// **'New space member'**
  String get pushNoticeMemberJoined;

  /// No description provided for @reminderNoticeTask.
  ///
  /// In en, this message translates to:
  /// **'Task reminder'**
  String get reminderNoticeTask;

  /// No description provided for @reminderNoticeTaskDue.
  ///
  /// In en, this message translates to:
  /// **'Task due'**
  String get reminderNoticeTaskDue;

  /// No description provided for @reminderNoticeTaskBeforeDue.
  ///
  /// In en, this message translates to:
  /// **'Task due soon'**
  String get reminderNoticeTaskBeforeDue;

  /// No description provided for @reminderNoticeEvent.
  ///
  /// In en, this message translates to:
  /// **'Event reminder'**
  String get reminderNoticeEvent;

  /// No description provided for @reminderNoticeEventStart.
  ///
  /// In en, this message translates to:
  /// **'Event starting'**
  String get reminderNoticeEventStart;

  /// No description provided for @reminderNoticeFinance.
  ///
  /// In en, this message translates to:
  /// **'Financial reminder'**
  String get reminderNoticeFinance;

  /// No description provided for @reminderNoticeSnoozed.
  ///
  /// In en, this message translates to:
  /// **'Snoozed reminder'**
  String get reminderNoticeSnoozed;

  /// No description provided for @financeOverviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get financeOverviewTitle;

  /// No description provided for @financeOverviewList.
  ///
  /// In en, this message translates to:
  /// **'All entries'**
  String get financeOverviewList;

  /// No description provided for @financeOverviewPlanning.
  ///
  /// In en, this message translates to:
  /// **'Plan & accounts'**
  String get financeOverviewPlanning;

  /// No description provided for @financeOverviewFilters.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get financeOverviewFilters;

  /// No description provided for @financeOverviewAccounts.
  ///
  /// In en, this message translates to:
  /// **'Accounts'**
  String get financeOverviewAccounts;

  /// No description provided for @financeOverviewIncome.
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get financeOverviewIncome;

  /// No description provided for @financeOverviewExpense.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get financeOverviewExpense;

  /// No description provided for @financeOverviewHelp.
  ///
  /// In en, this message translates to:
  /// **'About this overview'**
  String get financeOverviewHelp;

  /// No description provided for @financeOverviewHelpBody.
  ///
  /// In en, this message translates to:
  /// **'The overview covers six months before the selected month, that month, and six months after it. Whole year covers all twelve months of the selected year. Expand a month for its entries or collapse a year for its summary. Year totals cover only the displayed months.\n\nIncome and expenses include posted and dated planned entries. The planned portion is shown separately; monthly rules can contribute estimates that have not been saved as entries. Undated entries are kept separate.\n\nClosing balance includes account opening balances and all known cash movements through the end of the period. It is labelled expected for open and future periods, or when it includes planned movements. Without complete data or suitable opening balances, the period net change is shown instead of an account balance.\n\nTransfers between accounts are neither income nor expenses. Currencies are always shown separately.'**
  String get financeOverviewHelpBody;

  /// No description provided for @financeOverviewPrevious.
  ///
  /// In en, this message translates to:
  /// **'Previous six months'**
  String get financeOverviewPrevious;

  /// No description provided for @financeOverviewNext.
  ///
  /// In en, this message translates to:
  /// **'Next six months'**
  String get financeOverviewNext;

  /// No description provided for @financeOverviewCurrent.
  ///
  /// In en, this message translates to:
  /// **'Current month'**
  String get financeOverviewCurrent;

  /// No description provided for @financeOverviewClosing.
  ///
  /// In en, this message translates to:
  /// **'Closing balance'**
  String get financeOverviewClosing;

  /// No description provided for @financeOverviewExpectedClosing.
  ///
  /// In en, this message translates to:
  /// **'Expected balance'**
  String get financeOverviewExpectedClosing;

  /// No description provided for @financeOverviewNetChange.
  ///
  /// In en, this message translates to:
  /// **'Net change'**
  String get financeOverviewNetChange;

  /// No description provided for @financeOverviewExpectedNetChange.
  ///
  /// In en, this message translates to:
  /// **'Expected net change'**
  String get financeOverviewExpectedNetChange;

  /// No description provided for @financeOverviewPlannedPart.
  ///
  /// In en, this message translates to:
  /// **'Of which planned'**
  String get financeOverviewPlannedPart;

  /// No description provided for @financeOverviewIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Incomplete overview'**
  String get financeOverviewIncomplete;

  /// No description provided for @financeOverviewUndated.
  ///
  /// In en, this message translates to:
  /// **'Undated'**
  String get financeOverviewUndated;

  /// No description provided for @financeOverviewEmptyMonth.
  ///
  /// In en, this message translates to:
  /// **'No entries this month.'**
  String get financeOverviewEmptyMonth;

  /// No description provided for @financeOverviewPartialYear.
  ///
  /// In en, this message translates to:
  /// **'Displayed months'**
  String get financeOverviewPartialYear;

  /// No description provided for @financeOverviewEstimate.
  ///
  /// In en, this message translates to:
  /// **'Monthly rule estimate'**
  String get financeOverviewEstimate;

  /// No description provided for @financeOverviewDetailsHelp.
  ///
  /// In en, this message translates to:
  /// **'Balance, activity and plan'**
  String get financeOverviewDetailsHelp;

  /// No description provided for @financeOverviewUnknownBalance.
  ///
  /// In en, this message translates to:
  /// **'Balance unavailable'**
  String get financeOverviewUnknownBalance;

  /// No description provided for @financeOverviewRollingRange.
  ///
  /// In en, this message translates to:
  /// **'±6 months'**
  String get financeOverviewRollingRange;

  /// No description provided for @financeOverviewCalendarYear.
  ///
  /// In en, this message translates to:
  /// **'Whole year'**
  String get financeOverviewCalendarYear;

  /// No description provided for @financeOverviewPreviousYear.
  ///
  /// In en, this message translates to:
  /// **'Previous year'**
  String get financeOverviewPreviousYear;

  /// No description provided for @financeOverviewNextYear.
  ///
  /// In en, this message translates to:
  /// **'Next year'**
  String get financeOverviewNextYear;

  /// No description provided for @financeOverviewCurrentYear.
  ///
  /// In en, this message translates to:
  /// **'Current year'**
  String get financeOverviewCurrentYear;

  /// No description provided for @gardenPlayDefaultName.
  ///
  /// In en, this message translates to:
  /// **'My garden'**
  String get gardenPlayDefaultName;

  /// No description provided for @gardenPlayExplore.
  ///
  /// In en, this message translates to:
  /// **'Explore'**
  String get gardenPlayExplore;

  /// No description provided for @gardenPlayDraw.
  ///
  /// In en, this message translates to:
  /// **'Bed'**
  String get gardenPlayDraw;

  /// No description provided for @gardenPlayPlant.
  ///
  /// In en, this message translates to:
  /// **'Plant'**
  String get gardenPlayPlant;

  /// No description provided for @gardenPlayDrawHint.
  ///
  /// In en, this message translates to:
  /// **'Drag across the garden to draw a bed.'**
  String get gardenPlayDrawHint;

  /// No description provided for @gardenPlayPlantHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a bed for a plant, or drag to plant a row.'**
  String get gardenPlayPlantHint;

  /// No description provided for @gardenPlayExploreHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a bed or plant. Drag the selection to move it.'**
  String get gardenPlayExploreHint;

  /// No description provided for @gardenPlaySaved.
  ///
  /// In en, this message translates to:
  /// **'Saved on this device'**
  String get gardenPlaySaved;

  /// No description provided for @gardenPlaySaving.
  ///
  /// In en, this message translates to:
  /// **'Saving…'**
  String get gardenPlaySaving;

  /// No description provided for @gardenPlayUntouched.
  ///
  /// In en, this message translates to:
  /// **'Draw your first bed'**
  String get gardenPlayUntouched;

  /// No description provided for @gardenPlayPending.
  ///
  /// In en, this message translates to:
  /// **'Changes are not saved yet'**
  String get gardenPlayPending;

  /// No description provided for @gardenPlayRetry.
  ///
  /// In en, this message translates to:
  /// **'Try saving again'**
  String get gardenPlayRetry;

  /// No description provided for @gardenPlayRedo.
  ///
  /// In en, this message translates to:
  /// **'Redo'**
  String get gardenPlayRedo;

  /// No description provided for @gardenPlayDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get gardenPlayDetails;

  /// No description provided for @gardenPlayDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get gardenPlayDone;

  /// No description provided for @gardenPlayPlan.
  ///
  /// In en, this message translates to:
  /// **'Planning'**
  String get gardenPlayPlan;

  /// No description provided for @gardenPlayPlantedToday.
  ///
  /// In en, this message translates to:
  /// **'Planted today'**
  String get gardenPlayPlantedToday;

  /// No description provided for @gardenPlayPlantHere.
  ///
  /// In en, this message translates to:
  /// **'Place in the centre'**
  String get gardenPlayPlantHere;

  /// No description provided for @gardenPlayAddBed.
  ///
  /// In en, this message translates to:
  /// **'Add a bed in the centre'**
  String get gardenPlayAddBed;

  /// No description provided for @gardenPlayCollection.
  ///
  /// In en, this message translates to:
  /// **'My garden journal'**
  String get gardenPlayCollection;

  /// No description provided for @gardenPlayFirstBed.
  ///
  /// In en, this message translates to:
  /// **'First bed'**
  String get gardenPlayFirstBed;

  /// No description provided for @gardenPlayFirstPlant.
  ///
  /// In en, this message translates to:
  /// **'First planting'**
  String get gardenPlayFirstPlant;

  /// No description provided for @gardenPlayFirstHarvest.
  ///
  /// In en, this message translates to:
  /// **'First harvest'**
  String get gardenPlayFirstHarvest;

  /// No description provided for @gardenPlayVariety.
  ///
  /// In en, this message translates to:
  /// **'A varied garden'**
  String get gardenPlayVariety;

  /// No description provided for @gardenPlayVarietyHint.
  ///
  /// In en, this message translates to:
  /// **'Three different planted crops'**
  String get gardenPlayVarietyHint;

  /// No description provided for @gardenPlayAchievementLocked.
  ///
  /// In en, this message translates to:
  /// **'Still growing'**
  String get gardenPlayAchievementLocked;

  /// No description provided for @gardenPlayAchievementUnlocked.
  ///
  /// In en, this message translates to:
  /// **'Earned'**
  String get gardenPlayAchievementUnlocked;

  /// No description provided for @gardenPlayNextBed.
  ///
  /// In en, this message translates to:
  /// **'Start with a bed. Draw on the empty garden.'**
  String get gardenPlayNextBed;

  /// No description provided for @gardenPlayNextPlant.
  ///
  /// In en, this message translates to:
  /// **'Your bed is ready for its first plant.'**
  String get gardenPlayNextPlant;

  /// No description provided for @gardenPlayNextHarvest.
  ///
  /// In en, this message translates to:
  /// **'Your garden is growing. Record the harvest when you pick it.'**
  String get gardenPlayNextHarvest;

  /// No description provided for @gardenPlayGrowing.
  ///
  /// In en, this message translates to:
  /// **'Your garden has a story to tell.'**
  String get gardenPlayGrowing;

  /// No description provided for @gardenPlayCollectionEmpty.
  ///
  /// In en, this message translates to:
  /// **'Crops you mark as actually planted appear here.'**
  String get gardenPlayCollectionEmpty;

  /// No description provided for @gardenPlaySavedHelp.
  ///
  /// In en, this message translates to:
  /// **'Each completed action is saved on this device. A shared garden syncs in the background. Undo saves a new change.'**
  String get gardenPlaySavedHelp;

  /// No description provided for @gardenPlayUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This garden is no longer accessible in the current space.'**
  String get gardenPlayUnavailable;

  /// No description provided for @gardenPlayConflict.
  ///
  /// In en, this message translates to:
  /// **'The garden changed while you were editing. Your changes are kept; automatic saving has stopped.'**
  String get gardenPlayConflict;

  /// No description provided for @gardenPlayReload.
  ///
  /// In en, this message translates to:
  /// **'Open the latest saved version'**
  String get gardenPlayReload;

  /// No description provided for @gardenPlayDiscardBody.
  ///
  /// In en, this message translates to:
  /// **'Unsaved changes will be discarded. Continue?'**
  String get gardenPlayDiscardBody;

  /// No description provided for @gardenPlayNewSeason.
  ///
  /// In en, this message translates to:
  /// **'Add a year'**
  String get gardenPlayNewSeason;

  /// No description provided for @gardenPlayCopySeason.
  ///
  /// In en, this message translates to:
  /// **'Copy as a plan'**
  String get gardenPlayCopySeason;

  /// No description provided for @gardenPlayNoPlantSelected.
  ///
  /// In en, this message translates to:
  /// **'Choose a crop and place it in a bed.'**
  String get gardenPlayNoPlantSelected;

  /// No description provided for @gardenPlayAppearance.
  ///
  /// In en, this message translates to:
  /// **'Your garden blossoms as you reach milestones.'**
  String get gardenPlayAppearance;

  /// No description provided for @gardenPlayPlantCount.
  ///
  /// In en, this message translates to:
  /// **'Plantings'**
  String get gardenPlayPlantCount;

  /// No description provided for @gardenPlayRow.
  ///
  /// In en, this message translates to:
  /// **'Row'**
  String get gardenPlayRow;

  /// No description provided for @gardenPlayPoint.
  ///
  /// In en, this message translates to:
  /// **'Plant'**
  String get gardenPlayPoint;

  /// No description provided for @gardenPlayPlanHelp.
  ///
  /// In en, this message translates to:
  /// **'A plan stays planned. “Planted today” records today’s date.'**
  String get gardenPlayPlanHelp;

  /// No description provided for @gardenPlayAutosaveDetails.
  ///
  /// In en, this message translates to:
  /// **'Valid entries are saved automatically.'**
  String get gardenPlayAutosaveDetails;

  /// No description provided for @gardenPlayGeometryShared.
  ///
  /// In en, this message translates to:
  /// **'The bed layout is shared across years; plantings belong to individual seasons.'**
  String get gardenPlayGeometryShared;

  /// No description provided for @gardenPlayDuplicate.
  ///
  /// In en, this message translates to:
  /// **'Duplicate bed'**
  String get gardenPlayDuplicate;

  /// No description provided for @gardenPlayCopySuffix.
  ///
  /// In en, this message translates to:
  /// **'copy'**
  String get gardenPlayCopySuffix;

  /// No description provided for @gardenPlayCustomYear.
  ///
  /// In en, this message translates to:
  /// **'Season year'**
  String get gardenPlayCustomYear;

  /// No description provided for @gardenPlayInvalidField.
  ///
  /// In en, this message translates to:
  /// **'Correct the highlighted entry before continuing.'**
  String get gardenPlayInvalidField;

  /// No description provided for @gardenPlayPlanNotice.
  ///
  /// In en, this message translates to:
  /// **'Planting plan'**
  String get gardenPlayPlanNotice;

  /// No description provided for @gardenPlayAdded.
  ///
  /// In en, this message translates to:
  /// **'Planting added'**
  String get gardenPlayAdded;

  /// No description provided for @gardenPlayHarvestRecorded.
  ///
  /// In en, this message translates to:
  /// **'Harvest recorded'**
  String get gardenPlayHarvestRecorded;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'sl'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'sl':
      return AppLocalizationsSl();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
