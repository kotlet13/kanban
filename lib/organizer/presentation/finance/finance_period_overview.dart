import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../l10n/l10n.dart';
import '../../domain/finance_period_report.dart';
import '../organizer_widgets.dart';
import 'finance_help_button.dart';
import 'finance_money.dart';

/// The same calendar hierarchy is used by personal and shared ledgers.
/// Hosts retain ownership of record actions and all access checks.
class FinancePeriodOverview extends StatelessWidget {
  const FinancePeriodOverview({
    super.key,
    required this.report,
    required this.onCenterChanged,
    required this.detailBuilder,
    this.onCalendarYearChanged,
  });

  final FinancePeriodReport report;
  final ValueChanged<DateTime> onCenterChanged;
  final ValueChanged<bool>? onCalendarYearChanged;
  final Widget Function(BuildContext, List<FinancePeriodRecord>) detailBuilder;

  String _monthYear(BuildContext context, DateTime date) => DateFormat.yMMM(
    Localizations.localeOf(context).toLanguageTag(),
  ).format(date);

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final last = DateTime(report.end.year, report.end.month - 1);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (onCalendarYearChanged != null) ...[
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ChoiceChip(
                key: const ValueKey('finance-overview-rolling'),
                label: Text(l.financeOverviewRollingRange),
                selected: !report.calendarYear,
                onSelected: (_) => onCalendarYearChanged!(false),
              ),
              ChoiceChip(
                key: const ValueKey('finance-overview-calendar-year'),
                label: Text(l.financeOverviewCalendarYear),
                selected: report.calendarYear,
                onSelected: (_) => onCalendarYearChanged!(true),
              ),
            ],
          ),
          const SizedBox(height: 8),
        ],
        Row(
          children: [
            Expanded(
              child: Text(
                '${_monthYear(context, report.start)} – ${_monthYear(context, last)}',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            FinanceHelpButton(
              key: const ValueKey('finance-overview-help'),
              title: l.financeOverviewHelp,
              message: l.financeOverviewHelpBody,
            ),
          ],
        ),
        Row(
          children: [
            IconButton(
              key: const ValueKey('finance-overview-previous'),
              tooltip: report.calendarYear
                  ? l.financeOverviewPreviousYear
                  : l.financeOverviewPrevious,
              onPressed: () => onCenterChanged(
                DateTime(
                  report.center.year,
                  report.center.month - (report.calendarYear ? 12 : 6),
                ),
              ),
              icon: const Icon(Icons.chevron_left),
            ),
            Expanded(
              child: Center(
                child: TextButton.icon(
                  key: const ValueKey('finance-overview-current'),
                  onPressed: () {
                    final now = DateTime.now();
                    onCenterChanged(DateTime(now.year, now.month));
                  },
                  icon: const Icon(Icons.today_outlined, size: 18),
                  label: Text(
                    report.calendarYear
                        ? l.financeOverviewCurrentYear
                        : l.financeOverviewCurrent,
                  ),
                ),
              ),
            ),
            IconButton(
              key: const ValueKey('finance-overview-next'),
              tooltip: report.calendarYear
                  ? l.financeOverviewNextYear
                  : l.financeOverviewNext,
              onPressed: () => onCenterChanged(
                DateTime(
                  report.center.year,
                  report.center.month + (report.calendarYear ? 12 : 6),
                ),
              ),
              icon: const Icon(Icons.chevron_right),
            ),
          ],
        ),
        const SizedBox(height: 8),
        for (final year in report.years)
          Card(
            margin: const EdgeInsets.only(bottom: 16),
            clipBehavior: Clip.antiAlias,
            child: ExpansionTile(
              key: ValueKey(
                'finance-overview-year-${year.year}-${report.start.year}-${report.start.month}',
              ),
              initiallyExpanded: true,
              tilePadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 8,
              ),
              shape: const Border(),
              collapsedShape: const Border(),
              title: _PeriodHeader(
                title: '${year.year}',
                subtitle: year.isPartial
                    ? '${l.financeOverviewPartialYear}: ${_monthYear(context, year.start)} – ${_monthYear(context, DateTime(year.end.year, year.end.month - 1))}'
                    : null,
                totals: year.totals,
                end: year.end,
                year: true,
              ),
              children: [
                for (final month in year.months) ...[
                  const Divider(height: 1),
                  _month(context, month),
                ],
              ],
            ),
          ),
        if (report.undatedRecords.isNotEmpty)
          Card(
            child: ExpansionTile(
              key: const ValueKey('finance-overview-undated'),
              title: Text(l.financeOverviewUndated),
              trailing: Text('${report.undatedRecords.length}'),
              childrenPadding: const EdgeInsets.all(12),
              children: [detailBuilder(context, report.undatedRecords)],
            ),
          ),
      ],
    );
  }

  Widget _month(BuildContext context, FinanceMonthPeriod month) {
    final now = DateTime.now();
    final current =
        now.year == month.start.year && now.month == month.start.month;
    return ColoredBox(
      color: current
          ? Theme.of(
              context,
            ).colorScheme.primaryContainer.withValues(alpha: .22)
          : Colors.transparent,
      child: ExpansionTile(
        key: ValueKey(
          'finance-overview-month-${month.start.year}-${month.start.month}',
        ),
        tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        childrenPadding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
        shape: const Border(),
        collapsedShape: const Border(),
        title: _PeriodHeader(
          title: DateFormat.MMMM(
            Localizations.localeOf(context).toLanguageTag(),
          ).format(month.start),
          totals: month.totals,
          end: month.end,
          current: current,
        ),
        children: [
          if (month.records.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Text(context.l10n.financeOverviewEmptyMonth),
            )
          else
            detailBuilder(context, month.records),
        ],
      ),
    );
  }
}

/// Read-only detail for rule previews and linked cash movements. It deliberately
/// has no edit action: generated previews are not persisted ledger records.
class FinancePeriodRecordTile extends StatelessWidget {
  const FinancePeriodRecordTile({super.key, required this.record});
  final FinancePeriodRecord record;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final turnover =
        BigInt.from(record.incomeMinor) - BigInt.from(record.expenseMinor);
    final amount = record.incomeMinor != 0 || record.expenseMinor != 0
        ? turnover
        : record.cashDeltas.values.fold<BigInt>(
            BigInt.zero,
            (total, value) => total + BigInt.from(value),
          );
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            record.title.isNotEmpty ? record.title : l.paymentLinkedPayments,
            style: Theme.of(context).textTheme.titleSmall,
          ),
          const SizedBox(height: 4),
          Text(
            sharedMoneyLabel(context, amount, record.currency),
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 4),
          Text(
            [
              if (record.date != null) organizerDate(context, record.date!),
              record.preview
                  ? l.financeOverviewEstimate
                  : record.planned
                  ? l.financePlanned
                  : l.financePosted,
            ].join(' · '),
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}

class _PeriodHeader extends StatelessWidget {
  const _PeriodHeader({
    required this.title,
    required this.totals,
    required this.end,
    this.subtitle,
    this.year = false,
    this.current = false,
  });

  final String title;
  final String? subtitle;
  final Map<String, FinancePeriodTotals> totals;
  final DateTime end;
  final bool year, current;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final label = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style:
              (year ? theme.textTheme.titleLarge : theme.textTheme.titleMedium)
                  ?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: current ? theme.colorScheme.primary : null,
                  ),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 4),
          Text(subtitle!, style: theme.textTheme.bodySmall),
        ],
      ],
    );
    final summary = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final total in totals.values)
          Padding(
            padding: const EdgeInsets.only(top: 4, bottom: 4),
            child: _CurrencySummary(total: total, end: end),
          ),
      ],
    );
    return LayoutBuilder(
      builder: (context, constraints) {
        final scale = MediaQuery.textScalerOf(context).scale(14) / 14;
        if (constraints.maxWidth >= 700 * scale) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(width: 160, child: label),
              const SizedBox(width: 16),
              Expanded(child: summary),
            ],
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            label,
            if (totals.isNotEmpty) const SizedBox(height: 8),
            summary,
          ],
        );
      },
    );
  }
}

class _CurrencySummary extends StatelessWidget {
  const _CurrencySummary({required this.total, required this.end});
  final FinancePeriodTotals total;
  final DateTime end;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final closing = total.closingBalanceMinor;
    final amount = closing ?? total.netMinor;
    final closingLabel = closing != null
        ? total.hasPlanned || end.isAfter(DateTime.now())
              ? l.financeOverviewExpectedClosing
              : l.financeOverviewClosing
        : total.hasPlanned
        ? l.financeOverviewExpectedNetChange
        : l.financeOverviewNetChange;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          total.currency,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 4),
        LayoutBuilder(
          builder: (context, constraints) {
            final scale = MediaQuery.textScalerOf(context).scale(14) / 14;
            final stacked = constraints.maxWidth < 180 * scale;
            final metrics = [
              _Metric(
                label: l.financeOverviewIncome,
                amount: total.incomeMinor,
                planned: total.plannedIncomeMinor,
                currency: total.currency,
              ),
              _Metric(
                label: l.financeOverviewExpense,
                amount: total.expenseMinor,
                planned: total.plannedExpenseMinor,
                currency: total.currency,
              ),
              _Metric(
                label: closingLabel,
                amount: amount,
                currency: total.currency,
                emphasized: true,
              ),
            ];
            if (stacked) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final metric in metrics)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: metric,
                    ),
                ],
              );
            }
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (var index = 0; index < metrics.length; index++) ...[
                  if (index > 0) const SizedBox(width: 8),
                  Expanded(child: metrics[index]),
                ],
              ],
            );
          },
        ),
        if (!total.complete)
          Text(
            l.financeOverviewIncomplete,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: Theme.of(context).colorScheme.error,
            ),
          ),
      ],
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({
    required this.label,
    required this.amount,
    required this.currency,
    this.planned,
    this.emphasized = false,
  });

  final String label, currency;
  final BigInt amount;
  final BigInt? planned;
  final bool emphasized;

  String _number(BuildContext context, BigInt value) {
    final money = sharedMoneyLabel(context, value, currency);
    return money.endsWith(' $currency')
        ? money.substring(0, money.length - currency.length - 1)
        : money;
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(label, style: Theme.of(context).textTheme.labelSmall),
      const SizedBox(height: 3),
      Text(
        _number(context, amount),
        semanticsLabel:
            '$label: ${sharedMoneyLabel(context, amount, currency)}',
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          fontWeight: emphasized ? FontWeight.w700 : FontWeight.w500,
        ),
      ),
      if (planned != null && planned != BigInt.zero) ...[
        const SizedBox(height: 3),
        Text(
          '${context.l10n.financeOverviewPlannedPart}: ${_number(context, planned!)}',
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    ],
  );
}
