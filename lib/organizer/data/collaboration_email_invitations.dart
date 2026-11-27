part of 'collaboration_repository.dart';

extension CollaborationEmailInvitations on CollaborationRepository {
  Future<bool> _cryptoInvitationScope(
    String scopeId,
  ) async => (await database.rows(
    'SELECT head_hash FROM crypto_scope_heads WHERE partition=? AND scope_id=? LIMIT 1',
    [_requireSession().profile.partition, scopeId],
  )).isNotEmpty;

  Future<T> _withInvitationStore<T>(Future<T> Function() action) =>
      invitationStore.serialized(action);

  Future<PendingInvitation?> pendingInvitation() async {
    final pending = await invitationStore.read();
    if (pending?.accountPartition != null &&
        pending!.accountPartition != _session?.profile.partition) {
      return null;
    }
    return pending;
  }

  /// Store first, even while offline, then pin the server via public capabilities
  /// before any request containing the invitation token.
  Future<void> rememberInvitation({
    required String serverUrl,
    required String token,
    bool allowLocalHttp = false,
  }) => _withInvitationStore(() async {
    if (!RegExp(r'^fhi[1234]_[a-f0-9]{64}$').hasMatch(token)) {
      throw const CollaborationException('invalid_invitation');
    }
    // Native invitation links and durable tokens always require HTTPS.
    final base = normalizeCollaborationServer(serverUrl);
    final previous = await invitationStore.read();
    if (previous?.token == token && previous?.serverUrl != base) {
      throw const CollaborationException('invitation_identity_mismatch');
    }
    if (previous?.token == token && previous?.serverUrl == base) return;
    await invitationStore.write(
      PendingInvitation(serverUrl: base, token: token),
    );
  });

  Future<void> _clearMatchingInvitation(
    String token, {
    required String serverUrl,
  }) => _withInvitationStore(() async {
    final pending = await invitationStore.read();
    if (pending?.token == token && pending?.serverUrl == serverUrl) {
      await invitationStore.write(null);
    }
  });

  Future<void> clearPendingInvitation({String? expectedToken}) =>
      _withInvitationStore(() async {
        final pending = await invitationStore.read();
        if (expectedToken == null || pending?.token == expectedToken) {
          await invitationStore.write(null);
        }
      });

  Future<Map<String, dynamic>> _emailInvitationCapabilities(
    String base, {
    bool allowLocalHttp = false,
    PendingInvitation? pending,
  }) async {
    final caps = await transport.call(
      serverUrl: base,
      operation: 'capabilities',
      allowLocalHttp: allowLocalHttp,
    );
    if (caps['api'] != 'familyhub_native' ||
        caps['version'] != 1 ||
        caps['enabled'] != true ||
        caps['serverId'] is! String) {
      throw const CollaborationException('incompatible_server');
    }
    if (pending?.serverId != null && caps['serverId'] != pending!.serverId) {
      throw const CollaborationException('server_identity_changed');
    }
    if ((caps['features'] as Map?)?['emailInvitations'] != true ||
        !(caps['invitationContractVersions'] as List? ?? const []).contains(
          pending?.token.startsWith('fhi4_') == true
              ? 4
              : pending?.token.startsWith('fhi3_') == true
              ? 3
              : 2,
        )) {
      throw const CollaborationException('email_invitations_unavailable');
    }
    return caps;
  }

  SharedInvitationPreview _emailInvitationPreview(Map<String, dynamic> reply) {
    final invitation = reply['invitation'] as Map<String, dynamic>,
        scope = reply['scope'] as Map<String, dynamic>;
    final encrypted = invitation['contractVersion'] == 4;
    final inviter = encrypted
        ? parseCryptoInvitationDisplay(reply)
        : const <String, String>{};
    return SharedInvitationPreview(
      scopeName: readString(scope, 'name'),
      scopeId: readString(scope, 'id'),
      kind: SharedScopeKind.values.byName(readString(scope, 'kind')),
      recipientUsername:
          invitation['contractVersion'] == 4 &&
              invitation['recipient']['kind'] == 'username'
          ? invitation['recipient']['value'] as String
          : invitation['recipientUsername'] as String? ?? '',
      recipientEmail:
          invitation['contractVersion'] == 4 &&
              invitation['recipient']['kind'] == 'email'
          ? invitation['recipient']['value'] as String
          : invitation['recipientEmail'] as String?,
      invitationId: readString(invitation, 'id'),
      contractVersion: invitation['contractVersion'] as int? ?? 2,
      accessScope: invitation['accessScope'] as String?,
      inviterName: encrypted
          ? inviter['displayName'] ?? ''
          : reply['inviterName'] as String? ?? '',
      inviterAccountId: inviter['accountId'],
      inviterUsername: inviter['username'] ?? '',
      inviterEmail: inviter['email'],
      scopeNameAvailable: !encrypted,
      awaitingApproval: encrypted && invitation['state'] == 'accepted',
      projectFinanceIncluded: scope['projectFinanceIncluded'] == true,
      requiresExplicitAcceptance: reply['requiresExplicitAcceptance'] == true,
      role: SharedRole.values.byName(readString(invitation, 'role')),
      expiresAt: DateTime.fromMillisecondsSinceEpoch(
        readInt(
              invitation,
              invitation['contractVersion'] == 4
                  ? 'expiresAtEpoch'
                  : 'expiresAt',
            ) *
            1000,
        isUtc: true,
      ),
      registrationAllowed: reply['registrationAllowed'] == true,
    );
  }

  Future<SharedInvitationPreview> previewEmailInvitation({
    required String serverUrl,
    required String token,
    bool allowLocalHttp = false,
  }) async {
    await rememberInvitation(
      serverUrl: serverUrl,
      token: token,
      allowLocalHttp: allowLocalHttp,
    );
    final epoch = _epoch;
    final pending = (await invitationStore.read())!;
    if (pending.token != token) {
      throw const CollaborationException('session_changed');
    }
    final caps = await _emailInvitationCapabilities(
      pending.serverUrl,
      pending: pending,
      allowLocalHttp: allowLocalHttp,
    );
    _checkEpoch(epoch);
    await _withInvitationStore(() async {
      final current = await invitationStore.read();
      if (current?.token != token || current?.serverUrl != pending.serverUrl) {
        throw const CollaborationException('session_changed');
      }
      if (current!.serverId != null && current.serverId != caps['serverId']) {
        throw const CollaborationException('server_identity_changed');
      }
      await invitationStore.write(
        PendingInvitation(
          serverUrl: pending.serverUrl,
          token: token,
          serverId: caps['serverId'] as String,
          expiresAt: current.expiresAt,
          accountPartition: current.accountPartition,
          invitationId: current.invitationId,
        ),
      );
    });
    final session = _session;
    final canRecoverAcceptance =
        pending.accountPartition != null &&
        session != null &&
        pending.accountPartition == session.profile.partition &&
        pending.serverUrl == session.profile.serverUrl &&
        caps['serverId'] == session.profile.serverId;
    final reply = canRecoverAcceptance
        ? await _callSession(
            session,
            epoch,
            pending.token.startsWith('fhi4_')
                ? 'crypto2.invitations.preview'
                : pending.token.startsWith('fhi3_')
                ? 'invitations3.preview'
                : 'invitations2.preview',
            {'token': token},
          )
        : await transport.call(
            serverUrl: pending.serverUrl,
            operation: pending.token.startsWith('fhi4_')
                ? 'crypto2.invitations.preview'
                : pending.token.startsWith('fhi3_')
                ? 'invitations3.preview'
                : 'invitations2.preview',
            params: {'token': token},
            allowLocalHttp: allowLocalHttp,
          );
    _checkEpoch(epoch);
    final preview = _emailInvitationPreview(reply);
    await _withInvitationStore(() async {
      final current = await invitationStore.read();
      if (current?.token != token || current?.serverUrl != pending.serverUrl) {
        throw const CollaborationException('session_changed');
      }
      if ((current!.serverId != null && current.serverId != caps['serverId']) ||
          (current.invitationId != null &&
              current.invitationId != preview.invitationId)) {
        throw const CollaborationException('invitation_identity_mismatch');
      }
      await invitationStore.write(
        PendingInvitation(
          serverUrl: pending.serverUrl,
          token: token,
          serverId: caps['serverId'] as String,
          expiresAt: preview.expiresAt,
          accountPartition: current.accountPartition,
          invitationId: preview.invitationId,
        ),
      );
    });
    return preview;
  }

  Future<void> registerWithEmailInvitation({
    required String serverUrl,
    required String invitationToken,
    required String username,
    required String name,
    required String password,
    bool allowLocalHttp = false,
    String deviceName = 'Jivie',
  }) async {
    final preview = await previewEmailInvitation(
      serverUrl: serverUrl,
      token: invitationToken,
      allowLocalHttp: allowLocalHttp,
    );
    if (preview.role != SharedRole.member) {
      throw const CollaborationException('invitation_invalid');
    }
    final pending = await invitationStore.read();
    if (pending?.token != invitationToken || pending?.serverId == null) {
      throw const CollaborationException('invitation_identity_mismatch');
    }
    await _authenticate(
      serverUrl,
      preview.contractVersion == 4
          ? 'auth.registerInvitation4'
          : invitationToken.startsWith('fhi3_')
          ? 'auth.registerInvitation3'
          : 'auth.registerInvitation2',
      {
        'token': invitationToken,
        'username': username,
        'displayName': name,
        'password': password,
        'deviceName': deviceName,
      },
      allowLocalHttp,
      expectedServerId: pending!.serverId,
    );
  }

  Future<SharedInvitation> createEmailInvitation({
    required String scopeId,
    required String recipientEmail,
    SharedRole role = SharedRole.member,
    String language = 'sl',
    String? accessScope,
    String? requestId,
  }) async {
    if (role != SharedRole.member) {
      throw const CollaborationException('validation_error');
    }
    final session = _requireSession(), epoch = _epoch;
    await _negotiate(session, epoch);
    if (await _cryptoInvitationScope(scopeId)) {
      final reply = await _callSession(session, epoch, 'invitations3.create', {
        'scopeId': scopeId,
        'recipient': recipientEmail.trim(),
        'role': role.name,
        'language': language,
        'requestId': requestId ?? newSharedId(),
      });
      return SharedInvitation.fromJson(
        Map<String, dynamic>.from(reply['invitation'] as Map),
      );
    }
    if (!_emailInvitationsSupported) {
      throw const CollaborationException('email_invitations_unavailable');
    }
    final scopeRows = await database.rows(
      'SELECT data FROM scopes WHERE partition=? AND id=?',
      [session.profile.partition, scopeId],
    );
    _checkEpoch(epoch);
    if (scopeRows.isEmpty) {
      throw const CollaborationException('permission_revoked');
    }
    final scope = SharedScope.fromJson(
      CollaborationRepository._map(scopeRows.single['data']),
    );
    final useScoped = scope.accessPolicyVersion == 3;
    if (useScoped && !_scopedInvitationsSupported) {
      throw const CollaborationException('client_upgrade_required');
    }
    final target =
        accessScope ??
        (scope.kind == SharedScopeKind.project ? 'project' : 'space');
    if (accessScope != null && !useScoped) {
      throw const CollaborationException('space_access_upgrade_required');
    }
    if (!{'space', 'project'}.contains(target) ||
        (scope.kind == SharedScopeKind.project) != (target == 'project')) {
      throw const CollaborationException('validation_error');
    }
    final reply = await _callSession(
      session,
      epoch,
      useScoped ? 'invitations3.create' : 'invitations2.create',
      {
        'scopeId': scopeId,
        'recipientEmail': recipientEmail.trim(),
        if (useScoped) 'accessScope': target,
        'role': role.name,
        'language': language,
        'requestId': requestId ?? newSharedId(),
      },
    );
    await database.transaction(() async {
      _checkEpoch(epoch);
      await _invalidateMemberDirectory(session.profile.partition, scopeId);
    });
    return SharedInvitation.fromJson({
      ...reply['invitation'] as Map<String, dynamic>,
      'deliveryQueued': reply['deliveryQueued'] == true,
    });
  }

  /// Search only the captured server/account and scope. Results are transient
  /// metadata; invitation acceptance and encrypted grants stay independent.
  Future<List<InvitationRecipient>> searchInvitationRecipients({
    required String scopeId,
    required String query,
  }) async {
    final session = _requireSession(), epoch = _epoch;
    final value = query.trim();
    if (value.runes.length < 2 ||
        value.runes.length > 64 ||
        value.contains('@')) {
      return const [];
    }
    if (!_recipientSearchSupported) return const [];
    void checkScope() {
      _checkEpoch(epoch);
      final scope = state.scopes.where((s) => s.id == scopeId).firstOrNull;
      if (!state.localAccessAllowed ||
          state.sessionInvalid ||
          state.deletionPending ||
          scope == null ||
          scope.deleted ||
          !scope.canManage ||
          scope.blocked ||
          scope.archived ||
          scope.accessPolicyVersion != 3) {
        throw const CollaborationException('permission_revoked');
      }
    }

    checkScope();
    final reply = await _callSession(session, epoch, 'recipients.search', {
      'scopeId': scopeId,
      'query': value,
    });
    checkScope();
    final rows = reply['recipients'];
    if (rows is! List || rows.length > 10) {
      throw const CollaborationException('invalid_response');
    }
    final accounts = <String>{};
    return List.unmodifiable(
      rows.map((row) {
        if (row is! Map ||
            row.length != 3 ||
            row['accountId'] is! String ||
            !isSharedUuid(row['accountId']) ||
            row['accountId'] == session.profile.accountId ||
            !accounts.add(row['accountId']) ||
            row['username'] is! String ||
            !RegExp(r'^[a-zA-Z0-9_.-]{3,64}$').hasMatch(row['username']) ||
            row['displayName'] is! String ||
            (row['displayName'] as String).runes.length > 100) {
          throw const CollaborationException('invalid_response');
        }
        return InvitationRecipient(
          accountId: row['accountId'],
          username: row['username'],
          displayName: row['displayName'],
        );
      }),
    );
  }

  /// New username invitations use the scoped explicit-acceptance contract only.
  Future<SharedInvitation> createRecipientInvitation({
    required String scopeId,
    required String recipient,
    String? recipientAccountId,
    SharedRole role = SharedRole.member,
    String language = 'sl',
    String? accessScope,
    String? requestId,
  }) async {
    if (role != SharedRole.member) {
      throw const CollaborationException('validation_error');
    }
    final value = recipient.trim().toLowerCase();
    if (value.contains('@')) {
      return createEmailInvitation(
        scopeId: scopeId,
        recipientEmail: value,
        role: role,
        language: language,
        accessScope: accessScope,
        requestId: requestId,
      );
    }
    final session = _requireSession(), epoch = _epoch;
    await _negotiate(session, epoch);
    if (await _cryptoInvitationScope(scopeId)) {
      final reply = await _callSession(session, epoch, 'invitations3.create', {
        'scopeId': scopeId,
        'recipient': value,
        if (recipientAccountId != null)
          'recipientAccountId': recipientAccountId,
        'role': role.name,
        'language': language,
        'requestId': requestId ?? newSharedId(),
      });
      return SharedInvitation.fromJson(
        Map<String, dynamic>.from(reply['invitation'] as Map),
      );
    }
    if (!_usernameInvitationsSupported) {
      throw const CollaborationException('username_invitations_unavailable');
    }
    if (!RegExp(r'^[a-zA-Z0-9_.-]{3,64}$').hasMatch(value)) {
      throw const CollaborationException('recipient_unavailable');
    }
    final scope = state.scopes.where((s) => s.id == scopeId).firstOrNull;
    if (scope == null || !scope.canManage || scope.blocked || scope.archived) {
      throw const CollaborationException('permission_revoked');
    }
    if (scope.accessPolicyVersion != 3) {
      throw const CollaborationException('space_access_upgrade_required');
    }
    final target = scope.kind == SharedScopeKind.project ? 'project' : 'space';
    if (accessScope != null && accessScope != target) {
      throw const CollaborationException('validation_error');
    }
    final reply = await _callSession(session, epoch, 'invitations3.create', {
      'scopeId': scopeId,
      'recipient': value,
      if (recipientAccountId != null) 'recipientAccountId': recipientAccountId,
      'accessScope': target,
      'role': role.name,
      'language': language,
      'requestId': requestId ?? newSharedId(),
    });
    await database.transaction(() async {
      _checkEpoch(epoch);
      await _invalidateMemberDirectory(session.profile.partition, scopeId);
    });
    return SharedInvitation.fromJson({
      ...reply['invitation'] as Map<String, dynamic>,
      'deliveryQueued': reply['deliveryQueued'] == true,
    });
  }

  Future<SharedInvitation> resendInvitation({
    required String scopeId,
    required String invitationId,
    required String requestId,
    String language = 'sl',
  }) async {
    final session = _requireSession(), epoch = _epoch;
    await _negotiate(session, epoch);
    if (await _cryptoInvitationScope(scopeId)) {
      final reply = await _callSession(session, epoch, 'invitations3.resend', {
        'scopeId': scopeId,
        'invitationId': invitationId,
        'requestId': requestId,
        'language': language,
      });
      return SharedInvitation.fromJson(
        Map<String, dynamic>.from(reply['invitation'] as Map),
      );
    }
    if (!_invitationResendSupported) {
      throw const CollaborationException('invitation_resend_unavailable');
    }
    final original = (await invitations(
      scopeId,
    )).where((invitation) => invitation.id == invitationId).firstOrNull;
    _checkEpoch(epoch);
    if (original?.role != SharedRole.member) {
      throw const CollaborationException('invitation_invalid');
    }
    final reply = await _callSession(session, epoch, 'invitations3.resend', {
      'scopeId': scopeId,
      'invitationId': invitationId,
      'requestId': requestId,
      'language': language,
    });
    await database.transaction(() async {
      _checkEpoch(epoch);
      await _invalidateMemberDirectory(session.profile.partition, scopeId);
    });
    return SharedInvitation.fromJson({
      ...reply['invitation'] as Map<String, dynamic>,
      'deliveryQueued': reply['deliveryQueued'] == true,
    });
  }

  Future<List<SharedInvitationPreview>> pendingInvitations() async {
    final session = _requireSession(), epoch = _epoch;
    await _negotiate(session, epoch);
    if (!_emailInvitationsSupported && !_usernameInvitationsSupported) {
      return const [];
    }
    final result = <SharedInvitationPreview>[];
    if (_emailInvitationsSupported) {
      final reply = await _callSession(
        session,
        epoch,
        'invitations2.pending',
        const {},
      );
      result.addAll(
        (reply['invitations'] as List).map(
          (item) => _emailInvitationPreview(item as Map<String, dynamic>),
        ),
      );
    }
    if (_scopedInvitationsSupported) {
      final scoped = await _callSession(
        session,
        epoch,
        'invitations3.pending',
        const {},
      );
      result.addAll(
        (scoped['invitations'] as List).map(
          (item) => _emailInvitationPreview(item as Map<String, dynamic>),
        ),
      );
    }
    return {
      for (final preview in result) preview.invitationId: preview,
    }.values.toList();
  }

  Future<void> acceptEmailInvitation({
    String? token,
    String? invitationId,
    int contractVersion = 2,
  }) async {
    if ((token == null) == (invitationId == null)) {
      throw const CollaborationException('invalid_invitation');
    }
    final session = _requireSession(), epoch = _epoch;
    await _negotiate(session, epoch);
    if (!_emailInvitationsSupported && !_usernameInvitationsSupported) {
      throw const CollaborationException('email_invitations_unavailable');
    }
    final version = token?.startsWith('fhi3_') == true ? 3 : contractVersion;
    if (version == 2 && !_emailInvitationsSupported) {
      throw const CollaborationException('email_invitations_unavailable');
    }
    if (version != 2 && version != 3) {
      throw const CollaborationException('invalid_invitation');
    }
    if (version == 3 && !_scopedInvitationsSupported) {
      throw const CollaborationException('client_upgrade_required');
    }
    if (token != null) {
      await _withInvitationStore(() async {
        final pending = await invitationStore.read();
        if (pending == null ||
            pending.token != token ||
            pending.serverUrl != session.profile.serverUrl ||
            pending.serverId != session.profile.serverId ||
            (pending.accountPartition != null &&
                pending.accountPartition != session.profile.partition)) {
          throw const CollaborationException('invitation_identity_mismatch');
        }
        _checkEpoch(epoch);
        await invitationStore.write(
          PendingInvitation(
            serverUrl: pending.serverUrl,
            token: token,
            serverId: pending.serverId,
            expiresAt: pending.expiresAt,
            accountPartition: session.profile.partition,
            invitationId: pending.invitationId,
          ),
        );
      });
    }
    if (invitationId != null) {
      await _withInvitationStore(() async {
        final pending = await invitationStore.read();
        if (pending?.invitationId != invitationId) return;
        if (pending!.serverUrl != session.profile.serverUrl ||
            pending.serverId != session.profile.serverId ||
            (pending.accountPartition != null &&
                pending.accountPartition != session.profile.partition)) {
          throw const CollaborationException('invitation_identity_mismatch');
        }
        _checkEpoch(epoch);
        await invitationStore.write(
          PendingInvitation(
            serverUrl: pending.serverUrl,
            token: pending.token,
            serverId: pending.serverId,
            expiresAt: pending.expiresAt,
            invitationId: invitationId,
            accountPartition: session.profile.partition,
          ),
        );
      });
    }
    Map<String, dynamic> reply;
    try {
      // A lost acceptance response can remove the invitation from pending.
      // Its original token still permits an account-bound preview.
      if (token != null) {
        final preview = await _callSession(
          session,
          epoch,
          'invitations$version.preview',
          {'token': token},
        );
        if (_emailInvitationPreview(preview).role != SharedRole.member) {
          throw const CollaborationApiException('invitation_invalid');
        }
      } else {
        final pending = await _callSession(
          session,
          epoch,
          'invitations$version.pending',
          const {},
        );
        for (final entry in pending['invitations'] as List) {
          final preview = _emailInvitationPreview(
            entry as Map<String, dynamic>,
          );
          if (preview.invitationId == invitationId &&
              preview.role != SharedRole.member) {
            throw const CollaborationApiException('invitation_invalid');
          }
        }
      }
      reply = await _callSession(
        session,
        epoch,
        version == 3 ? 'invitations3.accept' : 'invitations2.accept',
        {
          if (token != null) 'token': token,
          if (invitationId != null) 'invitationId': invitationId,
        },
      );
    } on CollaborationApiException catch (error) {
      // A definitive rejection means the server did not accept this account.
      // Preserve the capability so its intended recipient can sign in instead.
      if (error.code == 'invitation_invalid') {
        await _withInvitationStore(() async {
          _checkEpoch(epoch);
          final pending = await invitationStore.read();
          if (pending != null &&
              ((token != null && pending.token == token) ||
                  (invitationId != null &&
                      pending.invitationId == invitationId)) &&
              pending.accountPartition == session.profile.partition) {
            await invitationStore.write(
              PendingInvitation(
                serverUrl: pending.serverUrl,
                token: pending.token,
                serverId: pending.serverId,
                expiresAt: pending.expiresAt,
                invitationId: pending.invitationId,
              ),
            );
          }
        });
      }
      rethrow;
    }
    // A valid grant is authoritative even when the following cache refresh fails.
    // Persist it before consuming the capability so restart can open the scope.
    try {
      final grantedScope = SharedScope.fromJson(
        reply['scope'] as Map<String, dynamic>,
      );
      final scopeId = grantedScope.id;
      await database.transaction(() async {
        _checkEpoch(epoch);
        await _upsertScope(session.profile.partition, grantedScope);
        await _invalidateMemberDirectory(session.profile.partition, scopeId);
      });
      await refreshLocal();
      if (token != null) {
        await _withInvitationStore(() async {
          _checkEpoch(epoch);
          final pending = await invitationStore.read();
          if (pending?.token == token &&
              pending?.accountPartition == session.profile.partition) {
            await invitationStore.write(null);
          }
        });
      }
      if (invitationId != null) {
        await _withInvitationStore(() async {
          _checkEpoch(epoch);
          final pending = await invitationStore.read();
          if (pending?.invitationId == invitationId &&
              pending?.serverUrl == session.profile.serverUrl &&
              pending?.serverId == session.profile.serverId &&
              (pending?.accountPartition == null ||
                  pending?.accountPartition == session.profile.partition)) {
            await invitationStore.write(null);
          }
        });
      }
      await syncNow();
      _checkEpoch(epoch);
    } catch (error) {
      _checkEpoch(epoch);
      _captureSyncFailure(
        error,
        epoch: epoch,
        stage: SyncFailureStage.metadata,
      );
      _lastError = error is CollaborationException
          ? error
          : const CollaborationException('invalid_response');
      try {
        await refreshLocal();
      } catch (_) {
        /* Preserve the definitive grant outcome. */
      }
      _checkEpoch(epoch);
      throw const CollaborationException('invitation_accepted_refresh_failed');
    }
  }
}
