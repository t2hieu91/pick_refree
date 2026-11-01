import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart';

import '../../scoring/scoring_engine.dart';
import 'local_command_writer.dart';
import 'local_database.dart';
import 'local_event_history.dart';

final class LocalRecoveryFailure implements Exception {
  const LocalRecoveryFailure(this.code);
  final String code;
  @override
  String toString() => 'LocalRecoveryFailure($code)';
}

/// Immutable result with the full state and all retained queue evidence.
/// Structural recovery does not grant permission to score or upload.
final class LocalRecoveryResult {
  LocalRecoveryResult._(JsonMap value)
    : _encoded = LocalDatabase.encodeDocument(value);
  final String _encoded;
  JsonMap toJson() => Map<String, Object?>.from(jsonDecode(_encoded) as Map);
}

final class LocalMatchRecovery {
  const LocalMatchRecovery(this.database, this.engine, this.binding);
  final LocalDatabase database;
  final ScoringEngine engine;
  final LocalCommandBinding binding;

  /// Without a repair ID this is read-only. An explicit fresh UUID permits an
  /// append-only replacement checkpoint; the broken snapshot remains evidence.
  Future<LocalRecoveryResult> restore({String? repairedSnapshotId}) async {
    if (repairedSnapshotId != null &&
        !RegExp(
          r'^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$',
        ).hasMatch(repairedSnapshotId)) {
      throw const LocalRecoveryFailure('VALIDATION_FAILED');
    }
    try {
      return await database.transaction(() async {
        if (repairedSnapshotId != null) {
          await database.customStatement(
            'UPDATE local_heads SET last_candidate_seq=last_candidate_seq WHERE match_id=?',
            [binding.matchId],
          );
        }
        final head = await _one('SELECT * FROM local_heads WHERE match_id=?', [
          Variable(binding.matchId),
        ]);
        if (head == null)
          throw const LocalRecoveryFailure('MATCH_NOT_OFFLINE_READY');
        _identity(head);
        final anchor = await _one(
          'SELECT * FROM accepted_anchors WHERE anchor_id=?',
          [Variable(head['anchor_id'] as String)],
        );
        if (anchor == null)
          throw const LocalRecoveryFailure('RECOVERY_RECONCILIATION_REQUIRED');
        _source(anchor);
        final accepted = await _accepted(anchor);
        var state = accepted.state;
        final queueRows = await database
            .customSelect(
              'SELECT c.*,q.status AS queue_status,q.attempt_count,q.next_attempt_at,'
              'q.last_error_code,q.accepted_recovery_generation AS queue_generation '
              'FROM candidate_log c JOIN outbox q ON q.event_id=c.event_id WHERE c.match_id=? '
              'ORDER BY c.recovery_generation_at_creation,c.writer_epoch,c.event_seq,c.event_id',
              variables: [Variable(binding.matchId)],
            )
            .get();
        final queue = {
          for (final row in queueRows) row.read<String>('event_id'): row.data,
        };
        final suffix = await database
            .customSelect(
              'SELECT * FROM candidate_log WHERE match_id=? AND recovery_generation_at_creation=? '
              'AND writer_epoch=? AND event_seq>? ORDER BY event_seq,event_id',
              variables: [
                Variable(binding.matchId),
                Variable(binding.generation),
                Variable(binding.writerEpoch),
                Variable(anchor['event_seq'] as int),
              ],
            )
            .get();
        var seq = anchor['event_seq'] as int;
        final activeIds = <String>{};
        for (final row in suffix) {
          final candidate = row.data;
          if (candidate['event_seq'] != seq + 1) {
            throw const LocalRecoveryFailure(
              'RECOVERY_RECONCILIATION_REQUIRED',
            );
          }
          final document = await _candidate(candidate, anchor, local: true);
          final eventId = candidate['event_id'] as String;
          final item = queue[eventId];
          if (item == null)
            throw const LocalRecoveryFailure('INCOMPLETE_LOCAL_COMMAND');
          if (item['queue_status'] == 'ACKED') {
            await _receipt(candidate, item['queue_generation'] as String?);
          }
          state = await _apply(state, document);
          activeIds.add(eventId);
          seq++;
        }
        if (seq != head['last_candidate_seq']) {
          throw const LocalRecoveryFailure('RECOVERY_RECONCILIATION_REQUIRED');
        }
        final checkpoint = await _one(
          'SELECT * FROM state_snapshots WHERE snapshot_id=?',
          [Variable(head['snapshot_id'] as String)],
        );
        var materialized = _matches(
          checkpoint,
          state,
          seq,
          anchor['match_revision'] as int,
        );
        final rebuilt = !materialized;
        var snapshotId = head['snapshot_id'] as String;
        if (!materialized && repairedSnapshotId != null) {
          await database.customStatement(
            'INSERT INTO state_snapshots(snapshot_id,match_id,recovery_generation,writer_epoch,'
            'event_seq,match_revision,manifest_id,manifest_revision,grant_id,ruleset_version,'
            'engine_spec_version,origin,state_json) VALUES(?,?,?,?,?,?,?,?,?,?,?,?,?)',
            [
              repairedSnapshotId,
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
              LocalDatabase.encodeDocument(state.toJson()),
            ],
          );
          await database.customStatement(
            'UPDATE local_heads SET snapshot_id=? WHERE match_id=?',
            [repairedSnapshotId, binding.matchId],
          );
          snapshotId = repairedSnapshotId;
          materialized = true;
        }
        final evidence = <JsonMap>[];
        final pending = <JsonMap>[];
        final activePending = <JsonMap>[];
        var requiresReconciliation = false;
        for (final item in queue.values) {
          final view = <String, Object?>{
            'event_id': item['event_id'],
            'event_seq': item['event_seq'],
            'recovery_generation_at_creation':
                item['recovery_generation_at_creation'],
            'writer_epoch': item['writer_epoch'],
            'status': item['queue_status'],
            'attempt_count': item['attempt_count'],
            'next_attempt_at': item['next_attempt_at'],
            'last_error_code': item['last_error_code'],
            'accepted_recovery_generation': item['queue_generation'],
            'fingerprint': item['fingerprint'],
            'document': jsonDecode(item['document'] as String),
          };
          evidence.add(view);
          if (item['queue_status'] != 'ACKED') {
            pending.add(view);
            if (activeIds.contains(item['event_id'])) activePending.add(view);
            if (!activeIds.contains(item['event_id']) ||
                item['queue_status'] == 'CONFLICT') {
              requiresReconciliation = true;
            }
          }
        }
        return LocalRecoveryResult._({
          'state': state.toJson(),
          'head_event_seq': seq,
          'head_snapshot_id': snapshotId,
          'anchor_id': head['anchor_id'],
          'anchor_event_seq': anchor['event_seq'],
          'match_revision': anchor['match_revision'],
          'replayed_suffix_count': suffix.length,
          'snapshot_rebuilt': rebuilt,
          'accepted_snapshot_rebuilt': accepted.rebuilt,
          'persisted_head_matches': materialized,
          'requires_reconciliation': requiresReconciliation,
          'pending': pending,
          'active_pending': activePending,
          'queue_evidence': evidence,
        });
      });
    } on LocalRecoveryFailure {
      rethrow;
    } on ScoringError catch (error) {
      throw LocalRecoveryFailure(error.code);
    } catch (_) {
      throw const LocalRecoveryFailure('LOCAL_RECOVERY_FAILED');
    }
  }

  Future<JsonMap?> _one(String sql, List<Variable> variables) async =>
      (await database.customSelect(sql, variables: variables).getSingleOrNull())
          ?.data;

  void _identity(JsonMap row) {
    if (row['match_id'] != binding.matchId ||
        row['recovery_generation'] != binding.generation ||
        row['writer_epoch'] != binding.writerEpoch) {
      throw const LocalRecoveryFailure('OWNERSHIP_REVOKED');
    }
  }

  bool _compatible(JsonMap row) =>
      row['match_id'] == binding.matchId &&
      row['recovery_generation'] == binding.generation &&
      row['writer_epoch'] == binding.writerEpoch &&
      row['manifest_id'] == binding.manifestId &&
      row['manifest_revision'] == binding.manifestRevision &&
      row['grant_id'] == binding.grantId &&
      row['ruleset_version'] == binding.rulesetVersion &&
      row['engine_spec_version'] == engineSpecVersion;

  void _source(JsonMap row) {
    _identity(row);
    if (!_compatible(row))
      throw const LocalRecoveryFailure('UNSUPPORTED_VERSION');
  }

  EngineState? _checkpoint(JsonMap? row, JsonMap anchor) {
    if (row == null ||
        !_compatible(row) ||
        row['origin'] != 'ACCEPTED' ||
        row['event_seq'] != anchor['event_seq'] ||
        row['match_revision'] != anchor['match_revision'])
      return null;
    try {
      return engine.validateState(jsonDecode(row['state_json'] as String));
    } on ScoringError {
      return null;
    }
  }

  Future<({EngineState state, bool rebuilt})> _accepted(JsonMap anchor) async {
    final current = await _one(
      'SELECT * FROM state_snapshots WHERE snapshot_id=?',
      [Variable(anchor['snapshot_id'] as String)],
    );
    final direct = _checkpoint(current, anchor);
    if (direct != null) return (state: direct, rebuilt: false);
    final older = await database
        .customSelect(
          'SELECT * FROM accepted_anchors WHERE match_id=? AND recovery_generation=? AND writer_epoch=? '
          'AND event_seq<? AND match_revision<=? ORDER BY event_seq DESC,match_revision DESC,anchor_id',
          variables: [
            Variable(binding.matchId),
            Variable(binding.generation),
            Variable(binding.writerEpoch),
            Variable(anchor['event_seq'] as int),
            Variable(anchor['match_revision'] as int),
          ],
        )
        .get();
    for (final row in older) {
      final base = row.data;
      if (!_compatible(base)) continue;
      final snapshot = await _one(
        'SELECT * FROM state_snapshots WHERE snapshot_id=?',
        [Variable(base['snapshot_id'] as String)],
      );
      final initial = _checkpoint(snapshot, base);
      if (initial == null) continue;
      for (final peerRow in older) {
        final peer = peerRow.data;
        if (peer['anchor_id'] == base['anchor_id'] ||
            !_compatible(peer) ||
            peer['event_seq'] != base['event_seq'] ||
            peer['match_revision'] != base['match_revision'])
          continue;
        final peerSnapshot = await _one(
          'SELECT * FROM state_snapshots WHERE snapshot_id=?',
          [Variable(peer['snapshot_id'] as String)],
        );
        final peerState = _checkpoint(peerSnapshot, peer);
        if (peerState != null &&
            LocalDatabase.encodeDocument(peerState.toJson()) !=
                LocalDatabase.encodeDocument(initial.toJson())) {
          throw const LocalRecoveryFailure('RECOVERY_RECONCILIATION_REQUIRED');
        }
      }
      // Once a valid earlier checkpoint is selected, a missing/ambiguous receipt
      // or invalid history blocks recovery; do not skip an integrity failure.
      var state = initial;
      var seq = base['event_seq'] as int;
      var revision = base['match_revision'] as int;
      final receipts = await database
          .customSelect(
            'SELECT * FROM accepted_receipts WHERE match_id=? AND accepted_recovery_generation=? '
            'AND event_seq>? AND event_seq<=? ORDER BY event_seq,event_id',
            variables: [
              Variable(binding.matchId),
              Variable(binding.generation),
              Variable(seq),
              Variable(anchor['event_seq'] as int),
            ],
          )
          .get();
      for (final receipt in receipts) {
        if (receipt.read<int>('event_seq') != seq + 1 ||
            receipt.read<int>('accepted_match_revision') < revision ||
            receipt.read<int>('accepted_match_revision') <=
                (base['match_revision'] as int) ||
            receipt.read<int>('accepted_match_revision') >
                (anchor['match_revision'] as int)) {
          throw const LocalRecoveryFailure('RECOVERY_RECONCILIATION_REQUIRED');
        }
        final candidate = await _one(
          'SELECT * FROM candidate_log WHERE event_id=?',
          [Variable(receipt.read<String>('event_id'))],
        );
        if (candidate == null)
          throw const LocalRecoveryFailure('INCOMPLETE_ACCEPTED_HISTORY');
        final document = await _candidate(candidate, anchor, local: false);
        await _receipt(candidate, binding.generation);
        state = await _apply(state, document);
        seq++;
        revision = receipt.read<int>('accepted_match_revision');
      }
      if (seq != anchor['event_seq'] || revision != anchor['match_revision']) {
        throw const LocalRecoveryFailure('INCOMPLETE_ACCEPTED_HISTORY');
      }
      return (state: state, rebuilt: true);
    }
    throw const LocalRecoveryFailure('NO_VALID_ACCEPTED_CHECKPOINT');
  }

  Future<JsonMap> _candidate(
    JsonMap row,
    JsonMap anchor, {
    required bool local,
  }) async {
    final document = Map<String, Object?>.from(
      jsonDecode(row['document'] as String) as Map,
    );
    const fields = [
      'event_id',
      'match_id',
      'recovery_generation_at_creation',
      'writer_epoch',
      'manifest_id',
      'manifest_revision',
      'grant_id',
      'event_seq',
      'actor_id',
      'device_id',
      'base_match_revision_at_creation',
      'anchor_event_seq_at_creation',
    ];
    if (fields.any((key) => row[key] != document[key]) ||
        document['payload_version'] != '1' ||
        document['match_id'] != binding.matchId ||
        document['recovery_generation_at_creation'] != binding.generation ||
        document['writer_epoch'] != binding.writerEpoch ||
        document['manifest_id'] != binding.manifestId ||
        document['manifest_revision'] != binding.manifestRevision ||
        document['grant_id'] != binding.grantId ||
        (local &&
            (document['actor_id'] != database.actorId ||
                document['device_id'] != database.deviceId)) ||
        sha256
                .convert(utf8.encode(LocalDatabase.encodeDocument(document)))
                .toString() !=
            row['fingerprint']) {
      throw const LocalRecoveryFailure('EVENT_ID_PAYLOAD_MISMATCH');
    }
    final creationSeq = row['anchor_event_seq_at_creation'] as int;
    final creationRevision = row['base_match_revision_at_creation'] as int;
    if (creationSeq >= (row['event_seq'] as int) ||
        creationSeq > (anchor['event_seq'] as int) ||
        creationRevision > (anchor['match_revision'] as int)) {
      throw const LocalRecoveryFailure('RECOVERY_RECONCILIATION_REQUIRED');
    }
    final origins = await database
        .customSelect(
          'SELECT * FROM accepted_anchors WHERE match_id=? AND event_seq=? AND match_revision=?',
          variables: [
            Variable(binding.matchId),
            Variable(creationSeq),
            Variable(creationRevision),
          ],
        )
        .get();
    if (!origins.any((origin) => _compatible(origin.data))) {
      throw const LocalRecoveryFailure('INCOMPLETE_ACCEPTED_HISTORY');
    }
    return document;
  }

  Future<void> _receipt(JsonMap candidate, String? generation) async {
    if (generation != binding.generation)
      throw const LocalRecoveryFailure('RECOVERY_RECONCILIATION_REQUIRED');
    final receipt = await _one(
      'SELECT * FROM accepted_receipts WHERE accepted_recovery_generation=? AND event_id=?',
      [Variable(binding.generation), Variable(candidate['event_id'] as String)],
    );
    if (receipt == null ||
        receipt['match_id'] != binding.matchId ||
        receipt['event_seq'] != candidate['event_seq'] ||
        receipt['fingerprint'] != candidate['fingerprint'] ||
        receipt['writer_epoch_at_acceptance'] != binding.writerEpoch ||
        (receipt['accepted_match_revision'] as int) <
            (candidate['base_match_revision_at_creation'] as int)) {
      throw const LocalRecoveryFailure('INVALID_ACCEPTED_RECEIPT');
    }
  }

  Future<EngineState> _apply(EngineState state, JsonMap document) async {
    if (document['event_type'] == 'SUBMIT_RESULT' &&
        (document['payload'] as Map)['confirmed_event_seq'] !=
            (document['event_seq'] as int) - 1) {
      throw const LocalRecoveryFailure('REVISION_CONFLICT');
    }
    final frame = document['event_type'] == 'UNDO_APPLIED'
        ? await localUndoFrame(
            database,
            engine,
            binding.historyScope,
            (document['event_seq'] as int) - 1,
          )
        : null;
    final result = engine.apply(state, {
      for (final key in [
        'event_id',
        'event_type',
        'payload',
        'client_created_at',
      ])
        key: document[key],
    }, undoFrame: frame);
    if (result.error != null) throw LocalRecoveryFailure(result.error!);
    return result.state;
  }

  bool _matches(JsonMap? snapshot, EngineState state, int seq, int revision) {
    if (snapshot == null ||
        !_compatible(snapshot) ||
        snapshot['event_seq'] != seq ||
        snapshot['match_revision'] != revision)
      return false;
    try {
      final saved = engine.validateState(
        jsonDecode(snapshot['state_json'] as String),
      );
      return LocalDatabase.encodeDocument(saved.toJson()) ==
          LocalDatabase.encodeDocument(state.toJson());
    } on ScoringError {
      return false;
    }
  }
}
