import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kanban/l10n/app_localizations.dart';
import 'package:kanban/organizer/domain/all_spaces_projection.dart';
import 'package:kanban/organizer/domain/organizer_models.dart';
import 'package:kanban/organizer/presentation/all_spaces/all_spaces_page.dart';
import 'package:kanban/organizer/presentation/all_spaces/all_spaces_rows.dart';
import 'package:kanban/organizer/presentation/finance/finance_period_overview.dart';
import 'package:kanban/organizer/presentation/finance_page.dart';
import 'package:kanban/organizer/presentation/organizer_actions.dart';
import 'package:kanban/organizer/state/collaboration_provider.dart';
import 'package:kanban/organizer/state/linked_payments_provider.dart';
import 'package:kanban/organizer/state/local_spaces_provider.dart';
import 'package:kanban/organizer/state/organizer_provider.dart';

import 'all_spaces_ui_test.dart' show loadQaFonts;
import 'local_spaces_navigation_test.dart' show LocalSpaceUiController;
import 'organizer_ui_test.dart' show MemoryOrganizerStorage;
import 'sharing_ui_fixture.dart';

final _now = DateTime(2026, 11, 13);
final _captureKey = GlobalKey();

FinanceEntry _entry(
  String id,
  DateTime date,
  int amount, {
  FinanceEntryKind kind = FinanceEntryKind.expense,
  bool planned = false,
  bool undated = false,
}) => FinanceEntry(
  id: id,
  title: id,
  amountMinor: amount,
  currency: 'EUR',
  kind: kind,
  occurredAt: date,
  paidAt: planned ? null : date,
  status: planned ? FinanceEntryStatus.planned : FinanceEntryStatus.posted,
  plannedAt: planned && !undated ? date : null,
  ledgerAccountId: 'bank',
  projectId: null,
  notes: '',
  createdAt: date,
  updatedAt: date,
);

OrganizerSnapshot _snapshot() => OrganizerSnapshot(
  financeAccounts: [
    LocalFinanceAccount(
      id: 'bank',
      name: 'Osebni račun',
      currency: 'EUR',
      openingBalanceMinor: 100000,
      openingBalanceAt: DateTime(2026),
      createdAt: _now,
      updatedAt: _now,
    ),
  ],
  financeEntries: [
    _entry('Starejši strošek', DateTime(2026, 2, 2), 20000),
    _entry(
      'Novembrska plača',
      DateTime(2026, 11, 10),
      150000,
      kind: FinanceEntryKind.income,
    ),
    _entry('Nakup živil', DateTime(2026, 11, 12), 12000),
    _entry('Pričakovana položnica', DateTime(2026, 12, 5), 8000, planned: true),
    _entry('Strošek brez roka', _now, 6000, planned: true, undated: true),
  ],
);

Future<void> _pump(
  WidgetTester tester, {
  double width = 390,
  AllSpacesSnapshot? all,
  void Function(String)? sourceOpened,
}) async {
  tester.view.physicalSize = Size(width, 950);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  if (Platform.environment['JIVIE_FINANCE_CAPTURE'] == '1') {
    await loadQaFonts(tester);
  }
  final storage = MemoryOrganizerStorage()..snapshot = _snapshot();
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        organizerStorageProvider.overrideWithValue(() async => storage),
        organizerClockProvider.overrideWithValue(() => _now),
        organizerReminderSchedulerProvider.overrideWithValue((_) => (() {})),
        localSpacesProvider.overrideWith(
          () => LocalSpaceUiController(LocalSpaceKind.personal),
        ),
        linkedPaymentsProvider.overrideWith(
          (ref, key) async => PaymentSnapshot(fresh: true),
        ),
        collaborationProvider.overrideWith(
          () => SharingUiController(initial: CollaborationState()),
        ),
      ],
      child: MaterialApp(
        locale: const Locale('sl'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: ThemeData(
          fontFamily: 'Roboto',
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xff3857e0)),
          platform: width > 900 ? TargetPlatform.macOS : TargetPlatform.iOS,
        ),
        home: Scaffold(
          body: RepaintBoundary(
            key: _captureKey,
            child: Material(
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Consumer(
                  builder: (context, ref, _) {
                    if (all != null) {
                      return SingleChildScrollView(
                        child: AllSpacesPage(
                          area: AllSpacesArea.finances,
                          snapshot: all,
                          allowCreation: false,
                          onSource: (source, area, id) async =>
                              sourceOpened?.call(source.key),
                        ),
                      );
                    }
                    final data = ref.watch(organizerProvider).valueOrNull;
                    return data == null
                        ? const SizedBox.shrink()
                        : OrganizerFinancePage(
                            snapshot: data,
                            actions: OrganizerActions(context, ref, data),
                          );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

FinancePeriodOverview _overview(WidgetTester tester) =>
    tester.widget<FinancePeriodOverview>(find.byType(FinancePeriodOverview));

Future<void> _capture(WidgetTester tester, String name) async {
  if (Platform.environment['JIVIE_FINANCE_CAPTURE'] != '1') return;
  await tester.runAsync(() async {
    final boundary =
        _captureKey.currentContext!.findRenderObject()!
            as RenderRepaintBoundary;
    final picture = await boundary.toImage();
    final bytes = await picture.toByteData(format: ui.ImageByteFormat.png);
    final file = File('build/qa/finance-overview-20261113/$name.png');
    await file.parent.create(recursive: true);
    await file.writeAsBytes(bytes!.buffer.asUint8List());
    picture.dispose();
  });
}

void main() {
  testWidgets(
    'all spaces keeps entry and transfer collections distinct with the same ID',
    (tester) async {
      const scope = SharedScope(
        id: 'shared',
        name: 'Skupaj',
        kind: SharedScopeKind.household,
        role: SharedRole.owner,
      );
      final data = SharedScopeData(
        financeEntries: [
          SharedFinanceEntry(
            id: 'same',
            accountId: 'bank',
            title: 'Strošek istega ID',
            currency: 'EUR',
            kind: FinanceEntryKind.expense,
            amountMinor: 1000,
            occurredAt: _now,
            createdAt: _now,
            updatedAt: _now,
          ),
        ],
        financeTransfers: [
          SharedFinanceTransfer(
            id: 'same',
            fromAccountId: 'bank',
            toAccountId: 'cash',
            title: 'Prenos istega ID',
            currency: 'EUR',
            amountMinor: 500,
            occurredAt: DateTime(2026, 12, 2),
            createdAt: _now,
            updatedAt: _now,
          ),
        ],
      );
      await _pump(
        tester,
        all: AllSpacesSnapshot([
          AllSpacesSource(
            key: 'shared',
            scope: scope,
            data: data,
            canReadFinance: true,
            financeComplete: true,
          ),
        ]),
      );
      final november = find.byKey(
        const ValueKey('finance-overview-month-2026-11'),
      );
      await tester.ensureVisible(november);
      await tester.tap(november);
      await tester.pumpAndSettle();
      final first = tester.widget<AllSpacesRowTile>(
        find.byKey(const ValueKey('all-period-shared:same')),
      );
      expect(first.row.type, 'financeEntry');
      expect(find.text('Prenos istega ID'), findsNothing);
      final december = find.byKey(
        const ValueKey('finance-overview-month-2026-12'),
      );
      await tester.ensureVisible(december);
      await tester.tap(december);
      await tester.pumpAndSettle();
      final second = tester.widget<AllSpacesRowTile>(
        find.byKey(const ValueKey('all-period-shared:transfer:same')),
      );
      expect(second.row.type, 'financeTransfer');
      expect(second.row.title, 'Prenos istega ID');
      expect(tester.takeException(), isNull);
    },
  );

  for (final width in [390.0, 1280.0]) {
    testWidgets(
      'personal default groups, cash carry, annual totals and existing editor $width',
      (tester) async {
        await _pump(tester, width: width);
        final report = _overview(tester).report;
        expect(report.months, hasLength(13));
        final november = report.months.singleWhere((m) => m.start.month == 11);
        expect(
          november.totals['EUR']!.closingBalanceMinor,
          BigInt.from(218000),
        );
        expect(november.totals['EUR']!.incomeMinor, BigInt.from(150000));
        expect(report.undatedRecords.single.title, 'Strošek brez roka');
        expect(find.text('Nakup živil'), findsNothing);
        await _capture(tester, 'personal-$width-collapsed');
        final month = find.byKey(
          const ValueKey('finance-overview-month-2026-11'),
        );
        await tester.ensureVisible(month);
        await tester.tap(month);
        await tester.pumpAndSettle();
        final entry = find.text('Nakup živil');
        await tester.ensureVisible(entry);
        await tester.tap(entry);
        await tester.pumpAndSettle();
        expect(
          find.byKey(const ValueKey('organizer-title-field')),
          findsOneWidget,
        );
        expect(
          tester
              .widget<TextFormField>(
                find.byKey(const ValueKey('organizer-title-field')),
              )
              .initialValue,
          'Nakup živil',
        );
        Navigator.of(
          tester.element(find.byKey(const ValueKey('organizer-title-field'))),
        ).pop();
        await tester.pumpAndSettle();
        final year = find.byKey(
          const ValueKey('finance-overview-calendar-year'),
        );
        await tester.ensureVisible(year);
        await tester.tap(year);
        await tester.pumpAndSettle();
        final annual = _overview(tester).report;
        expect(annual.months, hasLength(12));
        expect(annual.years.single.isPartial, isFalse);
        expect(
          annual.years.single.totals['EUR']!.expenseMinor,
          BigInt.from(40000),
        );
        expect(tester.takeException(), isNull);
      },
    );
  }

  testWidgets(
    'all spaces keeps duplicate record IDs in exact sources and undated plans separate',
    (tester) async {
      final one = _snapshot().copyWith(
        financeEntries: [_entry('isti-id', _now, 1200)],
      );
      final two = OrganizerSnapshot(
        workspaceKey: 'second',
        financeEntries: [
          _entry('isti-id', _now, 3400),
          _entry('brez-datuma', _now, 500, planned: true, undated: true),
        ],
      );
      final aggregate = AllSpacesSnapshot([
        AllSpacesSource(
          key: 'one',
          personal: one,
          canReadFinance: true,
          financeComplete: true,
        ),
        AllSpacesSource(
          key: 'two',
          personal: two,
          canReadFinance: true,
          financeComplete: true,
        ),
      ]);
      String? opened;
      await _pump(tester, all: aggregate, sourceOpened: (key) => opened = key);
      final report = _overview(tester).report;
      final november = report.months.singleWhere((m) => m.start.month == 11);
      expect(november.records.map((r) => r.id).toSet(), {
        'one:isti-id',
        'two:isti-id',
      });
      expect(november.totals['EUR']!.expenseMinor, BigInt.from(4600));
      expect(november.totals['EUR']!.closingBalanceMinor, isNull);
      expect(report.undatedRecords.single.id, 'two:brez-datuma');
      final month = find.byKey(
        const ValueKey('finance-overview-month-2026-11'),
      );
      await tester.ensureVisible(month);
      await tester.tap(month);
      await tester.pumpAndSettle();
      final target = find.byKey(const ValueKey('all-period-two:isti-id'));
      final sourceButton = find.descendant(
        of: target,
        matching: find.byType(IconButton),
      );
      await tester.ensureVisible(sourceButton);
      await tester.tap(sourceButton);
      await tester.pumpAndSettle();
      expect(opened, 'two');
      expect(tester.takeException(), isNull);
    },
  );
}
