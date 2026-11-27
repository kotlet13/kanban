import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kanban/l10n/app_localizations.dart';
import 'package:kanban/organizer/domain/pending_sync_diagnostic.dart';
import 'package:kanban/organizer/presentation/shared/sharing_status_dialog.dart';
import 'package:kanban/organizer/state/collaboration_provider.dart';

import 'sharing_ui_fixture.dart';

class _Controller extends SharingUiController {
  _Controller()
    : super(
        initial: CollaborationState(
          session: sharingSession(),
          pendingSyncCommandCount: 1,
          hasUnresolvedSyncWork: true,
          isSyncing: true,
        ),
      );

  final read = Completer<List<PendingSyncDiagnostic>>();
  int reads = 0;
  @override
  String get editorSessionIdentity =>
      state.valueOrNull?.session?.partition ?? '';
  @override
  Future<List<PendingSyncDiagnostic>> pendingSyncDiagnostics(
    String identity,
    AccountSession session,
  ) {
    reads++;
    return read.future;
  }
}

void main() {
  for (final switchAccounts in [false, true]) {
    testWidgets(
      'cloud reads pending request metadata on demand during sync, switch=$switchAccounts',
      (tester) async {
        final controller = _Controller();
        await tester.pumpWidget(
          ProviderScope(
            overrides: [collaborationProvider.overrideWith(() => controller)],
            child: MaterialApp(
              locale: const Locale('sl'),
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: Scaffold(
                body: Consumer(
                  builder: (context, ref, _) {
                    final state = ref.watch(collaborationProvider).valueOrNull;
                    return TextButton(
                      onPressed: state == null
                          ? null
                          : () => showSharingStatusDetails(
                              context,
                              state: state,
                              onSync: () => fail('diagnosis invoked sync'),
                              onConflicts: () =>
                                  fail('diagnosis opened conflicts'),
                            ),
                      child: const Text('Cloud'),
                    );
                  },
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.text('Cloud'));
        await tester.pumpAndSettle();
        expect(controller.reads, 0);
        final details = find.text('Podrobnosti čakanja');
        await tester.ensureVisible(details);
        await tester.tap(details);
        await tester.pump();
        expect(controller.reads, 1);
        if (switchAccounts) {
          controller.switchAccount();
          await tester.pump();
        }
        controller.read.complete([
          const PendingSyncDiagnostic.signed(
            operation: 'crypto2.domain.checkpoint',
            hasRecordClaims: false,
          ),
        ]);
        await tester.pumpAndSettle();
        final visible = find.byWidgetPredicate(
          (w) =>
              w is SelectableText &&
              (w.data ?? '').contains('crypto2.domain.checkpoint'),
        );
        expect(visible, switchAccounts ? findsNothing : findsOneWidget);
      },
    );
  }
}
