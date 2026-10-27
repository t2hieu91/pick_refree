// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'group_result_source.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$GroupResultSource extends GroupResultSource {
  @override
  final String? currentResultId;
  @override
  final int? currentResultVersion;
  @override
  final String? latestResultId;
  @override
  final int? latestResultVersion;
  @override
  final String? latestStatus;
  @override
  final String matchId;

  factory _$GroupResultSource([
    void Function(GroupResultSourceBuilder)? updates,
  ]) => (GroupResultSourceBuilder()..update(updates))._build();

  _$GroupResultSource._({
    this.currentResultId,
    this.currentResultVersion,
    this.latestResultId,
    this.latestResultVersion,
    this.latestStatus,
    required this.matchId,
  }) : super._();
  @override
  GroupResultSource rebuild(void Function(GroupResultSourceBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GroupResultSourceBuilder toBuilder() =>
      GroupResultSourceBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GroupResultSource &&
        currentResultId == other.currentResultId &&
        currentResultVersion == other.currentResultVersion &&
        latestResultId == other.latestResultId &&
        latestResultVersion == other.latestResultVersion &&
        latestStatus == other.latestStatus &&
        matchId == other.matchId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, currentResultId.hashCode);
    _$hash = $jc(_$hash, currentResultVersion.hashCode);
    _$hash = $jc(_$hash, latestResultId.hashCode);
    _$hash = $jc(_$hash, latestResultVersion.hashCode);
    _$hash = $jc(_$hash, latestStatus.hashCode);
    _$hash = $jc(_$hash, matchId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GroupResultSource')
          ..add('currentResultId', currentResultId)
          ..add('currentResultVersion', currentResultVersion)
          ..add('latestResultId', latestResultId)
          ..add('latestResultVersion', latestResultVersion)
          ..add('latestStatus', latestStatus)
          ..add('matchId', matchId))
        .toString();
  }
}

class GroupResultSourceBuilder
    implements Builder<GroupResultSource, GroupResultSourceBuilder> {
  _$GroupResultSource? _$v;

  String? _currentResultId;
  String? get currentResultId => _$this._currentResultId;
  set currentResultId(String? currentResultId) =>
      _$this._currentResultId = currentResultId;

  int? _currentResultVersion;
  int? get currentResultVersion => _$this._currentResultVersion;
  set currentResultVersion(int? currentResultVersion) =>
      _$this._currentResultVersion = currentResultVersion;

  String? _latestResultId;
  String? get latestResultId => _$this._latestResultId;
  set latestResultId(String? latestResultId) =>
      _$this._latestResultId = latestResultId;

  int? _latestResultVersion;
  int? get latestResultVersion => _$this._latestResultVersion;
  set latestResultVersion(int? latestResultVersion) =>
      _$this._latestResultVersion = latestResultVersion;

  String? _latestStatus;
  String? get latestStatus => _$this._latestStatus;
  set latestStatus(String? latestStatus) => _$this._latestStatus = latestStatus;

  String? _matchId;
  String? get matchId => _$this._matchId;
  set matchId(String? matchId) => _$this._matchId = matchId;

  GroupResultSourceBuilder() {
    GroupResultSource._defaults(this);
  }

  GroupResultSourceBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _currentResultId = $v.currentResultId;
      _currentResultVersion = $v.currentResultVersion;
      _latestResultId = $v.latestResultId;
      _latestResultVersion = $v.latestResultVersion;
      _latestStatus = $v.latestStatus;
      _matchId = $v.matchId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GroupResultSource other) {
    _$v = other as _$GroupResultSource;
  }

  @override
  void update(void Function(GroupResultSourceBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GroupResultSource build() => _build();

  _$GroupResultSource _build() {
    final _$result =
        _$v ??
        _$GroupResultSource._(
          currentResultId: currentResultId,
          currentResultVersion: currentResultVersion,
          latestResultId: latestResultId,
          latestResultVersion: latestResultVersion,
          latestStatus: latestStatus,
          matchId: BuiltValueNullFieldError.checkNotNull(
            matchId,
            r'GroupResultSource',
            'matchId',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
