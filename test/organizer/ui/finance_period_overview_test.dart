import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kanban/l10n/app_localizations.dart';
import 'package:kanban/organizer/domain/finance_period_report.dart';
import 'package:kanban/organizer/presentation/finance/finance_period_overview.dart';

final _captureKey = GlobalKey();
bool _fontsLoaded = false;

Future<void> _capture(WidgetTester tester, String name) async {
  if (Platform.environment['JIVIE_FINANCE_CAPTURE'] != '1') return;
  await tester.runAsync(() async {
    final boundary =
        _captureKey.currentContext!.findRenderObject() as RenderRepaintBoundary;
    final rendered = await boundary.toImage(pixelRatio: 1);
    final png = await rendered.toByteData(format: ui.ImageByteFormat.png);
    final file = File('build/qa/finance-overview-20261113/$name.png');
    await file.parent.create(recursive: true);
    await file.writeAsBytes(png!.buffer.asUint8List());
    rendered.dispose();
  });
}

FinancePeriodReport periodFixture({
  bool complete = true,
  bool known = true,
  bool calendarYear = false,
}) => buildFinancePeriodReport(
  center: DateTime(2026, 11),
  calendarYear: calendarYear,
  complete: complete,
  balancesAllowed: known,
  accounts: [
    FinancePeriodAccount(
      id: 'bank',
      currency: 'EUR',
      openingBalanceMinor: known ? 100000 : null,
      openingBalanceAt: DateTime(2026),
    ),
    const FinancePeriodAccount(
      id: 'usd',
      currency: 'USD',
      openingBalanceMinor: 50000,
    ),
  ],
  records: [
    FinancePeriodRecord(
      id: 'salary',
      title: 'QA plača',
      date: DateTime(2026, 11, 5),
      currency: 'EUR',
      incomeMinor: 300000,
      cashDeltas: const {'bank': 300000},
    ),
    FinancePeriodRecord(
      id: 'rent',
      title: 'QA najemnina',
      date: DateTime(2026, 11, 20),
      currency: 'EUR',
      expenseMinor: 100000,
      cashDeltas: const {'bank': -100000},
      planned: true,
    ),
    FinancePeriodRecord(
      id: 'undated',
      title: 'QA brez datuma',
      date: null,
      currency: 'EUR',
      expenseMinor: 4500,
      planned: true,
    ),
  ],
);

Future<void> pumpPeriod(
  WidgetTester tester, {
  double width = 390,
  double scale = 1,
  bool complete = true,
  bool known = true,
  bool calendarYear = false,
  ValueChanged<DateTime>? onCenterChanged,
  ValueChanged<bool>? onCalendarYearChanged,
  FinancePeriodReport? report,
}) async {
  tester.view.physicalSize = Size(width, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  if (Platform.environment['JIVIE_FINANCE_CAPTURE'] == '1' && !_fontsLoaded) {
    await tester.runAsync(() async {
      final root = Platform.resolvedExecutable.split('/bin/cache/').first;
      final fonts = '$root/bin/cache/artifacts/material_fonts';
      final bytes = await File('$fonts/Roboto-Regular.ttf').readAsBytes();
      await (FontLoader(
        'Roboto',
      )..addFont(Future.value(ByteData.sublistView(bytes)))).load();
      final icons = await File(
        '$fonts/MaterialIcons-Regular.otf',
      ).readAsBytes();
      await (FontLoader(
        'MaterialIcons',
      )..addFont(Future.value(ByteData.sublistView(icons)))).load();
    });
    _fontsLoaded = true;
  }
  await tester.pumpWidget(
    MaterialApp(
      locale: const Locale('sl'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: ThemeData(colorSchemeSeed: Colors.blue, fontFamily: 'Roboto'),
      builder: (context, child) => RepaintBoundary(
        key: _captureKey,
        child: MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(scale)),
          child: child!,
        ),
      ),
      home: Scaffold(
        body: SingleChildScrollView(
          child: FinancePeriodOverview(
            report:
                report ??
                periodFixture(
                  complete: complete,
                  known: known,
                  calendarYear: calendarYear,
                ),
            onCenterChanged: onCenterChanged ?? (_) {},
            onCalendarYearChanged: onCalendarYearChanged,
            detailBuilder: (context, records) => Column(
              children: [
                for (final record in records)
                  FinancePeriodRecordTile(record: record),
              ],
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Finder month(int year, int month) =>
    find.byKey(ValueKey('finance-overview-month-$year-$month'));

void main() {
  testWidgets('months start collapsed, year collapse retains summary', (
    tester,
  ) async {
    await pumpPeriod(tester);
    expect(find.text('QA plača'), findsNothing);
    expect(find.text('QA najemnina'), findsNothing);
    expect(find.byType(ExpansionTile), findsNWidgets(16));
    final november = month(2026, 11);
    await tester.ensureVisible(november);
    await tester.tap(
      find.descendant(of: november, matching: find.text('november')),
    );
    await tester.pumpAndSettle();
    expect(find.text('QA plača'), findsOneWidget);
    expect(find.text('QA najemnina'), findsOneWidget);
    final year = find.byKey(
      const ValueKey('finance-overview-year-2026-2026-5'),
    );
    await tester.ensureVisible(year);
    await tester.tap(
      find.descendant(of: year, matching: find.text('2026')).first,
    );
    await tester.pumpAndSettle();
    expect(month(2026, 11), findsNothing);
    expect(find.text('QA plača'), findsNothing);
    expect(
      find.descendant(of: year, matching: find.text('Pričakovano stanje')),
      findsWidgets,
    );
    expect(
      find.descendant(of: year, matching: find.text('3000.00')),
      findsNWidgets(2),
    );
    expect(find.textContaining('Prikazani meseci:'), findsWidgets);
    expect(tester.takeException(), isNull);
  });

  testWidgets('help opens accessible explanation overlay and closes', (
    tester,
  ) async {
    await pumpPeriod(tester);
    expect(find.byType(AlertDialog), findsNothing);
    await tester.tap(find.byKey(const ValueKey('finance-overview-help')));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsOneWidget);
    expect(find.textContaining('Prenosi med računi niso'), findsOneWidget);
    await tester.tap(find.text('Zapri'));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('unknown or incomplete balance never uses balance label', (
    tester,
  ) async {
    await pumpPeriod(tester, complete: false);
    expect(find.text('Končno stanje'), findsNothing);
    expect(find.text('Pričakovano stanje'), findsNothing);
    expect(find.text('Neto sprememba'), findsWidgets);
    expect(find.text('Pričakovana neto sprememba'), findsWidgets);
    expect(find.text('Nepopoln pregled'), findsWidgets);
    expect(find.text('EUR'), findsWidgets);
    expect(find.text('USD'), findsWidgets);
    expect(tester.takeException(), isNull);
  });

  testWidgets('range controls request six-month shifts and today', (
    tester,
  ) async {
    final centers = <DateTime>[];
    await pumpPeriod(tester, onCenterChanged: centers.add);
    await tester.tap(find.byKey(const ValueKey('finance-overview-previous')));
    await tester.tap(find.byKey(const ValueKey('finance-overview-next')));
    await tester.tap(find.byKey(const ValueKey('finance-overview-current')));
    expect(centers.take(2), [DateTime(2026, 5), DateTime(2027, 5)]);
    final now = DateTime.now();
    expect(centers.last, DateTime(now.year, now.month));
    expect(tester.takeException(), isNull);
  });

  for (final offset in [0, 12]) {
    testWidgets(
      'unclosed month $offset balance is expected without planned records',
      (tester) async {
        final now = DateTime.now();
        await pumpPeriod(
          tester,
          report: buildFinancePeriodReport(
            center: DateTime(now.year, now.month + offset),
            radius: 0,
            records: const [],
            accounts: const [
              FinancePeriodAccount(
                id: 'bank',
                currency: 'EUR',
                openingBalanceMinor: 250000,
              ),
            ],
            balancesAllowed: true,
          ),
        );
        expect(find.text('Končno stanje'), findsNothing);
        expect(find.text('Pričakovano stanje'), findsNWidgets(2));
        expect(find.text('2500.00'), findsNWidgets(2));
        expect(find.textContaining('Od tega načrtovano'), findsNothing);
        expect(tester.takeException(), isNull);
      },
    );
  }

  testWidgets('whole-year mode shows twelve months and navigates by year', (
    tester,
  ) async {
    final centers = <DateTime>[];
    final modes = <bool>[];
    await pumpPeriod(
      tester,
      calendarYear: true,
      onCenterChanged: centers.add,
      onCalendarYearChanged: modes.add,
    );
    expect(find.byType(ExpansionTile), findsNWidgets(14));
    expect(month(2026, 1), findsOneWidget);
    expect(month(2026, 12), findsOneWidget);
    expect(month(2027, 1), findsNothing);
    expect(find.textContaining('Prikazani meseci:'), findsNothing);
    await tester.tap(find.byKey(const ValueKey('finance-overview-previous')));
    await tester.tap(find.byKey(const ValueKey('finance-overview-next')));
    await tester.tap(find.byKey(const ValueKey('finance-overview-rolling')));
    expect(centers, [DateTime(2025, 11), DateTime(2027, 11)]);
    expect(modes, [false]);
    expect(tester.takeException(), isNull);
  });

  for (final size in [
    (320.0, 1.0),
    (390.0, 1.0),
    (390.0, 1.8),
    (1280.0, 1.0),
  ]) {
    testWidgets('period summary fits ${size.$1} at scale ${size.$2}', (
      tester,
    ) async {
      await pumpPeriod(tester, width: size.$1, scale: size.$2);
      expect(tester.takeException(), isNull);
      await _capture(tester, 'period-${size.$1.toInt()}-scale-${size.$2}');
      final undated = find.byKey(const ValueKey('finance-overview-undated'));
      await tester.ensureVisible(undated);
      await tester.tap(
        find.descendant(of: undated, matching: find.text('Brez datuma')),
      );
      await tester.pumpAndSettle();
      expect(find.text('QA brez datuma'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
