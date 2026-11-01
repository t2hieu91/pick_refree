import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart';

import '../../scoring/scoring_engine.dart';
import 'local_database.dart';
import 'local_event_history.dart';

/// This is an internal persistence boundary, not an offline permission grant.
/// T23's caller must authenticate/authorize before constructing this binding.
final class LocalCommandBinding {
  const LocalCommandBinding({
    required this.matchId,
    required this.generation,
    required this.writerEpoch,
    required this.manifestId,
    required this.manifestRevision,
    required this.grantId,
    required this.rulesetVersion,
  });

  final String matchId, generation, manifestId, grantId, rulesetVersion;
  final int writerEpoch, manifestRevision;

  JsonMap get historyScope => {
    'match_id': matchId,
    'recovery_generation': generation,
    'writer_epoch': writerEpoch,
    'grant_id': grantId,
    'manifest_id': manifestId,
    'manifest_revision': manifestRevision,
    'ruleset_version': rulesetVersion,
    'engine_spec_version': engineSpecVersion,
  };
}

final class LocalCommandFailure implements Exception {
  const LocalCommandFailure(this.code);
  final String code;
  bool get saved => false;
  @override
  String toString() => 'LocalCommandFailure($code, saved=false)';
}

final class LocalCommitResult {
  const LocalCommitResult({
    required this.eventId,
    required this.eventSeq,
    required this.headEventSeq,
    required this.headSnapshotId,
    required this.state,
    required this.duplicate,
  });

  final String eventId, headSnapshotId;
  final int eventSeq, headEventSeq;
  final EngineState state;
  final bool duplicate;
  bool get saved => true;
  JsonMap toJson() => {
    'saved': true,
    'duplicate': duplicate,
    'event_id': eventId,
    'event_seq': eventSeq,
    'head_event_seq': headEventSeq,
    'head_snapshot_id': headSnapshotId,
    'state': state.toJson(),
  };
}

/// One durable effect for one stable action/event ID. Distinct IDs remain
/// distinct commands; UI adapters must reuse the ID when retrying one intent.
final class LocalCommandWriter {
  LocalCommandWriter(
    this.database,
    this.engine,
    this.binding, {
    this.beforeCommit,
  });

  final LocalDatabase database;
  final ScoringEngine engine;
  final LocalCommandBinding binding;
  final Future<void> Function()? beforeCommit;
  static final _queues = Expando<Map<String, Future<void>>>();

  Future<LocalCommitResult> dispatch(JsonMap action) {
    late JsonMap frozen;
    try {
      frozen = Map<String, Object?>.from(
        jsonDecode(LocalDatabase.encodeDocument(action)) as Map,
      );
      if (frozen.length != 4 ||
          !frozen.keys.every(
            const {
              'event_id',
              'event_type',
              'payload',
              'client_created_at',
            }.contains,
          ) ||
          frozen['event_id'] is! String ||
          frozen['payload'] is! Map<String, Object?>) {
        throw const LocalCommandFailure('VALIDATION_FAILED');
      }
    } catch (_) {
      return Future.error(const LocalCommandFailure('VALIDATION_FAILED'));
    }
    final queue = _queues[database] ??= <String, Future<void>>{};
    final prior = queue[binding.matchId] ?? Future<void>.value();
    final next = prior.then((_) => _execute(frozen));
    // A rejected command must not poison subsequent dispatches.
    queue[binding.matchId] = next.then<void>(
      (_) {},
      onError: (Object _, StackTrace __) {},
    );
    return next;
  }

  Future<LocalCommitResult> _execute(JsonMap action) async {
    try {
      return await database.transaction(() async {
        // Reserve the SQLite writer before reading its working head. This
        // also serializes distinct connections without a SELECT/INSERT race.
        await database.customStatement(
          'UPDATE local_heads SET last_candidate_seq=last_candidate_seq WHERE match_id=?',
          [binding.matchId],
        );
        if (beforeCommit != null) await beforeCommit!();
        final heads = await database
            .customSelect(
              'SELECT * FROM local_heads WHERE match_id=?',
              variables: [Variable(binding.matchId)],
            )
            .get();
        if (heads.length != 1) {
          throw const LocalCommandFailure('MATCH_NOT_OFFLINE_READY');
        }
        final head = heads.single.data;
        final snapshot =
            (await database
                    .customSelect(
                      'SELECT * FROM state_snapshots WHERE snapshot_id=?',
                      variables: [Variable(head['snapshot_id'] as String)],
                    )
                    .getSingle())
                .data;
        final anchor =
            (await database
                    .customSelect(
                      'SELECT * FROM accepted_anchors WHERE anchor_id=?',
                      variables: [Variable(head['anchor_id'] as String)],
                    )
                    .getSingle())
                .data;
        _checkSources(head, snapshot, anchor);
        final state = engine.validateState(
          jsonDecode(snapshot['state_json'] as String),
        );
        final normalized = _normalizeAction(action);
        final previous = await database
            .customSelect(
              'SELECT * FROM candidate_log WHERE event_id=?',
              variables: [Variable(action['event_id'] as String)],
            )
            .getSingleOrNull();
        if (previous != null) {
          final document = Map<String, Object?>.from(
            jsonDecode(previous.read<String>('document')) as Map,
          );
          final original = <String, Object?>{
            for (final key in normalized.keys) key: document[key],
          };
          if (previous.read<String>('match_id') != binding.matchId ||
              document['actor_id'] != database.actorId ||
              document['device_id'] != database.deviceId ||
              document['recovery_generation_at_creation'] !=
                  binding.generation ||
              document['writer_epoch'] != binding.writerEpoch ||
              document['manifest_id'] != binding.manifestId ||
              document['manifest_revision'] != binding.manifestRevision ||
              document['grant_id'] != binding.grantId ||
              LocalDatabase.encodeDocument(original) !=
                  LocalDatabase.encodeDocument(normalized)) {
            throw const LocalCommandFailure('IDEMPOTENCY_KEY_REUSED');
          }
          final storedSnapshot = await database
              .customSelect(
                'SELECT * FROM state_snapshots WHERE snapshot_id=?',
                variables: [Variable(action['event_id'] as String)],
              )
              .getSingleOrNull();
          final queued = await database
              .customSelect(
                'SELECT event_id FROM outbox WHERE event_id=?',
                variables: [Variable(action['event_id'] as String)],
              )
              .getSingleOrNull();
          final saved = storedSnapshot?.data;
          if (saved == null ||
              queued == null ||
              saved['origin'] != 'LOCAL' ||
              saved['match_id'] != binding.matchId ||
              saved['recovery_generation'] != binding.generation ||
              saved['writer_epoch'] != binding.writerEpoch ||
              saved['manifest_id'] != binding.manifestId ||
              saved['manifest_revision'] != binding.manifestRevision ||
              saved['grant_id'] != binding.grantId ||
              saved['ruleset_version'] != binding.rulesetVersion ||
              saved['engine_spec_version'] != engineSpecVersion ||
              saved['event_seq'] != previous.read<int>('event_seq') ||
              saved['match_revision'] !=
                  document['base_match_revision_at_creation'] ||
              previous.read<int>('event_seq') >
                  (head['last_candidate_seq'] as int) ||
              sha256
                      .convert(
                        utf8.encode(LocalDatabase.encodeDocument(document)),
                      )
                      .toString() !=
                  previous.read<String>('fingerprint')) {
            throw const LocalCommandFailure('RECOVERY_RECONCILIATION_REQUIRED');
          }
          engine.validateState(jsonDecode(saved['state_json'] as String));
          // Return the current head, not an obsolete command snapshot that
          // could roll a UI backwards after newer actions have committed.
          return _result(
            action,
            previous.read<int>('event_seq'),
            head,
            state,
            true,
          );
        }
        final headSeq = head['last_candidate_seq'] as int;
        final sealed = await database
            .customSelect(
              "SELECT 1 FROM candidate_log WHERE match_id=? AND recovery_generation_at_creation=? AND writer_epoch=? AND json_extract(document,'\$.event_type')='SUBMIT_RESULT' LIMIT 1",
              variables: [
                Variable(binding.matchId),
                Variable(binding.generation),
                Variable(binding.writerEpoch),
              ],
            )
            .get();
        if (sealed.isNotEmpty) throw const LocalCommandFailure('LOG_SEALED');
        if (action['event_type'] == 'SUBMIT_RESULT' &&
            (action['payload'] as Map)['confirmed_event_seq'] != headSeq) {
          throw const LocalCommandFailure('REVISION_CONFLICT');
        }
        final anchorSeq = anchor['event_seq'] as int;
        final suffix = await database
            .customSelect(
              'SELECT COUNT(*) AS n,MIN(event_seq) AS first,MAX(event_seq) AS last '
              'FROM candidate_log WHERE match_id=? AND recovery_generation_at_creation=? '
              'AND writer_epoch=? AND event_seq>?',
              variables: [
                Variable(binding.matchId),
                Variable(binding.generation),
                Variable(binding.writerEpoch),
                Variable(anchorSeq),
              ],
            )
            .getSingle();
        if (headSeq < anchorSeq ||
            suffix.read<int>('n') != headSeq - anchorSeq ||
            (headSeq > anchorSeq &&
                (suffix.read<int>('first') != anchorSeq + 1 ||
                    suffix.read<int>('last') != headSeq))) {
          throw const LocalCommandFailure('RECOVERY_RECONCILIATION_REQUIRED');
        }
        final repeated = await database
            .customSelect(
              'SELECT event_seq FROM candidate_log WHERE match_id=? '
              'AND recovery_generation_at_creation=? AND writer_epoch=? '
              'GROUP BY event_seq HAVING COUNT(*)>1 LIMIT 1',
              variables: [
                Variable(binding.matchId),
                Variable(binding.generation),
                Variable(binding.writerEpoch),
              ],
            )
            .get();
        if (repeated.isNotEmpty) {
          throw const LocalCommandFailure('RECOVERY_RECONCILIATION_REQUIRED');
        }
        if (headSeq >= 9007199254740991) {
          throw const LocalCommandFailure('VALIDATION_FAILED');
        }
        final frame = action['event_type'] == 'UNDO_APPLIED'
            ? await localUndoFrame(
                database,
                engine,
                binding.historyScope,
                headSeq,
              )
            : null;
        final transition = engine.apply(state, action, undoFrame: frame);
        if (transition.error != null)
          throw LocalCommandFailure(transition.error!);
        final seq = headSeq + 1;
        final candidate = <String, Object?>{
          ...normalized,
          'recovery_generation_at_creation': binding.generation,
          'match_id': binding.matchId,
          'manifest_id': binding.manifestId,
          'manifest_revision': binding.manifestRevision,
          'grant_id': binding.grantId,
          'event_seq': seq,
          'writer_epoch': binding.writerEpoch,
          'device_id': database.deviceId,
          'actor_id': database.actorId,
          'payload_version': '1',
          'base_match_revision_at_creation': anchor['match_revision'],
          'anchor_event_seq_at_creation': anchorSeq,
        };
        final fingerprint = sha256
            .convert(utf8.encode(LocalDatabase.encodeDocument(candidate)))
            .toString();
        await database.appendCandidate(candidate, fingerprint: fingerprint);
        await database.customStatement(
          'INSERT INTO state_snapshots(snapshot_id,match_id,recovery_generation,writer_epoch,'
          'event_seq,match_revision,manifest_id,manifest_revision,grant_id,ruleset_version,'
          'engine_spec_version,origin,state_json) VALUES(?,?,?,?,?,?,?,?,?,?,?,?,?)',
          [
            action['event_id'],
            binding.matchId,
            binding.generation,
            binding.writerEpoch,
            seq,
            anchor['match_revision'],
            binding.manifestId,
            binding.manifestRevision,
            binding.grantId,
            binding.rulesetVersion,
            engineSpecVersion,
            'LOCAL',
            LocalDatabase.encodeDocument(transition.state.toJson()),
          ],
        );
        await database.customStatement(
          'INSERT INTO outbox(event_id,status,attempt_count) VALUES(?,?,?)',
          [action['event_id'], 'PENDING', 0],
        );
        await database.customStatement(
          'UPDATE local_heads SET last_candidate_seq=?,snapshot_id=? WHERE match_id=?',
          [seq, action['event_id'], binding.matchId],
        );
        return _result(
          action,
          seq,
          {
            ...head,
            'last_candidate_seq': seq,
            'snapshot_id': action['event_id'],
          },
          transition.state,
          false,
        );
      });
    } on LocalCommandFailure {
      rethrow;
    } on ScoringError catch (error) {
      throw LocalCommandFailure(error.code);
    } catch (_) {
      // No success result escapes before the transaction commit Future resolves.
      // Do not expose raw DB messages/credentials to product UI.
      throw const LocalCommandFailure('LOCAL_SAVE_FAILED');
    }
  }

  void _checkSources(JsonMap head, JsonMap snapshot, JsonMap anchor) {
    final expected = <String, Object?>{
      'match_id': binding.matchId,
      'recovery_generation': binding.generation,
      'writer_epoch': binding.writerEpoch,
    };
    for (final row in [head, snapshot, anchor]) {
      if (expected.keys.any((key) => row[key] != expected[key])) {
        throw const LocalCommandFailure('OWNERSHIP_REVOKED');
      }
    }
    for (final row in [snapshot, anchor]) {
      if (row['manifest_id'] != binding.manifestId ||
          row['manifest_revision'] != binding.manifestRevision ||
          row['grant_id'] != binding.grantId ||
          row['ruleset_version'] != binding.rulesetVersion ||
          row['engine_spec_version'] != engineSpecVersion) {
        throw const LocalCommandFailure('UNSUPPORTED_VERSION');
      }
    }
    if (snapshot['event_seq'] != head['last_candidate_seq'] ||
        snapshot['match_revision'] != anchor['match_revision']) {
      throw const LocalCommandFailure('RECOVERY_RECONCILIATION_REQUIRED');
    }
  }

  LocalCommitResult _result(
    JsonMap action,
    int seq,
    JsonMap head,
    EngineState state,
    bool duplicate,
  ) => LocalCommitResult(
    eventId: action['event_id'] as String,
    eventSeq: seq,
    headEventSeq: head['last_candidate_seq'] as int,
    headSnapshotId: head['snapshot_id'] as String,
    state: state,
    duplicate: duplicate,
  );
}

JsonMap _normalizeAction(JsonMap action) {
  final payload = Map<String, Object?>.from(action['payload'] as Map);
  for (final key in ['started_at', 'ended_at']) {
    if (payload.containsKey(key)) payload[key] = _timestamp(payload[key]);
  }
  return {
    ...action,
    'payload': payload,
    'client_created_at': _timestamp(action['client_created_at']),
  };
}

// Pydantic contract-v1 UTC JSON uses Z, omits a zero fraction, and uses six
// fractional digits otherwise. Validate before DateTime can normalize overflow.
String _timestamp(Object? value) {
  if (value is! String ||
      !RegExp(
        r'^\d{4}-\d{2}-\d{2}T\d{2}:\d{2}:\d{2}(?:\.\d{1,6})?(?:Z|\+00:00)$',
      ).hasMatch(value)) {
    throw const LocalCommandFailure('VALIDATION_FAILED');
  }
  final dt = DateTime.tryParse(value);
  if (dt == null || dt.year < 1 || dt.year > 9999)
    throw const LocalCommandFailure('VALIDATION_FAILED');
  final base =
      '${dt.year.toString().padLeft(4, '0')}-${dt.month.toString().padLeft(2, '0')}-'
      '${dt.day.toString().padLeft(2, '0')}T${dt.hour.toString().padLeft(2, '0')}:'
      '${dt.minute.toString().padLeft(2, '0')}:${dt.second.toString().padLeft(2, '0')}';
  if (base != value.substring(0, 19))
    throw const LocalCommandFailure('VALIDATION_FAILED');
  final micros = dt.millisecond * 1000 + dt.microsecond;
  return '$base${micros == 0 ? '' : '.${micros.toString().padLeft(6, '0')}'}Z';
}
