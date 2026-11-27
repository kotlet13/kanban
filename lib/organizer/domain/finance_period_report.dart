import 'linked_payment_models.dart';
import 'organizer_models.dart';
import 'shared_finance_models.dart';

/// Read-only reporting inputs. Cash movements are separate from turnover:
/// transfers and reimbursements can change a balance without being income.
class FinancePeriodRecord {
  FinancePeriodRecord({
    required this.id,
    required this.currency,
    required this.date,
    this.title = '',
    this.incomeMinor = 0,
    this.expenseMinor = 0,
    this.planned = false,
    this.preview = false,
    this.isTransfer = false,
    this.unassignedCash = false,
    Map<String, int> cashDeltas = const {},
  }) : cashDeltas = Map.unmodifiable(cashDeltas);

  final String id, currency, title;
  final DateTime? date;
  final int incomeMinor, expenseMinor;
  final bool planned, preview, unassignedCash;

  /// Collection identity is significant: an entry and a transfer may share ID.
  final bool isTransfer;
  final Map<String, int> cashDeltas;
}

class FinancePeriodAccount {
  const FinancePeriodAccount({
    required this.id,
    required this.currency,
    this.openingBalanceMinor,
    this.openingBalanceAt,
  });

  factory FinancePeriodAccount.personal(LocalFinanceAccount account) =>
      FinancePeriodAccount(
        id: account.id,
        currency: account.currency,
        openingBalanceMinor: account.openingBalanceMinor,
        openingBalanceAt: account.openingBalanceAt,
      );

  factory FinancePeriodAccount.shared(SharedFinanceAccount account) =>
      FinancePeriodAccount(
        id: account.id,
        currency: account.currency,
        openingBalanceMinor: account.openingBalanceMinor,
        openingBalanceAt: account.openingBalanceAt,
      );

  final String id, currency;
  final int? openingBalanceMinor;
  final DateTime? openingBalanceAt;
}

class FinancePeriodTotals {
  const FinancePeriodTotals({
    required this.currency,
    required this.postedIncomeMinor,
    required this.postedExpenseMinor,
    required this.plannedIncomeMinor,
    required this.plannedExpenseMinor,
    required this.hasPlanned,
    required this.complete,
    this.closingBalanceMinor,
    this.postedClosingBalanceMinor,
  });

  final String currency;
  final BigInt postedIncomeMinor, postedExpenseMinor;
  final BigInt plannedIncomeMinor, plannedExpenseMinor;

  /// Null means that the available data does not establish an account balance.
  /// A known balance includes dated plans; [hasPlanned] distinguishes forecasts.
  final BigInt? closingBalanceMinor, postedClosingBalanceMinor;
  final bool hasPlanned, complete;
  BigInt get incomeMinor => postedIncomeMinor + plannedIncomeMinor;
  BigInt get expenseMinor => postedExpenseMinor + plannedExpenseMinor;
  BigInt get netMinor => incomeMinor - expenseMinor;
}

class FinanceMonthPeriod {
  FinanceMonthPeriod({
    required this.start,
    required this.end,
    required Iterable<FinancePeriodRecord> records,
    required Map<String, FinancePeriodTotals> totals,
  }) : records = List.unmodifiable(records),
       totals = Map.unmodifiable(totals);

  final DateTime start, end;
  final List<FinancePeriodRecord> records;
  final Map<String, FinancePeriodTotals> totals;
}

class FinanceYearPeriod {
  FinanceYearPeriod({
    required this.year,
    required this.start,
    required this.end,
    required Iterable<FinanceMonthPeriod> months,
    required Map<String, FinancePeriodTotals> totals,
  }) : months = List.unmodifiable(months),
       totals = Map.unmodifiable(totals);

  final int year;
  final DateTime start, end;
  final List<FinanceMonthPeriod> months;
  final Map<String, FinancePeriodTotals> totals;

  /// Annual totals cover only the displayed months, never an implied full year.
  bool get isPartial =>
      start.month != 1 || end.month != 1 || end.year != year + 1;
}

class FinancePeriodReport {
  FinancePeriodReport({
    required this.center,
    required this.start,
    required this.end,
    required this.complete,
    required this.calendarYear,
    required Iterable<FinanceMonthPeriod> months,
    required Iterable<FinanceYearPeriod> years,
    required Iterable<FinancePeriodRecord> undatedRecords,
  }) : months = List.unmodifiable(months),
       years = List.unmodifiable(years),
       undatedRecords = List.unmodifiable(undatedRecords);

  final DateTime center, start, end;
  final bool complete;
  final bool calendarYear;
  final List<FinanceMonthPeriod> months;
  final List<FinanceYearPeriod> years;
  final List<FinancePeriodRecord> undatedRecords;
}

/// Uses all supplied history for carry-forward, while limiting visible turnover
/// to the requested calendar window. End values in the result are exclusive.
FinancePeriodReport buildFinancePeriodReport({
  required DateTime center,
  required Iterable<FinancePeriodRecord> records,
  Iterable<FinancePeriodAccount> accounts = const [],
  bool balancesAllowed = false,
  bool complete = true,
  int radius = 6,
  bool calendarYear = false,
}) {
  if (radius < 0 || radius > 60) {
    throw ArgumentError.value(radius, 'radius');
  }
  final anchor = center.toLocal();
  final month = DateTime(anchor.year, anchor.month);
  final start = calendarYear
      ? DateTime(month.year)
      : DateTime(month.year, month.month - radius);
  final end = calendarYear
      ? DateTime(month.year + 1)
      : DateTime(month.year, month.month + radius + 1);
  final all = records.toList()
    ..sort((a, b) {
      if (a.date == null) return b.date == null ? a.id.compareTo(b.id) : 1;
      if (b.date == null) return -1;
      final order = a.date!.compareTo(b.date!);
      return order == 0 ? a.id.compareTo(b.id) : order;
    });
  final ledgerAccounts = accounts.toList();
  final currencies = {
    ...all.map((r) => r.currency),
    ...ledgerAccounts.map((a) => a.currency),
  }.toList()..sort();

  Map<String, FinancePeriodTotals> summarize(DateTime from, DateTime through) =>
      {
        for (final currency in currencies)
          currency: _periodTotals(
            from: from,
            through: through,
            currency: currency,
            records: all.where((r) => r.currency == currency),
            accounts: ledgerAccounts.where((a) => a.currency == currency),
            balancesAllowed: balancesAllowed,
            complete: complete,
          ),
      };

  final months = <FinanceMonthPeriod>[];
  for (
    var from = start;
    from.isBefore(end);
    from = DateTime(from.year, from.month + 1)
  ) {
    final through = DateTime(from.year, from.month + 1);
    months.add(
      FinanceMonthPeriod(
        start: from,
        end: through,
        records: all.where((r) => _within(r.date, from, through)),
        totals: summarize(from, through),
      ),
    );
  }
  final years = <FinanceYearPeriod>[];
  for (final year in months.map((m) => m.start.year).toSet()) {
    final group = months.where((m) => m.start.year == year).toList();
    years.add(
      FinanceYearPeriod(
        year: year,
        start: group.first.start,
        end: group.last.end,
        months: group,
        totals: summarize(group.first.start, group.last.end),
      ),
    );
  }
  return FinancePeriodReport(
    center: month,
    start: start,
    end: end,
    complete: complete,
    calendarYear: calendarYear,
    months: months,
    years: years,
    undatedRecords: all.where((r) => r.date == null),
  );
}

bool _within(DateTime? date, DateTime start, DateTime end) =>
    date != null && !date.isBefore(start) && date.isBefore(end);

FinancePeriodTotals _periodTotals({
  required DateTime from,
  required DateTime through,
  required String currency,
  required Iterable<FinancePeriodRecord> records,
  required Iterable<FinancePeriodAccount> accounts,
  required bool balancesAllowed,
  required bool complete,
}) {
  final all = records.toList(), ledgerAccounts = accounts.toList();
  var postedIncome = BigInt.zero, postedExpense = BigInt.zero;
  var plannedIncome = BigInt.zero, plannedExpense = BigInt.zero;
  var hasPlanned = false;
  for (final record in all.where((r) => _within(r.date, from, through))) {
    if (record.planned) {
      hasPlanned = true;
      plannedIncome += BigInt.from(record.incomeMinor);
      plannedExpense += BigInt.from(record.expenseMinor);
    } else {
      postedIncome += BigInt.from(record.incomeMinor);
      postedExpense += BigInt.from(record.expenseMinor);
    }
  }

  BigInt? closing, postedClosing;
  final accountIds = ledgerAccounts.map((a) => a.id).toSet();
  final known =
      balancesAllowed &&
      complete &&
      ledgerAccounts.isNotEmpty &&
      ledgerAccounts.every(
        (a) =>
            a.openingBalanceMinor != null &&
            (a.openingBalanceAt == null ||
                a.openingBalanceAt!.isBefore(through)),
      ) &&
      !all.any(
        (r) =>
            r.unassignedCash ||
            r.cashDeltas.isNotEmpty &&
                !r.cashDeltas.keys.any(accountIds.contains),
      );
  if (known) {
    var expectedTotal = BigInt.zero;
    var actualTotal = BigInt.zero;
    final accountsById = <String, List<FinancePeriodAccount>>{};
    for (final account in ledgerAccounts) {
      (accountsById[account.id] ??= []).add(account);
      final opening = BigInt.from(account.openingBalanceMinor!);
      expectedTotal += opening;
      actualTotal += opening;
    }
    // Visit each cash leg once instead of scanning the full history for every
    // account. A transfer has two legs with potentially different opening dates.
    for (final record in all) {
      final date = record.date;
      if (date == null) continue;
      for (final movement in record.cashDeltas.entries) {
        for (final account
            in accountsById[movement.key] ?? const <FinancePeriodAccount>[]) {
          final opening = account.openingBalanceAt;
          // Outstanding plans predating an opening remain obligations. Like the
          // existing forecast, they take effect no earlier than that anchor.
          final effective =
              record.planned && opening != null && date.isBefore(opening)
              ? opening
              : date;
          if (!effective.isBefore(through) ||
              opening != null && effective.isBefore(opening)) {
            continue;
          }
          final delta = BigInt.from(movement.value);
          expectedTotal += delta;
          if (record.planned) {
            hasPlanned = true;
          } else {
            actualTotal += delta;
          }
        }
      }
    }
    closing = expectedTotal;
    postedClosing = actualTotal;
  }
  return FinancePeriodTotals(
    currency: currency,
    postedIncomeMinor: postedIncome,
    postedExpenseMinor: postedExpense,
    plannedIncomeMinor: plannedIncome,
    plannedExpenseMinor: plannedExpense,
    closingBalanceMinor: closing,
    postedClosingBalanceMinor: postedClosing,
    hasPlanned: hasPlanned,
    complete: complete,
  );
}

List<FinancePeriodRecord> personalFinancePeriodRecords(
  Iterable<FinanceEntry> entries, {
  PaymentSnapshot? payments,
  Iterable<FinanceRecurrenceRule> rules = const [],
  DateTime? previewFrom,
  DateTime? previewThrough,
  String? accountId,
}) {
  final selected = entries
      .where((e) => accountId == null || e.ledgerAccountId == accountId)
      .toList();
  final paid = {
    for (final event in payments?.events ?? const <PaymentEvent>[])
      event.sourceEntryId,
  };
  final posted = {
    for (final entry in selected.where(
      (e) => e.status == FinanceEntryStatus.posted,
    ))
      if (_occurrence(entry.recurrenceRuleId, entry.occurrenceKey)
          case final key?)
        key,
  };
  final records = <FinancePeriodRecord>[
    for (final e in selected)
      if (e.status == FinanceEntryStatus.posted ||
          !posted.contains(_occurrence(e.recurrenceRuleId, e.occurrenceKey)))
        _entryRecord(
          id: e.id,
          title: e.title,
          currency: e.currency,
          amount: e.amountMinor,
          kind: e.kind,
          planned: e.status == FinanceEntryStatus.planned,
          date: e.status == FinanceEntryStatus.planned
              ? e.plannedAt
              : e.paidAt ?? e.occurredAt,
          accountId: e.ledgerAccountId,
          cashExcluded: paid.contains(e.id),
        ),
    ..._paymentRecords(payments, accountId),
    ..._previewRecords(
      rules,
      existing: {
        for (final e in selected)
          if (_occurrence(e.recurrenceRuleId, e.occurrenceKey) case final key?)
            key,
      },
      from: previewFrom,
      through: previewThrough,
      accountId: accountId,
    ),
  ];
  return List.unmodifiable(records);
}

List<FinancePeriodRecord> sharedFinancePeriodRecords(
  Iterable<SharedFinanceEntry> entries, {
  Iterable<SharedFinanceTransfer> transfers = const [],
  PaymentSnapshot? payments,
  Iterable<FinanceRecurrenceRule> rules = const [],
  DateTime? previewFrom,
  DateTime? previewThrough,
  String? accountId,
}) {
  final selected = entries
      .where((e) => accountId == null || e.accountId == accountId)
      .toList();
  final paid = {
    for (final event in payments?.events ?? const <PaymentEvent>[])
      event.sourceEntryId,
  };
  final posted = {
    for (final entry in selected.where(
      (e) => e.status == SharedFinanceStatus.posted,
    ))
      if (_occurrence(entry.recurrenceRuleId, entry.occurrenceKey)
          case final key?)
        key,
  };
  return List.unmodifiable([
    for (final e in selected)
      if (e.status == SharedFinanceStatus.posted ||
          !posted.contains(_occurrence(e.recurrenceRuleId, e.occurrenceKey)))
        _entryRecord(
          id: e.id,
          title: e.title,
          currency: e.currency,
          amount: e.amountMinor,
          kind: e.kind,
          planned: e.status == SharedFinanceStatus.planned,
          date: e.status == SharedFinanceStatus.planned
              ? e.plannedAt ?? (!e.hasPlanningMetadata ? e.occurredAt : null)
              : e.paidAt ?? e.occurredAt,
          accountId: e.accountId,
          cashExcluded: paid.contains(e.id),
        ),
    for (final t in transfers)
      if (accountId == null ||
          t.fromAccountId == accountId ||
          t.toAccountId == accountId)
        FinancePeriodRecord(
          id: t.id,
          title: t.title,
          currency: t.currency,
          date: t.occurredAt,
          planned: t.status == SharedFinanceStatus.planned,
          isTransfer: true,
          cashDeltas: {
            t.fromAccountId: -t.amountMinor,
            t.toAccountId: t.amountMinor,
          },
        ),
    ..._paymentRecords(payments, accountId),
    ..._previewRecords(
      rules,
      existing: {
        for (final e in selected)
          if (_occurrence(e.recurrenceRuleId, e.occurrenceKey) case final key?)
            key,
      },
      from: previewFrom,
      through: previewThrough,
      accountId: accountId,
    ),
  ]);
}

FinancePeriodRecord _entryRecord({
  required String id,
  required String title,
  required String currency,
  required int amount,
  required FinanceEntryKind kind,
  required bool planned,
  required DateTime? date,
  required String? accountId,
  bool cashExcluded = false,
  bool preview = false,
}) => FinancePeriodRecord(
  id: id,
  title: title,
  currency: currency,
  date: date,
  incomeMinor: kind == FinanceEntryKind.income ? amount : 0,
  expenseMinor: kind == FinanceEntryKind.expense ? amount : 0,
  planned: planned,
  preview: preview,
  unassignedCash: !cashExcluded && accountId == null,
  cashDeltas: {
    if (!cashExcluded && accountId != null)
      accountId: kind == FinanceEntryKind.income ? amount : -amount,
  },
);

Iterable<FinancePeriodRecord> _paymentRecords(
  PaymentSnapshot? payments,
  String? accountId,
) sync* {
  for (final m in payments?.cashMovements ?? const <PaymentCashMovement>[]) {
    if (accountId != null && m.accountId != accountId) continue;
    yield FinancePeriodRecord(
      id: 'payment:${m.id}',
      currency: m.currency,
      date: m.paidAt,
      cashDeltas: {m.accountId: m.amountMinor},
    );
  }
}

String? _occurrence(String? ruleId, String? key) =>
    ruleId == null || key == null ? null : '$ruleId:$key';

Iterable<FinancePeriodRecord> _previewRecords(
  Iterable<FinanceRecurrenceRule> rules, {
  required Set<String> existing,
  required DateTime? from,
  required DateTime? through,
  required String? accountId,
}) sync* {
  if (from == null || through == null || !from.isBefore(through)) return;
  for (final rule in rules) {
    if (accountId != null && rule.ledgerAccountId != accountId) continue;
    var month = DateTime(from.year, from.month);
    while (month.isBefore(through)) {
      final key = rule.keyForMonth(month.year, month.month);
      final date = rule.dateForMonth(month.year, month.month);
      if (rule.includesMonth(month.year, month.month) &&
          !existing.contains(_occurrence(rule.id, key)) &&
          !date.isBefore(from) &&
          date.isBefore(through)) {
        yield _entryRecord(
          id: 'preview:${rule.id}:$key',
          title: rule.title,
          currency: rule.currency,
          amount: rule.estimatedAmountMinor,
          kind: rule.entryKind,
          planned: true,
          date: date,
          accountId: rule.ledgerAccountId,
          preview: true,
        );
      }
      month = DateTime(month.year, month.month + 1);
    }
  }
}
