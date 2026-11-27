import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kanban/l10n/app_localizations.dart';
import 'package:kanban/organizer/domain/organizer_models.dart';
import 'package:kanban/organizer/presentation/finance/finance_period_overview.dart';
import 'package:kanban/organizer/presentation/finance/shared_finance_ledger.dart';
import 'package:kanban/organizer/presentation/finance/shared_finance_workspace.dart';
import 'package:kanban/organizer/state/collaboration_provider.dart';

import 'organization_finance_ui_test.dart' as finance;

final _now = DateTime.now();
SharedFinanceAccount _account(String id, {int opening = 10000}) =>
    SharedFinanceAccount(
      id: id,
      name: id,
      currency: 'EUR',
      openingBalanceMinor: opening,
      createdAt: _now,
      updatedAt: _now,
    );
SharedFinanceEntry _entry(
  String id, {
  String accountId = 'bank',
  int amount = 1250,
  FinanceEntryKind kind = FinanceEntryKind.expense,
  String? rule,
}) => SharedFinanceEntry(
  id: id,
  accountId: accountId,
  kind: kind,
  currency: 'EUR',
  amountMinor: amount,
  title: id,
  occurredAt: _now,
  paidAt: _now,
  recurrenceRuleId: rule,
  occurrenceKey: rule == null
      ? null
      : '${_now.year}-${_now.month.toString().padLeft(2, '0')}',
  createdAt: _now,
  updatedAt: _now,
);

Future<void> _pump(
  WidgetTester tester, {
  bool complete = true,
  bool balances = true,
  bool write = true,
  double width = 390,
  TargetPlatform? platform,
  ValueChanged<SharedFinanceEntry?>? onEntry,
  ValueChanged<SharedFinanceTransfer?>? onTransfer,
  List<SharedFinanceEntry>? entries,
  List<SharedFinanceTransfer> transfers = const [],
  ValueChanged<String>? onAudit,
}) async {
  tester.view.physicalSize = Size(width, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(
    MaterialApp(
      locale: const Locale('sl'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: ThemeData(platform: platform ?? TargetPlatform.android),
      home: Scaffold(
        body: SingleChildScrollView(
          child: SharedFinanceLedger(
            scopeName: 'Testni prostor',
            accounts: [_account('bank'), _account('cash', opening: 30000)],
            entries:
                entries ??
                [
                  _entry('Strošek'),
                  _entry(
                    'Prejemek',
                    accountId: 'cash',
                    amount: 20000,
                    kind: FinanceEntryKind.income,
                  ),
                ],
            transfers: transfers,
            people: const [],
            canWrite: write,
            cashAvailable: complete,
            showBalances: balances,
            onAccount: (_) {},
            onEntry: onEntry ?? (_) {},
            onTransfer: onTransfer ?? (_) {},
            onAudit: onAudit ?? (_) {},
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> _tap(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder.first);
  await tester.pumpAndSettle();
  await tester.tap(finder.first);
  await tester.pumpAndSettle();
}

FinancePeriodOverview _overview(WidgetTester tester) =>
    tester.widget<FinancePeriodOverview>(find.byType(FinancePeriodOverview));

void main() {
  testWidgets(
    'same entry and transfer ID has distinct desktop keys in one month',
    (tester) async {
      const id = 'same-record-id';
      final entry = _entry(id).copyWith(title: 'Odhodek s skupnim ID');
      final transfer = SharedFinanceTransfer(
        id: id,
        fromAccountId: 'bank',
        toAccountId: 'cash',
        amountMinor: 2000,
        currency: 'EUR',
        title: 'Prenos s skupnim ID',
        occurredAt: _now,
        createdAt: _now,
        updatedAt: _now,
      );
      SharedFinanceEntry? editedEntry;
      SharedFinanceTransfer? editedTransfer;
      await _pump(
        tester,
        width: 1280,
        platform: TargetPlatform.macOS,
        entries: [entry],
        transfers: [transfer],
        onEntry: (value) => editedEntry = value,
        onTransfer: (value) => editedTransfer = value,
      );
      await _tap(
        tester,
        find.byKey(
          ValueKey('finance-overview-month-${_now.year}-${_now.month}'),
        ),
      );
      final table = tester.widget<DataTable>(
        find.byKey(const ValueKey('desktop-finance-table')),
      );
      expect(table.rows.map((row) => row.key).toSet(), {
        const ValueKey('desktop-finance-row-entry:same-record-id'),
        const ValueKey('desktop-finance-row-transfer:same-record-id'),
      });
      await _tap(
        tester,
        find.byKey(const ValueKey('desktop-finance-open-entry:same-record-id')),
      );
      expect(editedEntry, same(entry));
      expect(editedTransfer, isNull);
      await _tap(
        tester,
        find.byKey(
          const ValueKey('desktop-finance-open-transfer:same-record-id'),
        ),
      );
      expect(editedTransfer, same(transfer));
      expect(editedEntry, same(entry));
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'same entry and transfer ID stays in its own month and edit callback',
    (tester) async {
      const id = 'same-record-id';
      final next = DateTime(_now.year, _now.month + 1, 10);
      final entry = _entry(id).copyWith(title: 'Odhodek s skupnim ID');
      final transfer = SharedFinanceTransfer(
        id: id,
        fromAccountId: 'bank',
        toAccountId: 'cash',
        amountMinor: 2000,
        currency: 'EUR',
        title: 'Prenos s skupnim ID',
        occurredAt: next,
        createdAt: _now,
        updatedAt: _now,
      );
      SharedFinanceEntry? editedEntry;
      SharedFinanceTransfer? editedTransfer;
      await _pump(
        tester,
        entries: [entry],
        transfers: [transfer],
        onEntry: (entry) => editedEntry = entry,
        onTransfer: (transfer) => editedTransfer = transfer,
      );
      final entryMonth = find.byKey(
        ValueKey('finance-overview-month-${_now.year}-${_now.month}'),
      );
      final transferMonth = find.byKey(
        ValueKey('finance-overview-month-${next.year}-${next.month}'),
      );
      await _tap(tester, entryMonth);
      expect(find.text(entry.title), findsOneWidget);
      expect(find.text(transfer.title), findsNothing);
      await _tap(tester, find.text('Uredi'));
      expect(editedEntry, same(entry));
      expect(editedTransfer, isNull);
      await _tap(
        tester,
        find.descendant(of: entryMonth, matching: find.byType(ListTile)).first,
      );
      await _tap(tester, transferMonth);
      expect(find.text(entry.title), findsNothing);
      expect(find.text(transfer.title), findsOneWidget);
      await _tap(tester, find.text('Uredi'));
      expect(editedTransfer, same(transfer));
      expect(editedEntry, same(entry));
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'shared default groups records and preserves edit and audit callbacks',
    (tester) async {
      SharedFinanceEntry? edited;
      String? audited;
      await _pump(
        tester,
        onEntry: (entry) => edited = entry,
        onAudit: (id) => audited = id,
      );
      expect(_overview(tester).report.months, hasLength(13));
      expect(find.text('Strošek'), findsNothing);
      expect(find.text('Prejemek'), findsNothing);
      await _tap(
        tester,
        find.byKey(
          ValueKey('finance-overview-month-${_now.year}-${_now.month}'),
        ),
      );
      expect(find.text('Strošek'), findsOneWidget);
      expect(find.text('Prejemek'), findsOneWidget);
      final costCard = find
          .ancestor(of: find.text('Strošek'), matching: find.byType(Card))
          .first;
      await _tap(
        tester,
        find.descendant(of: costCard, matching: find.text('Uredi')),
      );
      expect(edited?.id, 'Strošek');
      await _tap(
        tester,
        find.descendant(of: costCard, matching: find.byIcon(Icons.history)),
      );
      expect(audited, 'Strošek');
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('account filter constrains month turnover and carry balance', (
    tester,
  ) async {
    await _pump(tester);
    await _tap(tester, find.text('Filtri'));
    await _tap(tester, find.byKey(const ValueKey('finance-filter-account-')));
    await _tap(tester, find.text('bank').last);
    final report = _overview(tester).report;
    final current = report.months.singleWhere(
      (m) => m.start.year == _now.year && m.start.month == _now.month,
    );
    expect(current.records.map((record) => record.id), ['Strošek']);
    expect(current.totals['EUR']!.postedExpenseMinor, BigInt.from(1250));
    expect(current.totals['EUR']!.postedIncomeMinor, BigInt.zero);
    expect(current.totals['EUR']!.closingBalanceMinor, BigInt.from(8750));
    expect(tester.takeException(), isNull);
  });

  testWidgets('incomplete live snapshot withdraws closing balances', (
    tester,
  ) async {
    await _pump(tester);
    expect(
      _overview(tester).report.months.last.totals['EUR']!.closingBalanceMinor,
      isNotNull,
    );
    await _pump(tester, complete: false);
    expect(_overview(tester).report.complete, isFalse);
    expect(
      _overview(tester).report.months
          .expand((month) => month.totals.values)
          .every((totals) => totals.closingBalanceMinor == null),
      isTrue,
    );
    expect(find.text('Nepopoln pregled'), findsWidgets);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'project read-only overview retains movements without account balance or edits',
    (tester) async {
      await _pump(tester, balances: false, write: false, width: 320);
      expect(
        _overview(tester).report.months
            .expand((month) => month.totals.values)
            .every((totals) => totals.closingBalanceMinor == null),
        isTrue,
      );
      await _tap(
        tester,
        find.byKey(
          ValueKey('finance-overview-month-${_now.year}-${_now.month}'),
        ),
      );
      expect(find.text('Strošek'), findsOneWidget);
      expect(find.text('Uredi'), findsNothing);
      expect(find.text('Dodaj zapis'), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'aggregate previews keep same rule IDs from separate scopes distinct',
    (tester) async {
      FinanceRecurrenceRule rule(int amount) => FinanceRecurrenceRule(
        id: 'monthly',
        title: 'Mesečni strošek',
        kind: FinanceRecurrenceKind.expense,
        ledgerAccountId: 'bank',
        currency: 'EUR',
        estimatedAmountMinor: amount,
        startYear: _now.year,
        startMonth: _now.month,
        monthDay: 15,
        createdAt: _now,
        updatedAt: _now,
      );
      final base = finance.fixture();
      final state = CollaborationState(
        session: base.session,
        scopes: base.scopes,
        financeSupported: true,
        organizationFinanceSupported: true,
        financeContractVersion: 3,
        financePolicies: base.financePolicies,
        financeSnapshotComplete: base.financeSnapshotComplete,
        financeSnapshotSequences: base.financeSnapshotSequences,
        data: {
          'org': SharedScopeData(
            financeAccounts: [_account('bank')],
            financeEntries: [
              _entry('root-posted', amount: 1000, rule: 'monthly'),
            ],
            financeRecurrenceRules: [rule(1000)],
          ),
          'project': SharedScopeData(
            financeAccounts: [_account('bank')],
            financeEntries: [
              _entry('child-posted', amount: 2000, rule: 'monthly'),
            ],
            financeRecurrenceRules: [rule(2000)],
          ),
        },
      );
      await finance.pumpFinance(
        tester,
        finance.FinanceController(state),
        overview: true,
        content: (context, ref, state) => SharedFinanceWorkspace(
          scope: state.scopes.firstWhere((scope) => scope.id == 'org'),
          state: state,
          readOnly: true,
        ),
      );
      final report = _overview(tester).report;
      final current = report.months.singleWhere(
        (m) => m.start.year == _now.year && m.start.month == _now.month,
      );
      expect(current.records.where((record) => record.preview), isEmpty);
      final nextDate = DateTime(_now.year, _now.month + 1);
      final next = report.months.singleWhere((m) => m.start == nextDate);
      expect(next.records.where((record) => record.preview), hasLength(2));
      expect(next.records.map((record) => record.id).toSet(), hasLength(2));
      expect(next.totals['EUR']!.plannedExpenseMinor, BigInt.from(3000));
      expect(tester.takeException(), isNull);
    },
  );
}
