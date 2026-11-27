import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kanban/organizer/data/collaboration_database.dart';
import 'package:kanban/organizer/data/e2ee/crypto_sync_store.dart';
import 'package:sqlite3/sqlite3.dart' as sqlite;

const _oldTable = '''CREATE TABLE crypto_outbox_reconciliations (
  partition TEXT NOT NULL,old_request_id TEXT NOT NULL,new_request_id TEXT NOT NULL,
  reason TEXT NOT NULL CHECK(reason='definitive_rejection'),
  PRIMARY KEY(partition,old_request_id),UNIQUE(partition,new_request_id))''';

void main() {
  Future<File> retained11({bool corrupt = false}) async {
    final directory = await Directory.systemTemp.createTemp('jivie-schema11-');
    addTearDown(() => directory.delete(recursive: true));
    final file = File('${directory.path}/retained.sqlite');
    final db = CollaborationDatabase(NativeDatabase(file));
    await CryptoSyncStore(db, 'synthetic').stage(
      requestId: 'immutable-request',
      operation: 'crypto2.records.batch',
      signed: {'commandBase64': 'AAAA', 'signatureBase64': 'BBBB'},
      requestHash: 'a' * 64,
    );
    await db.execute("INSERT INTO local_meta VALUES('retained','unchanged')");
    await db.close();
    final raw = sqlite.sqlite3.open(file.path);
    try {
      raw.execute('DROP TABLE crypto_outbox_reconciliations');
      raw.execute(_oldTable);
      raw.execute(
        "INSERT INTO crypto_outbox_reconciliations VALUES('synthetic','old','next','definitive_rejection')",
      );
      if (corrupt) {
        raw.execute('PRAGMA ignore_check_constraints=ON');
        raw.execute(
          "UPDATE crypto_outbox_reconciliations SET reason='invalid' ",
        );
      }
      raw.execute('PRAGMA user_version=11');
    } finally {
      raw.close();
    }
    return file;
  }

  test(
    'schema11 upgrade preserves immutable bytes, links and uniqueness on disk',
    () async {
      final file = await retained11();
      final raw = sqlite.sqlite3.open(file.path);
      final outbox = raw
          .select('SELECT * FROM crypto_outbox')
          .map(Map<String, Object?>.from)
          .toList();
      final links = raw
          .select('SELECT * FROM crypto_outbox_reconciliations')
          .map(Map<String, Object?>.from)
          .toList();
      raw.close();
      final db = CollaborationDatabase(NativeDatabase(file));
      try {
        expect(
          (await db.rows('PRAGMA user_version')).single['user_version'],
          12,
        );
        expect(await db.rows('SELECT * FROM crypto_outbox'), outbox);
        expect(
          await db.rows('SELECT * FROM crypto_outbox_reconciliations'),
          links,
        );
        expect(
          (await db.rows(
            "SELECT value FROM local_meta WHERE name='retained'",
          )).single['value'],
          'unchanged',
        );
        await db.execute(
          "INSERT INTO crypto_outbox_reconciliations VALUES('synthetic','policy-old','policy-new','record_policy_upgrade')",
        );
        for (final values in [
          "'synthetic','old','another','record_policy_upgrade'",
          "'synthetic','another','next','definitive_rejection'",
          "'synthetic','bad','bad-next','unverified'",
        ]) {
          await expectLater(
            db.execute(
              'INSERT INTO crypto_outbox_reconciliations VALUES($values)',
            ),
            throwsA(isA<sqlite.SqliteException>()),
          );
        }
        expect(await db.rows('PRAGMA foreign_key_check'), isEmpty);
        expect(
          (await db.rows('PRAGMA quick_check')).single.values.single,
          'ok',
        );
      } finally {
        await db.close();
      }
      final reopened = CollaborationDatabase(NativeDatabase(file));
      try {
        expect(
          await reopened.rows('SELECT * FROM crypto_outbox_reconciliations'),
          hasLength(2),
        );
        expect(await reopened.rows('SELECT * FROM crypto_outbox'), outbox);
      } finally {
        await reopened.close();
      }
    },
  );

  test('failed schema11 copy rolls back original table and version', () async {
    final file = await retained11(corrupt: true);
    final db = CollaborationDatabase(NativeDatabase(file));
    try {
      await expectLater(
        db.rows('SELECT * FROM crypto_outbox_reconciliations'),
        throwsA(isA<sqlite.SqliteException>()),
      );
    } finally {
      await db.close();
    }
    final raw = sqlite.sqlite3.open(file.path);
    try {
      expect(raw.select('PRAGMA user_version').single['user_version'], 11);
      expect(
        raw
            .select('SELECT reason FROM crypto_outbox_reconciliations')
            .single['reason'],
        'invalid',
      );
      expect(
        raw.select(
          "SELECT name FROM sqlite_schema WHERE name='crypto_outbox_reconciliations_v11'",
        ),
        isEmpty,
      );
      expect(raw.select('SELECT * FROM crypto_outbox'), hasLength(1));
      expect(
        raw
            .select(
              "SELECT sql FROM sqlite_schema WHERE name='crypto_outbox_reconciliations'",
            )
            .single['sql'],
        contains("CHECK(reason='definitive_rejection')"),
      );
    } finally {
      raw.close();
    }
  });
}
