import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../state/collaboration_provider.dart';
import '../state/organizer_provider.dart';
import '../domain/finance_period_report.dart';
import 'finance/finance_period_overview.dart';
import 'finance/finance_help_button.dart';
import '../state/local_spaces_provider.dart';
import '../state/linked_payments_provider.dart';
import 'finance/linked_payment_forms.dart';
import 'finance/linked_payments_section.dart';
import 'finance/payment_presentation.dart';

import '../../l10n/l10n.dart';
import '../domain/organizer_models.dart';
import 'organizer_actions.dart';
import 'organizer_widgets.dart';
import 'desktop/desktop_layout.dart';
import 'desktop/desktop_finance_table.dart';
import 'finance/finance_planning_panel.dart';
import 'finance/finance_entry_editing.dart';
import 'finance/finance_source_link.dart';

class OrganizerFinancePage extends ConsumerStatefulWidget {
  const OrganizerFinancePage({
    super.key,
    required this.snapshot,
    required this.actions,
  });
  final OrganizerSnapshot snapshot;
  final OrganizerActions actions;
  @override
  ConsumerState<OrganizerFinancePage> createState() =>
      _OrganizerFinancePageState();
}

class _OrganizerFinancePageState extends ConsumerState<OrganizerFinancePage> {
  String _accountFilter = '*';
  bool _periodView = true;
  bool _calendarYear = false;
  DateTime? _periodCenter;
  String _projectFilter = '*';
  OrganizerSnapshot get snapshot => widget.snapshot;
  OrganizerActions get actions => widget.actions;
  @override
  void didUpdateWidget(covariant OrganizerFinancePage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.snapshot.workspaceKey != snapshot.workspaceKey ||
        (_accountFilter != '*' &&
            _accountFilter != '_none' &&
            !snapshot.financeAccounts.any((a) => a.id == _accountFilter))) {
      _accountFilter = '*';
    }
    if (oldWidget.snapshot.workspaceKey != snapshot.workspaceKey ||
        _projectFilter != '*' &&
            _projectFilter != '_none' &&
            !snapshot.projects.any((p) => p.id == _projectFilter)) {
      _projectFilter = '*';
    }
  }

  bool _matches(FinanceEntry entry) =>
      (_accountFilter == '*' ||
          (_accountFilter == '_none'
              ? entry.ledgerAccountId == null
              : entry.ledgerAccountId == _accountFilter)) &&
      (_projectFilter == '*' ||
          (_projectFilter == '_none'
              ? entry.projectId == null
              : entry.projectId == _projectFilter));
  Future<void> _add() => actions.finance(
    null,
    _projectFilter == '*' || _projectFilter == '_none' ? null : _projectFilter,
    _accountFilter == '*' || _accountFilter == '_none' ? null : _accountFilter,
  );
  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final shared = ref.watch(collaborationProvider).valueOrNull;
    if (snapshot.workspaceKey.startsWith('private:') &&
        (shared?.session == null ||
            snapshot.workspaceKey != 'private:${shared!.session!.partition}')) {
      return const SizedBox.shrink();
    }
    final privateScopeId = shared?.privateSync.scopeId;
    final paymentSpace = PaymentSpaceRef(
      snapshot.workspaceKey.startsWith('private:')
          ? 'local'
          : snapshot.workspaceKey,
    );
    final paymentsAsync = ref.watch(
      linkedPaymentsProvider(paymentSpaceKey(paymentSpace)),
    );
    final payments = paymentsForPersonalSnapshot(
      snapshot,
      shared,
      paymentsAsync.isLoading ? null : paymentsAsync.asData?.value,
    );
    final paymentRequired =
        !snapshot.workspaceKey.startsWith('private:') ||
        shared
                ?.financePolicyForScope(privateScopeId ?? '')
                .linkedPaymentsRequired ==
            true;
    final paymentCashAvailable =
        !paymentRequired ||
        payments?.fresh == true && payments?.complete == true;
    final localIncomplete =
        ref
            .watch(localSpacesProvider)
            .valueOrNull
            ?.spaces
            .where((space) => space.id == snapshot.workspaceKey)
            .firstOrNull
            ?.financeRecoveryIncomplete ==
        true;
    final complete =
        paymentCashAvailable &&
        !localIncomplete &&
        (!snapshot.workspaceKey.startsWith('private:') ||
            shared?.privateSync.enabled != true ||
            privateScopeId == null ||
            shared?.financeSnapshotComplete[privateScopeId] == true);
    final entries =
        snapshot.financeEntries
            .where((e) => e.status == FinanceEntryStatus.posted && _matches(e))
            .toList()
          ..sort(
            (a, b) =>
                (b.paidAt ?? b.occurredAt).compareTo(a.paidAt ?? a.occurredAt),
          );
    final planned =
        snapshot.financeEntries
            .where((e) => e.status == FinanceEntryStatus.planned && _matches(e))
            .toList()
          ..sort((a, b) {
            if (a.plannedAt == null) {
              return b.plannedAt == null ? a.id.compareTo(b.id) : -1;
            }
            if (b.plannedAt == null) return 1;
            return a.plannedAt!.compareTo(b.plannedAt!);
          });
    final now = ref.watch(organizerClockProvider)();
    final center = _periodCenter ?? now;
    final selectedAccounts = snapshot.financeAccounts.where(
      (a) => _accountFilter == '*' || a.id == _accountFilter,
    );
    final reportPayments = _projectFilter != '*' || payments == null
        ? null
        : PaymentSnapshot(
            events: payments.events,
            projections: payments.projections,
            pendingCount: payments.pendingCount,
            fresh: payments.fresh,
            cashMovements: payments.cashMovements.where(
              (m) => _accountFilter == '*' || m.accountId == _accountFilter,
            ),
          );
    final report = buildFinancePeriodReport(
      center: center,
      calendarYear: _calendarYear,
      records: personalFinancePeriodRecords(
        snapshot.financeEntries.where(_matches),
        payments: reportPayments,
        rules: _projectFilter == '*'
            ? snapshot.financeRecurrenceRules.where(
                (r) =>
                    _accountFilter == '*' ||
                    (_accountFilter == '_none'
                        ? r.ledgerAccountId == null
                        : r.ledgerAccountId == _accountFilter),
              )
            : [],
        previewFrom: DateTime(now.year, now.month),
        previewThrough: _calendarYear
            ? DateTime(center.year + 1)
            : DateTime(center.year, center.month + 7),
      ),
      accounts: selectedAccounts.map(FinancePeriodAccount.personal),
      balancesAllowed: _projectFilter == '*' && _accountFilter != '_none',
      complete: complete,
    );
    return LayoutBuilder(
      builder: (context, constraints) {
        final content = Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            OrganizerHeading(
              title: l.organizerFinances,
              titleAccessory: FinanceHelpButton(
                title: l.organizerFinances,
                message: l.spaceFinanceIntro,
              ),
              action: FilledButton.icon(
                onPressed: _add,
                icon: const Icon(Icons.add, size: 18),
                label: Text(l.organizerAddFinance),
              ),
            ),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                ChoiceChip(
                  showCheckmark: false,
                  key: const ValueKey('personal-finance-overview-view'),
                  label: Text(l.financeOverviewTitle),
                  avatar: const Icon(Icons.calendar_month_outlined, size: 18),
                  selected: _periodView,
                  onSelected: (_) => setState(() => _periodView = true),
                ),
                ChoiceChip(
                  showCheckmark: false,
                  key: const ValueKey('personal-finance-list-view'),
                  label: Text(l.financeOverviewList),
                  avatar: const Icon(Icons.list_alt_outlined, size: 18),
                  selected: !_periodView,
                  onSelected: (_) => setState(() => _periodView = false),
                ),
              ],
            ),
            ExpansionTile(
              key: const ValueKey('personal-finance-filters'),
              title: Text(l.financeOverviewFilters),
              trailing: _accountFilter != '*' || _projectFilter != '*'
                  ? const Icon(Icons.filter_alt)
                  : null,
              childrenPadding: const EdgeInsets.only(top: 12, bottom: 16),
              children: [
                DropdownButtonFormField<String>(
                  key: const ValueKey('personal-finance-account-filter'),
                  initialValue: _accountFilter,
                  isExpanded: true,
                  decoration: InputDecoration(labelText: l.financeAccount),
                  items: [
                    DropdownMenuItem(
                      value: '*',
                      child: Text(l.financeAllAccounts),
                    ),
                    DropdownMenuItem(
                      value: '_none',
                      child: Text(l.taskCostUnassignedAccount),
                    ),
                    for (final account in snapshot.financeAccounts)
                      DropdownMenuItem(
                        value: account.id,
                        child: Text('${account.name} · ${account.currency}'),
                      ),
                  ],
                  onChanged: (value) => setState(() => _accountFilter = value!),
                ),
                if (snapshot.projects.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    key: ValueKey(
                      'personal-finance-project-filter-$_projectFilter',
                    ),
                    initialValue: _projectFilter,
                    isExpanded: true,
                    decoration: InputDecoration(
                      labelText: l.financeProjectFilter,
                    ),
                    items: [
                      DropdownMenuItem(
                        value: '*',
                        child: Text(l.financeAllProjects),
                      ),
                      DropdownMenuItem(
                        value: '_none',
                        child: Text(l.financeSpaceOnly),
                      ),
                      for (final project in snapshot.projects)
                        DropdownMenuItem(
                          value: project.id,
                          child: Text(
                            project.title,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                    ],
                    onChanged: (value) =>
                        setState(() => _projectFilter = value!),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 16),
            if (!paymentCashAvailable && !localIncomplete)
              Text(l.paymentIncompleteBalance),
            if (!complete && (localIncomplete || paymentCashAvailable))
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Text(
                  localIncomplete
                      ? l.localFinanceRecoveryIncomplete
                      : l.privateFinanceIncomplete,
                ),
              ),
            if (snapshot.financeEntries.isNotEmpty &&
                entries.isEmpty &&
                planned.isEmpty)
              Text(l.financeNoFilterResults),
            if (snapshot.financeEntries.isEmpty && complete)
              OrganizerEmpty(
                icon: Icons.account_balance_wallet_outlined,
                title: l.organizerNoFinance,
                action: l.organizerAddFinance,
                onAction: _add,
              ),
            if (_periodView)
              FinancePeriodOverview(
                key: ValueKey(
                  'personal-period-${snapshot.workspaceKey}-$_accountFilter-$_projectFilter',
                ),
                report: report,
                onCalendarYearChanged: (value) =>
                    setState(() => _calendarYear = value),
                onCenterChanged: (value) =>
                    setState(() => _periodCenter = value),
                detailBuilder: (context, records) {
                  final ids = records.map((r) => r.id).toSet();
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _entryList(
                        entries.where((e) => ids.contains(e.id)).toList(),
                        planned.where((e) => ids.contains(e.id)).toList(),
                        paymentSpace,
                        payments,
                      ),
                      for (final record in records.where(
                        (r) => r.preview || r.id.startsWith('payment:'),
                      ))
                        FinancePeriodRecordTile(record: record),
                    ],
                  );
                },
              )
            else
              _entryList(entries, planned, paymentSpace, payments),
            const SizedBox(height: 20),
            if (_projectFilter == '*')
              ExpansionTile(
                key: const ValueKey('personal-finance-planning'),
                title: Text(l.financeOverviewPlanning),
                maintainState: true,
                children: [
                  FinancePlanningPanel(
                    showForecast: false,
                    key: ValueKey('finance-planning-${snapshot.workspaceKey}'),
                    snapshot: snapshot,
                    forecastAvailable: complete,
                    accountFilter: _accountFilter,
                    payments: payments,
                  ),
                ],
              ),
            if (_projectFilter == '*' &&
                payments != null &&
                (paymentRequired ||
                    payments.events.isNotEmpty ||
                    payments.projections.isNotEmpty ||
                    payments.pendingCount > 0))
              ExpansionTile(
                title: Text(l.paymentLinkedPayments),
                children: [
                  LinkedPaymentsSection(
                    space: paymentSpace,
                    snapshot: payments,
                  ),
                ],
              ),
          ],
        );
        return constraints.hasBoundedHeight
            ? SingleChildScrollView(child: content)
            : content;
      },
    );
  }

  Widget _entryList(
    List<FinanceEntry> entries,
    List<FinanceEntry> planned,
    PaymentSpaceRef paymentSpace,
    PaymentSnapshot? payments,
  ) {
    final l = context.l10n;
    final desktop = organizerUsesDesktopLayout(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (planned.isNotEmpty) ...[
          Text(
            l.financePlanPendingEntries,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: FinanceHelpButton(
              title: l.financePlanPendingEntries,
              message: l.financePlanPendingDescription,
            ),
          ),
          if (desktop)
            _desktopTable(planned, paymentSpace, payments, planned: true)
          else
            for (final entry in planned)
              ListTile(
                key: ValueKey('planned-finance-${entry.id}'),
                contentPadding: const EdgeInsets.symmetric(vertical: 8),
                onTap:
                    canConfirmPersonalFinanceEntry(
                      context,
                      ref,
                      snapshot,
                      entry,
                    )
                    ? () => confirmPersonalFinanceEntry(
                        context,
                        ref,
                        snapshot,
                        entry,
                      )
                    : null,
                leading: const Icon(Icons.schedule_outlined, size: 20),
                title: Text(entry.title),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${entry.plannedAt == null ? l.financePlanUndatedEntry : organizerDate(context, entry.plannedAt!)} · ${entry.kind == FinanceEntryKind.income ? l.organizerIncome : l.organizerExpense} · ${formatMoneyMinor(entry.amountMinor)} ${entry.currency}',
                    ),
                    FinanceSourceLink(
                      entryId: entry.id,
                      workspaceKey: snapshot.workspaceKey,
                    ),
                    if (entry.status == FinanceEntryStatus.posted &&
                        entry.kind == FinanceEntryKind.expense &&
                        canWritePaymentSource(ref, paymentSpace) &&
                        payments?.fresh == true &&
                        payments?.events.any(
                              (e) => e.sourceEntryId == entry.id,
                            ) !=
                            true &&
                        (payments?.pendingCount ?? 0) == 0)
                      TextButton.icon(
                        key: ValueKey('personal-payment-${entry.id}'),
                        onPressed: () => showPersonalPaymentForm(
                          context,
                          ref,
                          source: PaymentSourceRef(
                            space: paymentSpace,
                            entryId: entry.id,
                            expectedRevision: entry.revision,
                          ),
                          title: entry.title,
                          amountMinor: entry.amountMinor,
                          currency: entry.currency,
                          paidAt: entry.paidAt,
                        ),
                        icon: const Icon(Icons.credit_card_outlined),
                        label: Text(l.paymentPaidPersonally),
                      ),
                  ],
                ),
                trailing: Icon(
                  Icons.chevron_right,
                  semanticLabel: l.financePlanConfirm,
                ),
              ),
          const SizedBox(height: 24),
        ],
        if (desktop && entries.isNotEmpty)
          _desktopTable(entries, paymentSpace, payments)
        else
          for (final entry in entries)
            Container(
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: Theme.of(context).colorScheme.outlineVariant,
                  ),
                ),
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(vertical: 8),
                onTap: () => entry.recurrenceRuleId == null
                    ? actions.finance(entry)
                    : editRecordedPersonalOccurrence(
                        context,
                        ref,
                        snapshot,
                        entry,
                      ),
                leading: Icon(
                  entry.kind == FinanceEntryKind.income
                      ? Icons.south_west
                      : Icons.north_east,
                  color: Theme.of(context).colorScheme.primary,
                  size: 20,
                ),
                title: Text(entry.title),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${entry.kind == FinanceEntryKind.income ? '+' : '−'}${formatMoneyMinor(entry.amountMinor)} ${entry.currency}',
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    Text(
                      '${organizerDate(context, entry.paidAt ?? entry.occurredAt)} · ${entry.kind == FinanceEntryKind.income ? l.organizerIncome : l.organizerExpense}',
                    ),
                    FinanceSourceLink(
                      entryId: entry.id,
                      workspaceKey: snapshot.workspaceKey,
                    ),
                    if (entry.status == FinanceEntryStatus.posted &&
                        entry.kind == FinanceEntryKind.expense &&
                        canWritePaymentSource(ref, paymentSpace) &&
                        payments?.fresh == true &&
                        payments?.events.any(
                              (e) => e.sourceEntryId == entry.id,
                            ) !=
                            true &&
                        (payments?.pendingCount ?? 0) == 0)
                      TextButton.icon(
                        key: ValueKey('personal-payment-${entry.id}'),
                        onPressed: () => showPersonalPaymentForm(
                          context,
                          ref,
                          source: PaymentSourceRef(
                            space: paymentSpace,
                            entryId: entry.id,
                            expectedRevision: entry.revision,
                          ),
                          title: entry.title,
                          amountMinor: entry.amountMinor,
                          currency: entry.currency,
                          paidAt: entry.paidAt,
                        ),
                        icon: const Icon(Icons.credit_card_outlined),
                        label: Text(l.paymentPaidPersonally),
                      ),
                  ],
                ),
              ),
            ),
      ],
    );
  }

  Widget _desktopTable(
    List<FinanceEntry> entries,
    PaymentSpaceRef paymentSpace,
    PaymentSnapshot? payments, {
    bool planned = false,
  }) {
    final l = context.l10n;
    return DesktopFinanceTable(
      initialSortAscending: planned,
      key: ValueKey(
        'personal-desktop-ledger-${snapshot.workspaceKey}-$planned',
      ),
      rows: [
        for (final entry in entries)
          DesktopFinanceRow(
            id: entry.id,
            title: entry.title,
            date: planned ? entry.plannedAt : entry.paidAt ?? entry.occurredAt,
            typeStatus:
                '${entry.kind == FinanceEntryKind.income ? l.organizerIncome : l.organizerExpense} · ${planned ? l.financePlanned : l.financePosted}',
            amount:
                '${entry.kind == FinanceEntryKind.income ? '+' : '−'}${formatMoneyMinor(entry.amountMinor)} ${entry.currency}',
            amountMinor:
                entry.amountMinor *
                (entry.kind == FinanceEntryKind.income ? 1 : -1),
            currency: entry.currency,
            account: entry.ledgerAccountId == null
                ? l.taskCostUnassignedAccount
                : snapshot.financeAccounts
                          .where(
                            (account) => account.id == entry.ledgerAccountId,
                          )
                          .firstOrNull
                          ?.name ??
                      l.financeUnavailableAccount,
            openLabel: planned ? l.financePlanConfirm : l.edit,
            onOpen: planned
                ? (canConfirmPersonalFinanceEntry(context, ref, snapshot, entry)
                      ? () => confirmPersonalFinanceEntry(
                          context,
                          ref,
                          snapshot,
                          entry,
                        )
                      : null)
                : () => entry.recurrenceRuleId == null
                      ? actions.finance(entry)
                      : editRecordedPersonalOccurrence(
                          context,
                          ref,
                          snapshot,
                          entry,
                        ),
            source: FinanceSourceLink(
              entryId: entry.id,
              workspaceKey: snapshot.workspaceKey,
            ),
            actions:
                !planned &&
                    entry.kind == FinanceEntryKind.expense &&
                    canWritePaymentSource(ref, paymentSpace) &&
                    payments?.fresh == true &&
                    payments?.events.any(
                          (event) => event.sourceEntryId == entry.id,
                        ) !=
                        true &&
                    (payments?.pendingCount ?? 0) == 0
                ? TextButton.icon(
                    key: ValueKey('personal-payment-${entry.id}'),
                    onPressed: () => showPersonalPaymentForm(
                      context,
                      ref,
                      source: PaymentSourceRef(
                        space: paymentSpace,
                        entryId: entry.id,
                        expectedRevision: entry.revision,
                      ),
                      title: entry.title,
                      amountMinor: entry.amountMinor,
                      currency: entry.currency,
                      paidAt: entry.paidAt,
                    ),
                    icon: const Icon(Icons.credit_card_outlined),
                    label: Text(l.paymentPaidPersonally),
                  )
                : null,
          ),
      ],
    );
  }
}
