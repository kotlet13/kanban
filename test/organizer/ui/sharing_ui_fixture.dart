import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:drift/native.dart';
import 'package:kanban/organizer/data/collaboration_database.dart';
import 'package:kanban/organizer/data/collaboration_repository.dart';
import 'package:kanban/organizer/data/collaboration_transport.dart';
import 'package:kanban/organizer/data/device_session_store.dart';
import 'package:kanban/organizer/data/pending_invitation_store.dart';
import 'package:kanban/organizer/domain/organizer_models.dart';
import 'package:kanban/organizer/state/collaboration_provider.dart';
import 'package:kanban/organizer/state/local_database_provider.dart';
import 'package:kanban/organizer/state/local_spaces_provider.dart';

/// Legacy UI controllers own their synthetic state. Their local crypto-state
/// lookup still uses a real empty schema, without opening a platform vault or
/// reading a device session from the host. E2EE/real-provider tests do not use
/// this helper.
Future<List<Override>> sharingUiInfrastructureOverrides(
  WidgetTester tester,
  SharingUiController controller, {
  bool emptyLocalCatalog = false,
}) async {
  final session = controller.initial.session;
  final sessions = _SharingUiSessions(
    session == null ? null : DeviceSession(session, 'synthetic-ui-session'),
  );
  // A legacy cached account card is not an incoming native-link capability.
  // The callers retain their separate securePendingInvitationProvider fixture.
  final invitations = MemoryPendingInvitationStore();
  late final CollaborationDatabase database;
  late final CollaborationRepository repository;
  // Drift's native opening must finish outside the widget fake clock before a
  // loading indicator is pumped. Only this helper's memory database is closed.
  await tester.runAsync(() async {
    database = CollaborationDatabase(NativeDatabase.memory());
    repository = CollaborationRepository(
      database,
      _SharingUiNoNetwork(),
      sessions,
      invitationStore: invitations,
      ownsDatabase: false,
    );
    addTearDown(() async {
      await repository.close();
      await database.close();
    });
    await repository.initialize();
  });
  return [
    localDatabaseProvider.overrideWith((ref) async => database),
    deviceSessionStoreProvider.overrideWithValue(sessions),
    pendingInvitationStoreProvider.overrideWithValue(invitations),
    collaborationRepositoryProvider.overrideWith((ref) async => repository),
    if (emptyLocalCatalog)
      localSpacesProvider.overrideWith(_SharingUiEmptyLocalSpaces.new),
  ];
}

class _SharingUiEmptyLocalSpaces extends LocalSpacesController {
  @override
  Future<LocalSpacesState> build() async => LocalSpacesState();
}

class _SharingUiSessions implements DeviceSessionStore {
  _SharingUiSessions(this.value);
  DeviceSession? value;
  @override
  Future<DeviceSession?> read() async => value;
  @override
  Future<void> write(DeviceSession session) async {
    value = session;
  }

  @override
  Future<void> clear() async {
    value = null;
  }
}

class _SharingUiNoNetwork implements CollaborationTransport {
  @override
  Future<Map<String, dynamic>> call({
    required String serverUrl,
    required String operation,
    Map<String, Object?> params = const {},
    String? token,
    bool allowLocalHttp = false,
  }) async => throw StateError('Unexpected legacy UI network call: $operation');
  @override
  void close() {}
}

final sharingTestNow = DateTime.utc(2026, 10, 4);
const sharingScopeId = '10000000-0000-4000-8000-000000000001';
AccountSession sharingSession({bool second = false}) => AccountSession(
  serverUrl: 'https://sharing.example.test',
  serverId: '20000000-0000-4000-8000-000000000001',
  accountId: second
      ? '30000000-0000-4000-8000-000000000002'
      : '30000000-0000-4000-8000-000000000001',
  userId: second ? 2 : 1,
  username: second ? 'second' : 'first',
  displayName: second ? 'Druga oseba' : 'Prva oseba',
  deviceId: second
      ? '40000000-0000-4000-8000-000000000002'
      : '40000000-0000-4000-8000-000000000001',
  expiresAt: DateTime.utc(2099),
);

SharedScope sharingScope({
  SharedRole role = SharedRole.owner,
  bool revoked = false,
  bool blocked = false,
}) => SharedScope(
  id: sharingScopeId,
  name: 'Skupni dom z dolgim imenom za majhen zaslon',
  kind: SharedScopeKind.household,
  role: role,
  revoked: revoked,
  blocked: blocked,
);
SharedScope sharingLeadershipProject({
  bool revoked = false,
  String? projectRootId,
}) => SharedScope(
  id: sharingScopeId,
  name: 'Shared organization project',
  kind: SharedScopeKind.project,
  role: SharedRole.viewer,
  accessSource: 'leadership',
  accessPolicyVersion: 2,
  organizationLeader: true,
  parentScopeKind: SharedScopeKind.organization,
  parentScopeId: 'organization',
  projectRootId: projectRootId,
  revoked: revoked,
);
SharedScopeData sharingData() => SharedScopeData(
  shoppingLists: [
    LocalShoppingList(
      id: 'list',
      title: 'Skupna trgovina',
      createdAt: sharingTestNow,
      updatedAt: sharingTestNow,
    ),
  ],
  shoppingItems: [
    LocalShoppingItem(
      id: 'item',
      listId: 'list',
      title: 'Mleko za skupno gospodinjstvo',
      quantity: '2 l',
      isChecked: false,
      createdAt: sharingTestNow,
      updatedAt: sharingTestNow,
    ),
  ],
  projects: [
    LocalProject(
      id: 'project',
      title: 'Skupni vrt',
      description: '',
      createdAt: sharingTestNow,
      updatedAt: sharingTestNow,
    ),
  ],
  tasks: [
    LocalTask(
      id: 'task',
      projectId: 'project',
      title: 'Pripravi zemljo',
      notes: '',
      dueAt: null,
      isCompleted: false,
      createdAt: sharingTestNow,
      updatedAt: sharingTestNow,
    ),
  ],
);

class SharingUiController extends CollaborationController {
  @override
  Future<SharedContentPolicy> sharedContentPolicy({String? scopeId}) async {
    final session = state.valueOrNull?.session ?? initial.session!;
    return SharedContentPolicy(
      serverId: session.serverId,
      partition: session.partition,
      deviceId: session.deviceId,
      policyVersion: 1,
      title: 'Shared rules',
      textSl: 'Pravila deljenja.',
      textEn: 'Shared content rules.',
      recipientName: 'Server administrator',
      accepted: true,
    );
  }

  @override
  Future<List<PendingAccountDeletion>> pendingAccountDeletions() async => [];
  SharingUiController({CollaborationState? initial})
    : initial =
          initial ??
          CollaborationState(
            session: sharingSession(),
            emailInvitationsSupported: true,
            scopes: [sharingScope()],
            data: {sharingScopeId: sharingData()},
          );
  final CollaborationState initial;
  final calls = <String>[];
  final loginAttempts = <String?>[];
  bool requireOtp = false;
  bool emailPreview = false;
  Object? invitationRegistrationError;
  Object? invitationAcceptError;
  Object? invitationPreviewError;
  PendingInvitation? savedInvitation;
  List<SharedInvitationPreview> incomingInvitations = [];
  @override
  Future<void> rememberInvitation({
    required String serverUrl,
    required String token,
    bool allowLocalHttp = false,
  }) async {
    savedInvitation = PendingInvitation(serverUrl: serverUrl, token: token);
    ref.invalidate(securePendingInvitationProvider);
  }

  @override
  Future<void> clearPendingInvitation({String? expectedToken}) async {
    if (expectedToken == null || savedInvitation?.token == expectedToken) {
      savedInvitation = null;
    }
    ref.invalidate(securePendingInvitationProvider);
  }

  @override
  Future<List<SharedInvitationPreview>> pendingInvitations() async =>
      incomingInvitations;
  @override
  Future<void> acceptPendingInvitation(
    String invitationId, {
    int contractVersion = 2,
  }) async {
    if (invitationAcceptError != null) throw invitationAcceptError!;
    calls.add('acceptPending:$invitationId');
    incomingInvitations.removeWhere(
      (item) => item.invitationId == invitationId,
    );
  }

  @override
  Future<SharedInvitation> createEmailInvitation({
    required String scopeId,
    required String recipientEmail,
    SharedRole role = SharedRole.member,
    String language = 'sl',
    String? requestId,
    String? accessScope,
  }) async {
    emailInviteRequestIds.add(requestId);
    emailInviteTargets.add((scopeId, accessScope, role));
    if (loseEmailCreateResponse) {
      loseEmailCreateResponse = false;
      throw const CollaborationException('network');
    }
    calls.add('emailInvite:$recipientEmail');
    return SharedInvitation(
      id: 'email-invite',
      scopeId: scopeId,
      recipientUsername: '',
      recipientEmail: recipientEmail,
      role: role,
      expiresAt: DateTime.utc(2099),
      contractVersion: 2,
      deliveryQueued: true,
    );
  }

  final emailInviteRequestIds = <String?>[];
  final emailInviteTargets = <(String, String?, SharedRole)>[];
  bool loseEmailCreateResponse = false;
  bool includeSecondMember = true;
  bool? enrollmentAllowLocalHttp;
  int memberLoads = 0;
  String? registeredUsername;
  String? registeredName;
  LocalShoppingList? copiedList;
  List<LocalShoppingItem>? copiedItems;
  LocalProject? copiedProject;
  List<LocalTask>? copiedTasks;
  @override
  Future<CollaborationState> build() async => initial;
  void replace(CollaborationState value) => state = AsyncData(value);
  void switchAccount() =>
      replace(CollaborationState(session: sharingSession(second: true)));
  @override
  Future<void> selectSpace(String? id) async {
    final current = state.requireValue;
    if (id != null &&
        !current.scopes.any((scope) => scope.id == id && !scope.revoked)) {
      throw const CollaborationException('access_revoked');
    }
    replace(
      CollaborationState(
        session: current.session,
        selectedSpaceId: id,
        scopes: current.scopes,
        data: current.data,
        emailInvitationsSupported: current.emailInvitationsSupported,
        scopedInvitationsSupported: current.scopedInvitationsSupported,
        spaceProjectMembershipSupported:
            current.spaceProjectMembershipSupported,
        organizationsSupported: current.organizationsSupported,
        localAccessAllowed: current.localAccessAllowed,
        deletionPending: current.deletionPending,
        householdPeopleSupported: current.householdPeopleSupported,
        projectArchivingSupported: current.projectArchivingSupported,
        financeSupported: current.financeSupported,
        financePolicies: current.financePolicies,
        financeSnapshotComplete: current.financeSnapshotComplete,
        financeContractVersion: current.financeContractVersion,
        recordContractVersion: current.recordContractVersion,
        members: current.members,
        privateSync: current.privateSync,
        privateRecordIds: current.privateRecordIds,
        inbox: current.inbox,
        financeConflicts: current.financeConflicts,
        financePendingCount: current.financePendingCount,
        financeBlockedCount: current.financeBlockedCount,
        conflicts: current.conflicts,
        pendingCount: current.pendingCount,
        blockedCount: current.blockedCount,
        lastError: current.lastError,
        sessionInvalid: current.sessionInvalid,
      ),
    );
  }

  @override
  Future<void> selectAllSpaces() async {
    final current = state.requireValue;
    replace(
      CollaborationState(
        session: current.session,
        allSpacesSelected: true,
        scopes: current.scopes,
        data: current.data,
        emailInvitationsSupported: current.emailInvitationsSupported,
        scopedInvitationsSupported: current.scopedInvitationsSupported,
        spaceProjectMembershipSupported:
            current.spaceProjectMembershipSupported,
        organizationsSupported: current.organizationsSupported,
        localAccessAllowed: current.localAccessAllowed,
        deletionPending: current.deletionPending,
        householdPeopleSupported: current.householdPeopleSupported,
        projectArchivingSupported: current.projectArchivingSupported,
        financeSupported: current.financeSupported,
        financePolicies: current.financePolicies,
        financeSnapshotComplete: current.financeSnapshotComplete,
        financeContractVersion: current.financeContractVersion,
        recordContractVersion: current.recordContractVersion,
        members: current.members,
        privateSync: current.privateSync,
        privateRecordIds: current.privateRecordIds,
        inbox: current.inbox,
        financeConflicts: current.financeConflicts,
        financePendingCount: current.financePendingCount,
        financeBlockedCount: current.financeBlockedCount,
        conflicts: current.conflicts,
        pendingCount: current.pendingCount,
        blockedCount: current.blockedCount,
        lastError: current.lastError,
      ),
    );
  }

  int? privateEnabledRevision;
  int privatePreviewLoads = 0;
  String? previewServer, previewToken;
  @override
  Future<AccountStatus> accountStatus() async =>
      const AccountStatus(emailVerified: false, resetAvailable: false);
  @override
  Future<PrivateSyncPreview> previewPrivateSync() async {
    privatePreviewLoads++;
    return PrivateSyncPreview(
      revision: 7,
      recordCounts: {'tasks': 3, 'financeEntries': 2},
      existingRemoteCount: 0,
    );
  }

  @override
  Future<void> enablePrivateSync({required int expectedRevision}) async {
    privateEnabledRevision = expectedRevision;
  }

  @override
  Future<void> pausePrivateSync() async {
    calls.add('pausePrivate');
  }

  @override
  Future<void> resumePrivateSync() async {
    calls.add('resumePrivate');
  }

  @override
  Future<void> requestEmailVerification({
    required String email,
    required String password,
    String? otp,
    String language = 'sl',
  }) async {
    calls.add('email:$email');
  }

  @override
  Future<AccountStatus> confirmEmailVerification(String token) async {
    calls.add('emailConfirmed');
    return accountStatus();
  }

  @override
  Future<void> enroll({
    required String serverUrl,
    required String code,
    required String username,
    required String password,
    required String name,
    String deviceName = 'Jivie',
    bool allowLocalHttp = false,
  }) async {
    enrollmentAllowLocalHttp = allowLocalHttp;
    calls.add('enroll:$username');
  }

  @override
  Future<void> requestPasswordReset({
    required String serverUrl,
    required String username,
    String language = 'sl',
    bool allowLocalHttp = false,
  }) async {
    calls.add('resetRequested:$username');
  }

  @override
  Future<void> confirmPasswordReset({
    required String serverUrl,
    required String token,
    required String password,
    String? otp,
    bool allowLocalHttp = false,
  }) async {
    calls.add('resetConfirmed');
  }

  @override
  Future<void> login({
    required String serverUrl,
    required String username,
    required String password,
    String? otp,
    bool allowLocalHttp = false,
    String deviceName = 'Jivie',
  }) async {
    loginAttempts.add(otp);
    if (requireOtp && otp == null) {
      throw const CollaborationException('two_factor_required');
    }
    replace(
      CollaborationState(
        session: sharingSession(),
        scopes: [sharingScope()],
        data: {sharingScopeId: sharingData()},
      ),
    );
  }

  @override
  Future<SharedInvitationPreview> previewInvitation({
    required String serverUrl,
    required String token,
    bool allowLocalHttp = false,
  }) async {
    previewServer = serverUrl;
    previewToken = token;
    if (invitationPreviewError != null) throw invitationPreviewError!;
    return SharedInvitationPreview(
      scopeName: 'Povabljeni dom',
      recipientEmail: emailPreview ? 'recipient@example.test' : null,
      inviterName: emailPreview ? 'Povabitelj' : '',
      invitationId: emailPreview ? 'email-invite' : null,
      contractVersion: emailPreview ? 2 : 1,
      scopeId: sharingScopeId,
      kind: SharedScopeKind.household,
      recipientUsername: 'second',
      role: SharedRole.member,
      expiresAt: DateTime.utc(2099),
      registrationAllowed: true,
    );
  }

  @override
  Future<void> registerWithInvitation({
    required String serverUrl,
    required String invitationToken,
    required String username,
    required String name,
    required String password,
    bool allowLocalHttp = false,
    String deviceName = 'Jivie',
  }) async {
    if (invitationRegistrationError != null) throw invitationRegistrationError!;
    registeredUsername = username;
    registeredName = name;
    if (!emailPreview) savedInvitation = null;
    replace(
      CollaborationState(
        session: sharingSession(second: true),
        scopes: [sharingScope(role: SharedRole.member)],
        data: {sharingScopeId: sharingData()},
      ),
    );
  }

  @override
  Future<void> acceptInvitation(String token) async {
    if (invitationAcceptError != null) throw invitationAcceptError!;
    calls.add('accept');
    if (savedInvitation?.token == token) savedInvitation = null;
    ref.invalidate(securePendingInvitationProvider);
  }

  @override
  Future<List<SharedMember>> members(String scopeId) async {
    memberLoads++;
    return [
      const SharedMember(
        userId: 1,
        username: 'first',
        displayName: 'Member Alpha',
        role: SharedRole.owner,
        active: true,
      ),
      if (includeSecondMember)
        const SharedMember(
          userId: 2,
          username: 'second',
          displayName: 'Member Beta',
          role: SharedRole.member,
          active: true,
        ),
    ];
  }

  @override
  Future<List<SharedInvitation>> invitations(String scopeId) async {
    calls.add('invitations');
    return [];
  }

  @override
  Future<SharedInvitation> createInvitation({
    required String scopeId,
    required String recipientUsername,
    SharedRole role = SharedRole.member,
  }) async {
    calls.add('invite');
    return SharedInvitation(
      id: 'invite',
      scopeId: scopeId,
      recipientUsername: recipientUsername,
      role: role,
      expiresAt: DateTime.utc(2099),
      token: 'synthetic-invitation-token',
    );
  }

  @override
  Future<void> revokeMember({
    required String scopeId,
    required int userId,
    String? accountId,
  }) async {
    calls.add('remove:$userId');
  }

  @override
  Future<void> syncNow() async {
    calls.add('sync');
  }

  @override
  Future<bool> signOut() async {
    replace(CollaborationState());
    return true;
  }

  @override
  Future<void> setShoppingItemChecked(
    String scopeId,
    String id,
    bool value,
  ) async {
    calls.add('check:$value');
    final old = state.requireValue;
    final data = old.dataForScope(scopeId);
    replace(
      CollaborationState(
        session: old.session,
        selectedSpaceId: old.selectedSpaceId,
        allSpacesSelected: old.allSpacesSelected,
        scopes: old.scopes,
        data: {
          scopeId: SharedScopeData(
            projects: data.projects,
            tasks: data.tasks,
            shoppingLists: data.shoppingLists,
            shoppingItems: data.shoppingItems.map(
              (item) => item.id == id ? item.copyWith(isChecked: value) : item,
            ),
          ),
        },
        pendingCount: 1,
      ),
    );
  }

  @override
  Future<String> createShoppingItem({
    required String scopeId,
    required String listId,
    required String title,
    String quantity = '',
  }) async {
    calls.add('item:$title');
    final old = state.requireValue, data = old.dataForScope(scopeId);
    replace(
      CollaborationState(
        session: old.session,
        selectedSpaceId: old.selectedSpaceId,
        allSpacesSelected: old.allSpacesSelected,
        scopes: old.scopes,
        data: {
          scopeId: SharedScopeData(
            shoppingLists: data.shoppingLists,
            shoppingItems: [
              ...data.shoppingItems,
              LocalShoppingItem(
                id: 'new-item',
                listId: listId,
                title: title,
                quantity: quantity,
                isChecked: false,
                createdAt: sharingTestNow,
                updatedAt: sharingTestNow,
              ),
            ],
          ),
        },
        pendingCount: 1,
      ),
    );
    return 'new-item';
  }

  @override
  Future<String> publishShoppingList({
    required String scopeId,
    required LocalShoppingList list,
    required List<LocalShoppingItem> items,
  }) async {
    copiedList = list;
    copiedItems = items;
    return 'list';
  }

  @override
  Future<String> publishProject({
    required String scopeId,
    required LocalProject project,
    required List<LocalTask> tasks,
    List<HouseholdPerson> people = const [],
  }) async {
    copiedProject = project;
    copiedTasks = tasks;
    return 'project';
  }

  @override
  Future<void> resolveConflict({
    required String conflictId,
    required bool keepLocal,
  }) async {
    calls.add('resolve:$keepLocal');
    final old = state.requireValue;
    replace(
      CollaborationState(
        session: old.session,
        selectedSpaceId: old.selectedSpaceId,
        allSpacesSelected: old.allSpacesSelected,
        scopes: old.scopes,
        data: old.data,
      ),
    );
  }
}
