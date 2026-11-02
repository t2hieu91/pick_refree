import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

import '../data/local/local_command_writer.dart';
import '../data/local/local_event_history.dart';
import '../data/local/local_database.dart';
import '../data/local/local_match_recovery.dart';
import '../data/remote/upload_transport.dart';
import '../scoring/scoring_engine.dart';
import 'mobile_session.dart';
import 'sync_worker.dart';

String newId() {
  final r = Random.secure();
  final b = List.generate(16, (_) => r.nextInt(256));
  b[6] = b[6] & 15 | 64;
  b[8] = b[8] & 63 | 128;
  final h = b.map((v) => v.toRadixString(16).padLeft(2, '0')).join();
  return '${h.substring(0, 8)}-${h.substring(8, 12)}-${h.substring(12, 16)}-${h.substring(16, 20)}-${h.substring(20)}';
}

/// T28 onboarding owns no second scoring database. Cache versions and uncertain
/// commands are append-only in T20's store; T21/T22/T25 own the active stream.
final class PreparationStore {
  PreparationStore(this.session, this.db);
  final MobileSession session;
  final LocalDatabase db;

  /// Explicit evidence export includes ACKED history, not only pending outbox.
  /// It never rewrites the old generation, queue, receipts, or local anchor.
  Future<String> exportRecoveryEvidence(String id) async {
    await pauseWorkers();
    final bundle = await db.transaction(() async {
      final head =
          (await db
                  .customSelect(
                    'SELECT a.* FROM local_heads h JOIN accepted_anchors a ON a.anchor_id=h.anchor_id WHERE h.match_id=?',
                    variables: [Variable(id)],
                  )
                  .getSingle())
              .data;
      final generation = head['recovery_generation'];
      final candidates = await db
          .customSelect(
            'SELECT document FROM candidate_log WHERE match_id=? AND recovery_generation_at_creation=? ORDER BY event_seq,event_id',
            variables: [Variable(id), Variable(generation as String)],
          )
          .get();
      final receipts = await db
          .customSelect(
            'SELECT document FROM accepted_receipts WHERE match_id=? AND accepted_recovery_generation=? ORDER BY event_seq,event_id',
            variables: [Variable(id), Variable(generation)],
          )
          .get();
      return <String, Object?>{
        'source_device_id': db.deviceId,
        'source_actor_id': db.actorId,
        'reported_head': {
          'match_id': id,
          'recovery_generation': generation,
          'writer_epoch': head['writer_epoch'],
          'event_seq': head['event_seq'],
          'match_revision': head['match_revision'],
        },
        'candidates': candidates
            .map((r) => jsonDecode(r.read<String>('document')))
            .toList(),
        'receipts': receipts
            .map((r) => jsonDecode(r.read<String>('document')))
            .toList(),
      };
    });
    final candidates = bundle['candidates'] as List;
    final receipts = bundle['receipts'] as List;
    final length = max(candidates.length, receipts.length);
    final chunks = <JsonMap>[];
    for (var offset = 0; offset < max(1, length); offset += 128) {
      final body = <String, Object?>{
        ...bundle,
        'candidates': candidates.skip(offset).take(128).toList(),
        'receipts': receipts.skip(offset).take(128).toList(),
      };
      // A repeat export of unchanged evidence keeps the command ID.
      final bytes = sha256
          .convert(utf8.encode(jsonEncode(body)))
          .bytes
          .toList()
          .sublist(0, 16);
      bytes[6] = bytes[6] & 15 | 64;
      bytes[8] = bytes[8] & 63 | 128;
      final hex = bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
      body['command_id'] =
          '${hex.substring(0, 8)}-${hex.substring(8, 12)}-${hex.substring(12, 16)}-${hex.substring(16, 20)}-${hex.substring(20)}';
      chunks.add(body);
    }
    return jsonEncode(chunks);
  }

  final workers = <String, SyncWorker>{};
  final progress = <String, SyncProgress>{};
  void Function()? onProgress;
  bool closed = false;
  Timer? _presenceTimer;
  Future<void>? _presenceWork;
  String? presenceFailure;
  static const _devPresence =
      !kReleaseMode && bool.fromEnvironment('M4_DEV_PRESENCE');

  static Future<PreparationStore> open(MobileSession session) async {
    final root = await getApplicationSupportDirectory();
    final origin = sha256
        .convert(utf8.encode(session.origin!.origin))
        .toString();
    final dir = Directory(
      '${root.path}/matches/$origin/${session.actorId}/${session.deviceId}',
    );
    await dir.create(recursive: true);
    return PreparationStore(
      session,
      await LocalDatabase.open(
        file: File('${dir.path}/matches.sqlite'),
        actorId: session.actorId!,
        deviceId: session.deviceId!,
      ),
    );
  }

  Future<void> close() async {
    closed = true;
    await pauseWorkers();
    await db.close();
  }

  Future<void> pauseWorkers() async {
    _presenceTimer?.cancel();
    _presenceTimer = null;
    await _presenceWork;
    for (final worker in workers.values) {
      await worker.close();
    }
    workers.clear();
  }

  SyncWorker worker(String id, JsonMap p) => workers.putIfAbsent(id, () {
    final w = SyncWorker(
      db,
      MobileUploadTransport(
        baseUri: session.origin!,
        deviceId: db.deviceId,
        accessToken: session.uploadToken,
      ),
      engine(p),
      binding(p),
    );
    w.changes.listen((value) {
      progress[id] = value;
      onProgress?.call();
    });
    return w;
  });

  Future<void> resumeWorkers() async {
    if (closed) return;
    for (final c in await list()) {
      if (c['package'] == null ||
          c['initial_request'] != null ||
          _handoverFrozen(c) ||
          (c['pending_command'] is Map &&
              {
                'court_move',
                'handover_prepare',
                'handover_accept',
              }.contains(object(c['pending_command'])['operation'])))
        continue;
      final p = object(c['package']);
      if (p['full_state'] != null)
        worker(object(p['head'])['match_id'] as String, p).start();
    }
    if (_devPresence && !closed && _presenceTimer == null) {
      _presenceTimer = Timer.periodic(
        const Duration(seconds: 5),
        (_) => _sendPresence(),
      );
      _sendPresence();
    }
  }

  void _sendPresence() {
    if (closed || _presenceWork != null) return;
    final work = _heartbeat();
    _presenceWork = work;
    unawaited(work.whenComplete(() => _presenceWork = null));
  }

  Future<void> _heartbeat() async {
    try {
      for (final c in await list()) {
        if (closed || _presenceTimer == null) return;
        if (c['package'] == null || c['initial_request'] != null) continue;
        final p = object(c['package']), grant = object(p['grant']);
        if (grant['capability'] != 'EXECUTE_MATCH') continue;
        requireGrant(p, execute: true);
        final h = object(p['head']);
        await session.request(
          'POST',
          '/api/v1/matches/${h['match_id']}/presence',
          body: {
            'recovery_generation': h['recovery_generation'],
            'grant_id': grant['id'],
            'writer_epoch': h['writer_epoch'],
          },
        );
      }
      presenceFailure = null;
    } on MobileApiFailure catch (error) {
      presenceFailure = error.code;
    } on SocketException {
      presenceFailure = 'NETWORK_UNAVAILABLE';
    } on TimeoutException {
      presenceFailure = 'NETWORK_UNAVAILABLE';
    } on HttpException {
      presenceFailure = 'NETWORK_UNAVAILABLE';
    } finally {
      // Contact is best effort: never acknowledge outbox events, renew a grant,
      // or change the last accepted score when the network is unavailable.
      if (!closed) onProgress?.call();
    }
  }

  Future<JsonMap?> cached(String id) async {
    final row = await db
        .customSelect(
          'SELECT document FROM match_cache WHERE match_id=? ORDER BY cache_revision DESC LIMIT 1',
          variables: [Variable(id)],
        )
        .getSingleOrNull();
    return row == null
        ? null
        : object(jsonDecode(row.read<String>('document')));
  }

  Future<void> save(String id, JsonMap document) => db.transaction(() async {
    final previous = await cached(id);
    final next = {...?previous, ...document};
    final assignment = object(next['assignment'] ?? next['incoming_handover']);
    await db.customStatement(
      'INSERT INTO match_cache(match_id,cache_revision,tournament_id,division_id,document) '
      'SELECT ?,coalesce(max(cache_revision),0)+1,?,?,? FROM match_cache WHERE match_id=?',
      [
        id,
        assignment['tournament_id'],
        assignment['division_id'],
        LocalDatabase.encodeDocument(next),
        id,
      ],
    );
  });

  Future<List<JsonMap>> list() async =>
      (await db
              .customSelect(
                'SELECT c.document,s.state_json AS local_state FROM match_cache c '
                'JOIN (SELECT match_id,max(cache_revision) AS r FROM match_cache GROUP BY match_id) v '
                'ON c.match_id=v.match_id AND c.cache_revision=v.r '
                'LEFT JOIN local_heads h ON h.match_id=c.match_id '
                'LEFT JOIN state_snapshots s ON s.snapshot_id=h.snapshot_id ORDER BY c.rowid',
              )
              .get())
          .map(
            (r) => <String, Object?>{
              ...object(jsonDecode(r.read<String>('document'))),
              if (r.readNullable<String>('local_state') case final String state)
                'local_state': object(jsonDecode(state)),
            },
          )
          .where((c) => c['assignment'] is Map)
          .toList();

  Future<void> refreshAssignments() async {
    await refreshIncomingHandovers();
    final scopes = (session.view!['grants'] as List)
        .map((g) => object(g)['tournament_id'] as String)
        .toSet();
    scopes.addAll(
      (await incomingHandovers()).map((r) => r['tournament_id'] as String),
    );
    for (final scope in scopes) {
      String? after;
      while (true) {
        final rows = await session.request(
          'GET',
          '/api/v1/tournaments/$scope/my-assignments?limit=100${after == null ? '' : '&after=$after'}',
        ) as List;
        for (final raw in rows) {
          final a = object(raw), id = object(raw)['match_id'] as String;
          await save(id, {'assignment': a});
          if (a['status'] != 'CANCELLED') {
            final presentation = await session.request(
              'GET',
              '/api/v1/matches/$id/preparation',
            );
            await save(id, {'presentation': presentation});
          }
        }
        if (rows.length < 100) break;
        after = object(rows.last)['id'] as String;
      }
    }
  }

  Future<void> accept(String id) async {
    final a = object((await cached(id))!['assignment']);
    final result = await command(
      id,
      'accept',
      '/api/v1/tournaments/${a['tournament_id']}/assignments/${a['id']}/transition',
      {
        'expected_revision': a['row_revision'],
        'status': 'ACCEPTED',
        'reason': 'Referee accepts assigned match',
      },
    );
    await save(id, {'assignment': result});
  }

  Future<JsonMap> command(
    String id,
    String operation,
    String path,
    JsonMap body,
  ) async {
    final existing = (await cached(id))!['pending_command'];
    final pending = existing == null
        ? <String, Object?>{
            'operation': operation,
            'path': path,
            'body': {'command_id': newId(), ...body},
          }
        : object(existing);
    if (pending['operation'] != operation)
      throw const MobileApiFailure('PENDING_COMMAND');
    // Persist the original UUID,revision,payload before network I/O.
    await save(id, {'pending_command': pending});
    final response = object(
      await session.request(
        'POST',
        pending['path'] as String,
        body: object(pending['body']),
      ),
    );
    await save(id, {'pending_command': null});
    return response;
  }

  Future<void> checkout(String id) async {
    final cachedMatch = (await cached(id))!;
    JsonMap package;
    if (cachedMatch['pending_command'] != null) {
      package = await command(id, 'checkout', '', {});
    } else if (cachedMatch['package'] != null) {
      package = object(
        await session.request('GET', '/api/v1/matches/$id/offline-package'),
      );
    } else {
      // Recover a lost checkout response without issuing a second checkout.
      try {
        package = object(
          await session.request('GET', '/api/v1/matches/$id/offline-package'),
        );
      } on MobileApiFailure catch (e) {
        if (!{'FORBIDDEN', 'MATCH_NOT_OFFLINE_READY'}.contains(e.code)) rethrow;
        final preview = object(
          await session.request('GET', '/api/v1/matches/$id/offline-preview'),
        );
        package = await command(
          id,
          'checkout',
          '/api/v1/matches/$id/offline-package',
          {
            'expected_revision': preview['match_revision'],
            'source_fingerprint': preview['source_fingerprint'],
            'reason': 'Referee downloads assigned match',
          },
        );
      }
    }
    validatePackage(id, package);
    await save(id, {'package': package});
    if (package['full_state'] != null) await install(id, package);
  }

  JsonMap source(JsonMap package) =>
      object(object(package['manifest'])['frozen_input']);
  ScoringEngine engine(JsonMap package) =>
      ScoringEngine(ScoringContext.fromJson(source(package)['context']));
  LocalCommandBinding binding(JsonMap package) {
    final grant = object(package['grant']);
    return LocalCommandBinding(
      matchId: grant['match_id'] as String,
      generation: grant['recovery_generation'] as String,
      writerEpoch: grant['writer_epoch'] as int,
      manifestId: grant['manifest_id'] as String,
      manifestRevision: grant['manifest_revision'] as int,
      grantId: grant['id'] as String,
      rulesetVersion: source(package)['ruleset_version'] as String,
    );
  }

  void validatePackage(String id, JsonMap p) {
    final g = object(p['grant']), h = object(p['head']);
    if (p['contract_version'] != '1' || p['state_version'] != '2')
      throw const MobileApiFailure('UNSUPPORTED_VERSION');
    if (g['match_id'] != id ||
        h['match_id'] != id ||
        g['actor_id'] != db.actorId ||
        g['device_id'] != db.deviceId ||
        g['recovery_generation'] != h['recovery_generation'] ||
        g['writer_epoch'] != h['writer_epoch']) {
      throw const MobileApiFailure('OWNERSHIP_REVOKED');
    }
    engine(p);
    if (source(p)['presentation'] == null)
      throw const MobileApiFailure('MATCH_NOT_OFFLINE_READY');
  }

  void requireGrant(JsonMap p, {bool execute = false}) {
    validatePackage(object(p['head'])['match_id'] as String, p);
    final grant = object(p['grant']);
    final now = DateTime.now().toUtc();
    if (grant['revoked_at'] != null ||
        now.isBefore(DateTime.parse(grant['issued_at'] as String)) ||
        !now.isBefore(DateTime.parse(grant['expires_at'] as String)) ||
        (execute && grant['capability'] != 'EXECUTE_MATCH'))
      throw const MobileApiFailure('OWNERSHIP_REVOKED');
  }

  /// First setup has no server state yet. Persist its candidate,outbox,snapshot
  /// and exact request atomically,without inventing an accepted state/anchor.
  Future<void> saveSetup(
    String id,
    JsonMap setup,
    JsonMap confirmations,
  ) async {
    final cachedMatch = (await cached(id))!;
    if (cachedMatch['initial_request'] != null)
      throw const MobileApiFailure('PENDING_COMMAND');
    final p = object(cachedMatch['package']);
    requireGrant(p);
    if (p['full_state'] != null)
      throw const MobileApiFailure('INVALID_TRANSITION');
    final state = engine(p).ready(setup),
        g = object(p['grant']),
        h = object(p['head']);
    final b = binding(p), event = newId();
    final stamp =
        DateTime.now().toUtc().toIso8601String().split('.').first + 'Z';
    final candidate = <String, Object?>{
      'event_id': event,
      'event_type': 'GAME_SETUP_RECORDED',
      'payload': {'setup': setup},
      'client_created_at': stamp,
      'payload_version': '1',
      'recovery_generation_at_creation': b.generation,
      'match_id': id,
      'manifest_id': b.manifestId,
      'manifest_revision': b.manifestRevision,
      'grant_id': b.grantId,
      'writer_epoch': b.writerEpoch,
      'actor_id': db.actorId,
      'device_id': db.deviceId,
      'event_seq': (h['event_seq'] as int) + 1,
      'base_match_revision_at_creation': h['match_revision'],
      'anchor_event_seq_at_creation': h['event_seq'],
    };
    final fingerprint = sha256
        .convert(utf8.encode(LocalDatabase.encodeDocument(candidate)))
        .toString();
    final request = <String, Object?>{
      'request_id': newId(),
      'contract_version': '1',
      'recovery_generation': b.generation,
      'match_id': id,
      'manifest_id': b.manifestId,
      'manifest_revision': b.manifestRevision,
      'grant_id': g['id'],
      'writer_epoch': b.writerEpoch,
      'device_id': db.deviceId,
      'base_match_revision': h['match_revision'],
      'anchor_event_seq': h['event_seq'],
      'anchor_receipt_or_snapshot_id': p['snapshot_id'],
      'candidates': [candidate],
    };
    await db.transaction(() async {
      await db.customStatement(
        'INSERT OR IGNORE INTO local_matches(match_id) VALUES(?)',
        [id],
      );
      await db.appendCandidate(candidate, fingerprint: fingerprint);
      await snapshot(
        event,
        id,
        p,
        state,
        candidate['event_seq'] as int,
        h['match_revision'] as int,
        'LOCAL',
      );
      await db.customStatement(
        'INSERT INTO outbox(event_id,status,attempt_count) VALUES(?,?,0)',
        [event, 'PENDING'],
      );
      await db.customStatement(
        'INSERT INTO upload_attempts(request_id,match_id,document) VALUES(?,?,?)',
        [
          request['request_id'],
          id,
          LocalDatabase.encodeDocument({
            'kind': 'REQUEST',
            'request_id': request['request_id'],
            'body': request,
          }),
        ],
      );
      await save(id, {
        'initial_request': request,
        'confirmations': confirmations,
        'draft': setup,
      });
    });
  }

  Future<void> syncInitial(String id) async {
    final c = (await cached(id))!, request = object(c['initial_request']);
    final p = object(c['package']);
    final transport = MobileUploadTransport(
      baseUri: session.origin!,
      deviceId: db.deviceId,
      accessToken: session.uploadToken,
    );
    final reply = await transport.upload(id, request);
    if (reply.status != 200)
      throw MobileApiFailure(reply.document['code'] as String? ?? 'HTTP_ERROR');
    final response = reply.document;
    if (!{'ACCEPTED', 'DUPLICATE'}.contains(response['processing_status']) ||
        response['error'] != null) {
      throw MobileApiFailure(
        response['error'] is Map
            ? object(response['error'])['code'] as String
            : 'RECOVERY_RECONCILIATION_REQUIRED',
      );
    }
    final receipts = response['accepted_receipts'] as List;
    if (receipts.length != 1)
      throw const MobileApiFailure('RECOVERY_RECONCILIATION_REQUIRED');
    final r = object(receipts.single),
        candidate = object((request['candidates'] as List).single);
    final expected = sha256
        .convert(utf8.encode(LocalDatabase.encodeDocument(candidate)))
        .toString();
    if (r['event_id'] != candidate['event_id'] ||
        r['fingerprint'] != expected ||
        r['match_id'] != id ||
        r['event_seq'] != candidate['event_seq'] ||
        r['accepted_recovery_generation'] != request['recovery_generation'] ||
        r['writer_epoch_at_acceptance'] != request['writer_epoch'])
      throw const MobileApiFailure('RECOVERY_RECONCILIATION_REQUIRED');
    final current = object(
      await session.request('GET', '/api/v1/matches/$id/offline-package'),
    );
    validatePackage(id, current);
    final currentHead = object(current['head']);
    final ready = engine(p).ready(object(candidate['payload'])['setup']);
    if (currentHead['event_seq'] != r['event_seq'] ||
        currentHead['match_revision'] != r['accepted_match_revision'] ||
        LocalDatabase.encodeDocument(ready.toJson()) !=
            LocalDatabase.encodeDocument(object(current['full_state']))) {
      throw const MobileApiFailure('RECOVERY_RECONCILIATION_REQUIRED');
    }
    await db.transaction(() async {
      await db.customStatement(
        'INSERT INTO accepted_receipts(event_id,accepted_recovery_generation,match_id,event_seq,writer_epoch_at_acceptance,accepted_match_revision,fingerprint,document) VALUES(?,?,?,?,?,?,?,?)',
        [
          r['event_id'],
          r['accepted_recovery_generation'],
          id,
          r['event_seq'],
          r['writer_epoch_at_acceptance'],
          r['accepted_match_revision'],
          r['fingerprint'],
          LocalDatabase.encodeDocument(r),
        ],
      );
      await db.customStatement(
        "UPDATE outbox SET status='ACKED',accepted_recovery_generation=? WHERE event_id=?",
        [r['accepted_recovery_generation'], r['event_id']],
      );
      await db.customStatement(
        'INSERT INTO upload_attempts(request_id,match_id,document) VALUES(?,?,?)',
        [
          newId(),
          id,
          LocalDatabase.encodeDocument({
            'kind': 'DONE',
            'request_id': request['request_id'],
            'body': response,
          }),
        ],
      );
      await install(id, current);
      await save(id, {'package': current, 'initial_request': null});
    });
  }

  Future<void> snapshot(
    String snapshotId,
    String id,
    JsonMap p,
    EngineState state,
    int seq,
    int revision,
    String origin,
  ) async {
    final b = binding(p);
    await db.customStatement(
      'INSERT INTO state_snapshots(snapshot_id,match_id,recovery_generation,writer_epoch,event_seq,match_revision,manifest_id,manifest_revision,grant_id,ruleset_version,engine_spec_version,origin,state_json) VALUES(?,?,?,?,?,?,?,?,?,?,?,?,?)',
      [
        snapshotId,
        id,
        b.generation,
        b.writerEpoch,
        seq,
        revision,
        b.manifestId,
        b.manifestRevision,
        b.grantId,
        b.rulesetVersion,
        engineSpecVersion,
        origin,
        LocalDatabase.encodeDocument(state.toJson()),
      ],
    );
  }

  Future<void> install(String id, JsonMap p) => db.transaction(() async {
    validatePackage(id, p);
    final currentHead = await db
        .customSelect(
          'SELECT * FROM local_heads WHERE match_id=?',
          variables: [Variable(id)],
        )
        .getSingleOrNull();
    final h = object(p['head']), b = binding(p);
    if (currentHead != null) {
      if (currentHead.read<String>('recovery_generation') != b.generation)
        throw const MobileApiFailure('RECOVERY_RECONCILIATION_REQUIRED');
      if (currentHead.read<int>('writer_epoch') == b.writerEpoch)
        return; // Never overwrite a working stream.
      final pending = await db
          .customSelect(
            "SELECT 1 FROM outbox q JOIN candidate_log c ON c.event_id=q.event_id WHERE c.match_id=? AND q.status<>'ACKED'",
            variables: [Variable(id)],
          )
          .get();
      if (pending.isNotEmpty) throw const MobileApiFailure('PENDING_COMMAND');
    }
    final full = engine(p).validateState(p['full_state']);
    final sid = newId();
    await db.customStatement(
      'INSERT OR IGNORE INTO local_matches(match_id) VALUES(?)',
      [id],
    );
    await snapshot(
      sid,
      id,
      p,
      full,
      h['event_seq'] as int,
      h['match_revision'] as int,
      'ACCEPTED',
    );
    await db.customStatement(
      'INSERT INTO accepted_anchors(snapshot_id,anchor_id,match_id,recovery_generation,writer_epoch,event_seq,match_revision,manifest_id,manifest_revision,grant_id,ruleset_version,engine_spec_version,document) VALUES(?,?,?,?,?,?,?,?,?,?,?,?,?)',
      [
        sid,
        p['snapshot_id'],
        id,
        b.generation,
        b.writerEpoch,
        h['event_seq'],
        h['match_revision'],
        b.manifestId,
        b.manifestRevision,
        b.grantId,
        b.rulesetVersion,
        engineSpecVersion,
        LocalDatabase.encodeDocument({
          'anchor_receipt_or_snapshot_id': p['snapshot_id'],
          'head': h,
        }),
      ],
    );
    await db.customStatement(
      'INSERT INTO local_heads(match_id,recovery_generation,writer_epoch,last_candidate_seq,snapshot_id,anchor_id) VALUES(?,?,?,?,?,?) ON CONFLICT(match_id) DO UPDATE SET recovery_generation=excluded.recovery_generation,writer_epoch=excluded.writer_epoch,last_candidate_seq=excluded.last_candidate_seq,snapshot_id=excluded.snapshot_id,anchor_id=excluded.anchor_id',
      [id, b.generation, b.writerEpoch, h['event_seq'], sid, p['snapshot_id']],
    );
  });

  Future<void> acquire(String id) async {
    await workers.remove(id)?.close();
    final c = (await cached(id))!, p = object(c['package']);
    final g = object(p['grant']), h = object(p['head']);
    final pending = await db
        .customSelect(
          "SELECT 1 FROM outbox q JOIN candidate_log c ON c.event_id=q.event_id WHERE c.match_id=? AND q.status<>'ACKED'",
          variables: [Variable(id)],
        )
        .get();
    if (pending.isNotEmpty || c['initial_request'] != null)
      throw const MobileApiFailure('PENDING_COMMAND');
    final court = source(p)['planned_court_id'];
    if (court == null) throw const MobileApiFailure('MATCH_NOT_OFFLINE_READY');
    final next = await command(
      id,
      'acquire',
      '/api/v1/matches/$id/execution:acquire',
      {
        'expected_revision': h['match_revision'],
        'reason': 'Referee confirms physical court and prepared players',
        'recovery_generation': h['recovery_generation'],
        'manifest_id': g['manifest_id'],
        'manifest_revision': g['manifest_revision'],
        'grant_id': g['id'],
        'writer_epoch': g['writer_epoch'],
        'anchor_event_seq': h['event_seq'],
        'pending_count': 0,
        'court_id': court,
      },
    );
    await install(id, next);
    await save(id, {'package': next});
    progress.remove(id);
    worker(id, next).start();
  }

  Future<JsonMap> restoreState(String id) async {
    final p = object((await cached(id))!['package']);
    return (await LocalMatchRecovery(
      db,
      engine(p),
      binding(p),
    ).restore()).toJson();
  }

  Future<SyncProgress> synchronize(String id) async {
    final c = (await cached(id))!;
    if (c['initial_request'] != null) await syncInitial(id);
    final p = object((await cached(id))!['package']);
    final w = worker(id, p);
    await session.token();
    await w.resumeAfterAuthentication();
    final result = await w.runOnce();
    w.start();
    return result;
  }

  Future<void> start(String id) async {
    final p = object((await cached(id))!['package']);
    requireGrant(p, execute: true);
    final restored = await restoreState(id);
    if (restored['requires_reconciliation'] == true ||
        restored['persisted_head_matches'] != true) {
      throw const MobileApiFailure('RECOVERY_RECONCILIATION_REQUIRED');
    }
    final state = object(restored['state']);
    final setup = object(object(state['execution'])['game_setup']);
    await LocalCommandWriter(db, engine(p), binding(p)).dispatch({
      'event_id': newId(),
      'event_type': 'GAME_STARTED',
      'payload': {'setup': setup},
      'client_created_at': DateTime.now().toUtc().toIso8601String(),
    });
    worker(id, p).start();
    worker(id, p).notifyCommitted();
  }

  Future<String?> undoTarget(String id) async {
    final c = (await cached(id))!;
    if (c['package'] == null || _handoverFrozen(c)) return null;
    final p = object(c['package']);
    final row = await db
        .customSelect(
          'SELECT last_candidate_seq FROM local_heads WHERE match_id=?',
          variables: [Variable(id)],
        )
        .getSingleOrNull();
    if (row == null) return null;
    final frame = await localUndoFrame(
      db,
      engine(p),
      binding(p).historyScope,
      row.read<int>('last_candidate_seq'),
    );
    return frame?.eventId;
  }

  Future<LocalCommitResult> commitMatchAction(String id, JsonMap action) async {
    final p = object((await cached(id))!['package']);
    requireGrant(p, execute: true);
    final current = progress[id];
    if (current != null &&
        {'CONFLICT', 'STORAGE_ERROR'}.contains(current.status)) {
      throw MobileApiFailure(
        current.code ?? 'RECOVERY_RECONCILIATION_REQUIRED',
      );
    }
    final result = await LocalCommandWriter(
      db,
      engine(p),
      binding(p),
      beforeCommit: () async {
        final intent = (await cached(id))?['pending_command'];
        if ((intent is Map &&
                {
                  'court_move',
                  'handover_prepare',
                  'handover_accept',
                }.contains(object(intent)['operation'])) ||
            _handoverFrozen((await cached(id))!)) {
          throw const MobileApiFailure('PENDING_COMMAND');
        }
      },
    ).dispatch(action);
    worker(id, p).start();
    worker(id, p).notifyCommitted();
    return result;
  }

  static bool _handoverFrozen(JsonMap c) =>
      c['handover_block'] is Map &&
      object(c['handover_block'])['status'] != 'CANCELLED';

  Future<bool> handoverBlocked(String id) async =>
      _handoverFrozen((await cached(id))!);

  Future<List<JsonMap>> incomingHandovers() async {
    final rows = await db
        .customSelect(
          'SELECT c.document FROM match_cache c JOIN '
          '(SELECT match_id,max(cache_revision) r FROM match_cache GROUP BY match_id) v '
          'ON v.match_id=c.match_id AND v.r=c.cache_revision',
        )
        .get();
    return rows
        .map((r) => object(jsonDecode(r.read<String>('document'))))
        .where((c) => c['incoming_handover'] is Map)
        .map(
          (c) => <String, Object?>{
            ...object(c['incoming_handover']),
            'local_pending_accept':
                c['pending_command'] is Map &&
                object(c['pending_command'])['operation'] ==
                    'handover_accept' &&
                object(object(c['pending_command'])['body'])['request_id'] ==
                    object(c['incoming_handover'])['id'],
          },
        )
        .where(
          (r) =>
              r['target_actor_id'] == db.actorId &&
              !(r['owner_actor_id'] == db.actorId &&
                  r['owner_device_id'] == db.deviceId) &&
              (r['target_device_id'] == null ||
                  r['target_device_id'] == db.deviceId),
        )
        .toList();
  }

  Future<void> refreshIncomingHandovers() async {
    for (final route in ['incoming', 'forced-incoming']) {
      String? after;
      for (;;) {
        final rows = await session.request(
          'GET',
          '/api/v1/normal-handovers/$route?limit=200${after == null ? '' : '&after=$after'}',
        ) as List;
        for (final raw in rows) {
          final request = object(raw);
          final previous = await cached(request['match_id'] as String);
          final intent = previous?['pending_command'];
          if (intent is Map &&
              object(intent)['operation'] == 'handover_accept' &&
              object(object(intent)['body'])['request_id'] != request['id'])
            continue;
          final old = previous?['incoming_handover'];
          if (old is Map &&
              DateTime.parse(object(old)['requested_at'] as String)
                  .isAfter(DateTime.parse(request['requested_at'] as String)))
            continue;
          await save(request['match_id'] as String, {
            'incoming_handover': request,
          });
        }
        if (rows.length < 200) break;
        final next = object(rows.last)['id'] as String;
        if (next == after) throw const MobileApiFailure('VALIDATION_FAILED');
        after = next;
      }
    }
  }

  String handoverRoute(JsonMap request) =>
      request['handover_kind'] == 'CORRECTION'
      ? 'corrections'
      : request['handover_kind'] == 'FORCED'
      ? 'forced-handovers'
      : 'handovers';

  Future<JsonMap> handoverDetails(String id, JsonMap request) async =>
      request['handover_kind'] == 'CORRECTION'
      ? object(
          await session.request(
            'GET',
            '/api/v1/matches/$id/corrections/${request['id']}',
          ),
        )
      : request;

  Future<JsonMap?> outgoingHandover(String id) async {
    final c = (await cached(id))!;
    final forced = await session.request(
      'GET',
      '/api/v1/matches/$id/forced-handovers',
    ) as List;
    final epoch = c['package'] is Map
        ? object(object(c['package'])['grant'])['writer_epoch'] as int
        : 0;
    for (final raw in forced) {
      final r = object(raw);
      if (r['owner_actor_id'] == db.actorId &&
          r['owner_device_id'] == db.deviceId &&
          (r['writer_epoch'] as int) >= epoch) {
        await workers.remove(id)?.close();
        await save(id, {
          'handover_block': {'request_id': r['id'], 'status': 'FORCED_REVIEW'},
        });
        return r;
      }
    }
    final block = c['handover_block'];
    if (block is Map && object(block)['status'] != 'CANCELLED') {
      return handoverDetails(
        id,
        object(
          await session.request(
            'GET',
            '/api/v1/matches/$id/handovers/${object(block)['request_id']}',
          ),
        ),
      );
    }
    final rows =
        await session.request('GET', '/api/v1/matches/$id/handovers') as List;
    final pending = rows
        .map(object)
        .where(
          (r) =>
              r['owner_actor_id'] == db.actorId &&
              r['owner_device_id'] == db.deviceId &&
              {'REQUESTED', 'PREPARED', 'APPROVED'}.contains(r['status']),
        );
    return pending.isEmpty ? null : handoverDetails(id, pending.first);
  }

  Future<void> prepareHandover(String id, JsonMap request) async {
    if (request['owner_actor_id'] != db.actorId ||
        request['owner_device_id'] != db.deviceId) {
      throw const MobileApiFailure('FORBIDDEN');
    }
    final current = object(
      await session.request(
        'GET',
        '/api/v1/matches/$id/${handoverRoute(request)}/${request['id']}',
      ),
    );
    if (current['status'] == 'COMPLETED') {
      await workers.remove(id)?.close();
      await save(id, {
        'handover_block': {'request_id': request['id'], 'status': 'COMPLETED'},
        'pending_command': null,
      });
      return;
    }
    if (current['status'] == 'CANCELLED') {
      final p = object(
        await session.request('GET', '/api/v1/matches/$id/offline-package'),
      );
      requireGrant(p, execute: true);
      await db.transaction(() async {
        final h = await db
            .customSelect(
              'SELECT a.* FROM local_heads h JOIN accepted_anchors a ON a.anchor_id=h.anchor_id WHERE h.match_id=?',
              variables: [Variable(id)],
            )
            .getSingle();
        final pending = await db
            .customSelect(
              "SELECT 1 FROM outbox q JOIN candidate_log c ON c.event_id=q.event_id WHERE c.match_id=? AND q.status<>'ACKED'",
              variables: [Variable(id)],
            )
            .get();
        if (pending.isNotEmpty ||
            h.read<int>('writer_epoch') != object(p['head'])['writer_epoch'] ||
            h.read<int>('event_seq') != object(p['head'])['event_seq'] ||
            h.read<int>('match_revision') !=
                object(p['head'])['match_revision']) {
          throw const MobileApiFailure('RECOVERY_RECONCILIATION_REQUIRED');
        }
        await save(id, {
          'package': p,
          'handover_block': {
            'request_id': request['id'],
            'status': 'CANCELLED',
          },
          'pending_command': null,
        });
      });
      worker(id, p).start();
      return;
    }
    var intent = (await cached(id))!['pending_command'];
    if (intent != null && object(intent)['operation'] != 'handover_prepare')
      throw const MobileApiFailure('PENDING_COMMAND');
    if (intent is Map &&
        object(object(intent)['body'])['request_id'] != request['id'])
      throw const MobileApiFailure('PENDING_COMMAND');
    if (intent == null && current['status'] == 'PREPARED') {
      await workers.remove(id)?.close();
      await save(id, {
        'handover_block': {'request_id': request['id'], 'status': 'PREPARED'},
      });
      return;
    }
    if (intent == null) {
      // Persist freeze under the same SQLite writer lock used by command dispatch.
      await db.transaction(() async {
        await db.customStatement(
          'UPDATE local_heads SET last_candidate_seq=last_candidate_seq WHERE match_id=?',
          [id],
        );
        if ((await cached(id))!['pending_command'] != null)
          throw const MobileApiFailure('PENDING_COMMAND');
        await save(id, {
          'handover_block': {'request_id': request['id'], 'status': 'FREEZING'},
        });
      });
      final synced = await synchronize(id);
      if (synced.status != 'SYNCED')
        throw MobileApiFailure(synced.code ?? synced.status);
      await workers.remove(id)?.close();
      final p = object(
        await session.request('GET', '/api/v1/matches/$id/offline-package'),
      );
      requireGrant(p, execute: true);
      final h = object(p['head']), g = object(p['grant']);
      intent = {
        'operation': 'handover_prepare',
        'path':
            '/api/v1/matches/$id/${handoverRoute(request)}/${request['id']}/prepare',
        'body': {
          'command_id': newId(),
          'request_id': request['id'],
          'expected_revision': h['match_revision'],
          'reason': 'Current owner voluntarily freezes and confirms fully synchronized normal handover',
          'recovery_generation': h['recovery_generation'],
          'manifest_id': g['manifest_id'],
          'manifest_revision': g['manifest_revision'],
          'grant_id': g['id'],
          'writer_epoch': g['writer_epoch'],
          'anchor_event_seq': h['event_seq'],
          'snapshot_id': p['snapshot_id'],
          'pending_count': 0,
          'handover_confirmed': true,
        },
      };
      await db.transaction(() async {
        await db.customStatement(
          'UPDATE local_heads SET last_candidate_seq=last_candidate_seq WHERE match_id=?',
          [id],
        );
        final a = await db
            .customSelect(
              'SELECT a.*,h.last_candidate_seq FROM local_heads h JOIN accepted_anchors a ON a.anchor_id=h.anchor_id WHERE h.match_id=?',
              variables: [Variable(id)],
            )
            .getSingle();
        final queued = await db
            .customSelect(
              "SELECT 1 FROM outbox q JOIN candidate_log c ON c.event_id=q.event_id WHERE c.match_id=? AND q.status<>'ACKED'",
              variables: [Variable(id)],
            )
            .get();
        if (queued.isNotEmpty ||
            a.read<int>('last_candidate_seq') != h['event_seq'] ||
            a.read<int>('event_seq') != h['event_seq'] ||
            a.read<int>('match_revision') != h['match_revision'] ||
            a.read<String>('grant_id') != g['id'] ||
            a.read<int>('writer_epoch') != h['writer_epoch'] ||
            a.read<String>('recovery_generation') != h['recovery_generation']) {
          throw const MobileApiFailure('PENDING_COMMAND');
        }
        await save(id, {'pending_command': intent});
      });
    }
    await workers.remove(id)?.close();
    final frozen = object(intent);
    await session.request(
      'POST',
      frozen['path'] as String,
      body: object(frozen['body']),
    );
    await save(id, {
      'handover_block': {'request_id': request['id'], 'status': 'PREPARED'},
    });
  }

  Future<void> acceptHandover(JsonMap request) async {
    final id = request['match_id'] as String;
    final correction = request['handover_kind'] == 'CORRECTION';
    if (request['target_actor_id'] != db.actorId ||
        (correction
            ? request['owner_actor_id'] != db.actorId ||
                  request['owner_device_id'] != db.deviceId
            : request['owner_actor_id'] == db.actorId &&
                  request['owner_device_id'] == db.deviceId)) {
      throw const MobileApiFailure('FORBIDDEN');
    }
    await workers.remove(id)?.close();
    var c = (await cached(id)) ?? <String, Object?>{};
    var intent = c['pending_command'];
    if (correction &&
        intent is Map &&
        object(intent)['operation'] == 'handover_prepare') {
      final preparedIntent = object(intent),
          body = object(preparedIntent['body']);
      final approved = object(
        await session.request(
          'GET',
          '/api/v1/matches/$id/corrections/${request['id']}',
        ),
      );
      final head = object(approved['prepared_head']);
      if (approved['status'] != 'APPROVED' ||
          approved['stale'] == true ||
          body['request_id'] != approved['id'] ||
          body['snapshot_id'] != approved['snapshot_id']) {
        throw const MobileApiFailure('REVISION_CONFLICT');
      }
      await db.transaction(() async {
        await db.customStatement(
          'UPDATE local_heads SET last_candidate_seq=last_candidate_seq WHERE match_id=?',
          [id],
        );
        final anchor = await db
            .customSelect(
              'SELECT a.*,h.last_candidate_seq FROM local_heads h JOIN accepted_anchors a ON a.anchor_id=h.anchor_id WHERE h.match_id=?',
              variables: [Variable(id)],
            )
            .getSingle();
        final pending = await db
            .customSelect(
              "SELECT 1 FROM outbox q JOIN candidate_log c ON c.event_id=q.event_id WHERE c.match_id=? AND q.status<>'ACKED'",
              variables: [Variable(id)],
            )
            .get();
        final saved = object((await cached(id))!['pending_command']);
        if (saved['operation'] != 'handover_prepare' ||
            object(saved['body'])['command_id'] != body['command_id'] ||
            pending.isNotEmpty ||
            anchor.read<String>('grant_id') != body['grant_id'] ||
            anchor.read<int>('writer_epoch') != head['writer_epoch'] ||
            anchor.read<int>('event_seq') != head['event_seq'] ||
            anchor.read<int>('last_candidate_seq') != head['event_seq'] ||
            anchor.read<int>('match_revision') != head['match_revision'])
          throw const MobileApiFailure('RECOVERY_RECONCILIATION_REQUIRED');
        await save(id, {
          'pending_command': null,
          'incoming_handover': approved,
        });
      });
      intent = null;
      request = approved;
    }
    if (intent != null && object(intent)['operation'] != 'handover_accept')
      throw const MobileApiFailure('PENDING_COMMAND');
    if (intent is Map &&
        object(object(intent)['body'])['request_id'] != request['id'])
      throw const MobileApiFailure('PENDING_COMMAND');
    if (intent == null) {
      if (request['status'] != (correction ? 'APPROVED' : 'PREPARED') ||
          request['stale'] == true ||
          request['prepared_head'] == null) {
        throw const MobileApiFailure('MATCH_NOT_OFFLINE_READY');
      }
      intent = {
        'operation': 'handover_accept',
        'path':
            '/api/v1/matches/$id/${handoverRoute(request)}/${request['id']}/accept',
        'body': {
          'command_id': newId(),
          'request_id': request['id'],
          'expected_revision': request['request_revision'],
          'reason': 'Recipient voluntarily accepts synchronized normal handover on this authenticated Mobile device',
          'recovery_generation': object(
            request['prepared_head'],
          )['recovery_generation'],
          'expected_match_revision': object(
            request['prepared_head'],
          )['match_revision'],
          'snapshot_id': request['snapshot_id'],
          'pending_count': 0,
          'acceptance_confirmed': true,
          if (request['handover_kind'] == 'FORCED' || correction)
            'physical_resources_confirmed': true,
        },
      };
      await db.transaction(() async {
        await db.customStatement(
          'UPDATE local_heads SET last_candidate_seq=last_candidate_seq WHERE match_id=?',
          [id],
        );
        final queued = await db
            .customSelect(
              "SELECT 1 FROM outbox q JOIN candidate_log c ON c.event_id=q.event_id WHERE c.match_id=? AND q.status<>'ACKED'",
              variables: [Variable(id)],
            )
            .get();
        c = (await cached(id)) ?? <String, Object?>{};
        if (queued.isNotEmpty ||
            c['initial_request'] != null ||
            c['pending_command'] != null)
          throw const MobileApiFailure('PENDING_COMMAND');
        await save(id, {
          'incoming_handover': request,
          'pending_command': intent,
        });
      });
    }
    final frozen = object(intent);
    final next = object(
      await session.request(
        'POST',
        frozen['path'] as String,
        body: object(frozen['body']),
      ),
    );
    requireGrant(next, execute: true);
    final assignment = object(
      await session.request(
        'GET',
        '/api/v1/tournaments/${request['tournament_id']}/assignments/${source(next)['assignment_id']}',
      ),
    );
    final current = object(
      await session.request(
        'GET',
        '/api/v1/matches/$id/${handoverRoute(request)}/${request['id']}',
      ),
    );
    await db.transaction(() async {
      await install(id, next);
      await save(id, {
        'package': next,
        'assignment': assignment,
        'incoming_handover': current,
        'presentation': source(next)['presentation'],
        'pending_command': null,
        'handover_block': null,
      });
    });
    progress.remove(id);
    worker(id, next).start();
  }

  Future<List<JsonMap>> courtMoves(String id) async {
    final result = await session.request(
      'GET',
      '/api/v1/matches/$id/court-moves',
    );
    if (result is! List) throw const MobileApiFailure('VALIDATION_FAILED');
    return result.map(object).toList();
  }

  Future<String?> pendingCourtMove(String id) async {
    final pending = (await cached(id))?['pending_command'];
    return pending is Map && object(pending)['operation'] == 'court_move'
        ? object(pending)['request_id'] as String?
        : null;
  }

  Future<void> confirmCourtMove(String id, JsonMap request) async {
    var cachedMatch = (await cached(id))!;
    var intent = cachedMatch['pending_command'];
    if (intent != null && object(intent)['operation'] != 'court_move') {
      throw const MobileApiFailure('PENDING_COMMAND');
    }
    if (intent == null) {
      final result = await synchronize(id);
      if (result.status != 'SYNCED')
        throw MobileApiFailure(result.code ?? result.status);
    }
    await workers.remove(id)?.close();
    try {
      if (intent == null) {
        final current = object(
          await session.request('GET', '/api/v1/matches/$id/offline-package'),
        );
        validatePackage(id, current);
        requireGrant(current, execute: true);
        final h = object(current['head']), g = object(current['grant']);
        if (request['writer_epoch'] != g['writer_epoch'] ||
            request['stale'] == true ||
            request['status'] != 'WAITING') {
          throw const MobileApiFailure('OWNERSHIP_REVOKED');
        }
        intent = <String, Object?>{
          'operation': 'court_move',
          'request_id': request['id'],
          'path': '/api/v1/matches/$id/court-moves/${request['id']}/confirm',
          'body': {
            'command_id': newId(),
            'request_id': request['id'],
            'expected_revision': h['match_revision'],
            'reason': 'Current referee confirms synchronized physical court relocation',
            'recovery_generation': h['recovery_generation'],
            'manifest_id': g['manifest_id'],
            'manifest_revision': g['manifest_revision'],
            'grant_id': g['id'],
            'writer_epoch': g['writer_epoch'],
            'anchor_event_seq': h['event_seq'],
            'snapshot_id': current['snapshot_id'],
            'pending_count': 0,
            'physical_move_confirmed': true,
          },
        };
        await db.transaction(() async {
          await db.customStatement(
            'UPDATE local_heads SET last_candidate_seq=last_candidate_seq WHERE match_id=?',
            [id],
          );
          final queued = await db
              .customSelect(
                "SELECT 1 FROM outbox q JOIN candidate_log c ON c.event_id=q.event_id WHERE c.match_id=? AND q.status<>'ACKED' LIMIT 1",
                variables: [Variable(id)],
              )
              .get();
          final row = await db
              .customSelect(
                'SELECT a.*,h.last_candidate_seq FROM accepted_anchors a JOIN local_heads h ON h.anchor_id=a.anchor_id WHERE h.match_id=?',
                variables: [Variable(id)],
              )
              .getSingle();
          cachedMatch = (await cached(id))!;
          if (queued.isNotEmpty ||
              cachedMatch['initial_request'] != null ||
              cachedMatch['pending_command'] != null ||
              row.read<int>('event_seq') != h['event_seq'] ||
              row.read<int>('last_candidate_seq') != h['event_seq'] ||
              row.read<int>('match_revision') != h['match_revision'] ||
              row.read<int>('writer_epoch') != h['writer_epoch'] ||
              row.read<String>('recovery_generation') !=
                  h['recovery_generation'] ||
              row.read<String>('grant_id') != g['id']) {
            throw const MobileApiFailure('PENDING_COMMAND');
          }
          await save(id, {'pending_command': intent});
        });
      }
      final frozen = object(intent);
      final next = object(
        await session.request(
          'POST',
          frozen['path'] as String,
          body: object(frozen['body']),
        ),
      );
      validatePackage(id, next);
      requireGrant(next, execute: true);
      // The original request remains durable until both the new anchor and cache
      // commit. Lost ACK/crash retries that exact command; old queue is retained.
      await db.transaction(() async {
        await install(id, next);
        await save(id, {'package': next, 'pending_command': null});
      });
      progress.remove(id);
    } finally {
      final latest = (await cached(id))!;
      if (latest['pending_command'] == null &&
          latest['package'] != null &&
          !closed) {
        worker(id, object(latest['package'])).start();
      }
    }
  }
}
