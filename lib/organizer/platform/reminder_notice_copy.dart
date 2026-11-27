import 'dart:ui' show Locale;

import '../../l10n/app_localizations.dart';
import '../domain/notification_models.dart';

/// Fixed reminder labels only. Source titles and amounts never reach the OS.
class ReminderNoticeCopy {
  ReminderNoticeCopy(String language)
    : _l = lookupAppLocalizations(Locale(language == 'en' ? 'en' : 'sl'));

  final AppLocalizations _l;
  String get body => _l.pushNoticeOpenDetails;
  Map<String, String> get titles => {
    'task': _l.reminderNoticeTask,
    'task_due': _l.reminderNoticeTaskDue,
    'task_before_due': _l.reminderNoticeTaskBeforeDue,
    'event': _l.reminderNoticeEvent,
    'event_start': _l.reminderNoticeEventStart,
    'finance': _l.reminderNoticeFinance,
    'snoozed': _l.reminderNoticeSnoozed,
  };

  String title(Object? kind) => titles[kind] ?? _l.pushNoticeReminderDue;

  /// Remote hints describe an explicit server schedule, never a local snooze.
  String remoteTitle(Object? kind) => title(
    const {
          'task',
          'task_due',
          'task_before_due',
          'event',
          'finance',
        }.contains(kind)
        ? kind
        : null,
  );

  static String? kindForPlan(ReminderPlan plan) {
    if (plan.isSnoozed) return 'snoozed';
    if (plan.target.records.length != 1) return null;
    final type = plan.target.records.single.type;
    if (type == 'task' && plan.reason == 'task_due') {
      return switch (plan.deadlineOffsetMinutes) {
        null || 0 => 'task_due',
        60 || 1440 => 'task_before_due',
        _ => 'task',
      };
    }
    if (type == 'event' && plan.reason == 'event_start') return 'event_start';
    if (const {'financeEntry', 'personalFinanceEntry'}.contains(type) &&
        const {
          'salary_check',
          'income_check',
          'finance_due',
        }.contains(plan.reason)) {
      return 'finance';
    }
    return null;
  }
}
