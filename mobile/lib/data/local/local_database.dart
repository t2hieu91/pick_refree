import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:sqlite3/sqlite3.dart' as sqlite;

part 'local_database.g.dart';

/// File-backed storage primitives. Command/replay/upload policy belongs to the
/// application layer; opening this database never changes an accepted anchor.
@DriftDatabase(include: {'schema.drift'})
class LocalDatabase extends _$LocalDatabase {
  LocalDatabase._(this.file, this.actorId, this.deviceId)
    : super(NativeDatabase.createInBackground(file, setup: _configure));

  final String actorId;
  final String deviceId;

  /// App-owned identity used by the upload worker's cross-process match lock.
  final File file;

  /// The caller chooses an absolute app-owned file per actor/device. There is
  /// deliberately no memory/temp fallback or logout/reset operation.
  static Future<LocalDatabase> open({
    required File file,
    required String actorId,
    required String deviceId,
  }) async {
    final uuid = RegExp(
      r'^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$',
    );
    if (!file.isAbsolute ||
        !uuid.hasMatch(actorId) ||
        !uuid.hasMatch(deviceId)) {
      throw ArgumentError(
        'An absolute app-owned path and UUIDv4 scope are required',
      );
    }
    if (!await file.parent.exists()) {
      throw ArgumentError('The app-owned database directory must exist');
    }
    final database = LocalDatabase._(file, actorId, deviceId);
    try {
      await database.customSelect('SELECT 1').get();
      return database;
    } catch (_) {
      await database.close();
      rethrow;
    }
  }

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (migrator) async {
      final existing = await customSelect(
        "SELECT name FROM sqlite_master WHERE name NOT LIKE 'sqlite_%'",
      ).get();
      if (existing.isNotEmpty) {
        throw StateError(
          'Unversioned nonempty database: explicit migration required',
        );
      }
      await transaction(() async {
        await migrator.createAll();
        await customStatement(
          'INSERT INTO local_identity(singleton, actor_id, device_id) VALUES (1, ?, ?)',
          [actorId, deviceId],
        );
      });
    },
    onUpgrade: (_, from, to) async {
      // First shipped schema: no historical upgrade or downgrade is defined.
      // Never delete/recreate a database to conceal an unknown version.
      throw StateError('Unsupported local schema migration $from -> $to');
    },
    beforeOpen: (_) async {
      final identity = await customSelect('SELECT * FROM local_identity').get();
      if (identity.length != 1 ||
          identity.single.read<String>('actor_id') != actorId ||
          identity.single.read<String>('device_id') != deviceId) {
        throw StateError('Local database actor/device mismatch');
      }
      await customStatement('PRAGMA journal_mode = WAL');
    },
  );

  /// Canonical local JSON encoding for exact retries, independent of key order.
  /// This is not the server's fingerprint algorithm or permission validation.
  static String encodeDocument(Map<String, Object?> document) {
    Object? ordered(Object? value) {
      if (value is Map<String, Object?>) {
        final keys = value.keys.toList()..sort();
        return {for (final key in keys) key: ordered(value[key])};
      }
      if (value is List) return value.map(ordered).toList();
      return value;
    }

    return jsonEncode(ordered(document));
  }

  /// Event ID binds the entire original wire document and supplied fingerprint.
  /// Same-ID exact retry is a no-op; differing content is never overwritten.
  /// Multiple candidates may share a sequence/epoch as preserved evidence.
  Future<bool> appendCandidate(
    Map<String, Object?> document, {
    required String fingerprint,
  }) => transaction(() async {
    final encoded = encodeDocument(document);
    final eventId = document['event_id'];
    final previous = await customSelect(
      'SELECT document, fingerprint FROM candidate_log WHERE event_id = ?',
      variables: [Variable<String>(eventId as String)],
    ).getSingleOrNull();
    if (previous != null) {
      if (previous.read<String>('document') != encoded ||
          previous.read<String>('fingerprint') != fingerprint) {
        throw StateError('Candidate ID integrity conflict');
      }
      return false;
    }
    const fields = [
      'event_id',
      'recovery_generation_at_creation',
      'match_id',
      'manifest_id',
      'grant_id',
      'device_id',
      'actor_id',
      'manifest_revision',
      'event_seq',
      'writer_epoch',
      'base_match_revision_at_creation',
      'anchor_event_seq_at_creation',
    ];
    await customStatement(
      'INSERT INTO candidate_log (${fields.join(',')}, fingerprint, document) '
      'VALUES (${List.filled(fields.length + 2, '?').join(',')})',
      [for (final field in fields) document[field], fingerprint, encoded],
    );
    return true;
  });
}

void _configure(sqlite.Database database) {
  database.execute('PRAGMA foreign_keys = ON');
  database.execute('PRAGMA synchronous = FULL');
  database.execute('PRAGMA busy_timeout = 5000');
}
