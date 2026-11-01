import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart';

import '../../scoring/scoring_engine.dart';
import 'local_database.dart';

/// Resolve only immutable local history in this grant/epoch. Imported snapshots
/// are a boundary: missing old device history never grants cross-epoch Undo.
Future<UndoFrame?> localUndoFrame(
  LocalDatabase db,
  ScoringEngine engine,
  JsonMap scope,
  int throughSeq,
) async {
  final rows = await db
      .customSelect(
        'SELECT document,fingerprint,event_seq FROM candidate_log WHERE match_id=? '
        'AND recovery_generation_at_creation=? AND writer_epoch=? AND grant_id=? '
        'AND event_seq<=? ORDER BY event_seq DESC,event_id',
        variables: [
          Variable(scope['match_id'] as String),
          Variable(scope['recovery_generation'] as String),
          Variable(scope['writer_epoch'] as int),
          Variable(scope['grant_id'] as String),
          Variable(throughSeq),
        ],
      )
      .get();
  final removed = <String>{};
  var expected = throughSeq;
  for (final row in rows) {
    if (row.read<int>('event_seq') != expected--)
      throw const ScoringError('RECOVERY_RECONCILIATION_REQUIRED');
    final document = Map<String, Object?>.from(
      jsonDecode(row.read<String>('document')) as Map,
    );
    if (sha256
                .convert(utf8.encode(LocalDatabase.encodeDocument(document)))
                .toString() !=
            row.read<String>('fingerprint') ||
        document['actor_id'] != db.actorId ||
        document['device_id'] != db.deviceId ||
        document['manifest_id'] != scope['manifest_id'] ||
        document['manifest_revision'] != scope['manifest_revision']) {
      throw const ScoringError('RECOVERY_RECONCILIATION_REQUIRED');
    }
    final type = document['event_type'];
    if (type == 'UNDO_APPLIED') {
      final target = (document['payload'] as Map)['target_event_id'] as String;
      if (!removed.add(target))
        throw const ScoringError('RECOVERY_RECONCILIATION_REQUIRED');
      continue;
    }
    if (type == 'REPLAY_RECORDED') continue;
    if (type != 'RALLY_WON') return null;
    if (removed.contains(document['event_id'])) continue;
    const fields = [
      'match_id',
      'recovery_generation',
      'writer_epoch',
      'grant_id',
      'manifest_id',
      'manifest_revision',
      'ruleset_version',
      'engine_spec_version',
    ];
    final where = fields.map((f) => '$f=?').join(' AND ');
    List<Variable> params() => fields
        .map(
          (f) => scope[f] is int
              ? Variable(scope[f] as int)
              : Variable(scope[f] as String),
        )
        .toList();
    final after = await db
        .customSelect(
          'SELECT * FROM state_snapshots WHERE $where AND snapshot_id=? AND event_seq=? AND origin=\'LOCAL\'',
          variables: [
            ...params(),
            Variable(document['event_id'] as String),
            Variable(row.read<int>('event_seq')),
          ],
        )
        .getSingleOrNull();
    final before = await db
        .customSelect(
          'SELECT * FROM state_snapshots WHERE $where AND event_seq=? '
          'ORDER BY CASE origin WHEN \'ACCEPTED\' THEN 0 ELSE 1 END,match_revision DESC LIMIT 1',
          variables: [...params(), Variable(row.read<int>('event_seq') - 1)],
        )
        .getSingleOrNull();
    if (after == null || before == null)
      throw const ScoringError('RECOVERY_RECONCILIATION_REQUIRED');
    return UndoFrame(
      document['event_id'] as String,
      engine.validateState(jsonDecode(before.read<String>('state_json'))),
      engine.validateState(jsonDecode(after.read<String>('state_json'))),
    );
  }
  return null;
}
