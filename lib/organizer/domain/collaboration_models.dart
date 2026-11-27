import 'sharing_refresh_state.dart';
import 'sync_failure_details.dart';
export 'sync_failure_details.dart';
import 'moderation_models.dart';
export 'moderation_models.dart';
import 'dart:collection';

import 'organizer_models.dart';
import 'garden_models.dart';
import 'idea_models.dart';
export 'household_person.dart';
import 'shared_event.dart';
import 'shared_finance_models.dart';
import 'notification_models.dart';
import 'remote_push_models.dart';
export 'shared_event.dart';
export 'shared_finance_models.dart';
export 'notification_models.dart';
export 'remote_push_models.dart';
export 'private_sync_models.dart';
export 'organization_access_models.dart';
import 'private_sync_models.dart';

enum SharedRole { owner, member, viewer }

enum SharedScopeKind { household, project, personal, organization }

enum SpaceSelectionKind { personal, all, shared }

/// Presentation selection; an aggregate is never a server scope identifier.
class SpaceSelection {
  const SpaceSelection.personal()
    : kind = SpaceSelectionKind.personal,
      scopeId = null;
  const SpaceSelection.all() : kind = SpaceSelectionKind.all, scopeId = null;
  const SpaceSelection.shared(this.scopeId) : kind = SpaceSelectionKind.shared;
  final SpaceSelectionKind kind;
  final String? scopeId;
}

enum SharedRecordType {
  idea,
  garden,
  project,
  task,
  shoppingList,
  shoppingItem,
  event,
  householdPerson,
}

/// Minimal same-server recipient metadata; this does not grant shared access.
class InvitationRecipient {
  const InvitationRecipient({
    required this.accountId,
    required this.username,
    required this.displayName,
  });
  final String accountId, username, displayName;
}

class CollaborationException implements Exception {
  const CollaborationException(this.code);
  final String code;
  @override
  String toString() => 'CollaborationException($code)';
}

class AccountSession {
  const AccountSession({
    required this.serverUrl,
    required this.serverId,
    required this.accountId,
    required this.userId,
    required this.username,
    required this.displayName,
    required this.deviceId,
    required this.expiresAt,
    this.allowLocalHttp = false,
  });
  final String serverUrl;
  final String serverId;
  final String accountId;
  final int userId;
  final String username;
  final String displayName;
  final String deviceId;
  final DateTime expiresAt;
  final bool allowLocalHttp;
  String get partition =>
      '${Uri.encodeComponent(serverUrl)}:$serverId:$accountId';
  Map<String, Object?> toJson() => {
    'serverUrl': serverUrl,
    'serverId': serverId,
    'accountId': accountId,
    'userId': userId,
    'username': username,
    'displayName': displayName,
    'deviceId': deviceId,
    'expiresAt': expiresAt.toUtc().toIso8601String(),
    'allowLocalHttp': allowLocalHttp,
  };
  factory AccountSession.fromJson(Map<String, dynamic> json) => AccountSession(
    serverUrl: readString(json, 'serverUrl'),
    serverId: readString(json, 'serverId'),
    accountId: readString(json, 'accountId'),
    userId: readInt(json, 'userId'),
    username: readString(json, 'username'),
    displayName: readString(json, 'displayName'),
    deviceId: readString(json, 'deviceId'),
    expiresAt: readDate(json, 'expiresAt'),
    allowLocalHttp: readBool(json, 'allowLocalHttp'),
  );
}

class SharedScope {
  const SharedScope({
    required this.id,
    required this.name,
    required this.kind,
    required this.role,
    this.organizationId,
    this.parentScopeId,
    this.parentScopeKind,
    this.projectRootId,
    this.requiredRecordContractVersion = 1,
    this.accessPolicyVersion = 1,
    this.recordPolicyVersion = 0,
    this.verifiedParentOwner = false,
    this.accessRevision = 0,
    this.organizationLeader = false,
    this.accessSource = 'direct',
    this.address,
    this.metadataRevision = 0,
    this.sequence = 0,
    this.archived = false,
    bool revoked = false,
    this.deleted = false,
    this.blocked = false,
  }) : _revoked = revoked;
  final String id;
  final String name;
  final SharedScopeKind kind;
  final String? organizationId, projectRootId, parentScopeId;
  final SharedScopeKind? parentScopeKind;
  String? get parentSpaceId => parentScopeId ?? organizationId;
  bool get isOwner => role == SharedRole.owner;
  final int requiredRecordContractVersion, sequence;
  final int accessPolicyVersion, accessRevision;
  final int recordPolicyVersion;
  final bool verifiedParentOwner;
  final bool organizationLeader;
  final String accessSource;
  final String? address;
  final int metadataRevision;
  final SharedRole role;
  final bool archived;
  final bool _revoked;
  // Older rows and signed rosters can still contain the retired direct role.
  // Policy 2 projects separately granted access to their organization's leaders.
  bool get retiredReader =>
      role == SharedRole.viewer &&
      !(kind == SharedScopeKind.project &&
          accessPolicyVersion == 2 &&
          accessSource == 'leadership' &&
          organizationLeader &&
          parentSpaceId != null &&
          parentScopeKind == SharedScopeKind.organization);
  bool get requiresCachedParent =>
      kind == SharedScopeKind.project &&
      (accessSource == 'leadership' || accessSource == 'spaceMembership');

  /// A cached project projection can depend on another membership. Resolve
  /// only that source, so a direct project invitation remains independent.
  SharedScope resolveCachedParent(SharedScope? parent) {
    if (!requiresCachedParent || revoked) return this;
    final leadership = accessSource == 'leadership';
    final admitted =
        parent != null &&
        parent.id == parentSpaceId &&
        parent.kind == parentScopeKind &&
        parent.accessSource == 'direct' &&
        parent.canRead &&
        !parent.deleted &&
        parent.role != SharedRole.viewer &&
        (leadership
            ? accessPolicyVersion == 2 &&
                  parent.accessPolicyVersion == 2 &&
                  parent.kind == SharedScopeKind.organization &&
                  organizationLeader &&
                  (parent.isOwner || parent.organizationLeader)
            : accessPolicyVersion == 3 &&
                  parent.accessPolicyVersion == 3 &&
                  const {
                    SharedScopeKind.household,
                    SharedScopeKind.organization,
                  }.contains(parent.kind));
    if (!admitted) return SharedScope.fromJson({...toJson(), 'revoked': true});
    if (parent.archived && !archived) {
      return SharedScope.fromJson({...toJson(), 'archived': true});
    }
    return this;
  }

  bool get revoked => _revoked || retiredReader;
  final bool deleted;
  final bool blocked;

  /// Cached write/outbox blocking does not revoke an active reader's access.
  /// Unknown sharing policies still require a compatible client.
  bool get canRead => !revoked && const [1, 2, 3].contains(accessPolicyVersion);
  bool get canEdit =>
      !revoked && !archived && !blocked && role != SharedRole.viewer;
  bool get canManage =>
      !revoked &&
      !blocked &&
      (isOwner || (accessPolicyVersion == 3 && role == SharedRole.member));
  Map<String, Object?> toJson() => {
    'id': id,
    'name': name,
    'kind': kind.name,
    'organizationId': organizationId,
    'parentScopeId': parentScopeId,
    'parentScopeKind': parentScopeKind?.name,
    'projectRootId': projectRootId,
    'requiredRecordContractVersion': requiredRecordContractVersion,
    'accessPolicyVersion': accessPolicyVersion,
    'recordPolicyVersion': recordPolicyVersion,
    'verifiedParentOwner': verifiedParentOwner,
    'accessRevision': accessRevision,
    'organizationLeader': organizationLeader,
    'accessSource': accessSource,
    'address': address,
    'metadataRevision': metadataRevision,
    'sequence': sequence,
    'archived': archived,
    'role': role.name,
    'revoked': revoked,
    'deleted': deleted,
    'blocked': blocked,
  };
  factory SharedScope.fromJson(Map<String, dynamic> json) => SharedScope(
    id: readString(json, 'id'),
    name: readString(json, 'name'),
    kind: SharedScopeKind.values.byName(readString(json, 'kind')),
    organizationId: readNullableString(json, 'organizationId'),
    parentScopeId: readNullableString(json, 'parentScopeId'),
    parentScopeKind: json['parentScopeKind'] is String
        ? SharedScopeKind.values.byName(json['parentScopeKind'] as String)
        : (json['organizationId'] != null
              ? SharedScopeKind.organization
              : null),
    projectRootId: readNullableString(json, 'projectRootId'),
    requiredRecordContractVersion: json['requiredRecordContractVersion'] is int
        ? json['requiredRecordContractVersion'] as int
        : 1,
    sequence: json['sequence'] is int ? json['sequence'] as int : 0,
    accessPolicyVersion: json['accessPolicyVersion'] is int
        ? json['accessPolicyVersion'] as int
        : 1,
    recordPolicyVersion: json['recordPolicyVersion'] == 1 ? 1 : 0,
    verifiedParentOwner: json['verifiedParentOwner'] == true,
    accessRevision: json['accessRevision'] is int
        ? json['accessRevision'] as int
        : 0,
    organizationLeader: json['organizationLeader'] == true,
    accessSource: json['accessSource'] is String
        ? json['accessSource'] as String
        : 'direct',
    address: json['address'] as String?,
    metadataRevision: json['metadataRevision'] is int
        ? json['metadataRevision'] as int
        : 0,
    archived: json['archived'] == true,
    role: SharedRole.values.byName(readString(json, 'role')),
    revoked: json['revoked'] == true || json['deleted'] == true,
    deleted: json['deleted'] == true,
    blocked:
        json['blocked'] == true ||
        !const [1, 2, 3].contains(json['accessPolicyVersion'] as int? ?? 1),
  );
}

class SharedMember {
  const SharedMember({
    required this.userId,
    this.accountId = '',
    required this.username,
    required this.displayName,
    required this.role,
    required this.active,
    this.organizationLeader = false,
    this.labelUnavailable = false,
    this.accessSource = 'direct',
    this.membershipScopeId,
    this.inheritedFromScopeId,
    this.accessSources = const [],
  });
  final int userId;
  final String accountId;
  final String accessSource;
  final String? membershipScopeId, inheritedFromScopeId;
  final List<String> accessSources;
  final String username;
  final String displayName;
  final SharedRole role;
  final bool active;
  final bool organizationLeader;
  final bool labelUnavailable;
  Map<String, Object?> toJson() => {
    'userId': userId,
    'accountId': accountId,
    'username': username,
    'displayName': displayName,
    'role': role.name,
    'active': active,
    'organizationLeader': organizationLeader,
    'labelUnavailable': labelUnavailable,
    'accessSource': accessSource,
    'membershipScopeId': membershipScopeId,
    'inheritedFromScopeId': inheritedFromScopeId,
    'accessSources': accessSources,
  };
  factory SharedMember.fromJson(Map<String, dynamic> json) => SharedMember(
    userId: readInt(json, 'userId'),
    accountId: json['accountId'] is String ? readString(json, 'accountId') : '',
    username: readString(json, 'username'),
    displayName: readString(json, 'displayName'),
    role: SharedRole.values.byName(readString(json, 'role')),
    active: readBool(json, 'active'),
    organizationLeader: json['organizationLeader'] == true,
    labelUnavailable: json['labelUnavailable'] == true,
    accessSource: json['accessSource'] as String? ?? 'direct',
    membershipScopeId: json['membershipScopeId'] as String?,
    inheritedFromScopeId: json['inheritedFromScopeId'] as String?,
    accessSources: List.unmodifiable(
      (json['accessSources'] as List? ?? const []).cast<String>(),
    ),
  );
}

class SharedInvitation {
  const SharedInvitation({
    required this.id,
    required this.scopeId,
    required this.recipientUsername,
    required this.role,
    required this.expiresAt,
    this.token,
    this.recipientEmail,
    this.contractVersion = 1,
    this.accessScope,
    this.deliveryQueued = false,
    this.acceptedAt,
    this.revokedAt,
    this.pendingKeys = false,
    this.declined = false,
  });
  final String id;
  final String scopeId;
  final String recipientUsername;
  final SharedRole role;
  final DateTime expiresAt;
  final DateTime? acceptedAt;
  final DateTime? revokedAt;
  final String? token, recipientEmail;
  final int contractVersion;
  final String? accessScope;
  final bool deliveryQueued, pendingKeys, declined;
  bool get isEmailInvitation => const [2, 3, 4].contains(contractVersion);
  factory SharedInvitation.fromJson(
    Map<String, dynamic> json, {
    String? token,
  }) => SharedInvitation(
    id: readString(json, 'id'),
    scopeId: readString(json, 'scopeId'),
    recipientUsername: readString(json, 'recipientUsername'),
    role: SharedRole.values.byName(readString(json, 'role')),
    expiresAt: DateTime.fromMillisecondsSinceEpoch(
      readInt(json, 'expiresAt') * 1000,
      isUtc: true,
    ),
    acceptedAt: json['acceptedAt'] is int
        ? DateTime.fromMillisecondsSinceEpoch(
            (json['acceptedAt'] as int) * 1000,
            isUtc: true,
          )
        : null,
    revokedAt: json['revokedAt'] is int
        ? DateTime.fromMillisecondsSinceEpoch(
            (json['revokedAt'] as int) * 1000,
            isUtc: true,
          )
        : null,
    token: token,
    recipientEmail: json['recipientEmail'] as String?,
    contractVersion: json['contractVersion'] as int? ?? 1,
    accessScope: json['accessScope'] as String?,
    deliveryQueued: json['deliveryQueued'] == true,
    pendingKeys: json['pendingKeys'] == true,
    declined: json['declined'] == true || json['state'] == 'declined',
  );
}

class SharedInvitationPreview {
  const SharedInvitationPreview({
    required this.scopeName,
    required this.scopeId,
    required this.kind,
    required this.recipientUsername,
    required this.role,
    required this.expiresAt,
    required this.registrationAllowed,
    this.recipientEmail,
    this.inviterName = '',
    this.invitationId,
    this.contractVersion = 1,
    this.accessScope,
    this.projectFinanceIncluded = false,
    this.requiresExplicitAcceptance = false,
    bool? scopeNameAvailable,
    this.inviterAccountId,
    this.inviterUsername = '',
    this.inviterEmail,
    this.awaitingApproval = false,
  }) : scopeNameAvailable = scopeNameAvailable ?? contractVersion != 4;
  final String scopeName;
  final String scopeId;
  final SharedScopeKind kind;
  final String recipientUsername;
  final SharedRole role;
  final DateTime expiresAt;
  final bool registrationAllowed;
  final String? recipientEmail, invitationId;
  final String inviterName;

  /// Display metadata from the pinned host; never an identity or access proof.
  final String? inviterAccountId;
  final String inviterUsername;
  final String? inviterEmail;

  /// V4 pre-accept previews contain no decrypted scope title.
  final bool scopeNameAvailable;

  /// Host status for waiting UI only; never signed membership authority.
  final bool awaitingApproval;
  final int contractVersion;
  final String? accessScope;
  final bool projectFinanceIncluded, requiresExplicitAcceptance;
  bool get isEmailInvitation => const [2, 3, 4].contains(contractVersion);
  bool get canRegister => registrationAllowed;
}

class SharedConflict {
  SharedConflict({
    required this.id,
    required this.scopeId,
    required this.recordId,
    required this.recordType,
    required this.reason,
    this.remoteDeleted = false,
    this.remoteUpdatedByAccountId,
    this.createdByAccountId,
    required Map<String, dynamic>? localPayload,
    required Map<String, dynamic>? remotePayload,
  }) : localPayload = localPayload == null
           ? null
           : UnmodifiableMapView(localPayload),
       remotePayload = remotePayload == null
           ? null
           : UnmodifiableMapView(remotePayload);
  final String id;
  final String scopeId;
  final String recordId;
  final SharedRecordType recordType;
  final String reason;
  final bool remoteDeleted;
  final String? remoteUpdatedByAccountId, createdByAccountId;
  final Map<String, dynamic>? localPayload;
  final Map<String, dynamic>? remotePayload;
}

class SharedScopeData {
  SharedScopeData({
    Map<String, String?> recordCreators = const {},
    Iterable<IdeaBoard> ideas = const [],
    Iterable<Garden> gardens = const [],
    Iterable<FinanceRecurrenceRule> financeRecurrenceRules = const [],
    Iterable<HouseholdPerson> people = const [],
    Iterable<SharedEvent> events = const [],
    Iterable<SharedFinanceAccount> financeAccounts = const [],
    Iterable<SharedFinanceEntry> financeEntries = const [],
    Iterable<SharedFinanceTransfer> financeTransfers = const [],
    Iterable<FinanceEntry> personalFinanceEntries = const [],
    Iterable<LocalProject> projects = const [],
    Iterable<LocalTask> tasks = const [],
    Iterable<LocalShoppingList> shoppingLists = const [],
    Iterable<LocalShoppingItem> shoppingItems = const [],
  }) : recordCreators = Map.unmodifiable(recordCreators),
       ideas = List.unmodifiable(ideas),
       gardens = List.unmodifiable(gardens),
       financeRecurrenceRules = List.unmodifiable(financeRecurrenceRules),
       people = List.unmodifiable(people),
       events = List.unmodifiable(events),
       financeAccounts = List.unmodifiable(financeAccounts),
       financeEntries = List.unmodifiable(financeEntries),
       personalFinanceEntries = List.unmodifiable(personalFinanceEntries),
       financeTransfers = List.unmodifiable(financeTransfers),
       projects = List.unmodifiable(projects),
       tasks = List.unmodifiable(tasks),
       shoppingLists = List.unmodifiable(shoppingLists),
       shoppingItems = List.unmodifiable(shoppingItems);

  /// Verified transport provenance, separate from business model serialization.
  /// Keys are domain-qualified because content and finance may share an ID.
  final Map<String, String?> recordCreators;
  final List<IdeaBoard> ideas;
  final List<Garden> gardens;
  final List<FinanceRecurrenceRule> financeRecurrenceRules;
  final List<HouseholdPerson> people;
  final List<SharedEvent> events;
  final List<SharedFinanceAccount> financeAccounts;
  final List<SharedFinanceEntry> financeEntries;
  final List<SharedFinanceTransfer> financeTransfers;
  final List<FinanceEntry> personalFinanceEntries;
  final List<LocalProject> projects;
  final List<LocalTask> tasks;
  final List<LocalShoppingList> shoppingLists;
  final List<LocalShoppingItem> shoppingItems;
}

class CollaborationAutoMergeNotice {
  const CollaborationAutoMergeNotice({
    required this.key,
    required this.scopeId,
    required this.recordId,
    required this.type,
    required this.at,
  });
  final String key, scopeId, recordId, type, at;
}

class CollaborationState {
  /// Publishes check evidence without recopying immutable account projections.
  CollaborationState.withChangeCheckEvidence(
    CollaborationState previous, {
    required this.lastChangeCheckAttemptAt,
    required this.lastSuccessfulChangeCheckAt,
    required this.lastError,
    required this.syncRequiresRefresh,
    required this.hasUnresolvedSyncWork,
    int? pendingSyncCommandCount,
    int? blockedSyncCommandCount,
    List<SyncFailureDetails>? syncFailures,
    SyncTransferEvidence? syncTransfer,
  }) : syncTransfer = syncTransfer ?? previous.syncTransfer,
       pendingSyncCommandCount =
           pendingSyncCommandCount ?? previous.pendingSyncCommandCount,
       blockedSyncCommandCount =
           blockedSyncCommandCount ?? previous.blockedSyncCommandCount,
       syncFailures = syncFailures == null
           ? previous.syncFailures
           : List.unmodifiable(syncFailures),
       sharingRefresh = previous.sharingRefresh,
       session = previous.session,
       moderationSupported = previous.moderationSupported,
       sharedContentPolicy = previous.sharedContentPolicy,
       selectedSpaceId = previous.selectedSpaceId,
       allSpacesSelected = previous.allSpacesSelected,
       pushProjectId = previous.pushProjectId,
       sessionInvalid = previous.sessionInvalid,
       localAccessAllowed = previous.localAccessAllowed,
       sessionRenewalSupported = previous.sessionRenewalSupported,
       organizationsSupported = previous.organizationsSupported,
       householdPeopleSupported = previous.householdPeopleSupported,
       projectArchivingSupported = previous.projectArchivingSupported,
       scopeDeletionSupported = previous.scopeDeletionSupported,
       scopeArchivingSupported = previous.scopeArchivingSupported,
       deletionPending = previous.deletionPending,
       privateSync = previous.privateSync,
       remotePushRegistration = previous.remotePushRegistration,
       financePendingCount = previous.financePendingCount,
       financeBlockedCount = previous.financeBlockedCount,
       inboxSupported = previous.inboxSupported,
       taskReminderRecipientsSupported =
           previous.taskReminderRecipientsSupported,
       financeSupported = previous.financeSupported,
       organizationFinanceSupported = previous.organizationFinanceSupported,
       financeContractVersion = previous.financeContractVersion,
       recordContractVersion = previous.recordContractVersion,
       emailVerificationSupported = previous.emailVerificationSupported,
       resetSupported = previous.resetSupported,
       passwordChangeSupported = previous.passwordChangeSupported,
       externalPushSupported = previous.externalPushSupported,
       smtpSupported = previous.smtpSupported,
       emailInvitationsSupported = previous.emailInvitationsSupported,
       scopedInvitationsSupported = previous.scopedInvitationsSupported,
       usernameInvitationsSupported = previous.usernameInvitationsSupported,
       recipientSearchSupported = previous.recipientSearchSupported,
       invitationDeclineSupported = previous.invitationDeclineSupported,
       invitationResendSupported = previous.invitationResendSupported,
       spaceProjectMembershipSupported =
           previous.spaceProjectMembershipSupported,
       pendingCount = previous.pendingCount,
       blockedCount = previous.blockedCount,
       isSyncing = previous.isSyncing,
       lastSyncAttemptAt = previous.lastSyncAttemptAt,
       lastSuccessfulSyncAt = previous.lastSuccessfulSyncAt,
       previousSuccessfulSyncAt = previous.previousSuccessfulSyncAt,
       privateRecordIds = previous.privateRecordIds,
       financeConflicts = previous.financeConflicts,
       financeSnapshotComplete = previous.financeSnapshotComplete,
       financeSnapshotSequences = previous.financeSnapshotSequences,
       members = previous.members,
       financePolicies = previous.financePolicies,
       financeAccountChoices = previous.financeAccountChoices,
       inbox = previous.inbox,
       notificationPreferences = previous.notificationPreferences,
       scheduledReminders = previous.scheduledReminders,
       scopes = previous.scopes,
       projectSharingPendingScopeIds = previous.projectSharingPendingScopeIds,
       data = previous.data,
       conflicts = previous.conflicts,
       autoMergeNotices = previous.autoMergeNotices;

  CollaborationState({
    this.sharingRefresh = const SharingRefreshState(),
    this.session,
    this.moderationSupported = false,
    this.sharedContentPolicy,
    this.selectedSpaceId,
    this.allSpacesSelected = false,
    this.pushProjectId,
    this.sessionInvalid = false,
    this.localAccessAllowed = true,
    this.sessionRenewalSupported = false,
    this.organizationsSupported = false,
    this.householdPeopleSupported = false,
    this.projectArchivingSupported = false,
    this.scopeDeletionSupported = false,
    this.scopeArchivingSupported = false,
    this.deletionPending = false,
    this.privateSync = const PrivateSyncState(),
    Map<String, String> privateRecordIds = const {},
    this.remotePushRegistration = const RemotePushRegistrationState(),
    Iterable<SharedFinanceConflict> financeConflicts = const [],
    this.financePendingCount = 0,
    this.financeBlockedCount = 0,
    Map<String, bool> financeSnapshotComplete = const {},
    Map<String, int> financeSnapshotSequences = const {},
    this.inboxSupported = false,
    this.taskReminderRecipientsSupported = false,
    this.financeSupported = false,
    this.organizationFinanceSupported = false,
    this.financeContractVersion = 1,
    this.recordContractVersion = 1,
    this.emailVerificationSupported = false,
    this.resetSupported = false,
    this.passwordChangeSupported = false,
    this.externalPushSupported = false,
    this.smtpSupported = false,
    this.emailInvitationsSupported = false,
    this.scopedInvitationsSupported = false,
    this.usernameInvitationsSupported = false,
    this.recipientSearchSupported = false,
    this.invitationDeclineSupported = false,
    this.invitationResendSupported = false,
    this.spaceProjectMembershipSupported = false,
    Map<String, List<SharedMember>> members = const {},
    Map<String, SharedFinancePolicy> financePolicies = const {},
    Map<String, List<SharedFinanceAccountChoice>> financeAccountChoices =
        const {},
    Iterable<SharedInboxEntry> inbox = const [],
    Map<String, SharedNotificationPreferences> notificationPreferences =
        const {},
    Iterable<SharedScheduledReminder> scheduledReminders = const [],
    Iterable<SharedScope> scopes = const [],
    Iterable<String> projectSharingPendingScopeIds = const [],
    Map<String, SharedScopeData> data = const {},
    Iterable<SharedConflict> conflicts = const [],
    Iterable<CollaborationAutoMergeNotice> autoMergeNotices = const [],
    this.pendingCount = 0,
    this.blockedCount = 0,
    this.pendingSyncCommandCount = 0,
    this.blockedSyncCommandCount = 0,
    this.isSyncing = false,
    this.lastSyncAttemptAt,
    this.lastSuccessfulSyncAt,
    this.previousSuccessfulSyncAt,
    this.lastChangeCheckAttemptAt,
    this.lastSuccessfulChangeCheckAt,
    this.hasUnresolvedSyncWork = false,
    this.syncRequiresRefresh = false,
    this.lastError,
    List<SyncFailureDetails> syncFailures = const [],
    this.syncTransfer,
  }) : syncFailures = List.unmodifiable(syncFailures),
       privateRecordIds = Map.unmodifiable(privateRecordIds),
       financeConflicts = List.unmodifiable(financeConflicts),
       financeSnapshotComplete = Map.unmodifiable(financeSnapshotComplete),
       financeSnapshotSequences = Map.unmodifiable(financeSnapshotSequences),
       members = Map.unmodifiable({
         for (final e in members.entries)
           e.key: List<SharedMember>.unmodifiable(e.value),
       }),
       financePolicies = Map.unmodifiable(financePolicies),
       financeAccountChoices = Map.unmodifiable({
         for (final item in financeAccountChoices.entries)
           item.key: List<SharedFinanceAccountChoice>.unmodifiable(item.value),
       }),
       inbox = List.unmodifiable(inbox),
       notificationPreferences = Map.unmodifiable(notificationPreferences),
       scheduledReminders = List.unmodifiable(scheduledReminders),
       scopes = List.unmodifiable(scopes),
       projectSharingPendingScopeIds = Set.unmodifiable(
         projectSharingPendingScopeIds,
       ),
       data = UnmodifiableMapView(data),
       conflicts = List.unmodifiable(conflicts),
       autoMergeNotices = List.unmodifiable(autoMergeNotices);
  final SharingRefreshState sharingRefresh;
  final Map<String, List<SharedMember>> members;
  final Map<String, SharedFinancePolicy> financePolicies;
  final Map<String, List<SharedFinanceAccountChoice>> financeAccountChoices;
  final List<SharedInboxEntry> inbox;
  final Map<String, SharedNotificationPreferences> notificationPreferences;
  final List<SharedScheduledReminder> scheduledReminders;
  List<SharedMember> membersForScope(String id) => members[id] ?? const [];
  SharedFinancePolicy financePolicyForScope(String id) =>
      financePolicies[id] ?? const SharedFinancePolicy();
  final List<SharedFinanceConflict> financeConflicts;
  final int financePendingCount, financeBlockedCount;
  final Map<String, bool> financeSnapshotComplete;
  final Map<String, int> financeSnapshotSequences;
  final bool emailVerificationSupported,
      resetSupported,
      passwordChangeSupported,
      emailInvitationsSupported,
      scopedInvitationsSupported,
      usernameInvitationsSupported,
      recipientSearchSupported,
      invitationDeclineSupported,
      invitationResendSupported,
      spaceProjectMembershipSupported;
  final bool inboxSupported,
      taskReminderRecipientsSupported,
      financeSupported,
      organizationFinanceSupported,
      externalPushSupported,
      smtpSupported;
  final bool moderationSupported;
  final SharedContentPolicy? sharedContentPolicy;
  final AccountSession? session;
  final String? selectedSpaceId;
  final bool allSpacesSelected;
  SpaceSelection get spaceSelection => allSpacesSelected
      ? const SpaceSelection.all()
      : selectedSpaceId == null
      ? const SpaceSelection.personal()
      : SpaceSelection.shared(selectedSpaceId);
  final RemotePushRegistrationState remotePushRegistration;
  final String? pushProjectId;
  final bool sessionInvalid;

  /// Expired authentication preserves downloaded content; confirmed device
  /// revocation and account deletion do not. Scope ACL remains checked separately.
  final bool localAccessAllowed;
  final bool sessionRenewalSupported;
  final bool organizationsSupported,
      householdPeopleSupported,
      projectArchivingSupported,
      scopeDeletionSupported,
      scopeArchivingSupported;
  final int financeContractVersion, recordContractVersion;
  final bool deletionPending;
  final PrivateSyncState privateSync;
  final Map<String, String> privateRecordIds;
  String personalRecordId(String serverRecordId) =>
      privateRecordIds[serverRecordId] ?? serverRecordId;
  final List<SharedScope> scopes;
  final Set<String> projectSharingPendingScopeIds;
  final Map<String, SharedScopeData> data;
  final List<SharedConflict> conflicts;
  final List<CollaborationAutoMergeNotice> autoMergeNotices;
  final int pendingCount;
  final int blockedCount;

  /// Protocol commands/payment intents outside the business record counters.
  /// Retained terminal receipts and completed/local-only intents are excluded.
  final int pendingSyncCommandCount, blockedSyncCommandCount;
  final bool isSyncing;

  /// Session-only account refresh evidence. Null means unknown after restart;
  /// queued work/conflicts remain independent of a successful refresh.
  final DateTime? lastSyncAttemptAt, lastSuccessfulSyncAt;

  /// Display-only history from this exact account/server/device. It never
  /// confirms the current session or grants access to cached content.
  final DateTime? previousSuccessfulSyncAt;

  /// A successful account change check is not a data transfer or admission proof.
  final DateTime? lastChangeCheckAttemptAt, lastSuccessfulChangeCheckAt;
  final bool hasUnresolvedSyncWork, syncRequiresRefresh;
  final CollaborationException? lastError;
  final List<SyncFailureDetails> syncFailures;
  final SyncTransferEvidence? syncTransfer;
  SharedScopeData dataForScope(String scopeId) =>
      data[scopeId] ?? SharedScopeData();
}
