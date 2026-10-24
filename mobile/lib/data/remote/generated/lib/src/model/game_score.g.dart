// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_score.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$GameScore extends GameScore {
  @override
  final int gameNumber;
  @override
  final int teamAScore;
  @override
  final int teamBScore;

  factory _$GameScore([void Function(GameScoreBuilder)? updates]) =>
      (GameScoreBuilder()..update(updates))._build();

  _$GameScore._({
    required this.gameNumber,
    required this.teamAScore,
    required this.teamBScore,
  }) : super._();
  @override
  GameScore rebuild(void Function(GameScoreBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GameScoreBuilder toBuilder() => GameScoreBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GameScore &&
        gameNumber == other.gameNumber &&
        teamAScore == other.teamAScore &&
        teamBScore == other.teamBScore;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, gameNumber.hashCode);
    _$hash = $jc(_$hash, teamAScore.hashCode);
    _$hash = $jc(_$hash, teamBScore.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GameScore')
          ..add('gameNumber', gameNumber)
          ..add('teamAScore', teamAScore)
          ..add('teamBScore', teamBScore))
        .toString();
  }
}

class GameScoreBuilder implements Builder<GameScore, GameScoreBuilder> {
  _$GameScore? _$v;

  int? _gameNumber;
  int? get gameNumber => _$this._gameNumber;
  set gameNumber(int? gameNumber) => _$this._gameNumber = gameNumber;

  int? _teamAScore;
  int? get teamAScore => _$this._teamAScore;
  set teamAScore(int? teamAScore) => _$this._teamAScore = teamAScore;

  int? _teamBScore;
  int? get teamBScore => _$this._teamBScore;
  set teamBScore(int? teamBScore) => _$this._teamBScore = teamBScore;

  GameScoreBuilder() {
    GameScore._defaults(this);
  }

  GameScoreBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _gameNumber = $v.gameNumber;
      _teamAScore = $v.teamAScore;
      _teamBScore = $v.teamBScore;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GameScore other) {
    _$v = other as _$GameScore;
  }

  @override
  void update(void Function(GameScoreBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GameScore build() => _build();

  _$GameScore _build() {
    final _$result =
        _$v ??
        _$GameScore._(
          gameNumber: BuiltValueNullFieldError.checkNotNull(
            gameNumber,
            r'GameScore',
            'gameNumber',
          ),
          teamAScore: BuiltValueNullFieldError.checkNotNull(
            teamAScore,
            r'GameScore',
            'teamAScore',
          ),
          teamBScore: BuiltValueNullFieldError.checkNotNull(
            teamBScore,
            r'GameScore',
            'teamBScore',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
