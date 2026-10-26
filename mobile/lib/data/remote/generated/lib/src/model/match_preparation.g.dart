// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'match_preparation.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$MatchPreparation extends MatchPreparation {
  @override
  final String? courtId;
  @override
  final String? courtName;
  @override
  final String divisionId;
  @override
  final String divisionName;
  @override
  final String lifecycle;
  @override
  final String matchId;
  @override
  final DateTime? plannedStart;
  @override
  final BuiltList<PreparationPlayer> playersA;
  @override
  final BuiltList<PreparationPlayer> playersB;
  @override
  final String? roundName;
  @override
  final String? ruleProfileId;
  @override
  final String? rulesetVersion;
  @override
  final String? teamAId;
  @override
  final String? teamBId;
  @override
  final String tournamentId;
  @override
  final String tournamentName;

  factory _$MatchPreparation([
    void Function(MatchPreparationBuilder)? updates,
  ]) => (MatchPreparationBuilder()..update(updates))._build();

  _$MatchPreparation._({
    this.courtId,
    this.courtName,
    required this.divisionId,
    required this.divisionName,
    required this.lifecycle,
    required this.matchId,
    this.plannedStart,
    required this.playersA,
    required this.playersB,
    this.roundName,
    this.ruleProfileId,
    this.rulesetVersion,
    this.teamAId,
    this.teamBId,
    required this.tournamentId,
    required this.tournamentName,
  }) : super._();
  @override
  MatchPreparation rebuild(void Function(MatchPreparationBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  MatchPreparationBuilder toBuilder() =>
      MatchPreparationBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is MatchPreparation &&
        courtId == other.courtId &&
        courtName == other.courtName &&
        divisionId == other.divisionId &&
        divisionName == other.divisionName &&
        lifecycle == other.lifecycle &&
        matchId == other.matchId &&
        plannedStart == other.plannedStart &&
        playersA == other.playersA &&
        playersB == other.playersB &&
        roundName == other.roundName &&
        ruleProfileId == other.ruleProfileId &&
        rulesetVersion == other.rulesetVersion &&
        teamAId == other.teamAId &&
        teamBId == other.teamBId &&
        tournamentId == other.tournamentId &&
        tournamentName == other.tournamentName;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, courtId.hashCode);
    _$hash = $jc(_$hash, courtName.hashCode);
    _$hash = $jc(_$hash, divisionId.hashCode);
    _$hash = $jc(_$hash, divisionName.hashCode);
    _$hash = $jc(_$hash, lifecycle.hashCode);
    _$hash = $jc(_$hash, matchId.hashCode);
    _$hash = $jc(_$hash, plannedStart.hashCode);
    _$hash = $jc(_$hash, playersA.hashCode);
    _$hash = $jc(_$hash, playersB.hashCode);
    _$hash = $jc(_$hash, roundName.hashCode);
    _$hash = $jc(_$hash, ruleProfileId.hashCode);
    _$hash = $jc(_$hash, rulesetVersion.hashCode);
    _$hash = $jc(_$hash, teamAId.hashCode);
    _$hash = $jc(_$hash, teamBId.hashCode);
    _$hash = $jc(_$hash, tournamentId.hashCode);
    _$hash = $jc(_$hash, tournamentName.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'MatchPreparation')
          ..add('courtId', courtId)
          ..add('courtName', courtName)
          ..add('divisionId', divisionId)
          ..add('divisionName', divisionName)
          ..add('lifecycle', lifecycle)
          ..add('matchId', matchId)
          ..add('plannedStart', plannedStart)
          ..add('playersA', playersA)
          ..add('playersB', playersB)
          ..add('roundName', roundName)
          ..add('ruleProfileId', ruleProfileId)
          ..add('rulesetVersion', rulesetVersion)
          ..add('teamAId', teamAId)
          ..add('teamBId', teamBId)
          ..add('tournamentId', tournamentId)
          ..add('tournamentName', tournamentName))
        .toString();
  }
}

class MatchPreparationBuilder
    implements Builder<MatchPreparation, MatchPreparationBuilder> {
  _$MatchPreparation? _$v;

  String? _courtId;
  String? get courtId => _$this._courtId;
  set courtId(String? courtId) => _$this._courtId = courtId;

  String? _courtName;
  String? get courtName => _$this._courtName;
  set courtName(String? courtName) => _$this._courtName = courtName;

  String? _divisionId;
  String? get divisionId => _$this._divisionId;
  set divisionId(String? divisionId) => _$this._divisionId = divisionId;

  String? _divisionName;
  String? get divisionName => _$this._divisionName;
  set divisionName(String? divisionName) => _$this._divisionName = divisionName;

  String? _lifecycle;
  String? get lifecycle => _$this._lifecycle;
  set lifecycle(String? lifecycle) => _$this._lifecycle = lifecycle;

  String? _matchId;
  String? get matchId => _$this._matchId;
  set matchId(String? matchId) => _$this._matchId = matchId;

  DateTime? _plannedStart;
  DateTime? get plannedStart => _$this._plannedStart;
  set plannedStart(DateTime? plannedStart) =>
      _$this._plannedStart = plannedStart;

  ListBuilder<PreparationPlayer>? _playersA;
  ListBuilder<PreparationPlayer> get playersA =>
      _$this._playersA ??= ListBuilder<PreparationPlayer>();
  set playersA(ListBuilder<PreparationPlayer>? playersA) =>
      _$this._playersA = playersA;

  ListBuilder<PreparationPlayer>? _playersB;
  ListBuilder<PreparationPlayer> get playersB =>
      _$this._playersB ??= ListBuilder<PreparationPlayer>();
  set playersB(ListBuilder<PreparationPlayer>? playersB) =>
      _$this._playersB = playersB;

  String? _roundName;
  String? get roundName => _$this._roundName;
  set roundName(String? roundName) => _$this._roundName = roundName;

  String? _ruleProfileId;
  String? get ruleProfileId => _$this._ruleProfileId;
  set ruleProfileId(String? ruleProfileId) =>
      _$this._ruleProfileId = ruleProfileId;

  String? _rulesetVersion;
  String? get rulesetVersion => _$this._rulesetVersion;
  set rulesetVersion(String? rulesetVersion) =>
      _$this._rulesetVersion = rulesetVersion;

  String? _teamAId;
  String? get teamAId => _$this._teamAId;
  set teamAId(String? teamAId) => _$this._teamAId = teamAId;

  String? _teamBId;
  String? get teamBId => _$this._teamBId;
  set teamBId(String? teamBId) => _$this._teamBId = teamBId;

  String? _tournamentId;
  String? get tournamentId => _$this._tournamentId;
  set tournamentId(String? tournamentId) => _$this._tournamentId = tournamentId;

  String? _tournamentName;
  String? get tournamentName => _$this._tournamentName;
  set tournamentName(String? tournamentName) =>
      _$this._tournamentName = tournamentName;

  MatchPreparationBuilder() {
    MatchPreparation._defaults(this);
  }

  MatchPreparationBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _courtId = $v.courtId;
      _courtName = $v.courtName;
      _divisionId = $v.divisionId;
      _divisionName = $v.divisionName;
      _lifecycle = $v.lifecycle;
      _matchId = $v.matchId;
      _plannedStart = $v.plannedStart;
      _playersA = $v.playersA.toBuilder();
      _playersB = $v.playersB.toBuilder();
      _roundName = $v.roundName;
      _ruleProfileId = $v.ruleProfileId;
      _rulesetVersion = $v.rulesetVersion;
      _teamAId = $v.teamAId;
      _teamBId = $v.teamBId;
      _tournamentId = $v.tournamentId;
      _tournamentName = $v.tournamentName;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(MatchPreparation other) {
    _$v = other as _$MatchPreparation;
  }

  @override
  void update(void Function(MatchPreparationBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  MatchPreparation build() => _build();

  _$MatchPreparation _build() {
    _$MatchPreparation _$result;
    try {
      _$result =
          _$v ??
          _$MatchPreparation._(
            courtId: courtId,
            courtName: courtName,
            divisionId: BuiltValueNullFieldError.checkNotNull(
              divisionId,
              r'MatchPreparation',
              'divisionId',
            ),
            divisionName: BuiltValueNullFieldError.checkNotNull(
              divisionName,
              r'MatchPreparation',
              'divisionName',
            ),
            lifecycle: BuiltValueNullFieldError.checkNotNull(
              lifecycle,
              r'MatchPreparation',
              'lifecycle',
            ),
            matchId: BuiltValueNullFieldError.checkNotNull(
              matchId,
              r'MatchPreparation',
              'matchId',
            ),
            plannedStart: plannedStart,
            playersA: playersA.build(),
            playersB: playersB.build(),
            roundName: roundName,
            ruleProfileId: ruleProfileId,
            rulesetVersion: rulesetVersion,
            teamAId: teamAId,
            teamBId: teamBId,
            tournamentId: BuiltValueNullFieldError.checkNotNull(
              tournamentId,
              r'MatchPreparation',
              'tournamentId',
            ),
            tournamentName: BuiltValueNullFieldError.checkNotNull(
              tournamentName,
              r'MatchPreparation',
              'tournamentName',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'playersA';
        playersA.build();
        _$failedField = 'playersB';
        playersB.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'MatchPreparation',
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
