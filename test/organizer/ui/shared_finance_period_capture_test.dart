// Opt-in current-widget visual review with in-memory synthetic data only.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kanban/l10n/app_localizations.dart';
import 'package:kanban/organizer/domain/organizer_models.dart';
import 'package:kanban/organizer/presentation/finance/shared_finance_workspace.dart';
import 'package:kanban/organizer/state/collaboration_provider.dart';
import 'package:kanban/organizer/state/linked_payments_provider.dart';
import 'package:kanban/theme/jivie_theme.dart';

import 'all_spaces_ui_test.dart' show loadQaFonts;
import 'organization_finance_ui_test.dart' as finance;

final _captureKey = GlobalKey();

Future<void> _capture(WidgetTester tester, String name) async {
  await tester.runAsync(() async {
    final boundary =
        _captureKey.currentContext!.findRenderObject()!
            as RenderRepaintBoundary;
    final picture = await boundary.toImage();
    final bytes = await picture.toByteData(format: ui.ImageByteFormat.png);
    final suffix = Platform.environment['JIVIE_FINANCE_CAPTURE_SUFFIX'] ?? '';
    final file = File('build/qa/finance-overview-20261113/$name$suffix.png');
    await file.parent.create(recursive: true);
    await file.writeAsBytes(bytes!.buffer.asUint8List());
    picture.dispose();
  });
}

void main() {
  for (final width in [390.0, 1280.0]) {
    testWidgets('shared workspace current visual review $width', (
      tester,
    ) async {
      tester.view.physicalSize = Size(width, 1000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await loadQaFonts(tester);
      final now = DateTime.now();
      SharedFinanceEntry entry(
        String id,
        String title,
        int amount,
        int offset, {
        bool income = false,
        bool planned = false,
        bool child = false,
      }) => SharedFinanceEntry(
        id: id,
        accountId: 'bank',
        accountScopeId: child ? 'org' : null,
        title: title,
        currency: 'EUR',
        amountMinor: amount,
        kind: income ? FinanceEntryKind.income : FinanceEntryKind.expense,
        status: planned
            ? SharedFinanceStatus.planned
            : SharedFinanceStatus.posted,
        occurredAt: DateTime(now.year, now.month + offset, 10),
        plannedAt: planned ? DateTime(now.year, now.month + offset, 10) : null,
        paidAt: planned ? null : DateTime(now.year, now.month + offset, 10),
        createdAt: now,
        updatedAt: now,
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
            financeAccounts: [finance.account('bank', 'Skupni račun')],
            financeEntries: [
              entry('income', 'Mesečni prihodek', 210000, 0, income: true),
              entry('groceries', 'Nakup živil', 18450, 0),
              entry('previous', 'Elektrika', 7200, -1),
            ],
          ),
          'project': SharedScopeData(
            financeEntries: [
              entry('materials', 'Material za projekt', 32500, 0, child: true),
              entry(
                'planned',
                'Načrtovan nakup opreme',
                17500,
                1,
                child: true,
                planned: true,
              ),
            ],
          ),
        },
      );
      final theme = buildJivieTheme(Brightness.light);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            collaborationProvider.overrideWith(
              () => finance.FinanceController(state),
            ),
            linkedPaymentsProvider.overrideWith(
              (ref, key) async => PaymentSnapshot(fresh: true),
            ),
          ],
          child: MaterialApp(
            locale: const Locale('sl'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            theme: ThemeData(
              fontFamily: 'Roboto',
              useMaterial3: theme.useMaterial3,
              colorScheme: theme.colorScheme,
              scaffoldBackgroundColor: theme.scaffoldBackgroundColor,
              cardTheme: theme.cardTheme,
              inputDecorationTheme: theme.inputDecorationTheme,
              filledButtonTheme: theme.filledButtonTheme,
              textButtonTheme: theme.textButtonTheme,
              outlinedButtonTheme: theme.outlinedButtonTheme,
              platform: width > 900 ? TargetPlatform.macOS : TargetPlatform.iOS,
              textTheme: theme.textTheme.apply(fontFamily: 'Roboto'),
            ),
            home: Scaffold(
              body: RepaintBoundary(
                key: _captureKey,
                child: Material(
                  color: theme.scaffoldBackgroundColor,
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: SharedFinanceWorkspace(
                      scope: finance.organization,
                      state: state,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await _capture(tester, 'shared-default-${width.toInt()}');
      final month = find.byKey(
        ValueKey('finance-overview-month-${now.year}-${now.month}'),
      );
      await tester.ensureVisible(month);
      await tester.tap(month);
      await tester.pumpAndSettle();
      expect(find.text('Material za projekt'), findsOneWidget);
      expect(find.text('Mesečni prihodek'), findsOneWidget);
      await _capture(tester, 'shared-month-${width.toInt()}');
      expect(tester.takeException(), isNull);
    }, skip: Platform.environment['JIVIE_FINANCE_CAPTURE'] != '1');
  }
}
