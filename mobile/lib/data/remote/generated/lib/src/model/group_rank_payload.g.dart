// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'group_rank_payload.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$GroupRankPayload extends GroupRankPayload {
  @override
  final String groupId;
  @override
  final int rank;

  factory _$GroupRankPayload([
    void Function(GroupRankPayloadBuilder)? updates,
  ]) => (GroupRankPayloadBuilder()..update(updates))._build();

  _$GroupRankPayload._({required this.groupId, required this.rank}) : super._();
  @override
  GroupRankPayload rebuild(void Function(GroupRankPayloadBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GroupRankPayloadBuilder toBuilder() =>
      GroupRankPayloadBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GroupRankPayload &&
        groupId == other.groupId &&
        rank == other.rank;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, groupId.hashCode);
    _$hash = $jc(_$hash, rank.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GroupRankPayload')
          ..add('groupId', groupId)
          ..add('rank', rank))
        .toString();
  }
}

class GroupRankPayloadBuilder
    implements Builder<GroupRankPayload, GroupRankPayloadBuilder> {
  _$GroupRankPayload? _$v;

  String? _groupId;
  String? get groupId => _$this._groupId;
  set groupId(String? groupId) => _$this._groupId = groupId;

  int? _rank;
  int? get rank => _$this._rank;
  set rank(int? rank) => _$this._rank = rank;

  GroupRankPayloadBuilder() {
    GroupRankPayload._defaults(this);
  }

  GroupRankPayloadBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _groupId = $v.groupId;
      _rank = $v.rank;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GroupRankPayload other) {
    _$v = other as _$GroupRankPayload;
  }

  @override
  void update(void Function(GroupRankPayloadBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GroupRankPayload build() => _build();

  _$GroupRankPayload _build() {
    final _$result =
        _$v ??
        _$GroupRankPayload._(
          groupId: BuiltValueNullFieldError.checkNotNull(
            groupId,
            r'GroupRankPayload',
            'groupId',
          ),
          rank: BuiltValueNullFieldError.checkNotNull(
            rank,
            r'GroupRankPayload',
            'rank',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
