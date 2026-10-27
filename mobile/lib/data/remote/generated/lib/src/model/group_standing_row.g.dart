// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'group_standing_row.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$GroupStandingRow extends GroupStandingRow {
  @override
  final int confirmedMatches;
  @override
  final int losses;
  @override
  final int pointsAgainst;
  @override
  final int pointsFor;
  @override
  final int? rank;
  @override
  final int? rankRangeEnd;
  @override
  final int? rankRangeStart;
  @override
  final String teamId;
  @override
  final String? tieGroupId;
  @override
  final int wins;

  factory _$GroupStandingRow([
    void Function(GroupStandingRowBuilder)? updates,
  ]) => (GroupStandingRowBuilder()..update(updates))._build();

  _$GroupStandingRow._({
    required this.confirmedMatches,
    required this.losses,
    required this.pointsAgainst,
    required this.pointsFor,
    this.rank,
    this.rankRangeEnd,
    this.rankRangeStart,
    required this.teamId,
    this.tieGroupId,
    required this.wins,
  }) : super._();
  @override
  GroupStandingRow rebuild(void Function(GroupStandingRowBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GroupStandingRowBuilder toBuilder() =>
      GroupStandingRowBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GroupStandingRow &&
        confirmedMatches == other.confirmedMatches &&
        losses == other.losses &&
        pointsAgainst == other.pointsAgainst &&
        pointsFor == other.pointsFor &&
        rank == other.rank &&
        rankRangeEnd == other.rankRangeEnd &&
        rankRangeStart == other.rankRangeStart &&
        teamId == other.teamId &&
        tieGroupId == other.tieGroupId &&
        wins == other.wins;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, confirmedMatches.hashCode);
    _$hash = $jc(_$hash, losses.hashCode);
    _$hash = $jc(_$hash, pointsAgainst.hashCode);
    _$hash = $jc(_$hash, pointsFor.hashCode);
    _$hash = $jc(_$hash, rank.hashCode);
    _$hash = $jc(_$hash, rankRangeEnd.hashCode);
    _$hash = $jc(_$hash, rankRangeStart.hashCode);
    _$hash = $jc(_$hash, teamId.hashCode);
    _$hash = $jc(_$hash, tieGroupId.hashCode);
    _$hash = $jc(_$hash, wins.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GroupStandingRow')
          ..add('confirmedMatches', confirmedMatches)
          ..add('losses', losses)
          ..add('pointsAgainst', pointsAgainst)
          ..add('pointsFor', pointsFor)
          ..add('rank', rank)
          ..add('rankRangeEnd', rankRangeEnd)
          ..add('rankRangeStart', rankRangeStart)
          ..add('teamId', teamId)
          ..add('tieGroupId', tieGroupId)
          ..add('wins', wins))
        .toString();
  }
}

class GroupStandingRowBuilder
    implements Builder<GroupStandingRow, GroupStandingRowBuilder> {
  _$GroupStandingRow? _$v;

  int? _confirmedMatches;
  int? get confirmedMatches => _$this._confirmedMatches;
  set confirmedMatches(int? confirmedMatches) =>
      _$this._confirmedMatches = confirmedMatches;

  int? _losses;
  int? get losses => _$this._losses;
  set losses(int? losses) => _$this._losses = losses;

  int? _pointsAgainst;
  int? get pointsAgainst => _$this._pointsAgainst;
  set pointsAgainst(int? pointsAgainst) =>
      _$this._pointsAgainst = pointsAgainst;

  int? _pointsFor;
  int? get pointsFor => _$this._pointsFor;
  set pointsFor(int? pointsFor) => _$this._pointsFor = pointsFor;

  int? _rank;
  int? get rank => _$this._rank;
  set rank(int? rank) => _$this._rank = rank;

  int? _rankRangeEnd;
  int? get rankRangeEnd => _$this._rankRangeEnd;
  set rankRangeEnd(int? rankRangeEnd) => _$this._rankRangeEnd = rankRangeEnd;

  int? _rankRangeStart;
  int? get rankRangeStart => _$this._rankRangeStart;
  set rankRangeStart(int? rankRangeStart) =>
      _$this._rankRangeStart = rankRangeStart;

  String? _teamId;
  String? get teamId => _$this._teamId;
  set teamId(String? teamId) => _$this._teamId = teamId;

  String? _tieGroupId;
  String? get tieGroupId => _$this._tieGroupId;
  set tieGroupId(String? tieGroupId) => _$this._tieGroupId = tieGroupId;

  int? _wins;
  int? get wins => _$this._wins;
  set wins(int? wins) => _$this._wins = wins;

  GroupStandingRowBuilder() {
    GroupStandingRow._defaults(this);
  }

  GroupStandingRowBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _confirmedMatches = $v.confirmedMatches;
      _losses = $v.losses;
      _pointsAgainst = $v.pointsAgainst;
      _pointsFor = $v.pointsFor;
      _rank = $v.rank;
      _rankRangeEnd = $v.rankRangeEnd;
      _rankRangeStart = $v.rankRangeStart;
      _teamId = $v.teamId;
      _tieGroupId = $v.tieGroupId;
      _wins = $v.wins;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GroupStandingRow other) {
    _$v = other as _$GroupStandingRow;
  }

  @override
  void update(void Function(GroupStandingRowBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GroupStandingRow build() => _build();

  _$GroupStandingRow _build() {
    final _$result =
        _$v ??
        _$GroupStandingRow._(
          confirmedMatches: BuiltValueNullFieldError.checkNotNull(
            confirmedMatches,
            r'GroupStandingRow',
            'confirmedMatches',
          ),
          losses: BuiltValueNullFieldError.checkNotNull(
            losses,
            r'GroupStandingRow',
            'losses',
          ),
          pointsAgainst: BuiltValueNullFieldError.checkNotNull(
            pointsAgainst,
            r'GroupStandingRow',
            'pointsAgainst',
          ),
          pointsFor: BuiltValueNullFieldError.checkNotNull(
            pointsFor,
            r'GroupStandingRow',
            'pointsFor',
          ),
          rank: rank,
          rankRangeEnd: rankRangeEnd,
          rankRangeStart: rankRangeStart,
          teamId: BuiltValueNullFieldError.checkNotNull(
            teamId,
            r'GroupStandingRow',
            'teamId',
          ),
          tieGroupId: tieGroupId,
          wins: BuiltValueNullFieldError.checkNotNull(
            wins,
            r'GroupStandingRow',
            'wins',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
