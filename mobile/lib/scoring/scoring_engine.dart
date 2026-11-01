/// Pure one-game Side-out engine. Callers own auth, history, deduplication and IO.
/// Timer instants and every setup choice are explicit; no engine clock is read.
library;

typedef JsonMap = Map<String, Object?>;

const engineSpecVersion = 'SIDEOUT_FIRST_TO_CAP_ENGINE_V1';
const _maxCounter = 9007199254740991;
const _profiles = <String, int>{
  'SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP': 11,
  'SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP': 15,
  'SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP': 21,
};
const _executionKeys = <String>{
  'lifecycle',
  'game_phase',
  'interruption',
  'game_setup',
  'game_scores',
  'serving_team_id',
  'server_player_id',
  'receiver_player_id',
  'server_number',
  'team_a_right_player_id',
  'team_b_right_player_id',
  'team_a_end',
  'timeouts_used_a',
  'timeouts_used_b',
};

final class ScoringError implements Exception {
  const ScoringError([this.code = 'VALIDATION_FAILED']);
  final String code;
  @override
  String toString() => 'ScoringError($code)';
}

void _require(bool condition, [String code = 'VALIDATION_FAILED']) {
  if (!condition) throw ScoringError(code);
}

JsonMap _map(Object? value, [Set<String>? keys]) {
  if (value is! Map<Object?, Object?>) throw const ScoringError();
  final result = <String, Object?>{};
  for (final entry in value.entries) {
    final key = entry.key;
    if (key is! String) throw const ScoringError();
    result[key] = entry.value;
  }
  if (keys != null) {
    _require(result.length == keys.length && result.keys.every(keys.contains));
  }
  return result;
}

List<Object?> _list(Object? value) {
  if (value is! List<Object?>) throw const ScoringError();
  return List<Object?>.of(value);
}

int _integer(Object? value, [int minimum = 0, int maximum = _maxCounter]) {
  if (value is! int || value < minimum || value > maximum) {
    throw const ScoringError();
  }
  return value;
}

String _uuid(Object? value) {
  if (value is! String ||
      !RegExp(
        r'^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$',
      ).hasMatch(value))
    throw const ScoringError();
  return value;
}

void _reason(Object? value, {bool nullable = false}) {
  if (nullable && value == null) return;
  // Same Unicode whitespace set as the Python domain's str.strip; no mutation.
  final blank = RegExp(
    r'^[\u0009-\u000D\u001C-\u0020\u0085\u00A0\u1680\u2000-\u200A\u2028\u2029\u202F\u205F\u3000]*$',
  );
  _require(
    value is String && value.runes.length <= 1000 && !blank.hasMatch(value),
  );
}

DateTime _utc(Object? value) {
  if (value is! String) throw const ScoringError();
  final match = RegExp(
    r'^(\d{4})-(\d{2})-(\d{2})T(\d{2}):(\d{2}):(\d{2})(?:\.(\d{1,6}))?(?:Z|\+00:00)$',
  ).firstMatch(value);
  if (match == null) throw const ScoringError();
  final parts = <int>[for (var i = 1; i <= 6; i++) int.parse(match.group(i)!)];
  _require(parts[0] >= 1);
  final micros = int.parse((match.group(7) ?? '').padRight(6, '0'));
  final result = DateTime.utc(
    parts[0],
    parts[1],
    parts[2],
    parts[3],
    parts[4],
    parts[5],
    0,
    micros,
  );
  _require(
    result.year == parts[0] &&
        result.month == parts[1] &&
        result.day == parts[2] &&
        result.hour == parts[3] &&
        result.minute == parts[4] &&
        result.second == parts[5] &&
        result.millisecond * 1000 + result.microsecond == micros,
  );
  return result;
}

String _stamp(Object? value) {
  final instant = _utc(value);
  String digits(int number, int width) => '$number'.padLeft(width, '0');
  final micros = instant.millisecond * 1000 + instant.microsecond;
  final fraction = micros == 0 ? '' : '.${digits(micros, 6)}';
  return '${digits(instant.year, 4)}-${digits(instant.month, 2)}-${digits(instant.day, 2)}T'
      '${digits(instant.hour, 2)}:${digits(instant.minute, 2)}:${digits(instant.second, 2)}${fraction}Z';
}

bool _same(Object? a, Object? b) {
  if (a is Map<Object?, Object?> && b is Map<Object?, Object?>) {
    return a.length == b.length &&
        a.keys.every((key) => b.containsKey(key) && _same(a[key], b[key]));
  }
  if (a is List<Object?> && b is List<Object?>) {
    return a.length == b.length &&
        List<int>.generate(a.length, (i) => i).every((i) => _same(a[i], b[i]));
  }
  return a == b;
}

Object? _freeze(Object? value) {
  if (value is Map<Object?, Object?>) {
    return Map<String, Object?>.unmodifiable(
      _map(value).map((key, item) => MapEntry(key, _freeze(item))),
    );
  }
  if (value is List<Object?>)
    return List<Object?>.unmodifiable(value.map(_freeze));
  _require(value == null || value is String || value is int || value is bool);
  return value;
}

Object? _thaw(Object? value) {
  if (value is Map<Object?, Object?>)
    return _map(value).map((key, item) => MapEntry(key, _thaw(item)));
  if (value is List<Object?>) return value.map(_thaw).toList();
  return value;
}

JsonMap _child(JsonMap parent, String key) {
  final value = _map(parent[key]);
  parent[key] = value;
  return value;
}

JsonMap _score(JsonMap execution) {
  final scores = _list(execution['game_scores']);
  _require(scores.length == 1);
  final value = _map(scores.single, {
    'game_number',
    'team_a_score',
    'team_b_score',
  });
  execution['game_scores'] = <Object?>[value];
  return value;
}

final class ScoringContext {
  ScoringContext._(
    this.profileId,
    this.targetScore,
    this.teamAId,
    this.teamBId,
    List<String> a,
    List<String> b,
    this.membershipRevisionA,
    this.membershipRevisionB,
  ) : playersA = List<String>.unmodifiable(a),
      playersB = List<String>.unmodifiable(b);

  final String profileId;
  final int targetScore;
  final String teamAId;
  final String teamBId;
  final List<String> playersA;
  final List<String> playersB;
  final int membershipRevisionA;
  final int membershipRevisionB;
  int get timeoutQuota => targetScore == 21 ? 3 : 2;
  int get changeEndsAt => const {11: 6, 15: 8, 21: 11}[targetScore]!;

  factory ScoringContext.fromJson(Object? value) {
    final body = _map(value, {'profile', 'participants'});
    final profile = _map(body['profile'], {
      'profile_id',
      'scoring',
      'games_to_win',
      'target_score',
      'win_by',
      'score_cap',
      'standard_timeouts_per_team',
      'standard_timeout_seconds',
      'change_ends_at',
    });
    final id = profile['profile_id'];
    _require(id is String && _profiles.containsKey(id), 'UNSUPPORTED_VERSION');
    final profileId = id as String;
    final target = _profiles[profileId]!;
    for (final key in [
      'games_to_win',
      'target_score',
      'win_by',
      'score_cap',
      'standard_timeouts_per_team',
      'standard_timeout_seconds',
      'change_ends_at',
    ]) {
      _integer(profile[key]);
    }
    _require(
      _same(profile, <String, Object?>{
        'profile_id': profileId,
        'scoring': 'SIDE_OUT_DOUBLES',
        'games_to_win': 1,
        'target_score': target,
        'win_by': 1,
        'score_cap': target,
        'standard_timeouts_per_team': target == 21 ? 3 : 2,
        'standard_timeout_seconds': 60,
        'change_ends_at': const {11: 6, 15: 8, 21: 11}[target],
      }),
    );
    final participants = _map(body['participants'], {'team_a', 'team_b'});
    final a = _map(participants['team_a'], {
      'team_id',
      'player_ids',
      'membership_revision',
    });
    final b = _map(participants['team_b'], {
      'team_id',
      'player_ids',
      'membership_revision',
    });
    final aPlayers = _list(a['player_ids']).map(_uuid).toList();
    final bPlayers = _list(b['player_ids']).map(_uuid).toList();
    final aId = _uuid(a['team_id']), bId = _uuid(b['team_id']);
    _require(
      aId != bId &&
          aPlayers.length == 2 &&
          bPlayers.length == 2 &&
          {...aPlayers, ...bPlayers}.length == 4,
    );
    return ScoringContext._(
      profileId,
      target,
      aId,
      bId,
      aPlayers,
      bPlayers,
      _integer(a['membership_revision']),
      _integer(b['membership_revision']),
    );
  }
}

final class EngineState {
  EngineState(JsonMap value)
    : _data = Map<String, Object?>.unmodifiable(_map(_freeze(value)));
  final JsonMap _data;
  JsonMap toJson() => _map(_thaw(_data));
}

final class UndoFrame {
  const UndoFrame(this.eventId, this.before, this.after);
  final String eventId;
  final EngineState before, after;
}

bool _sameState(Object? a, Object? b) {
  if (a is Map && b is Map) {
    return a.length == b.length &&
        a.keys.every((key) => b.containsKey(key) && _sameState(a[key], b[key]));
  }
  if (a is List && b is List) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (!_sameState(a[i], b[i])) return false;
    }
    return true;
  }
  return a == b;
}

final class TimerView {
  const TimerView(this.remainingSeconds, this.warning);
  final int? remainingSeconds;
  final bool warning;
  bool get autoResume => false;
  JsonMap toJson() => {
    'remaining_seconds': remainingSeconds,
    'warning': warning,
    'auto_resume': false,
  };
}

final class TransitionResult {
  const TransitionResult(this.state, {this.error, this.timerView});
  final EngineState state;
  final String? error;
  final TimerView? timerView;
  JsonMap toJson() => {
    'state': state.toJson(),
    'error': error,
    'timer_view': timerView?.toJson(),
  };
}

final class ScoringEngine {
  const ScoringEngine(this.context);
  final ScoringContext context;

  List<String> _roster(Object? team) {
    _require(team == context.teamAId || team == context.teamBId);
    return team == context.teamAId ? context.playersA : context.playersB;
  }

  String _partner(Object? team, Object? player) {
    final roster = _roster(team);
    _require(roster.contains(player));
    return player == roster[0] ? roster[1] : roster[0];
  }

  JsonMap _setup(Object? value) {
    final setup = _map(value, {
      'game_number',
      'starting_server_a',
      'starting_server_b',
      'first_serving_team_id',
      'team_a_end',
    });
    _integer(setup['game_number'], 1);
    _require(
      context.playersA.contains(setup['starting_server_a']) &&
          context.playersB.contains(setup['starting_server_b']) &&
          (setup['first_serving_team_id'] == context.teamAId ||
              setup['first_serving_team_id'] == context.teamBId) &&
          ['END_A', 'END_B'].contains(setup['team_a_end']),
    );
    return setup;
  }

  void _project(JsonMap state) {
    final e = _child(state, 'execution');
    final ar = e['team_a_right_player_id'], br = e['team_b_right_player_id'];
    state['positions'] = <String, Object?>{
      'team_a_right': ar,
      'team_a_left': _partner(context.teamAId, ar),
      'team_b_right': br,
      'team_b_left': _partner(context.teamBId, br),
    };
    if (e['lifecycle'] == 'FINISHED') {
      for (final key in [
        'serving_team_id',
        'server_player_id',
        'receiver_player_id',
        'server_number',
      ]) {
        e[key] = null;
      }
      state['score_call'] = null;
      return;
    }
    final aServes = e['serving_team_id'] == context.teamAId;
    final right = e['server_player_id'] == (aServes ? ar : br);
    final opponent = aServes ? context.teamBId : context.teamAId;
    final otherRight = aServes ? br : ar;
    e['receiver_player_id'] = right
        ? otherRight
        : _partner(opponent, otherRight);
    final score = _score(e);
    final a = score['team_a_score'], b = score['team_b_score'];
    state['score_call'] =
        '${aServes ? a : b}-${aServes ? b : a}-${e['server_number']}';
  }

  EngineState ready(Object? value) {
    final setup = _setup(value);
    _require(setup['game_number'] == 1, 'INVALID_TRANSITION');
    final firstA = setup['first_serving_team_id'] == context.teamAId;
    final state = <String, Object?>{
      'state_version': '2',
      'profile_id': context.profileId,
      'execution': <String, Object?>{
        'lifecycle': 'NOT_STARTED',
        'game_phase': 'READY',
        'interruption': 'NONE',
        'game_setup': setup,
        'game_scores': <Object?>[
          <String, Object?>{
            'game_number': 1,
            'team_a_score': 0,
            'team_b_score': 0,
          },
        ],
        'serving_team_id': setup['first_serving_team_id'],
        'server_player_id': firstA
            ? setup['starting_server_a']
            : setup['starting_server_b'],
        'receiver_player_id': null,
        'server_number': 2,
        'team_a_right_player_id': setup['starting_server_a'],
        'team_b_right_player_id': setup['starting_server_b'],
        'team_a_end': setup['team_a_end'],
        'timeouts_used_a': 0,
        'timeouts_used_b': 0,
      },
      'timer': null,
      'end_change': <String, Object?>{
        'threshold': context.changeEndsAt,
        'pending': false,
        'completed': false,
      },
      'winner_team_id': null,
      'score_call': null,
      'positions': <String, Object?>{},
    };
    _project(state);
    return validateState(state);
  }

  EngineState validateState(Object? value) {
    final state = value is EngineState
        ? value.toJson()
        : _map(_thaw(_map(value)));
    _map(state, {
      'state_version',
      'profile_id',
      'execution',
      'timer',
      'end_change',
      'winner_team_id',
      'score_call',
      'positions',
    });
    _require(
      state['state_version'] == '2' && state['profile_id'] == context.profileId,
      'UNSUPPORTED_VERSION',
    );
    final e = _child(state, 'execution');
    _map(e, _executionKeys);
    final setup = _setup(e['game_setup']);
    _require(setup['game_number'] == 1);
    final score = _score(e);
    _require(_integer(score['game_number'], 1) == 1);
    final a = _integer(score['team_a_score'], 0, context.targetScore);
    final b = _integer(score['team_b_score'], 0, context.targetScore);
    for (final key in ['timeouts_used_a', 'timeouts_used_b']) {
      _integer(e[key], 0, context.timeoutQuota);
    }
    final end = _child(state, 'end_change');
    _map(end, {'threshold', 'pending', 'completed'});
    _require(
      _integer(end['threshold']) == context.changeEndsAt &&
          end['pending'] is bool &&
          end['completed'] is bool &&
          !(end['pending'] == true && end['completed'] == true),
    );
    _require(
      ((a > b ? a : b) >= context.changeEndsAt) ==
          (end['pending'] == true || end['completed'] == true),
    );
    final expectedEnd = end['completed'] == true
        ? (setup['team_a_end'] == 'END_A' ? 'END_B' : 'END_A')
        : setup['team_a_end'];
    _require(e['team_a_end'] == expectedEnd);
    final starterA = setup['starting_server_a'],
        starterB = setup['starting_server_b'];
    _require(
      e['team_a_right_player_id'] ==
              (a.isEven ? starterA : _partner(context.teamAId, starterA)) &&
          e['team_b_right_player_id'] ==
              (b.isEven ? starterB : _partner(context.teamBId, starterB)),
    );
    if (e['lifecycle'] == 'FINISHED') {
      _require(
        e['game_phase'] == 'FINISHED' &&
            e['interruption'] == 'NONE' &&
            state['timer'] == null,
      );
      _require((a == context.targetScore) != (b == context.targetScore));
      _require(
        state['winner_team_id'] ==
            (a == context.targetScore ? context.teamAId : context.teamBId),
      );
      _require(
        [
          'serving_team_id',
          'server_player_id',
          'receiver_player_id',
          'server_number',
        ].every((key) => e[key] == null),
      );
    } else {
      _require(
        a < context.targetScore &&
            b < context.targetScore &&
            state['winner_team_id'] == null,
      );
      _require(['NOT_STARTED', 'IN_PROGRESS'].contains(e['lifecycle']));
      _require(
        e['lifecycle'] == 'NOT_STARTED'
            ? ['SETUP', 'READY'].contains(e['game_phase'])
            : e['game_phase'] == 'PLAYING',
      );
      _require(
        e['serving_team_id'] == context.teamAId ||
            e['serving_team_id'] == context.teamBId,
      );
      _require(_roster(e['serving_team_id']).contains(e['server_player_id']));
      _integer(e['server_number'], 1, 2);
      if (e['lifecycle'] == 'NOT_STARTED') {
        _require(
          a == 0 &&
              b == 0 &&
              e['timeouts_used_a'] == 0 &&
              e['timeouts_used_b'] == 0 &&
              e['interruption'] == 'NONE',
        );
        _require(
          e['serving_team_id'] == setup['first_serving_team_id'] &&
              e['server_number'] == 2 &&
              e['server_player_id'] ==
                  (e['serving_team_id'] == context.teamAId
                      ? starterA
                      : starterB),
        );
      }
    }
    _require(
      [
        'NONE',
        'TIMEOUT',
        'PAUSED',
        'CHANGE_ENDS_PENDING',
      ].contains(e['interruption']),
    );
    _require(end['pending'] == (e['interruption'] == 'CHANGE_ENDS_PENDING'));
    if (e['interruption'] == 'NONE') {
      _require(state['timer'] == null);
    } else {
      _require(e['lifecycle'] == 'IN_PROGRESS');
      final timer = _map(state['timer'], {
        'kind',
        'team_id',
        'start_event_id',
        'started_at',
        'duration_seconds',
      });
      _uuid(timer['start_event_id']);
      _utc(timer['started_at']);
      final kind = const {
        'TIMEOUT': 'STANDARD',
        'PAUSED': 'PAUSE',
        'CHANGE_ENDS_PENDING': 'END_CHANGE',
      }[e['interruption']];
      _require(timer['kind'] == kind);
      if (kind == 'STANDARD') {
        _require(
          timer['team_id'] == context.teamAId ||
              timer['team_id'] == context.teamBId,
        );
        _require(
          _integer(
                e[timer['team_id'] == context.teamAId
                    ? 'timeouts_used_a'
                    : 'timeouts_used_b'],
              ) >
              0,
        );
      } else {
        _require(timer['team_id'] == null);
      }
      _require(
        kind == 'PAUSE'
            ? timer['duration_seconds'] == null
            : _integer(timer['duration_seconds']) == 60,
      );
    }
    _map(state['positions'], {
      'team_a_right',
      'team_a_left',
      'team_b_right',
      'team_b_left',
    });
    final projected = _map(_thaw(state));
    _project(projected);
    _require(
      _same(state['positions'], projected['positions']) &&
          state['score_call'] == projected['score_call'] &&
          e['receiver_player_id'] ==
              _map(projected['execution'])['receiver_player_id'],
    );
    return EngineState(state);
  }

  JsonMap _action(Object? value) {
    final action = _map(value);
    _require(
      action.containsKey('event_type') &&
          action.containsKey('payload') &&
          action.keys.every(
            const {
              'event_type',
              'payload',
              'event_id',
              'client_created_at',
            }.contains,
          ),
    );
    final kind = action['event_type'];
    _require(kind is String);
    final payload = _map(action['payload']);
    if (action.containsKey('event_id')) _uuid(action['event_id']);
    if (action.containsKey('client_created_at'))
      _utc(action['client_created_at']);
    switch (kind) {
      case 'GAME_SETUP_RECORDED':
      case 'GAME_STARTED':
        _map(payload, {'setup'});
        _setup(payload['setup']);
      case 'RALLY_WON':
        _map(payload, {'winning_team_id'});
        _uuid(payload['winning_team_id']);
      case 'TIMEOUT_STARTED':
        _map(payload, {'team_id', 'started_at'});
        _uuid(payload['team_id']);
        _utc(payload['started_at']);
      case 'TIMEOUT_ENDED':
      case 'PAUSE_ENDED':
        _map(payload, {'start_event_id', 'ended_at'});
        _uuid(payload['start_event_id']);
        _utc(payload['ended_at']);
      case 'REPLAY_RECORDED':
      case 'PAUSE_STARTED':
        _map(payload, {'reason'});
        _reason(payload['reason'], nullable: kind == 'REPLAY_RECORDED');
      case 'END_CHANGE_CONFIRMED':
        _map(payload, {
          'game_number',
          'team_a_end_before',
          'team_a_end_after',
          'reason',
        });
        _integer(payload['game_number'], 1);
        _reason(payload['reason']);
        _require(
          ['END_A', 'END_B'].contains(payload['team_a_end_before']) &&
              ['END_A', 'END_B'].contains(payload['team_a_end_after']),
        );
      case 'UNDO_APPLIED':
        _map(payload, {'target_event_id', 'reason'});
        _uuid(payload['target_event_id']);
        _reason(payload['reason'], nullable: true);
      case 'STATE_CORRECTION_APPLIED':
        break;
      case 'SUBMIT_RESULT':
        _map(payload, {
          'confirmed_event_seq',
          'game_scores',
          'winning_team_id',
        });
        _integer(payload['confirmed_event_seq'], 0);
        _uuid(payload['winning_team_id']);
        break;
      default:
        throw const ScoringError();
    }
    return action;
  }

  JsonMap _timer(JsonMap action, String kind, Object? team, Object? instant) {
    _require(action.containsKey('event_id'));
    return {
      'kind': kind,
      'team_id': team,
      'start_event_id': action['event_id'],
      'started_at': _stamp(instant),
      'duration_seconds': kind == 'PAUSE' ? null : 60,
    };
  }

  TransitionResult apply(
    Object? state,
    Object? action, {
    UndoFrame? undoFrame,
  }) {
    final before = validateState(state);
    final out = before.toJson();
    try {
      final command = _action(action), payload = _map(_map(action)['payload']);
      final kind = command['event_type'];
      final e = _child(out, 'execution'), end = _child(out, 'end_change');
      if (kind == 'SUBMIT_RESULT') {
        _require(
          e['lifecycle'] == 'FINISHED' && e['game_phase'] == 'FINISHED',
          'INVALID_TRANSITION',
        );
        _require(
          _sameState(payload['game_scores'], e['game_scores']) &&
              payload['winning_team_id'] == out['winner_team_id'],
        );
        return TransitionResult(before);
      }
      if (kind == 'STATE_CORRECTION_APPLIED') {
        throw const ScoringError('POLICY_NOT_CONFIGURED');
      }
      if (kind == 'UNDO_APPLIED') {
        _reason(payload['reason']);
        _require(
          undoFrame != null && undoFrame.eventId == payload['target_event_id'],
          'INVALID_TRANSITION',
        );
        final restored = validateState(undoFrame!.before);
        final after = validateState(undoFrame.after).toJson();
        final previous = _child(restored.toJson(), 'execution');
        _require(
          _sameState(before.toJson(), after) &&
              e['lifecycle'] == 'IN_PROGRESS' &&
              previous['lifecycle'] == 'IN_PROGRESS' &&
              e['game_phase'] == 'PLAYING' &&
              previous['game_phase'] == 'PLAYING' &&
              e['interruption'] == 'NONE' &&
              previous['interruption'] == 'NONE' &&
              _sameState(e['game_setup'], previous['game_setup']),
          'INVALID_TRANSITION',
        );
        return TransitionResult(restored);
      }
      if (kind == 'GAME_SETUP_RECORDED' || kind == 'GAME_STARTED') {
        _require(e['lifecycle'] == 'NOT_STARTED', 'INVALID_TRANSITION');
        final setup = _map(payload['setup']);
        _require(setup['game_number'] == 1, 'INVALID_TRANSITION');
        if (kind == 'GAME_SETUP_RECORDED')
          return TransitionResult(ready(setup));
        _require(
          e['game_phase'] == 'READY' && _same(setup, e['game_setup']),
          'INVALID_TRANSITION',
        );
        e['lifecycle'] = 'IN_PROGRESS';
        e['game_phase'] = 'PLAYING';
      } else {
        _require(
          e['lifecycle'] == 'IN_PROGRESS' && e['game_phase'] == 'PLAYING',
          'INVALID_TRANSITION',
        );
        if ([
          'RALLY_WON',
          'REPLAY_RECORDED',
          'TIMEOUT_STARTED',
          'PAUSE_STARTED',
        ].contains(kind)) {
          _require(e['interruption'] == 'NONE', 'INVALID_TRANSITION');
        }
        if (kind == 'RALLY_WON') {
          final winner = payload['winning_team_id'],
              serving = e['serving_team_id'];
          _require(winner == context.teamAId || winner == context.teamBId);
          if (winner == serving) {
            final side = winner == context.teamAId ? 'a' : 'b';
            final score = _score(e),
                scoreKey = 'team_${side}_score',
                rightKey = 'team_${side}_right_player_id';
            final points = _integer(score[scoreKey]) + 1;
            score[scoreKey] = points;
            e[rightKey] = _partner(winner, e[rightKey]);
            if (points == context.targetScore) {
              e['lifecycle'] = 'FINISHED';
              e['game_phase'] = 'FINISHED';
              out['winner_team_id'] = winner;
              out['timer'] = null;
            } else if (end['completed'] != true &&
                points >= context.changeEndsAt) {
              _require(command.containsKey('client_created_at'));
              end['pending'] = true;
              e['interruption'] = 'CHANGE_ENDS_PENDING';
              out['timer'] = _timer(
                command,
                'END_CHANGE',
                null,
                command['client_created_at'],
              );
            }
          } else if (e['server_number'] == 1) {
            e['server_number'] = 2;
            e['server_player_id'] = _partner(serving, e['server_player_id']);
          } else {
            e['serving_team_id'] = winner;
            e['server_number'] = 1;
            e['server_player_id'] =
                e[winner == context.teamAId
                    ? 'team_a_right_player_id'
                    : 'team_b_right_player_id'];
          }
        } else if (kind == 'TIMEOUT_STARTED') {
          final team = payload['team_id'];
          _require(team == context.teamAId || team == context.teamBId);
          final key = team == context.teamAId
              ? 'timeouts_used_a'
              : 'timeouts_used_b';
          final used = _integer(e[key]);
          _require(used < context.timeoutQuota, 'INVALID_TRANSITION');
          e[key] = used + 1;
          e['interruption'] = 'TIMEOUT';
          out['timer'] = _timer(
            command,
            'STANDARD',
            team,
            payload['started_at'],
          );
        } else if (kind == 'PAUSE_STARTED') {
          _require(command.containsKey('client_created_at'));
          e['interruption'] = 'PAUSED';
          out['timer'] = _timer(
            command,
            'PAUSE',
            null,
            command['client_created_at'],
          );
        } else if (kind == 'TIMEOUT_ENDED' || kind == 'PAUSE_ENDED') {
          final expected = kind == 'TIMEOUT_ENDED' ? 'TIMEOUT' : 'PAUSED';
          _require(
            e['interruption'] == expected && out['timer'] != null,
            'INVALID_TRANSITION',
          );
          final timer = _map(out['timer']);
          _require(
            payload['start_event_id'] == timer['start_event_id'],
            'INVALID_TRANSITION',
          );
          _require(
            !_utc(payload['ended_at']).isBefore(_utc(timer['started_at'])),
            'INVALID_TRANSITION',
          );
          e['interruption'] = 'NONE';
          out['timer'] = null;
        } else if (kind == 'END_CHANGE_CONFIRMED') {
          _require(
            e['interruption'] == 'CHANGE_ENDS_PENDING' &&
                end['pending'] == true,
            'INVALID_TRANSITION',
          );
          _require(
            payload['game_number'] == 1 &&
                payload['team_a_end_before'] == e['team_a_end'] &&
                payload['team_a_end_after'] != e['team_a_end'],
            'INVALID_TRANSITION',
          );
          e['team_a_end'] = payload['team_a_end_after'];
          e['interruption'] = 'NONE';
          out['timer'] = null;
          end['pending'] = false;
          end['completed'] = true;
        }
      }
    } on ScoringError catch (problem) {
      return TransitionResult(before, error: problem.code);
    }
    _project(out);
    return TransitionResult(validateState(out));
  }

  TransitionResult observeTimer(Object? state, Object? at) {
    final before = validateState(state);
    try {
      final observed = _utc(at), timerValue = before.toJson()['timer'];
      if (timerValue == null) return TransitionResult(before);
      final timer = _map(timerValue);
      final elapsed = observed
          .difference(_utc(timer['started_at']))
          .inMicroseconds;
      _require(elapsed >= 0);
      final duration = timer['duration_seconds'];
      final raw = duration == null
          ? null
          : (_integer(duration) * 1000000 - elapsed + 999999) ~/ 1000000;
      final remaining = raw == null ? null : (raw < 0 ? 0 : raw);
      return TransitionResult(
        before,
        timerView: TimerView(remaining, remaining != null && remaining <= 15),
      );
    } on ScoringError catch (problem) {
      return TransitionResult(before, error: problem.code);
    }
  }
}
