// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'group_pair_view.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$GroupPairView extends GroupPairView {
  @override
  final String matchId;
  @override
  final String teamAId;
  @override
  final String teamBId;

  factory _$GroupPairView([void Function(GroupPairViewBuilder)? updates]) =>
      (GroupPairViewBuilder()..update(updates))._build();

  _$GroupPairView._({
    required this.matchId,
    required this.teamAId,
    required this.teamBId,
  }) : super._();
  @override
  GroupPairView rebuild(void Function(GroupPairViewBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GroupPairViewBuilder toBuilder() => GroupPairViewBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GroupPairView &&
        matchId == other.matchId &&
        teamAId == other.teamAId &&
        teamBId == other.teamBId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, matchId.hashCode);
    _$hash = $jc(_$hash, teamAId.hashCode);
    _$hash = $jc(_$hash, teamBId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GroupPairView')
          ..add('matchId', matchId)
          ..add('teamAId', teamAId)
          ..add('teamBId', teamBId))
        .toString();
  }
}

class GroupPairViewBuilder
    implements Builder<GroupPairView, GroupPairViewBuilder> {
  _$GroupPairView? _$v;

  String? _matchId;
  String? get matchId => _$this._matchId;
  set matchId(String? matchId) => _$this._matchId = matchId;

  String? _teamAId;
  String? get teamAId => _$this._teamAId;
  set teamAId(String? teamAId) => _$this._teamAId = teamAId;

  String? _teamBId;
  String? get teamBId => _$this._teamBId;
  set teamBId(String? teamBId) => _$this._teamBId = teamBId;

  GroupPairViewBuilder() {
    GroupPairView._defaults(this);
  }

  GroupPairViewBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _matchId = $v.matchId;
      _teamAId = $v.teamAId;
      _teamBId = $v.teamBId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GroupPairView other) {
    _$v = other as _$GroupPairView;
  }

  @override
  void update(void Function(GroupPairViewBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GroupPairView build() => _build();

  _$GroupPairView _build() {
    final _$result =
        _$v ??
        _$GroupPairView._(
          matchId: BuiltValueNullFieldError.checkNotNull(
            matchId,
            r'GroupPairView',
            'matchId',
          ),
          teamAId: BuiltValueNullFieldError.checkNotNull(
            teamAId,
            r'GroupPairView',
            'teamAId',
          ),
          teamBId: BuiltValueNullFieldError.checkNotNull(
            teamBId,
            r'GroupPairView',
            'teamBId',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
