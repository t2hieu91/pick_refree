import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:drift/drift.dart';

import '../data/local/local_command_writer.dart';
import '../data/local/local_database.dart';
import '../data/local/local_event_history.dart';
import '../data/remote/upload_transport.dart';
import '../scoring/scoring_engine.dart';

final class SyncFailure implements Exception {
  const SyncFailure(this.code);
  final String code;
  @override
  String toString() => 'SyncFailure($code)';
}

final class SyncProgress {
  const SyncProgress(this.matchId, this.status, {this.code});
  final String matchId, status;
  final String? code;
  JsonMap toJson() => {'match_id': matchId, 'status': status, 'code': code};
}

String _id() {
  final random = Random.secure();
  final bytes = List<int>.generate(16, (_) => random.nextInt(256));
  bytes[6] = bytes[6] & 15 | 64;
  bytes[8] = bytes[8] & 63 | 128;
  final hex = bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
  return '${hex.substring(0, 8)}-${hex.substring(8, 12)}-'
      '${hex.substring(12, 16)}-${hex.substring(16, 20)}-${hex.substring(20)}';
}

/// Foreground application worker. SQLite owns requests, receipts and queue state.
/// Session/UI lifecycle supplies start/stop and authentication-resumed signals.
final class SyncWorker {
  SyncWorker(
    this.database,
    this.transport,
    this.engine,
    this.binding, {
    DateTime Function()? now,
  }) : now = now ?? (() => DateTime.now().toUtc()) {
    if (!RegExp(
      r'^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$',
    ).hasMatch(binding.matchId)) {
      throw ArgumentError('A UUIDv4 match scope is required');
    }
  }

  final LocalDatabase database;
  final UploadTransport transport;
  final ScoringEngine engine;
  final LocalCommandBinding binding;
  final DateTime Function() now;
  static final _running = <String, Future<SyncProgress>>{};
  final _changes = StreamController<SyncProgress>.broadcast();
  Stream<SyncProgress> get changes => _changes.stream;
  Timer? _timer;
  bool _closed = false;
  bool _needsReconnectCheck = true;
  String? _idleConflict;
  bool _authPaused = false;

  void start() {
    if (_closed) throw StateError('Worker closed');
    _timer ??= Timer.periodic(const Duration(seconds: 2), (_) => _wake());
    _wake();
  }

  void notifyConnectivityRestored() {
    _needsReconnectCheck = true;
    _wake();
  }

  void notifyCommitted() => _wake();
  void _wake() {
    if (!_closed)
      unawaited(runOnce().then((_) {}, onError: (Object _, StackTrace __) {}));
  }

  Future<void> resumeAfterAuthentication() async {
    _authPaused = false;
    _needsReconnectCheck = true;
    await database.customStatement(
      "UPDATE outbox SET next_attempt_at=NULL,last_error_code=NULL WHERE event_id IN "
      "(SELECT event_id FROM candidate_log WHERE match_id=?) AND last_error_code='AUTH_REQUIRED'",
      [binding.matchId],
    );
    _wake();
  }

  Future<void> close() async {
    _closed = true;
    _timer?.cancel();
    final running = _running[_key];
    if (running != null) await running;
    await _changes.close();
  }

  String get _key => '${database.file.absolute.path}:${binding.matchId}';
  Future<SyncProgress> runOnce() {
    if (_closed) return Future.error(StateError('Worker closed'));
    final existing = _running[_key];
    if (existing != null) return existing;
    final result = _run().onError((Object _, StackTrace __) {
      _timer?.cancel();
      _timer = null;
      return _progress('STORAGE_ERROR', 'LOCAL_WRITE_FAILED');
    });
    _running[_key] = result;
    unawaited(
      result.then<void>(
        (_) {
          _running.remove(_key);
        },
        onError: (Object _, StackTrace __) {
          _running.remove(_key);
        },
      ),
    );
    return result;
  }

  SyncProgress _progress(String status, [String? code]) {
    final result = SyncProgress(binding.matchId, status, code: code);
    if (!_changes.isClosed) _changes.add(result);
    return result;
  }

  Future<SyncProgress> _run() async {
    final file = await File(
      '${database.file.path}.upload-${binding.matchId}.lock',
    ).open(mode: FileMode.append);
    var locked = false;
    try {
      try {
        await file.lock(FileLock.exclusive);
        locked = true;
      } on FileSystemException {
        return _progress('BUSY');
      }
      final request = await _prepare();
      if (request == null) {
        final idle = await _idleStatus();
        if (idle.status == 'IDLE' && _needsReconnectCheck) {
          final official = await transport.package(binding.matchId);
          if (official.status == 401) return await _pause('AUTH_REQUIRED');
          if (official.status != 200)
            return await _httpFailure(official.status);
          await _checkOfficial(official.document);
          final current = official.document['head'] as Map;
          final anchor = await _one(
            'SELECT a.*,h.last_candidate_seq FROM accepted_anchors a JOIN local_heads h ON h.anchor_id=a.anchor_id WHERE h.match_id=?',
            [binding.matchId],
          );
          if (anchor['last_candidate_seq'] != current['event_seq'] ||
              anchor['event_seq'] != current['event_seq'] ||
              anchor['match_revision'] != current['match_revision']) {
            throw const SyncFailure('REVISION_CONFLICT');
          }
          _needsReconnectCheck = false;
          return _progress('SYNCED');
        }
        return idle;
      }
      // Official reconnect read is evidence,never an instruction to overwrite
      // pending history or use a revision from an error as a new anchor.
      final official = await transport.package(binding.matchId);
      if (official.status == 401) return await _pause('AUTH_REQUIRED');
      if (official.status != 200) return await _httpFailure(official.status);
      await _checkOfficial(official.document);
      _needsReconnectCheck = false;
      final response = await transport.upload(binding.matchId, request);
      if (response.status == 401) return await _pause('AUTH_REQUIRED');
      if (response.status != 200) return await _httpFailure(response.status);
      final status = await _receive(request, response.document);
      if (status == 'CONFLICT')
        _idleConflict = 'RECOVERY_RECONCILIATION_REQUIRED';
      return _progress(status);
    } on SocketException {
      return await _retry();
    } on TimeoutException {
      return await _retry();
    } on HttpException {
      return await _retry();
    } on FormatException {
      return await _conflict('VALIDATION_FAILED');
    } on TypeError {
      return await _conflict('VALIDATION_FAILED');
    } on ScoringError catch (error) {
      return await _conflict(error.code);
    } on SyncFailure catch (error) {
      return await _conflict(error.code);
    } catch (_) {
      // Failed durable writes never become ACK. Pause the automatic pump so a
      // full/corrupt/locked store is surfaced instead of silently retried forever.
      _timer?.cancel();
      _timer = null;
      return _progress('STORAGE_ERROR', 'LOCAL_WRITE_FAILED');
    } finally {
      if (locked) await file.unlock();
      await file.close();
    }
  }

  Future<List<JsonMap>> _rows(
    String sql, [
    List<Object?> values = const [],
  ]) async =>
      (await database
              .customSelect(
                sql,
                variables: values.map((v) => Variable(v)).toList(),
              )
              .get())
          .map((r) => r.data)
          .toList();
  Future<JsonMap> _one(String sql, [List<Object?> values = const []]) async {
    final rows = await _rows(sql, values);
    if (rows.length != 1)
      throw const SyncFailure('RECOVERY_RECONCILIATION_REQUIRED');
    return rows.single;
  }

  JsonMap _json(Object? value) =>
      Map<String, Object?>.from(jsonDecode(value as String) as Map);
  void _source(JsonMap row) {
    if (row['match_id'] != binding.matchId ||
        row['recovery_generation'] != binding.generation ||
        row['writer_epoch'] != binding.writerEpoch ||
        row['manifest_id'] != binding.manifestId ||
        row['manifest_revision'] != binding.manifestRevision ||
        row['grant_id'] != binding.grantId ||
        row['ruleset_version'] != binding.rulesetVersion ||
        row['engine_spec_version'] != engineSpecVersion) {
      throw const SyncFailure('RECOVERY_RECONCILIATION_REQUIRED');
    }
  }

  Future<void> _record(
    String kind,
    JsonMap body, {
    String? requestId,
  }) => database.customStatement(
    'INSERT INTO upload_attempts(request_id,match_id,document) VALUES(?,?,?)',
    [
      _id(),
      binding.matchId,
      LocalDatabase.encodeDocument({
        'kind': kind,
        'request_id': requestId,
        'body': body,
      }),
    ],
  );

  Future<JsonMap?> _prepare() => database.transaction(() async {
    await database.customStatement(
      'UPDATE local_heads SET last_candidate_seq=last_candidate_seq WHERE match_id=?',
      [binding.matchId],
    );
    final head = await _one('SELECT * FROM local_heads WHERE match_id=?', [
      binding.matchId,
    ]);
    final anchor = await _one(
      'SELECT * FROM accepted_anchors WHERE anchor_id=?',
      [head['anchor_id']],
    );
    _source(anchor);
    final queued = await _rows(
      'SELECT q.*,c.event_seq,c.document,c.fingerprint,c.recovery_generation_at_creation,c.writer_epoch '
      'FROM outbox q JOIN candidate_log c ON c.event_id=q.event_id WHERE c.match_id=? AND q.status<>\'ACKED\' ORDER BY c.event_seq,c.event_id',
      [binding.matchId],
    );
    if (queued.isEmpty ||
        queued.any(
          (q) =>
              q['status'] == 'CONFLICT' ||
              q['last_error_code'] == 'AUTH_REQUIRED',
        ))
      return null;
    if (queued.any(
      (q) =>
          q['recovery_generation_at_creation'] != binding.generation ||
          q['writer_epoch'] != binding.writerEpoch,
    )) {
      throw const SyncFailure('RECOVERY_RECONCILIATION_REQUIRED');
    }
    final next = queued.first['next_attempt_at'];
    if (next != null && now().isBefore(DateTime.parse(next as String)))
      return null;
    final attempts = await _rows(
      'SELECT document FROM upload_attempts WHERE match_id=? ORDER BY rowid',
      [binding.matchId],
    );
    final documents = attempts.map((a) => _json(a['document'])).toList();
    final done = documents
        .where((d) => d['kind'] == 'DONE')
        .map((d) => d['request_id'])
        .toSet();
    final pending = documents
        .where((d) => d['kind'] == 'REQUEST' && !done.contains(d['request_id']))
        .toList();
    if (pending.length > 1)
      throw const SyncFailure('RECOVERY_RECONCILIATION_REQUIRED');
    late JsonMap request;
    if (pending.isNotEmpty) {
      request = Map<String, Object?>.from(pending.single['body'] as Map);
    } else {
      final selected = queued.take(128).toList();
      var seq = anchor['event_seq'] as int;
      for (final row in selected) {
        if (row['event_seq'] != ++seq)
          throw const SyncFailure('MISSING_SEQUENCE');
      }
      request = {
        'request_id': _id(),
        'contract_version': '1',
        'recovery_generation': binding.generation,
        'match_id': binding.matchId,
        'manifest_id': binding.manifestId,
        'manifest_revision': binding.manifestRevision,
        'grant_id': binding.grantId,
        'writer_epoch': binding.writerEpoch,
        'device_id': database.deviceId,
        'base_match_revision': anchor['match_revision'],
        'anchor_event_seq': anchor['event_seq'],
        'anchor_receipt_or_snapshot_id': anchor['anchor_id'],
        'candidates': selected.map((q) => _json(q['document'])).toList(),
      };
      await _record(
        'REQUEST',
        request,
        requestId: request['request_id'] as String,
      );
    }
    for (final raw in request['candidates'] as List) {
      final candidate = Map<String, Object?>.from(raw as Map);
      final stored = await _one(
        'SELECT * FROM candidate_log WHERE event_id=?',
        [candidate['event_id']],
      );
      if (LocalDatabase.encodeDocument(candidate) != stored['document'])
        throw const SyncFailure('EVENT_ID_PAYLOAD_MISMATCH');
      await database.customStatement(
        "UPDATE outbox SET status='SENDING',attempt_count=attempt_count+1 WHERE event_id=? AND status<>'ACKED'",
        [candidate['event_id']],
      );
    }
    return request;
  });

  Future<void> _checkOfficial(JsonMap package) async {
    if (package['contract_version'] != '1' || package['state_version'] != '2')
      throw const SyncFailure('UNSUPPORTED_VERSION');
    final head = Map<String, Object?>.from(package['head'] as Map);
    final grant = Map<String, Object?>.from(package['grant'] as Map);
    if (head['recovery_generation'] != binding.generation)
      throw const SyncFailure('RECOVERY_RECONCILIATION_REQUIRED');
    if (head['match_id'] != binding.matchId ||
        head['writer_epoch'] != binding.writerEpoch ||
        grant['id'] != binding.grantId ||
        grant['manifest_id'] != binding.manifestId ||
        grant['manifest_revision'] != binding.manifestRevision ||
        grant['actor_id'] != database.actorId ||
        grant['device_id'] != database.deviceId)
      throw const SyncFailure('OWNERSHIP_REVOKED');
    final full = package['full_state'];
    if (full != null) engine.validateState(full);
    final anchor = await _one(
      'SELECT a.* FROM accepted_anchors a JOIN local_heads h ON h.anchor_id=a.anchor_id WHERE h.match_id=?',
      [binding.matchId],
    );
    if (head['event_seq'] is! int ||
        head['match_revision'] is! int ||
        (head['event_seq'] as int) < (anchor['event_seq'] as int) ||
        (head['match_revision'] as int) < (anchor['match_revision'] as int)) {
      throw const SyncFailure('RECOVERY_RECONCILIATION_REQUIRED');
    }
    if (head['event_seq'] == anchor['event_seq'] &&
        head['match_revision'] == anchor['match_revision']) {
      final snapshot = await _one(
        'SELECT state_json FROM state_snapshots WHERE snapshot_id=?',
        [anchor['snapshot_id']],
      );
      if (full is! Map<String, Object?> ||
          LocalDatabase.encodeDocument(full) !=
              LocalDatabase.encodeDocument(_json(snapshot['state_json']))) {
        throw const SyncFailure('RECOVERY_RECONCILIATION_REQUIRED');
      }
    }
  }

  Future<String> _receive(
    JsonMap request,
    JsonMap response,
  ) => database.transaction(() async {
    await database.customStatement(
      'UPDATE local_heads SET last_candidate_seq=last_candidate_seq WHERE match_id=?',
      [binding.matchId],
    );
    if (response['contract_version'] != '1' ||
        response['accepted_receipts'] is! List ||
        !{
          'ACCEPTED',
          'DUPLICATE',
          'REANCHOR_REQUIRED',
          'REJECTED',
          'REVIEW_REQUIRED',
        }.contains(response['processing_status'])) {
      throw const SyncFailure('VALIDATION_FAILED');
    }
    final current = response['current_head'] == null
        ? null
        : Map<String, Object?>.from(response['current_head'] as Map);
    if (current != null &&
        (current['match_id'] != binding.matchId ||
            ['event_seq', 'match_revision', 'writer_epoch'].any(
              (key) =>
                  current[key] is! int ||
                  (current[key] as int) < 0 ||
                  (current[key] as int) > 9007199254740991,
            ))) {
      throw const SyncFailure('VALIDATION_FAILED');
    }
    final receipts = (response['accepted_receipts'] as List)
        .map((r) => Map<String, Object?>.from(r as Map))
        .toList();
    final sent = {
      for (final item in request['candidates'] as List)
        (item as Map)['event_id'],
    };
    final seen = <Object?>{};
    for (final receipt in receipts) {
      if (!seen.add(receipt['event_id']) || !sent.contains(receipt['event_id']))
        throw const SyncFailure('EVENT_ID_PAYLOAD_MISMATCH');
      final row = await _one('SELECT * FROM candidate_log WHERE event_id=?', [
        receipt['event_id'],
      ]);
      if (receipt['match_id'] != binding.matchId ||
          receipt['event_seq'] != row['event_seq'] ||
          receipt['writer_epoch_at_acceptance'] != row['writer_epoch'] ||
          receipt['accepted_recovery_generation'] !=
              row['recovery_generation_at_creation'] ||
          receipt['fingerprint'] != row['fingerprint'] ||
          receipt['accepted_match_revision'] is! int ||
          (receipt['accepted_match_revision'] as int) <=
              (row['base_match_revision_at_creation'] as int) ||
          receipt['accepted_at'] is! String ||
          DateTime.tryParse(receipt['accepted_at'] as String) == null) {
        throw const SyncFailure('EVENT_ID_PAYLOAD_MISMATCH');
      }
      final prior = await _rows(
        'SELECT document FROM accepted_receipts WHERE event_id=? AND accepted_recovery_generation=?',
        [receipt['event_id'], receipt['accepted_recovery_generation']],
      );
      final encoded = LocalDatabase.encodeDocument(receipt);
      if (prior.isNotEmpty && prior.single['document'] != encoded)
        throw const SyncFailure('EVENT_ID_PAYLOAD_MISMATCH');
      if (prior.isEmpty)
        await database.customStatement(
          'INSERT INTO accepted_receipts(event_id,accepted_recovery_generation,match_id,event_seq,writer_epoch_at_acceptance,accepted_match_revision,fingerprint,document) VALUES(?,?,?,?,?,?,?,?)',
          [
            receipt['event_id'],
            receipt['accepted_recovery_generation'],
            binding.matchId,
            receipt['event_seq'],
            receipt['writer_epoch_at_acceptance'],
            receipt['accepted_match_revision'],
            receipt['fingerprint'],
            encoded,
          ],
        );
    }
    final sameGeneration =
        current != null && current['recovery_generation'] == binding.generation;
    if (sameGeneration) {
      for (final receipt in receipts) {
        await database.customStatement(
          "UPDATE outbox SET status='ACKED',accepted_recovery_generation=?,next_attempt_at=NULL,last_error_code=NULL WHERE event_id=?",
          [binding.generation, receipt['event_id']],
        );
      }
      await _advance(current);
    }
    final status = response['processing_status'] as String;
    final error = response['error'];
    final code = error is Map ? error['code'] as String? : null;
    await _record('DONE', {
      'status': status,
      'head': current,
      'receipt_ids': receipts.map((r) => r['event_id']).toList(),
    }, requestId: request['request_id'] as String);
    if (!sameGeneration ||
        current['writer_epoch'] != binding.writerEpoch ||
        status == 'REJECTED' ||
        status == 'REVIEW_REQUIRED') {
      await _mark('CONFLICT', code ?? 'RECOVERY_RECONCILIATION_REQUIRED');
      return 'CONFLICT';
    }
    if (status == 'ACCEPTED' || status == 'DUPLICATE') {
      if (receipts.length != sent.length || code != null)
        throw const SyncFailure('VALIDATION_FAILED');
    } else if (code != 'REANCHOR_REQUIRED') {
      throw const SyncFailure('VALIDATION_FAILED');
    }
    await _mark('PENDING', null);
    final pending = await _rows(
      "SELECT 1 FROM outbox q JOIN candidate_log c ON c.event_id=q.event_id WHERE c.match_id=? AND q.status<>'ACKED'",
      [binding.matchId],
    );
    final head = await _one(
      'SELECT h.*,a.event_seq,a.match_revision FROM local_heads h JOIN accepted_anchors a ON a.anchor_id=h.anchor_id WHERE h.match_id=?',
      [binding.matchId],
    );
    if (head['event_seq'] != current['event_seq'] ||
        head['match_revision'] != current['match_revision']) {
      await _mark('CONFLICT', 'REVISION_CONFLICT');
      return 'CONFLICT';
    }
    return pending.isEmpty &&
            head['event_seq'] == current['event_seq'] &&
            head['match_revision'] == current['match_revision'] &&
            head['last_candidate_seq'] == head['event_seq']
        ? 'SYNCED'
        : 'PENDING';
  });

  Future<EngineState> _apply(EngineState state, JsonMap candidate) async {
    if (candidate['event_type'] == 'SUBMIT_RESULT' &&
        (candidate['payload'] as Map)['confirmed_event_seq'] !=
            (candidate['event_seq'] as int) - 1) {
      throw const SyncFailure('REVISION_CONFLICT');
    }
    final action = {
      for (final key in [
        'event_id',
        'event_type',
        'payload',
        'client_created_at',
      ])
        key: candidate[key],
    };
    final frame = candidate['event_type'] == 'UNDO_APPLIED'
        ? await localUndoFrame(
            database,
            engine,
            binding.historyScope,
            (candidate['event_seq'] as int) - 1,
          )
        : null;
    final result = engine.apply(state, action, undoFrame: frame);
    if (result.error != null) throw SyncFailure(result.error!);
    return result.state;
  }

  Future<void> _advance(JsonMap current) async {
    final head = await _one('SELECT * FROM local_heads WHERE match_id=?', [
      binding.matchId,
    ]);
    final anchor = await _one(
      'SELECT * FROM accepted_anchors WHERE anchor_id=?',
      [head['anchor_id']],
    );
    _source(anchor);
    var seq = anchor['event_seq'] as int;
    var revision = anchor['match_revision'] as int;
    var anchorId = anchor['anchor_id'] as String;
    final accepted = await _one(
      'SELECT * FROM state_snapshots WHERE snapshot_id=?',
      [anchor['snapshot_id']],
    );
    _source(accepted);
    var state = engine.validateState(_json(accepted['state_json']));
    final suffix = await _rows(
      'SELECT c.*,q.status FROM candidate_log c JOIN outbox q ON q.event_id=c.event_id '
      'WHERE c.match_id=? AND c.recovery_generation_at_creation=? AND c.writer_epoch=? AND c.event_seq>? ORDER BY c.event_seq,c.event_id',
      [binding.matchId, binding.generation, binding.writerEpoch, seq],
    );
    var prefix = true;
    var acceptedState = state;
    var acceptedSeq = seq;
    for (final row in suffix) {
      if (row['event_seq'] != ++seq)
        throw const SyncFailure('MISSING_SEQUENCE');
      state = await _apply(state, _json(row['document']));
      if (prefix && row['status'] == 'ACKED') {
        final receipt = await _one(
          'SELECT * FROM accepted_receipts WHERE accepted_recovery_generation=? AND event_id=?',
          [binding.generation, row['event_id']],
        );
        if ((receipt['accepted_match_revision'] as int) < revision)
          throw const SyncFailure('REVISION_CONFLICT');
        revision = receipt['accepted_match_revision'] as int;
        acceptedSeq = seq;
        acceptedState = state;
        anchorId = row['event_id'] as String;
      } else {
        prefix = false;
      }
    }
    if (seq != head['last_candidate_seq'])
      throw const SyncFailure('RECOVERY_RECONCILIATION_REQUIRED');
    if (acceptedSeq == anchor['event_seq']) return;
    // A final receipt is an anchor only when the complete server head is known.
    if (current['writer_epoch'] != binding.writerEpoch ||
        current['event_seq'] != acceptedSeq ||
        current['match_revision'] != revision)
      return;
    final acceptedSnapshot = _id();
    await _snapshot(
      acceptedSnapshot,
      acceptedSeq,
      revision,
      'ACCEPTED',
      acceptedState,
    );
    await database.customStatement(
      'INSERT INTO accepted_anchors(snapshot_id,anchor_id,match_id,recovery_generation,writer_epoch,event_seq,match_revision,manifest_id,manifest_revision,grant_id,ruleset_version,engine_spec_version,document) VALUES(?,?,?,?,?,?,?,?,?,?,?,?,?)',
      [
        acceptedSnapshot,
        anchorId,
        binding.matchId,
        binding.generation,
        binding.writerEpoch,
        acceptedSeq,
        revision,
        binding.manifestId,
        binding.manifestRevision,
        binding.grantId,
        binding.rulesetVersion,
        engineSpecVersion,
        LocalDatabase.encodeDocument({
          'anchor_receipt_or_snapshot_id': anchorId,
          'head': current,
        }),
      ],
    );
    final workingSnapshot = _id();
    await _snapshot(workingSnapshot, seq, revision, 'LOCAL', state);
    await database.customStatement(
      'UPDATE local_heads SET anchor_id=?,snapshot_id=? WHERE match_id=?',
      [anchorId, workingSnapshot, binding.matchId],
    );
  }

  Future<void> _snapshot(
    String id,
    int seq,
    int revision,
    String origin,
    EngineState state,
  ) => database.customStatement(
    'INSERT INTO state_snapshots(snapshot_id,match_id,recovery_generation,writer_epoch,event_seq,match_revision,manifest_id,manifest_revision,grant_id,ruleset_version,engine_spec_version,origin,state_json) VALUES(?,?,?,?,?,?,?,?,?,?,?,?,?)',
    [
      id,
      binding.matchId,
      binding.generation,
      binding.writerEpoch,
      seq,
      revision,
      binding.manifestId,
      binding.manifestRevision,
      binding.grantId,
      binding.rulesetVersion,
      engineSpecVersion,
      origin,
      LocalDatabase.encodeDocument(state.toJson()),
    ],
  );

  Future<void> _mark(String status, String? code, {String? next}) =>
      database.customStatement(
        "UPDATE outbox SET status=?,last_error_code=?,next_attempt_at=? WHERE status<>'ACKED' AND event_id IN (SELECT event_id FROM candidate_log WHERE match_id=?)",
        [status, code, next, binding.matchId],
      );
  Future<SyncProgress> _pause(String code) async {
    _authPaused = true;
    await _mark('PENDING', code);
    return _progress('AUTH_REQUIRED', code);
  }

  Future<SyncProgress> _conflict(String code) async {
    _idleConflict = code;
    await _mark('CONFLICT', code);
    return _progress('CONFLICT', code);
  }

  Future<SyncProgress> _httpFailure(int status) =>
      status >= 500 || status == 429
      ? _retry()
      : _conflict(status == 403 ? 'FORBIDDEN' : 'VALIDATION_FAILED');
  Future<SyncProgress> _retry() async {
    final rows = await _rows(
      'SELECT max(q.attempt_count) AS n FROM outbox q JOIN candidate_log c ON c.event_id=q.event_id WHERE c.match_id=?',
      [binding.matchId],
    );
    final attempts = (rows.single['n'] as int?) ?? 1;
    final seconds = min(60, 1 << min(6, max(0, attempts - 1)));
    await _mark(
      'PENDING',
      'NETWORK_UNAVAILABLE',
      next: now().add(Duration(seconds: seconds)).toUtc().toIso8601String(),
    );
    return _progress('OFFLINE', 'NETWORK_UNAVAILABLE');
  }

  Future<SyncProgress> _idleStatus() async {
    final rows = await _rows(
      "SELECT q.status,q.last_error_code FROM outbox q JOIN candidate_log c ON c.event_id=q.event_id WHERE c.match_id=? AND q.status<>'ACKED'",
      [binding.matchId],
    );
    if (_authPaused) return _progress('AUTH_REQUIRED');
    if (_idleConflict != null) return _progress('CONFLICT', _idleConflict);
    if (rows.any((r) => r['status'] == 'CONFLICT'))
      return _progress('CONFLICT');
    if (rows.any((r) => r['last_error_code'] == 'AUTH_REQUIRED'))
      return _progress('AUTH_REQUIRED');
    return _progress(rows.isEmpty ? 'IDLE' : 'PENDING');
  }
}
