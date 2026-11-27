import 'package:flutter_test/flutter_test.dart';
import 'package:kanban/organizer/domain/finance_period_report.dart';
import 'package:kanban/organizer/domain/linked_payment_models.dart';
import 'package:kanban/organizer/domain/organizer_models.dart';
import 'package:kanban/organizer/domain/shared_finance_models.dart';

final _now = DateTime(2026, 11, 13);

FinanceEntry _entry(
  String id, {
  int amount = 100,
  String? account = 'bank',
  String currency = 'EUR',
  bool income = false,
  bool planned = false,
  DateTime? occurred,
  DateTime? paid,
  DateTime? due,
  String? rule,
  String? occurrence,
}) => FinanceEntry(
  id: id,
  title: id,
  amountMinor: amount,
  currency: currency,
  kind: income ? FinanceEntryKind.income : FinanceEntryKind.expense,
  status: planned ? FinanceEntryStatus.planned : FinanceEntryStatus.posted,
  ledgerAccountId: account,
  occurredAt: occurred ?? _now,
  paidAt: paid,
  plannedAt: due,
  recurrenceRuleId: rule,
  occurrenceKey: occurrence,
  projectId: null,
  notes: '',
  createdAt: _now,
  updatedAt: _now,
);

FinanceRecurrenceRule _rule({
  String id = 'monthly',
  String account = 'bank',
  int day = 31,
  int? endYear,
  int? endMonth,
}) => FinanceRecurrenceRule(
  id: id,
  title: 'Rent',
  kind: FinanceRecurrenceKind.expense,
  ledgerAccountId: account,
  currency: 'EUR',
  estimatedAmountMinor: 500,
  startYear: 2026,
  startMonth: 1,
  monthDay: day,
  endYear: endYear,
  endMonth: endMonth,
  createdAt: _now,
  updatedAt: _now,
);

FinancePeriodReport _report(
  Iterable<FinancePeriodRecord> records, {
  Iterable<FinancePeriodAccount> accounts = const [
    FinancePeriodAccount(
      id: 'bank',
      currency: 'EUR',
      openingBalanceMinor: 10000,
    ),
  ],
  bool balance = true,
  bool complete = true,
}) => buildFinancePeriodReport(
  center: _now,
  records: records,
  accounts: accounts,
  balancesAllowed: balance,
  complete: complete,
);

FinancePeriodTotals _november(FinancePeriodReport report) => report.months
    .firstWhere((m) => m.start == DateTime(2026, 11))
    .totals['EUR']!;

void main() {
  test(
    'many accounts retain independent openings, transfer legs and outstanding plans',
    () {
      final accounts = [
        for (var index = 0; index < 120; index++)
          FinancePeriodAccount(
            id: 'account-$index',
            currency: 'EUR',
            openingBalanceMinor: index.isEven ? 10000 : 20000,
            openingBalanceAt: DateTime(2026, index.isEven ? 10 : 11),
          ),
      ];
      final records = personalFinancePeriodRecords([
        for (var index = 0; index < 120; index++) ...[
          _entry(
            'old-$index',
            account: 'account-$index',
            amount: 50,
            occurred: DateTime(2026, 9, 10),
          ),
          _entry(
            'october-$index',
            account: 'account-$index',
            amount: 100,
            occurred: DateTime(2026, 10, 10),
          ),
          _entry('november-$index', account: 'account-$index', amount: 200),
          _entry(
            'december-$index',
            account: 'account-$index',
            amount: 300,
            income: true,
            occurred: DateTime(2026, 12, 10),
          ),
          _entry(
            'plan-$index',
            account: 'account-$index',
            amount: 75,
            planned: true,
            due: DateTime(2026, 9, 15),
          ),
        ],
      ]);
      final report = _report([
        ...records,
        FinancePeriodRecord(
          id: 'old-transfer',
          currency: 'EUR',
          date: DateTime(2026, 10, 15),
          cashDeltas: {'account-0': -500, 'account-1': 500},
        ),
        for (var index = 0; index < 120; index += 2)
          FinancePeriodRecord(
            id: 'transfer-$index',
            currency: 'EUR',
            date: _now,
            cashDeltas: {'account-$index': -25, 'account-${index + 1}': 25},
          ),
      ], accounts: accounts);
      final november = _november(report);
      // 60 × (10,000 + 20,000), minus 60 October expenses, all November
      // expenses, and the old outgoing transfer (recipient opening includes it).
      expect(november.postedClosingBalanceMinor, BigInt.from(1769500));
      expect(november.closingBalanceMinor, BigInt.from(1760500));
      expect(november.incomeMinor, BigInt.zero);
      expect(november.expenseMinor, BigInt.from(24000));
      expect(november.hasPlanned, isTrue);
      expect(
        report.years.first.totals['EUR']!.closingBalanceMinor,
        BigInt.from(1796500),
      );
    },
  );

  test(
    'calendar year includes out-of-window history with one year-end closing',
    () {
      final report = buildFinancePeriodReport(
        center: _now,
        calendarYear: true,
        records: personalFinancePeriodRecords([
          _entry(
            'january',
            income: true,
            amount: 2000,
            occurred: DateTime(2026, 1, 5),
          ),
          _entry('november', amount: 500),
          _entry(
            'december',
            amount: 300,
            planned: true,
            due: DateTime(2026, 12, 1),
          ),
          _entry('next-year', amount: 100, occurred: DateTime(2027, 1, 1)),
        ]),
        accounts: const [
          FinancePeriodAccount(
            id: 'bank',
            currency: 'EUR',
            openingBalanceMinor: 10000,
          ),
        ],
        balancesAllowed: true,
      );
      expect(report.calendarYear, isTrue);
      expect(report.start, DateTime(2026, 1));
      expect(report.end, DateTime(2027, 1));
      expect(report.months, hasLength(12));
      expect(report.years.single.isPartial, isFalse);
      final total = report.years.single.totals['EUR']!;
      expect(total.incomeMinor, BigInt.from(2000));
      expect(total.expenseMinor, BigInt.from(800));
      expect(total.closingBalanceMinor, BigInt.from(11200));
    },
  );

  test('rolling calendar includes 13 months and explicitly partial years', () {
    final report = _report([]);
    expect(report.center, DateTime(2026, 11));
    expect(report.start, DateTime(2026, 5));
    expect(report.end, DateTime(2027, 6));
    expect(report.months, hasLength(13));
    expect(report.years.map((y) => y.year), [2026, 2027]);
    expect(report.years.map((y) => y.isPartial), [true, true]);
    expect(report.years.first.months, hasLength(8));
    expect(report.months.every((m) => m.records.isEmpty), isTrue);
  });

  test(
    'full calendar year is distinguishable from neighboring partial year',
    () {
      final report = buildFinancePeriodReport(
        center: DateTime(2026, 7),
        records: [],
      );
      expect(report.years.first.isPartial, isFalse);
      expect(report.years.last.isPartial, isTrue);
    },
  );

  test(
    'closing carries earlier history and annual closing is not sum of months',
    () {
      final report = _report(
        personalFinancePeriodRecords([
          _entry(
            'older',
            amount: 2000,
            income: true,
            occurred: DateTime(2026, 1),
          ),
          _entry('expense', amount: 1000),
          _entry(
            'future',
            amount: 500,
            planned: true,
            due: DateTime(2026, 12, 1),
          ),
        ]),
      );
      final november = _november(report);
      expect(november.postedExpenseMinor, BigInt.from(1000));
      expect(november.closingBalanceMinor, BigInt.from(11000));
      expect(november.hasPlanned, isFalse);
      final year = report.years.first.totals['EUR']!;
      expect(year.incomeMinor, BigInt.zero);
      expect(year.expenseMinor, BigInt.from(1500));
      expect(year.closingBalanceMinor, BigInt.from(10500));
      expect(year.postedClosingBalanceMinor, BigInt.from(11000));
      expect(year.hasPlanned, isTrue);
    },
  );

  test(
    'posting date and planned date determine month; undated remains separate',
    () {
      final report = _report(
        personalFinancePeriodRecords([
          _entry('paid', paid: DateTime(2026, 10, 31)),
          _entry('plan', planned: true, due: DateTime(2026, 12, 1)),
          _entry('undated', planned: true),
        ]),
      );
      expect(_november(report).expenseMinor, BigInt.zero);
      expect(
        report.months.firstWhere((m) => m.start.month == 10).records.single.id,
        'paid',
      );
      expect(
        report.months.firstWhere((m) => m.start.month == 12).records.single.id,
        'plan',
      );
      expect(report.undatedRecords.single.id, 'undated');
    },
  );

  test(
    'opening date excludes earlier posted cash and prevents prior balance',
    () {
      final report = _report(
        personalFinancePeriodRecords([
          _entry('before', amount: 300, occurred: DateTime(2026, 10)),
          _entry('after', amount: 400),
        ]),
        accounts: [
          FinancePeriodAccount(
            id: 'bank',
            currency: 'EUR',
            openingBalanceMinor: 10000,
            openingBalanceAt: DateTime(2026, 11, 1),
          ),
        ],
      );
      expect(report.months.first.totals['EUR']!.closingBalanceMinor, isNull);
      expect(_november(report).closingBalanceMinor, BigInt.from(9600));
      expect(report.years.first.totals['EUR']!.expenseMinor, BigInt.from(700));
    },
  );

  test(
    'older outstanding plan affects expected balance from opening onward',
    () {
      final report = _report(
        personalFinancePeriodRecords([
          _entry(
            'outstanding',
            amount: 300,
            planned: true,
            due: DateTime(2026, 10),
          ),
        ]),
        accounts: [
          FinancePeriodAccount(
            id: 'bank',
            currency: 'EUR',
            openingBalanceMinor: 10000,
            openingBalanceAt: DateTime(2026, 11, 1),
          ),
        ],
      );
      final totals = _november(report);
      expect(totals.closingBalanceMinor, BigInt.from(9700));
      expect(totals.postedClosingBalanceMinor, BigInt.from(10000));
      expect(totals.hasPlanned, isTrue);
      expect(totals.expenseMinor, BigInt.zero);
    },
  );

  test(
    'unknown openings, filtered scopes and incomplete snapshots never invent balance',
    () {
      final rows = personalFinancePeriodRecords([_entry('cost')]);
      expect(
        _november(
          _report(
            rows,
            accounts: const [FinancePeriodAccount(id: 'bank', currency: 'EUR')],
          ),
        ).closingBalanceMinor,
        isNull,
      );
      expect(
        _november(_report(rows, balance: false)).closingBalanceMinor,
        isNull,
      );
      final incomplete = _november(_report(rows, complete: false));
      expect(incomplete.closingBalanceMinor, isNull);
      expect(incomplete.complete, isFalse);
      expect(incomplete.netMinor, BigInt.from(-100));
    },
  );

  test(
    'unassigned and unknown cash accounts prevent misleading whole-space balances',
    () {
      expect(
        _november(
          _report(
            personalFinancePeriodRecords([_entry('unassigned', account: null)]),
          ),
        ).closingBalanceMinor,
        isNull,
      );
      expect(
        _november(
          _report(
            personalFinancePeriodRecords([_entry('missing', account: 'other')]),
          ),
        ).closingBalanceMinor,
        isNull,
      );
    },
  );

  test('currencies never combine and large totals use BigInt accumulation', () {
    final rows = [
      for (var n = 0; n < 20; n++) _entry('e$n', amount: maxMoneyMinor),
      _entry(
        'usd',
        currency: 'USD',
        amount: 77,
        account: 'dollars',
        income: true,
      ),
    ];
    final report = _report(personalFinancePeriodRecords(rows));
    expect(
      _november(report).expenseMinor,
      BigInt.from(maxMoneyMinor) * BigInt.from(20),
    );
    final usd = report.months
        .firstWhere((m) => m.start.month == 11)
        .totals['USD']!;
    expect(usd.incomeMinor, BigInt.from(77));
    expect(usd.expenseMinor, BigInt.zero);
    expect(usd.closingBalanceMinor, isNull);
  });

  test(
    'transfer changes selected account balance without turnover or whole-space gain',
    () {
      final transfer = SharedFinanceTransfer(
        id: 'transfer',
        createdAt: _now,
        updatedAt: _now,
        fromAccountId: 'bank',
        toAccountId: 'cash',
        amountMinor: 700,
        currency: 'EUR',
        title: 'ATM',
        occurredAt: _now,
      );
      final records = sharedFinancePeriodRecords([], transfers: [transfer]);
      final one = _november(_report(records));
      expect(one.incomeMinor, BigInt.zero);
      expect(one.expenseMinor, BigInt.zero);
      expect(one.closingBalanceMinor, BigInt.from(9300));
      final both = _november(
        _report(
          records,
          accounts: const [
            FinancePeriodAccount(
              id: 'bank',
              currency: 'EUR',
              openingBalanceMinor: 10000,
            ),
            FinancePeriodAccount(
              id: 'cash',
              currency: 'EUR',
              openingBalanceMinor: 2000,
            ),
          ],
        ),
      );
      expect(both.closingBalanceMinor, BigInt.from(12000));
    },
  );

  test(
    'personal payment preserves expense once and applies only actual linked cash',
    () {
      final payments = PaymentSnapshot(
        fresh: true,
        events: [
          PaymentEvent(
            eventId: 'payment',
            sourceScopeId: 'scope',
            sourceEntryId: 'cost',
            sourceRevision: 1,
            payerAccountId: 'person',
            amountMinor: 900,
            currency: 'EUR',
            paidAt: _now,
            expectReimbursement: true,
            revision: 1,
          ),
        ],
        cashMovements: [
          PaymentCashMovement(
            id: 'refund',
            accountId: 'bank',
            amountMinor: -400,
            currency: 'EUR',
            paidAt: _now,
          ),
        ],
      );
      final report = _report(
        personalFinancePeriodRecords([
          _entry('cost', amount: 900),
        ], payments: payments),
      );
      final total = _november(report);
      expect(total.expenseMinor, BigInt.from(900));
      expect(total.incomeMinor, BigInt.zero);
      expect(total.closingBalanceMinor, BigInt.from(9600));
      expect(
        report.months
            .firstWhere((m) => m.start.month == 11)
            .records
            .map((r) => r.id),
        ['cost', 'payment:refund'],
      );
    },
  );

  test(
    'account selection excludes other linked cash, entries and preview rules',
    () {
      final records = personalFinancePeriodRecords(
        [_entry('bank'), _entry('other', account: 'other')],
        accountId: 'bank',
        rules: [
          _rule(),
          _rule(id: 'otherRule', account: 'other'),
        ],
        previewFrom: DateTime(2026, 12),
        previewThrough: DateTime(2027, 1),
        payments: PaymentSnapshot(
          fresh: true,
          cashMovements: [
            PaymentCashMovement(
              id: 'foreign',
              accountId: 'other',
              amountMinor: 1,
              currency: 'EUR',
              paidAt: _now,
            ),
          ],
        ),
      );
      expect(records.map((r) => r.id), ['bank', 'preview:monthly:2026-12']);
    },
  );

  test(
    'posted recurrence suppresses stale plan and preview without suppressing other months',
    () {
      final records = personalFinancePeriodRecords(
        [
          _entry('posted', rule: 'monthly', occurrence: '2026-11'),
          _entry(
            'stale',
            planned: true,
            due: _now,
            rule: 'monthly',
            occurrence: '2026-11',
          ),
        ],
        rules: [_rule(endYear: 2027, endMonth: 2)],
        previewFrom: DateTime(2026, 11),
        previewThrough: DateTime(2027, 6),
      );
      expect(records.where((r) => r.id == 'stale'), isEmpty);
      expect(records.where((r) => r.preview).map((r) => r.date), [
        DateTime(2026, 12, 31),
        DateTime(2027, 1, 31),
        DateTime(2027, 2, 28),
      ]);
      expect(records.where((r) => r.preview).every((r) => r.planned), isTrue);
      expect(_november(_report(records)).expenseMinor, BigInt.from(100));
    },
  );

  test(
    'shared legacy planned date remains dated while explicit undated plan stays separate',
    () {
      SharedFinanceEntry entry(String id, {String? rule}) => SharedFinanceEntry(
        id: id,
        createdAt: _now,
        updatedAt: _now,
        accountId: 'bank',
        kind: FinanceEntryKind.expense,
        status: SharedFinanceStatus.planned,
        amountMinor: 100,
        currency: 'EUR',
        title: id,
        occurredAt: _now,
        recurrenceRuleId: rule,
      );
      final report = _report(
        sharedFinancePeriodRecords([
          entry('legacy'),
          entry('undated', rule: 'rule'),
        ]),
      );
      expect(_november(report).plannedExpenseMinor, BigInt.from(100));
      expect(report.undatedRecords.single.id, 'undated');
    },
  );
}
