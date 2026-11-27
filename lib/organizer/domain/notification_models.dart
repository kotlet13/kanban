import 'shared_dates.dart';
import 'organizer_models.dart';
import 'collaboration_models.dart' show AccountSession;

enum InboxAudience { personal, scope }

enum NotificationOpenStatus {
  available,
  offline,
  deleted,
  requiresConnection,
  permissionDenied,
  wrongAccount,
}

/// Host-authenticated routing hints. Fresh signed acceptance and the original
/// Send authorization still decide whether any keys may be granted.
class InvitationAcceptanceNotification {
  const InvitationAcceptanceNotification({
    required this.scopeId,
    required this.invitationId,
    required this.acceptanceProofHash,
    required this.creatorProofHash,
    required this.tokenHash,
  });
  final String scopeId, invitationId;
  final String acceptanceProofHash, creatorProofHash, tokenHash;
  static const kind = 'invitation.accepted';
  Map<String, Object?> toJson() => {
    'scopeId': scopeId,
    'invitationId': invitationId,
    'acceptanceProofHash': acceptanceProofHash,
    'creatorProofHash': creatorProofHash,
    'tokenHash': tokenHash,
  };
  factory InvitationAcceptanceNotification.fromJson(Map<String, dynamic> j) {
    const keys = {
      'scopeId',
      'invitationId',
      'acceptanceProofHash',
      'creatorProofHash',
      'tokenHash',
    };
    final uuid = RegExp(
      r'^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$',
    );
    final digest = RegExp(r'^[0-9a-f]{64}$');
    if (j.length != keys.length ||
        !j.keys.every(keys.contains) ||
        ![
          'scopeId',
          'invitationId',
        ].every((k) => j[k] is String && uuid.hasMatch(j[k] as String)) ||
        ![
          'acceptanceProofHash',
          'creatorProofHash',
          'tokenHash',
        ].every((k) => j[k] is String && digest.hasMatch(j[k] as String))) {
      throw const FormatException('invitation_notification_binding');
    }
    return InvitationAcceptanceNotification(
      scopeId: j['scopeId'],
      invitationId: j['invitationId'],
      acceptanceProofHash: j['acceptanceProofHash'],
      creatorProofHash: j['creatorProofHash'],
      tokenHash: j['tokenHash'],
    );
  }
  bool same(InvitationAcceptanceNotification? other) =>
      other != null &&
      scopeId == other.scopeId &&
      invitationId == other.invitationId &&
      acceptanceProofHash == other.acceptanceProofHash &&
      creatorProofHash == other.creatorProofHash &&
      tokenHash == other.tokenHash;
}

class NotificationRecordTarget {
  const NotificationRecordTarget({required this.type, required this.recordId});
  final String type, recordId;
  Map<String, Object?> toJson() => {'type': type, 'recordId': recordId};
  factory NotificationRecordTarget.fromJson(Map<String, dynamic> j) =>
      NotificationRecordTarget(
        type: readString(j, 'type'),
        recordId: readString(j, 'recordId'),
      );
}

/// Contains routing references only, never credentials or financial snapshots.
class NotificationTarget {
  NotificationTarget({
    this.serverUrl,
    this.serverId,
    this.accountId,
    this.scopeId,
    String? localSpaceId,
    required Iterable<NotificationRecordTarget> records,
    Iterable<int> inboxIds = const [],
    this.invitationAcceptance,
  }) : localSpaceId = localSpaceId == 'local' ? null : localSpaceId,
       records = List.unmodifiable(records),
       inboxIds = List.unmodifiable(inboxIds) {
    if (localSpaceId != null &&
        (localSpaceId.isEmpty ||
            localSpaceId.length > 200 ||
            serverUrl != null ||
            serverId != null ||
            accountId != null ||
            scopeId != null)) {
      throw const FormatException('Invalid local notification target');
    }
    final acceptance = invitationAcceptance;
    if (acceptance != null &&
        (isPersonal ||
            scopeId != acceptance.scopeId ||
            this.inboxIds.isEmpty ||
            this.records.length != 1 ||
            this.records.single.type != 'membership' ||
            this.records.single.recordId != acceptance.invitationId)) {
      throw const FormatException('invitation_notification_target');
    }
  }
  final String? serverUrl, serverId, accountId, scopeId;

  /// Null in old device notifications means the default personal space.
  final String? localSpaceId;
  String get localWorkspaceId => localSpaceId ?? 'local';
  final List<NotificationRecordTarget> records;
  final List<int> inboxIds;
  final InvitationAcceptanceNotification? invitationAcceptance;
  bool get isPersonal =>
      serverUrl == null &&
      serverId == null &&
      accountId == null &&
      scopeId == null;
  bool matches(AccountSession session) =>
      serverUrl == session.serverUrl &&
      serverId == session.serverId &&
      accountId == session.accountId;
  Map<String, Object?> toJson() => {
    'serverUrl': serverUrl,
    'serverId': serverId,
    'accountId': accountId,
    'scopeId': scopeId,
    if (localSpaceId != null) 'localSpaceId': localSpaceId,
    'records': records.map((r) => r.toJson()).toList(),
    'inboxIds': inboxIds,
    if (invitationAcceptance != null)
      'invitationAcceptance': invitationAcceptance!.toJson(),
  };
  factory NotificationTarget.fromJson(Map<String, dynamic> j) =>
      NotificationTarget(
        serverUrl: readNullableString(j, 'serverUrl'),
        serverId: readNullableString(j, 'serverId'),
        accountId: readNullableString(j, 'accountId'),
        scopeId: readNullableString(j, 'scopeId'),
        localSpaceId: readNullableString(j, 'localSpaceId'),
        records: (j['records'] as List).map(
          (r) => NotificationRecordTarget.fromJson(r as Map<String, dynamic>),
        ),
        inboxIds: (j['inboxIds'] as List? ?? const []).cast<int>(),
        invitationAcceptance: j['invitationAcceptance'] == null
            ? null
            : InvitationAcceptanceNotification.fromJson(
                Map<String, dynamic>.from(j['invitationAcceptance'] as Map),
              ),
      );
}

class ReminderPlan {
  const ReminderPlan({
    required this.stableKey,
    required this.scheduledAt,
    required this.target,
    required this.reason,
    this.isSnoozed = false,
    this.deadlineOffsetMinutes,
  });

  /// Ephemeral device override, distinct from a task's default future deadline.
  final bool isSnoozed;

  /// Presentation metadata only; excluded from routing and persisted identity.
  final int? deadlineOffsetMinutes;
  final String stableKey, reason;
  final DateTime scheduledAt;
  final NotificationTarget target;
}

class NotificationOpenResult {
  const NotificationOpenResult({required this.status, required this.target});
  final NotificationOpenStatus status;
  final NotificationTarget target;
}

class SharedInboxEntry {
  const SharedInboxEntry({
    required this.id,
    this.revision = 0,
    this.sequence = 0,
    this.targetRevision = 0,
    required this.scopeId,
    required this.kind,
    required this.category,
    required this.audience,
    required this.targetType,
    required this.targetId,
    required this.groupKey,
    required this.createdAt,
    this.readAt,
    this.actorAccountId,
    this.invitationAcceptance,
  });
  final int id;
  final int revision, sequence, targetRevision;
  final String scopeId, kind, category, targetType, targetId, groupKey;
  final InboxAudience audience;
  final DateTime createdAt;
  final DateTime? readAt;
  final String? actorAccountId;
  final InvitationAcceptanceNotification? invitationAcceptance;
  bool get isRead => readAt != null;
  SharedInboxEntry withReadAt(DateTime? value) => SharedInboxEntry(
    id: id,
    revision: revision,
    sequence: sequence,
    targetRevision: targetRevision,
    scopeId: scopeId,
    kind: kind,
    category: category,
    audience: audience,
    targetType: targetType,
    targetId: targetId,
    groupKey: groupKey,
    createdAt: createdAt,
    actorAccountId: actorAccountId,
    readAt: value,
    invitationAcceptance: invitationAcceptance,
  );
  Map<String, Object?> toJson() => {
    'id': id,
    'revision': revision,
    'sequence': sequence,
    'targetRevision': targetRevision,
    'scopeId': scopeId,
    'kind': kind,
    'category': category,
    'audience': audience.name,
    'targetType': targetType,
    'targetId': targetId,
    'groupKey': groupKey,
    'createdAt': createdAt.toUtc().toIso8601String(),
    'readAt': readAt?.toUtc().toIso8601String(),
    'actorAccountId': actorAccountId,
    if (invitationAcceptance != null)
      'invitationAcceptance': invitationAcceptance!.toJson(),
  };
  factory SharedInboxEntry.fromJson(Map<String, dynamic> j) => SharedInboxEntry(
    id: readInt(j, 'id'),
    revision: j['revision'] is int ? readInt(j, 'revision') : 0,
    sequence: j['sequence'] is int ? readInt(j, 'sequence') : 0,
    targetRevision: j['targetRevision'] is int
        ? readInt(j, 'targetRevision')
        : 0,
    scopeId: readString(j, 'scopeId'),
    kind: readString(j, 'kind'),
    category: readString(j, 'category'),
    audience: InboxAudience.values.byName(readString(j, 'audience')),
    targetType: readString(j, 'targetType'),
    targetId: readString(j, 'targetId'),
    groupKey: readString(j, 'groupKey'),
    createdAt: readSharedDate(j, 'createdAt'),
    readAt: readNullableSharedDate(j, 'readAt'),
    actorAccountId: readNullableString(j, 'actorAccountId'),
    invitationAcceptance: _acceptance(j),
  );

  static InvitationAcceptanceNotification? _acceptance(Map<String, dynamic> j) {
    final raw = j['invitationAcceptance'];
    if (raw == null) {
      if (j['kind'] == InvitationAcceptanceNotification.kind) {
        throw const FormatException('invitation_notification_binding');
      }
      return null;
    }
    final value = InvitationAcceptanceNotification.fromJson(
      Map<String, dynamic>.from(raw as Map),
    );
    if (j['kind'] != InvitationAcceptanceNotification.kind ||
        j['targetType'] != 'membership' ||
        j['category'] != 'membership' ||
        j['audience'] != 'personal' ||
        j['scopeId'] != value.scopeId ||
        j['targetId'] != value.invitationId) {
      throw const FormatException('invitation_notification_binding');
    }
    return value;
  }
}

class SharedInboxGroup {
  SharedInboxGroup(Iterable<SharedInboxEntry> values)
    : entries = List.unmodifiable(values);
  final List<SharedInboxEntry> entries;
  List<int> get ids => List.unmodifiable(entries.map((e) => e.id));
  bool get isRead => entries.every((e) => e.isRead);
  NotificationTarget targetFor(AccountSession session) => NotificationTarget(
    serverUrl: session.serverUrl,
    serverId: session.serverId,
    accountId: session.accountId,
    scopeId: entries.first.scopeId,
    records: {
      for (final e in entries)
        '${e.targetType}:${e.targetId}': NotificationRecordTarget(
          type: e.targetType,
          recordId: e.targetId,
        ),
    }.values,
    inboxIds: ids,
    invitationAcceptance: entries.first.invitationAcceptance == null
        ? null
        : entries.every(
            (e) => entries.first.invitationAcceptance!.same(
              e.invitationAcceptance,
            ),
          )
        ? entries.first.invitationAcceptance
        : throw const FormatException('invitation_notification_group'),
  );
}

/// Captures immutable event IDs; reading a group never reads later additions.
List<SharedInboxGroup> groupSharedInbox(
  Iterable<SharedInboxEntry> values, {
  Duration window = const Duration(minutes: 5),
}) {
  final sorted = values.toList()
    ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  final groups = <List<SharedInboxEntry>>[];
  for (final e in sorted) {
    final match = groups
        .where(
          (g) =>
              g.first.scopeId == e.scopeId &&
              g.first.audience == e.audience &&
              g.first.kind == e.kind &&
              g.first.groupKey == e.groupKey &&
              g.first.createdAt.difference(e.createdAt) <= window,
        )
        .firstOrNull;
    if (match == null) {
      groups.add([e]);
    } else {
      match.add(e);
    }
  }
  return List.unmodifiable(groups.map(SharedInboxGroup.new));
}

class SharedNotificationSettings {
  const SharedNotificationSettings({
    this.inApp = true,
    this.sound = true,
    this.push = true,
    this.email = false,
  });
  final bool inApp, sound, push, email;
  SharedNotificationSettings withChannel(String channel, bool value) =>
      switch (channel) {
        'inApp' => SharedNotificationSettings(
          inApp: value,
          sound: sound,
          push: push,
          email: email,
        ),
        'sound' => SharedNotificationSettings(
          inApp: inApp,
          sound: value,
          push: push,
          email: email,
        ),
        'push' => SharedNotificationSettings(
          inApp: inApp,
          sound: sound,
          push: value,
          email: email,
        ),
        'email' => SharedNotificationSettings(
          inApp: inApp,
          sound: sound,
          push: push,
          email: value,
        ),
        _ => throw ArgumentError.value(channel, 'channel'),
      };
  bool channel(String channel) => switch (channel) {
    'inApp' => inApp,
    'sound' => sound,
    'push' => push,
    'email' => email,
    _ => throw ArgumentError.value(channel, 'channel'),
  };
  Map<String, Object?> toJson() => {
    'inApp': inApp,
    'sound': sound,
    'push': push,
    'email': email,
  };
  factory SharedNotificationSettings.fromJson(Map<String, dynamic> j) =>
      SharedNotificationSettings(
        inApp: j.containsKey('inApp') ? readBool(j, 'inApp') : true,
        sound: j.containsKey('sound') ? readBool(j, 'sound') : true,
        push: j.containsKey('push') ? readBool(j, 'push') : true,
        email: j.containsKey('email') ? readBool(j, 'email') : false,
      );
}

const sharedNotificationCategories = [
  'reminders',
  'tasks',
  'events',
  'shopping',
  'ideas',
  'membership',
  'finance',
];

class SharedNotificationPreferences {
  SharedNotificationPreferences({
    required this.scopeId,
    Map<String, SharedNotificationSettings> categories = const {},
  }) : categories = Map.unmodifiable(categories);
  final String scopeId;
  final Map<String, SharedNotificationSettings> categories;
  SharedNotificationSettings forCategory(String category) =>
      categories[category] ?? const SharedNotificationSettings();
}

const taskReminderRecipientPolicy = 'schedulerAndTaskAssignees';

class SharedScheduledReminder {
  const SharedScheduledReminder({
    required this.id,
    required this.scopeId,
    required this.targetType,
    required this.targetId,
    required this.remindAt,
    required this.revision,
    required this.state,
    this.syncState = 'synced',
    this.syncError,
    this.offsetMinutes,
    this.recipientPolicy,
  });

  /// Absent keeps the original scheduler-only intent, including old queues.
  final String? recipientPolicy;
  final int? offsetMinutes;
  bool get relativeToDeadline => offsetMinutes != null;
  final String id, scopeId, targetType, targetId, state;

  /// Local command status, independent of the server delivery state.
  final String syncState;
  final String? syncError;
  final DateTime remindAt;
  final int revision;
  factory SharedScheduledReminder.fromJson(Map<String, dynamic> j) =>
      SharedScheduledReminder(
        id: readString(j, 'id'),
        scopeId: readString(j, 'scopeId'),
        targetType: readString(j, 'targetType'),
        targetId: readString(j, 'targetId'),
        remindAt: readSharedDate(j, 'remindAt'),
        revision: readInt(j, 'revision'),
        state: readString(j, 'state'),
        syncState: j['syncState'] as String? ?? 'synced',
        syncError: j['syncError'] as String?,
        offsetMinutes: _readReminderOffset(j),
        recipientPolicy: _readReminderRecipientPolicy(j),
      );
  Map<String, Object?> toJson() => {
    'id': id,
    'scopeId': scopeId,
    'targetType': targetType,
    'targetId': targetId,
    'remindAt': remindAt.toUtc().toIso8601String(),
    'revision': revision,
    'state': state,
    'syncState': syncState,
    if (syncError != null) 'syncError': syncError,
    if (recipientPolicy != null) 'recipientPolicy': recipientPolicy,
    if (offsetMinutes != null) ...{
      'scheduleMode': 'deadline',
      'offsetMinutes': offsetMinutes,
    },
  };
}

String? _readReminderRecipientPolicy(Map<String, dynamic> json) {
  if (!json.containsKey('recipientPolicy')) return null;
  if (json['recipientPolicy'] != taskReminderRecipientPolicy ||
      json['targetType'] != 'task') {
    throw const FormatException('reminder_recipient_policy');
  }
  return taskReminderRecipientPolicy;
}

int? _readReminderOffset(Map<String, dynamic> json) {
  final mode = json['scheduleMode'] ?? 'absolute';
  final offset = json['offsetMinutes'];
  if (mode == 'absolute' && offset == null) return null;
  if (mode != 'deadline' ||
      json['targetType'] != 'task' ||
      offset is! int ||
      !const [0, 60, 1440].contains(offset)) {
    throw const FormatException('Invalid deadline reminder');
  }
  return offset;
}
