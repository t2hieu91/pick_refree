// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_setup.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const GameSetupTeamAEndEnum _$gameSetupTeamAEndEnum_END_A =
    const GameSetupTeamAEndEnum._('END_A');
const GameSetupTeamAEndEnum _$gameSetupTeamAEndEnum_END_B =
    const GameSetupTeamAEndEnum._('END_B');

GameSetupTeamAEndEnum _$gameSetupTeamAEndEnumValueOf(String name) {
  switch (name) {
    case 'END_A':
      return _$gameSetupTeamAEndEnum_END_A;
    case 'END_B':
      return _$gameSetupTeamAEndEnum_END_B;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<GameSetupTeamAEndEnum> _$gameSetupTeamAEndEnumValues =
    BuiltSet<GameSetupTeamAEndEnum>(const <GameSetupTeamAEndEnum>[
      _$gameSetupTeamAEndEnum_END_A,
      _$gameSetupTeamAEndEnum_END_B,
    ]);

Serializer<GameSetupTeamAEndEnum> _$gameSetupTeamAEndEnumSerializer =
    _$GameSetupTeamAEndEnumSerializer();

class _$GameSetupTeamAEndEnumSerializer
    implements PrimitiveSerializer<GameSetupTeamAEndEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'END_A': 'END_A',
    'END_B': 'END_B',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'END_A': 'END_A',
    'END_B': 'END_B',
  };

  @override
  final Iterable<Type> types = const <Type>[GameSetupTeamAEndEnum];
  @override
  final String wireName = 'GameSetupTeamAEndEnum';

  @override
  Object serialize(
    Serializers serializers,
    GameSetupTeamAEndEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  GameSetupTeamAEndEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => GameSetupTeamAEndEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$GameSetup extends GameSetup {
  @override
  final String firstServingTeamId;
  @override
  final int gameNumber;
  @override
  final String startingServerA;
  @override
  final String startingServerB;
  @override
  final GameSetupTeamAEndEnum teamAEnd;

  factory _$GameSetup([void Function(GameSetupBuilder)? updates]) =>
      (GameSetupBuilder()..update(updates))._build();

  _$GameSetup._({
    required this.firstServingTeamId,
    required this.gameNumber,
    required this.startingServerA,
    required this.startingServerB,
    required this.teamAEnd,
  }) : super._();
  @override
  GameSetup rebuild(void Function(GameSetupBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GameSetupBuilder toBuilder() => GameSetupBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GameSetup &&
        firstServingTeamId == other.firstServingTeamId &&
        gameNumber == other.gameNumber &&
        startingServerA == other.startingServerA &&
        startingServerB == other.startingServerB &&
        teamAEnd == other.teamAEnd;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, firstServingTeamId.hashCode);
    _$hash = $jc(_$hash, gameNumber.hashCode);
    _$hash = $jc(_$hash, startingServerA.hashCode);
    _$hash = $jc(_$hash, startingServerB.hashCode);
    _$hash = $jc(_$hash, teamAEnd.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GameSetup')
          ..add('firstServingTeamId', firstServingTeamId)
          ..add('gameNumber', gameNumber)
          ..add('startingServerA', startingServerA)
          ..add('startingServerB', startingServerB)
          ..add('teamAEnd', teamAEnd))
        .toString();
  }
}

class GameSetupBuilder implements Builder<GameSetup, GameSetupBuilder> {
  _$GameSetup? _$v;

  String? _firstServingTeamId;
  String? get firstServingTeamId => _$this._firstServingTeamId;
  set firstServingTeamId(String? firstServingTeamId) =>
      _$this._firstServingTeamId = firstServingTeamId;

  int? _gameNumber;
  int? get gameNumber => _$this._gameNumber;
  set gameNumber(int? gameNumber) => _$this._gameNumber = gameNumber;

  String? _startingServerA;
  String? get startingServerA => _$this._startingServerA;
  set startingServerA(String? startingServerA) =>
      _$this._startingServerA = startingServerA;

  String? _startingServerB;
  String? get startingServerB => _$this._startingServerB;
  set startingServerB(String? startingServerB) =>
      _$this._startingServerB = startingServerB;

  GameSetupTeamAEndEnum? _teamAEnd;
  GameSetupTeamAEndEnum? get teamAEnd => _$this._teamAEnd;
  set teamAEnd(GameSetupTeamAEndEnum? teamAEnd) => _$this._teamAEnd = teamAEnd;

  GameSetupBuilder() {
    GameSetup._defaults(this);
  }

  GameSetupBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _firstServingTeamId = $v.firstServingTeamId;
      _gameNumber = $v.gameNumber;
      _startingServerA = $v.startingServerA;
      _startingServerB = $v.startingServerB;
      _teamAEnd = $v.teamAEnd;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GameSetup other) {
    _$v = other as _$GameSetup;
  }

  @override
  void update(void Function(GameSetupBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GameSetup build() => _build();

  _$GameSetup _build() {
    final _$result =
        _$v ??
        _$GameSetup._(
          firstServingTeamId: BuiltValueNullFieldError.checkNotNull(
            firstServingTeamId,
            r'GameSetup',
            'firstServingTeamId',
          ),
          gameNumber: BuiltValueNullFieldError.checkNotNull(
            gameNumber,
            r'GameSetup',
            'gameNumber',
          ),
          startingServerA: BuiltValueNullFieldError.checkNotNull(
            startingServerA,
            r'GameSetup',
            'startingServerA',
          ),
          startingServerB: BuiltValueNullFieldError.checkNotNull(
            startingServerB,
            r'GameSetup',
            'startingServerB',
          ),
          teamAEnd: BuiltValueNullFieldError.checkNotNull(
            teamAEnd,
            r'GameSetup',
            'teamAEnd',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
