// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'match_state.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const MatchStateGamePhaseEnum _$matchStateGamePhaseEnum_SETUP =
    const MatchStateGamePhaseEnum._('SETUP');
const MatchStateGamePhaseEnum _$matchStateGamePhaseEnum_READY =
    const MatchStateGamePhaseEnum._('READY');
const MatchStateGamePhaseEnum _$matchStateGamePhaseEnum_PLAYING =
    const MatchStateGamePhaseEnum._('PLAYING');
const MatchStateGamePhaseEnum _$matchStateGamePhaseEnum_FINISHED =
    const MatchStateGamePhaseEnum._('FINISHED');

MatchStateGamePhaseEnum _$matchStateGamePhaseEnumValueOf(String name) {
  switch (name) {
    case 'SETUP':
      return _$matchStateGamePhaseEnum_SETUP;
    case 'READY':
      return _$matchStateGamePhaseEnum_READY;
    case 'PLAYING':
      return _$matchStateGamePhaseEnum_PLAYING;
    case 'FINISHED':
      return _$matchStateGamePhaseEnum_FINISHED;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<MatchStateGamePhaseEnum> _$matchStateGamePhaseEnumValues =
    BuiltSet<MatchStateGamePhaseEnum>(const <MatchStateGamePhaseEnum>[
      _$matchStateGamePhaseEnum_SETUP,
      _$matchStateGamePhaseEnum_READY,
      _$matchStateGamePhaseEnum_PLAYING,
      _$matchStateGamePhaseEnum_FINISHED,
    ]);

const MatchStateInterruptionEnum _$matchStateInterruptionEnum_NONE =
    const MatchStateInterruptionEnum._('NONE');
const MatchStateInterruptionEnum _$matchStateInterruptionEnum_PAUSED =
    const MatchStateInterruptionEnum._('PAUSED');
const MatchStateInterruptionEnum _$matchStateInterruptionEnum_TIMEOUT =
    const MatchStateInterruptionEnum._('TIMEOUT');
const MatchStateInterruptionEnum
_$matchStateInterruptionEnum_CHANGE_ENDS_PENDING =
    const MatchStateInterruptionEnum._('CHANGE_ENDS_PENDING');
const MatchStateInterruptionEnum _$matchStateInterruptionEnum_BETWEEN_GAMES =
    const MatchStateInterruptionEnum._('BETWEEN_GAMES');

MatchStateInterruptionEnum _$matchStateInterruptionEnumValueOf(String name) {
  switch (name) {
    case 'NONE':
      return _$matchStateInterruptionEnum_NONE;
    case 'PAUSED':
      return _$matchStateInterruptionEnum_PAUSED;
    case 'TIMEOUT':
      return _$matchStateInterruptionEnum_TIMEOUT;
    case 'CHANGE_ENDS_PENDING':
      return _$matchStateInterruptionEnum_CHANGE_ENDS_PENDING;
    case 'BETWEEN_GAMES':
      return _$matchStateInterruptionEnum_BETWEEN_GAMES;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<MatchStateInterruptionEnum> _$matchStateInterruptionEnumValues =
    BuiltSet<MatchStateInterruptionEnum>(const <MatchStateInterruptionEnum>[
      _$matchStateInterruptionEnum_NONE,
      _$matchStateInterruptionEnum_PAUSED,
      _$matchStateInterruptionEnum_TIMEOUT,
      _$matchStateInterruptionEnum_CHANGE_ENDS_PENDING,
      _$matchStateInterruptionEnum_BETWEEN_GAMES,
    ]);

const MatchStateLifecycleEnum _$matchStateLifecycleEnum_NOT_STARTED =
    const MatchStateLifecycleEnum._('NOT_STARTED');
const MatchStateLifecycleEnum _$matchStateLifecycleEnum_IN_PROGRESS =
    const MatchStateLifecycleEnum._('IN_PROGRESS');
const MatchStateLifecycleEnum _$matchStateLifecycleEnum_FINISHED =
    const MatchStateLifecycleEnum._('FINISHED');

MatchStateLifecycleEnum _$matchStateLifecycleEnumValueOf(String name) {
  switch (name) {
    case 'NOT_STARTED':
      return _$matchStateLifecycleEnum_NOT_STARTED;
    case 'IN_PROGRESS':
      return _$matchStateLifecycleEnum_IN_PROGRESS;
    case 'FINISHED':
      return _$matchStateLifecycleEnum_FINISHED;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<MatchStateLifecycleEnum> _$matchStateLifecycleEnumValues =
    BuiltSet<MatchStateLifecycleEnum>(const <MatchStateLifecycleEnum>[
      _$matchStateLifecycleEnum_NOT_STARTED,
      _$matchStateLifecycleEnum_IN_PROGRESS,
      _$matchStateLifecycleEnum_FINISHED,
    ]);

const MatchStateTeamAEndEnum _$matchStateTeamAEndEnum_END_A =
    const MatchStateTeamAEndEnum._('END_A');
const MatchStateTeamAEndEnum _$matchStateTeamAEndEnum_END_B =
    const MatchStateTeamAEndEnum._('END_B');

MatchStateTeamAEndEnum _$matchStateTeamAEndEnumValueOf(String name) {
  switch (name) {
    case 'END_A':
      return _$matchStateTeamAEndEnum_END_A;
    case 'END_B':
      return _$matchStateTeamAEndEnum_END_B;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<MatchStateTeamAEndEnum> _$matchStateTeamAEndEnumValues =
    BuiltSet<MatchStateTeamAEndEnum>(const <MatchStateTeamAEndEnum>[
      _$matchStateTeamAEndEnum_END_A,
      _$matchStateTeamAEndEnum_END_B,
    ]);

Serializer<MatchStateGamePhaseEnum> _$matchStateGamePhaseEnumSerializer =
    _$MatchStateGamePhaseEnumSerializer();
Serializer<MatchStateInterruptionEnum> _$matchStateInterruptionEnumSerializer =
    _$MatchStateInterruptionEnumSerializer();
Serializer<MatchStateLifecycleEnum> _$matchStateLifecycleEnumSerializer =
    _$MatchStateLifecycleEnumSerializer();
Serializer<MatchStateTeamAEndEnum> _$matchStateTeamAEndEnumSerializer =
    _$MatchStateTeamAEndEnumSerializer();

class _$MatchStateGamePhaseEnumSerializer
    implements PrimitiveSerializer<MatchStateGamePhaseEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'SETUP': 'SETUP',
    'READY': 'READY',
    'PLAYING': 'PLAYING',
    'FINISHED': 'FINISHED',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'SETUP': 'SETUP',
    'READY': 'READY',
    'PLAYING': 'PLAYING',
    'FINISHED': 'FINISHED',
  };

  @override
  final Iterable<Type> types = const <Type>[MatchStateGamePhaseEnum];
  @override
  final String wireName = 'MatchStateGamePhaseEnum';

  @override
  Object serialize(
    Serializers serializers,
    MatchStateGamePhaseEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  MatchStateGamePhaseEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => MatchStateGamePhaseEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$MatchStateInterruptionEnumSerializer
    implements PrimitiveSerializer<MatchStateInterruptionEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'NONE': 'NONE',
    'PAUSED': 'PAUSED',
    'TIMEOUT': 'TIMEOUT',
    'CHANGE_ENDS_PENDING': 'CHANGE_ENDS_PENDING',
    'BETWEEN_GAMES': 'BETWEEN_GAMES',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'NONE': 'NONE',
    'PAUSED': 'PAUSED',
    'TIMEOUT': 'TIMEOUT',
    'CHANGE_ENDS_PENDING': 'CHANGE_ENDS_PENDING',
    'BETWEEN_GAMES': 'BETWEEN_GAMES',
  };

  @override
  final Iterable<Type> types = const <Type>[MatchStateInterruptionEnum];
  @override
  final String wireName = 'MatchStateInterruptionEnum';

  @override
  Object serialize(
    Serializers serializers,
    MatchStateInterruptionEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  MatchStateInterruptionEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => MatchStateInterruptionEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$MatchStateLifecycleEnumSerializer
    implements PrimitiveSerializer<MatchStateLifecycleEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'NOT_STARTED': 'NOT_STARTED',
    'IN_PROGRESS': 'IN_PROGRESS',
    'FINISHED': 'FINISHED',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'NOT_STARTED': 'NOT_STARTED',
    'IN_PROGRESS': 'IN_PROGRESS',
    'FINISHED': 'FINISHED',
  };

  @override
  final Iterable<Type> types = const <Type>[MatchStateLifecycleEnum];
  @override
  final String wireName = 'MatchStateLifecycleEnum';

  @override
  Object serialize(
    Serializers serializers,
    MatchStateLifecycleEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  MatchStateLifecycleEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => MatchStateLifecycleEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$MatchStateTeamAEndEnumSerializer
    implements PrimitiveSerializer<MatchStateTeamAEndEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'END_A': 'END_A',
    'END_B': 'END_B',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'END_A': 'END_A',
    'END_B': 'END_B',
  };

  @override
  final Iterable<Type> types = const <Type>[MatchStateTeamAEndEnum];
  @override
  final String wireName = 'MatchStateTeamAEndEnum';

  @override
  Object serialize(
    Serializers serializers,
    MatchStateTeamAEndEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  MatchStateTeamAEndEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => MatchStateTeamAEndEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$MatchState extends MatchState {
  @override
  final MatchStateGamePhaseEnum gamePhase;
  @override
  final BuiltList<GameScore> gameScores;
  @override
  final GameSetup gameSetup;
  @override
  final MatchStateInterruptionEnum interruption;
  @override
  final MatchStateLifecycleEnum lifecycle;
  @override
  final String? receiverPlayerId;
  @override
  final int? serverNumber;
  @override
  final String? serverPlayerId;
  @override
  final String? servingTeamId;
  @override
  final MatchStateTeamAEndEnum teamAEnd;
  @override
  final String? teamARightPlayerId;
  @override
  final String? teamBRightPlayerId;
  @override
  final int timeoutsUsedA;
  @override
  final int timeoutsUsedB;

  factory _$MatchState([void Function(MatchStateBuilder)? updates]) =>
      (MatchStateBuilder()..update(updates))._build();

  _$MatchState._({
    required this.gamePhase,
    required this.gameScores,
    required this.gameSetup,
    required this.interruption,
    required this.lifecycle,
    this.receiverPlayerId,
    this.serverNumber,
    this.serverPlayerId,
    this.servingTeamId,
    required this.teamAEnd,
    this.teamARightPlayerId,
    this.teamBRightPlayerId,
    required this.timeoutsUsedA,
    required this.timeoutsUsedB,
  }) : super._();
  @override
  MatchState rebuild(void Function(MatchStateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  MatchStateBuilder toBuilder() => MatchStateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is MatchState &&
        gamePhase == other.gamePhase &&
        gameScores == other.gameScores &&
        gameSetup == other.gameSetup &&
        interruption == other.interruption &&
        lifecycle == other.lifecycle &&
        receiverPlayerId == other.receiverPlayerId &&
        serverNumber == other.serverNumber &&
        serverPlayerId == other.serverPlayerId &&
        servingTeamId == other.servingTeamId &&
        teamAEnd == other.teamAEnd &&
        teamARightPlayerId == other.teamARightPlayerId &&
        teamBRightPlayerId == other.teamBRightPlayerId &&
        timeoutsUsedA == other.timeoutsUsedA &&
        timeoutsUsedB == other.timeoutsUsedB;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, gamePhase.hashCode);
    _$hash = $jc(_$hash, gameScores.hashCode);
    _$hash = $jc(_$hash, gameSetup.hashCode);
    _$hash = $jc(_$hash, interruption.hashCode);
    _$hash = $jc(_$hash, lifecycle.hashCode);
    _$hash = $jc(_$hash, receiverPlayerId.hashCode);
    _$hash = $jc(_$hash, serverNumber.hashCode);
    _$hash = $jc(_$hash, serverPlayerId.hashCode);
    _$hash = $jc(_$hash, servingTeamId.hashCode);
    _$hash = $jc(_$hash, teamAEnd.hashCode);
    _$hash = $jc(_$hash, teamARightPlayerId.hashCode);
    _$hash = $jc(_$hash, teamBRightPlayerId.hashCode);
    _$hash = $jc(_$hash, timeoutsUsedA.hashCode);
    _$hash = $jc(_$hash, timeoutsUsedB.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'MatchState')
          ..add('gamePhase', gamePhase)
          ..add('gameScores', gameScores)
          ..add('gameSetup', gameSetup)
          ..add('interruption', interruption)
          ..add('lifecycle', lifecycle)
          ..add('receiverPlayerId', receiverPlayerId)
          ..add('serverNumber', serverNumber)
          ..add('serverPlayerId', serverPlayerId)
          ..add('servingTeamId', servingTeamId)
          ..add('teamAEnd', teamAEnd)
          ..add('teamARightPlayerId', teamARightPlayerId)
          ..add('teamBRightPlayerId', teamBRightPlayerId)
          ..add('timeoutsUsedA', timeoutsUsedA)
          ..add('timeoutsUsedB', timeoutsUsedB))
        .toString();
  }
}

class MatchStateBuilder implements Builder<MatchState, MatchStateBuilder> {
  _$MatchState? _$v;

  MatchStateGamePhaseEnum? _gamePhase;
  MatchStateGamePhaseEnum? get gamePhase => _$this._gamePhase;
  set gamePhase(MatchStateGamePhaseEnum? gamePhase) =>
      _$this._gamePhase = gamePhase;

  ListBuilder<GameScore>? _gameScores;
  ListBuilder<GameScore> get gameScores =>
      _$this._gameScores ??= ListBuilder<GameScore>();
  set gameScores(ListBuilder<GameScore>? gameScores) =>
      _$this._gameScores = gameScores;

  GameSetupBuilder? _gameSetup;
  GameSetupBuilder get gameSetup => _$this._gameSetup ??= GameSetupBuilder();
  set gameSetup(GameSetupBuilder? gameSetup) => _$this._gameSetup = gameSetup;

  MatchStateInterruptionEnum? _interruption;
  MatchStateInterruptionEnum? get interruption => _$this._interruption;
  set interruption(MatchStateInterruptionEnum? interruption) =>
      _$this._interruption = interruption;

  MatchStateLifecycleEnum? _lifecycle;
  MatchStateLifecycleEnum? get lifecycle => _$this._lifecycle;
  set lifecycle(MatchStateLifecycleEnum? lifecycle) =>
      _$this._lifecycle = lifecycle;

  String? _receiverPlayerId;
  String? get receiverPlayerId => _$this._receiverPlayerId;
  set receiverPlayerId(String? receiverPlayerId) =>
      _$this._receiverPlayerId = receiverPlayerId;

  int? _serverNumber;
  int? get serverNumber => _$this._serverNumber;
  set serverNumber(int? serverNumber) => _$this._serverNumber = serverNumber;

  String? _serverPlayerId;
  String? get serverPlayerId => _$this._serverPlayerId;
  set serverPlayerId(String? serverPlayerId) =>
      _$this._serverPlayerId = serverPlayerId;

  String? _servingTeamId;
  String? get servingTeamId => _$this._servingTeamId;
  set servingTeamId(String? servingTeamId) =>
      _$this._servingTeamId = servingTeamId;

  MatchStateTeamAEndEnum? _teamAEnd;
  MatchStateTeamAEndEnum? get teamAEnd => _$this._teamAEnd;
  set teamAEnd(MatchStateTeamAEndEnum? teamAEnd) => _$this._teamAEnd = teamAEnd;

  String? _teamARightPlayerId;
  String? get teamARightPlayerId => _$this._teamARightPlayerId;
  set teamARightPlayerId(String? teamARightPlayerId) =>
      _$this._teamARightPlayerId = teamARightPlayerId;

  String? _teamBRightPlayerId;
  String? get teamBRightPlayerId => _$this._teamBRightPlayerId;
  set teamBRightPlayerId(String? teamBRightPlayerId) =>
      _$this._teamBRightPlayerId = teamBRightPlayerId;

  int? _timeoutsUsedA;
  int? get timeoutsUsedA => _$this._timeoutsUsedA;
  set timeoutsUsedA(int? timeoutsUsedA) =>
      _$this._timeoutsUsedA = timeoutsUsedA;

  int? _timeoutsUsedB;
  int? get timeoutsUsedB => _$this._timeoutsUsedB;
  set timeoutsUsedB(int? timeoutsUsedB) =>
      _$this._timeoutsUsedB = timeoutsUsedB;

  MatchStateBuilder() {
    MatchState._defaults(this);
  }

  MatchStateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _gamePhase = $v.gamePhase;
      _gameScores = $v.gameScores.toBuilder();
      _gameSetup = $v.gameSetup.toBuilder();
      _interruption = $v.interruption;
      _lifecycle = $v.lifecycle;
      _receiverPlayerId = $v.receiverPlayerId;
      _serverNumber = $v.serverNumber;
      _serverPlayerId = $v.serverPlayerId;
      _servingTeamId = $v.servingTeamId;
      _teamAEnd = $v.teamAEnd;
      _teamARightPlayerId = $v.teamARightPlayerId;
      _teamBRightPlayerId = $v.teamBRightPlayerId;
      _timeoutsUsedA = $v.timeoutsUsedA;
      _timeoutsUsedB = $v.timeoutsUsedB;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(MatchState other) {
    _$v = other as _$MatchState;
  }

  @override
  void update(void Function(MatchStateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  MatchState build() => _build();

  _$MatchState _build() {
    _$MatchState _$result;
    try {
      _$result =
          _$v ??
          _$MatchState._(
            gamePhase: BuiltValueNullFieldError.checkNotNull(
              gamePhase,
              r'MatchState',
              'gamePhase',
            ),
            gameScores: gameScores.build(),
            gameSetup: gameSetup.build(),
            interruption: BuiltValueNullFieldError.checkNotNull(
              interruption,
              r'MatchState',
              'interruption',
            ),
            lifecycle: BuiltValueNullFieldError.checkNotNull(
              lifecycle,
              r'MatchState',
              'lifecycle',
            ),
            receiverPlayerId: receiverPlayerId,
            serverNumber: serverNumber,
            serverPlayerId: serverPlayerId,
            servingTeamId: servingTeamId,
            teamAEnd: BuiltValueNullFieldError.checkNotNull(
              teamAEnd,
              r'MatchState',
              'teamAEnd',
            ),
            teamARightPlayerId: teamARightPlayerId,
            teamBRightPlayerId: teamBRightPlayerId,
            timeoutsUsedA: BuiltValueNullFieldError.checkNotNull(
              timeoutsUsedA,
              r'MatchState',
              'timeoutsUsedA',
            ),
            timeoutsUsedB: BuiltValueNullFieldError.checkNotNull(
              timeoutsUsedB,
              r'MatchState',
              'timeoutsUsedB',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'gameScores';
        gameScores.build();
        _$failedField = 'gameSetup';
        gameSetup.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'MatchState',
          _$failedField,
          e.toString(),
        );
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
