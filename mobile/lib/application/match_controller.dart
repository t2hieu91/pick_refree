import 'dart:async';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';

import '../data/local/local_command_writer.dart';
import '../data/local/local_match_recovery.dart';
import '../data/local/recovery_clock.dart';
import '../scoring/scoring_engine.dart';
import 'mobile_session.dart';
import 'preparation_store.dart';

/// UI observes the durable stream. It never increments scores optimistically.
final class MatchController extends ChangeNotifier {
  MatchController(this.store, this.matchId);
  final PreparationStore store;
  final String matchId;
  JsonMap? package;
  EngineState? state;
  String? error;
  JsonMap? pendingAction;
  String? undoTargetId;
  bool busy = true, reconciliation = false, grantValid = false;
  int pending = 0;
  bool courtMoveMode = false, courtMovePending = false;
  bool handoverMode = false, handoverFrozen = false;
  bool resultSubmitted = false, resultAcknowledged = false;
  bool _disposed = false, _polling = false;
  Timer? _poll;
  final _monotonic = Stopwatch()..start();
  final _clockDomain = newId();
  RecoveryClockReading? _commandClock;
  RecoveryTimerOrigin? _timerOrigin;
  RecoveryTimerClock? _timerClock;
  String? _observedTimer;
  JsonMap timerView = {};

  JsonMap get document => state!.toJson();
  JsonMap get execution => object(document['execution']);
  ScoringEngine get engine => store.engine(package!);
  String get syncStatus =>
      store.progress[matchId]?.status ?? (pending == 0 ? 'SYNCED' : 'PENDING');
  bool get blocked =>
      reconciliation || {'CONFLICT', 'STORAGE_ERROR'}.contains(syncStatus);
  bool get canAct =>
      state != null &&
      !busy &&
      error == null &&
      pendingAction == null &&
      !courtMoveMode &&
      !courtMovePending &&
      !handoverMode &&
      !handoverFrozen &&
      !resultSubmitted &&
      grantValid &&
      !blocked;
  void setCourtMoveMode(bool value) {
    courtMoveMode = value;
    _notify();
  }

  void setHandoverMode(bool value) {
    handoverMode = value;
    _notify();
  }

  void courtMoveFailure(Object failure) {
    error = _code(failure);
    _notify();
  }

  bool get canRally =>
      canAct &&
      execution['lifecycle'] == 'IN_PROGRESS' &&
      execution['game_phase'] == 'PLAYING' &&
      execution['interruption'] == 'NONE';

  bool get canUndo => canRally && undoTargetId != null;

  bool get canSubmitResult =>
      canAct && !resultSubmitted && execution['lifecycle'] == 'FINISHED';

  Future<void> submitResult() async {
    if (!canSubmitResult) return;
    final head = await store.db
        .customSelect(
          'SELECT last_candidate_seq FROM local_heads WHERE match_id=?',
          variables: [Variable(matchId)],
        )
        .getSingle();
    await submit('SUBMIT_RESULT', {
      'confirmed_event_seq': head.read<int>('last_candidate_seq'),
      'game_scores': execution['game_scores'],
      'winning_team_id': document['winner_team_id'],
    });
  }

  Future<void> undo(String targetId, String reason) async {
    if (!canUndo || targetId != undoTargetId) return;
    await submit('UNDO_APPLIED', {
      'target_event_id': targetId,
      'reason': reason,
    });
  }

  Future<void> replay(String? reason) async {
    if (!canRally) return;
    await submit('REPLAY_RECORDED', {'reason': reason});
  }

  Future<void> open() async {
    await reload();
    _poll ??= Timer.periodic(
      const Duration(seconds: 1),
      (_) => unawaited(poll()),
    );
  }

  Future<void> reload() async {
    if (_disposed || busy && state != null) return;
    busy = true;
    _notify();
    try {
      package = object((await store.cached(matchId))!['package']);
      final recovery = await store.restoreState(matchId);
      state = engine.validateState(recovery['state']);
      reconciliation =
          recovery['requires_reconciliation'] == true ||
          recovery['persisted_head_matches'] != true;
      pending = (recovery['active_pending'] as List).length;
      error = null;
      // A failed intent stays available for its exact-ID retry. Reading state
      // alone cannot declare that intent acknowledged or discard it.
      await poll();
    } catch (e) {
      error = _code(e);
    } finally {
      busy = false;
      _notify();
    }
  }

  Future<void> poll() async {
    if (_disposed || _polling || package == null) return;
    _polling = true;
    try {
      final rows = await store.db
          .customSelect(
            "SELECT count(*) AS pending,sum(CASE WHEN q.status='CONFLICT' THEN 1 ELSE 0 END) AS conflicts "
            "FROM outbox q JOIN candidate_log c ON c.event_id=q.event_id WHERE c.match_id=? AND q.status<>'ACKED'",
            variables: [Variable(matchId)],
          )
          .getSingle();
      pending = rows.read<int>('pending');
      final submission = await store.db
          .customSelect(
            "SELECT q.status FROM candidate_log c JOIN outbox q ON q.event_id=c.event_id WHERE c.match_id=? AND c.writer_epoch=? AND c.recovery_generation_at_creation=? AND json_extract(c.document,'\$.event_type')='SUBMIT_RESULT' LIMIT 1",
            variables: [
              Variable(matchId),
              Variable(object(package!['grant'])['writer_epoch'] as int),
              Variable(
                object(package!['head'])['recovery_generation'] as String,
              ),
            ],
          )
          .getSingleOrNull();
      resultSubmitted = submission != null;
      resultAcknowledged = submission?.read<String>('status') == 'ACKED';
      courtMovePending = await store.pendingCourtMove(matchId) != null;
      handoverFrozen = await store.handoverBlocked(matchId);
      undoTargetId =
          state != null &&
              execution['lifecycle'] == 'IN_PROGRESS' &&
              execution['interruption'] == 'NONE'
          ? await store.undoTarget(matchId)
          : null;
      reconciliation =
          reconciliation || (rows.readNullable<int>('conflicts') ?? 0) > 0;
      try {
        store.requireGrant(package!, execute: true);
        grantValid = true;
      } on MobileApiFailure {
        grantValid = false;
      }
      _observeTimer();
    } catch (e) {
      error = _code(e);
    } finally {
      _polling = false;
      _notify();
    }
  }

  Future<void> rally(String teamId) =>
      submit('RALLY_WON', {'winning_team_id': teamId});

  Future<void> submit(
    String type,
    JsonMap payload, {
    RecoveryClockReading? reading,
  }) async {
    if (!canAct) return;
    _commandClock = reading ?? _reading();
    pendingAction = {
      'event_id': newId(),
      'event_type': type,
      'payload': payload,
      'client_created_at': _commandClock!.wallUtc.toIso8601String(),
    };
    await retry();
  }

  Future<void> retry() async {
    final action = pendingAction;
    if (busy || action == null) return;
    busy = true;
    error = null;
    _notify();
    try {
      final result = await store.commitMatchAction(matchId, action);
      state = result.state;
      final timer = document['timer'];
      if (timer is Map &&
          timer['start_event_id'] == action['event_id'] &&
          _commandClock != null) {
        _timerOrigin = RecoveryTimerOrigin(
          action['event_id'] as String,
          _commandClock!,
        );
      }
      pendingAction = null;
      _commandClock = null;
      await poll();
    } catch (e) {
      error = _code(e);
    } finally {
      busy = false;
      _notify();
    }
  }

  RecoveryClockReading _reading() => RecoveryClockReading(
    DateTime.now().toUtc(),
    _monotonic.elapsedMicroseconds,
    _clockDomain,
  );

  void _observeTimer() {
    if (state == null) return;
    final timer = document['timer'];
    if (timer == null) {
      _timerClock = null;
      _observedTimer = null;
      timerView = {};
      return;
    }
    final id = object(timer)['start_event_id'] as String;
    if (_observedTimer != id) {
      _observedTimer = id;
      // Explicit display-only tolerance for sampling UTC beside Stopwatch.
      // It neither changes the 60s rule nor authorizes expiry/auto-resume.
      _timerClock = RecoveryTimerClock(
        state!,
        allowedClockDrift: const Duration(seconds: 1),
        origin: _timerOrigin?.eventId == id ? _timerOrigin : null,
      );
    }
    timerView = _timerClock!.observe(_reading());
  }

  Future<void> timeout(String teamId) async {
    final reading = _reading();
    await submit('TIMEOUT_STARTED', {
      'team_id': teamId,
      'started_at': reading.wallUtc.toIso8601String(),
    }, reading: reading);
  }

  Future<void> pause(String reason) =>
      submit('PAUSE_STARTED', {'reason': reason});

  Future<void> resume() async {
    final timer = object(document['timer']);
    final kind = execution['interruption'] == 'TIMEOUT'
        ? 'TIMEOUT_ENDED'
        : 'PAUSE_ENDED';
    final reading = _reading();
    await submit(kind, {
      'start_event_id': timer['start_event_id'],
      'ended_at': reading.wallUtc.toIso8601String(),
    }, reading: reading);
  }

  Future<void> confirmEnds() {
    final e = execution;
    return submit('END_CHANGE_CONFIRMED', {
      'game_number': object(e['game_setup'])['game_number'],
      'team_a_end_before': e['team_a_end'],
      'team_a_end_after': e['team_a_end'] == 'END_A' ? 'END_B' : 'END_A',
      'reason': 'Referee confirms both teams physically changed ends',
    });
  }

  String _code(Object error) => switch (error) {
    MobileApiFailure e => e.code,
    LocalCommandFailure e => e.code,
    LocalRecoveryFailure e => e.code,
    ScoringError e => e.code,
    SocketException _ => 'NETWORK_UNAVAILABLE',
    TimeoutException _ => 'NETWORK_UNAVAILABLE',
    _ => 'LOCAL_WRITE_FAILED',
  };
  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    _poll?.cancel();
    super.dispose();
  }
}
