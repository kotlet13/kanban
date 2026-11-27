import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kanban/l10n/app_localizations.dart';
import 'package:kanban/organizer/domain/organizer_models.dart';
import 'package:kanban/organizer/presentation/inbox/notification_target_view.dart';
import 'package:kanban/organizer/state/collaboration_provider.dart';
import 'package:kanban/organizer/state/organizer_provider.dart';

import 'sharing_ui_fixture.dart';

class _Snapshot extends OrganizerController {
  @override
  Future<OrganizerSnapshot> build() async => OrganizerSnapshot();
}

class _Controller extends SharingUiController {
  _Controller(CollaborationState initial) : super(initial: initial);
  @override
  void replace(CollaborationState value) => state = AsyncData(value);
}

Future<void> _pump(
  WidgetTester tester,
  _Controller controller,
  Widget home,
) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        collaborationProvider.overrideWith(() => controller),
        organizerProvider.overrideWith(_Snapshot.new),
      ],
      child: MaterialApp(
        locale: const Locale('sl'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: home,
      ),
    ),
  );
  await tester.pumpAndSettle();
}

NotificationTarget _target(String type, String id) => NotificationTarget(
  serverUrl: sharingSession().serverUrl,
  serverId: sharingSession().serverId,
  accountId: sharingSession().accountId,
  scopeId: sharingScopeId,
  records: [NotificationRecordTarget(type: type, recordId: id)],
);

void main() {
  for (final change in ['policy', 'deleted', 'archived', 'identity']) {
    testWidgets(
      'open cached task dialog closes on coordinator $change change',
      (tester) async {
        final initial = CollaborationState(
          session: sharingSession(),
          scopes: [sharingScope()],
          data: {
            sharingScopeId: SharedScopeData(
              tasks: [
                LocalTask(
                  id: 'task',
                  title: 'Cached task',
                  notes: '',
                  projectId: null,
                  dueAt: null,
                  isCompleted: true,
                  createdAt: sharingTestNow,
                  updatedAt: sharingTestNow,
                ),
              ],
            ),
          },
        );
        final controller = _Controller(initial),
            target = _target('task', 'task');
        await _pump(
          tester,
          controller,
          Consumer(
            builder: (context, ref, _) {
              ref.watch(collaborationProvider);
              return Scaffold(
                body: ElevatedButton(
                  onPressed: () => showNotificationTarget(
                    context,
                    ref,
                    target,
                    validatedResult: NotificationOpenResult(
                      status: NotificationOpenStatus.available,
                      target: target,
                    ),
                  ),
                  child: const Text('Open'),
                ),
              );
            },
          ),
        );
        await tester.tap(find.text('Open'));
        await tester.pumpAndSettle();
        expect(find.byType(NotificationTargetContent), findsOneWidget);
        expect(find.text('Cached task'), findsOneWidget);
        final changed = SharedScope.fromJson({
          ...initial.scopes.single.toJson(),
          if (change == 'policy') 'accessPolicyVersion': 99,
          if (change == 'deleted') 'deleted': true,
          if (change == 'archived') 'archived': true,
        });
        controller.replace(
          CollaborationState(
            session: initial.session,
            scopes: [changed],
            data: initial.data,
            localAccessAllowed: change != 'identity',
          ),
        );
        await tester.pumpAndSettle();
        expect(find.byType(NotificationTargetContent), findsNothing);
        expect(find.byType(AlertDialog), findsNothing);
        expect(tester.takeException(), isNull);
      },
    );
  }

  testWidgets(
    'write-blocked member sees cached shopping until membership becomes viewer',
    (tester) async {
      final initial = CollaborationState(
        session: sharingSession(),
        scopes: [sharingScope(role: SharedRole.member, blocked: true)],
        data: {sharingScopeId: sharingData()},
      );
      final controller = _Controller(initial);
      await _pump(
        tester,
        controller,
        ShoppingNotificationPage(target: _target('shoppingItem', 'item')),
      );
      expect(find.text('Mleko za skupno gospodinjstvo'), findsOneWidget);
      controller.replace(
        CollaborationState(
          session: initial.session,
          data: initial.data,
          scopes: [
            SharedScope.fromJson({
              ...initial.scopes.single.toJson(),
              'role': 'viewer',
            }),
          ],
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Mleko za skupno gospodinjstvo'), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );
}
