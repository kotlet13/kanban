import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:kanban/organizer/data/collaboration_repository.dart';
import 'access_review_coordinator_test.dart' show setup;

void main() {
  for (final mode in [
    'terminal',
    'active',
    'revoked',
    'deletedOnly',
    'pending',
    'otherDebt',
  ]) {
    test('access review omitted scope retains correct debt: $mode', () async {
      final f = await setup(count: 1);
      final id = f.parent;
      final rows = await f.repo.database.rows(
        'SELECT data FROM scopes WHERE partition=? AND id=?',
        [f.p, id],
      );
      final data =
          jsonDecode(rows.single['data'] as String) as Map<String, dynamic>;
      final deleted = !['active', 'revoked'].contains(mode);
      final revoked = !['active', 'deletedOnly'].contains(mode);
      await f.repo.database.execute(
        'UPDATE scopes SET data=? WHERE partition=? AND id=?',
        [
          jsonEncode({...data, 'deleted': deleted, 'revoked': revoked}),
          f.p,
          id,
        ],
      );
      final key = 'scope_reconciliation:${f.p}:$id';
      await f.repo.database.execute(
        'INSERT INTO local_meta(name,value) VALUES(?,?)',
        [key, mode == 'otherDebt' ? 'crypto_pending' : 'missing'],
      );
      final before = await f.repo.database.rows(
        'SELECT data FROM scopes WHERE partition=? AND id=?',
        [f.p, id],
      );
      f.transport.omitted = [id];
      if (mode == 'pending') f.transport.pending = [id];
      await f.repo.refreshLocal();
      expect(f.repo.state.syncRequiresRefresh, true);
      final result = await f.repo.checkAllAccess();
      final debt = await f.repo.database.rows(
        'SELECT value FROM local_meta WHERE name=?',
        [key],
      );
      if (mode == 'terminal') {
        expect(result.unresolved, 0);
        expect(debt, isEmpty);
        expect(f.repo.state.syncRequiresRefresh, false);
      } else {
        expect(debt, hasLength(1));
        expect(
          debt.single['value'],
          mode == 'otherDebt' ? 'crypto_pending' : 'missing',
        );
        expect(f.repo.state.syncRequiresRefresh, true);
        if (mode != 'otherDebt') expect(result.unresolved, 1);
      }
      expect(
        await f.repo.database.rows(
          'SELECT data FROM scopes WHERE partition=? AND id=?',
          [f.p, id],
        ),
        before,
      );
      expect(
        f.transport.calls.where((op) => op == 'scopes.list'),
        hasLength(1),
      );
      expect(
        f.transport.calls.where(
          (op) => op.contains('push') || op.contains('delete'),
        ),
        isEmpty,
      );
    });
  }
}
