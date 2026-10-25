// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'team_create.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TeamCreate extends TeamCreate {
  @override
  final String commandId;
  @override
  final int expectedRevision;
  @override
  final String player1Id;
  @override
  final String player2Id;
  @override
  final String reason;
  @override
  final String teamId;

  factory _$TeamCreate([void Function(TeamCreateBuilder)? updates]) =>
      (TeamCreateBuilder()..update(updates))._build();

  _$TeamCreate._({
    required this.commandId,
    required this.expectedRevision,
    required this.player1Id,
    required this.player2Id,
    required this.reason,
    required this.teamId,
  }) : super._();
  @override
  TeamCreate rebuild(void Function(TeamCreateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TeamCreateBuilder toBuilder() => TeamCreateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TeamCreate &&
        commandId == other.commandId &&
        expectedRevision == other.expectedRevision &&
        player1Id == other.player1Id &&
        player2Id == other.player2Id &&
        reason == other.reason &&
        teamId == other.teamId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, commandId.hashCode);
    _$hash = $jc(_$hash, expectedRevision.hashCode);
    _$hash = $jc(_$hash, player1Id.hashCode);
    _$hash = $jc(_$hash, player2Id.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jc(_$hash, teamId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'TeamCreate')
          ..add('commandId', commandId)
          ..add('expectedRevision', expectedRevision)
          ..add('player1Id', player1Id)
          ..add('player2Id', player2Id)
          ..add('reason', reason)
          ..add('teamId', teamId))
        .toString();
  }
}

class TeamCreateBuilder implements Builder<TeamCreate, TeamCreateBuilder> {
  _$TeamCreate? _$v;

  String? _commandId;
  String? get commandId => _$this._commandId;
  set commandId(String? commandId) => _$this._commandId = commandId;

  int? _expectedRevision;
  int? get expectedRevision => _$this._expectedRevision;
  set expectedRevision(int? expectedRevision) =>
      _$this._expectedRevision = expectedRevision;

  String? _player1Id;
  String? get player1Id => _$this._player1Id;
  set player1Id(String? player1Id) => _$this._player1Id = player1Id;

  String? _player2Id;
  String? get player2Id => _$this._player2Id;
  set player2Id(String? player2Id) => _$this._player2Id = player2Id;

  String? _reason;
  String? get reason => _$this._reason;
  set reason(String? reason) => _$this._reason = reason;

  String? _teamId;
  String? get teamId => _$this._teamId;
  set teamId(String? teamId) => _$this._teamId = teamId;

  TeamCreateBuilder() {
    TeamCreate._defaults(this);
  }

  TeamCreateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _commandId = $v.commandId;
      _expectedRevision = $v.expectedRevision;
      _player1Id = $v.player1Id;
      _player2Id = $v.player2Id;
      _reason = $v.reason;
      _teamId = $v.teamId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TeamCreate other) {
    _$v = other as _$TeamCreate;
  }

  @override
  void update(void Function(TeamCreateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TeamCreate build() => _build();

  _$TeamCreate _build() {
    final _$result =
        _$v ??
        _$TeamCreate._(
          commandId: BuiltValueNullFieldError.checkNotNull(
            commandId,
            r'TeamCreate',
            'commandId',
          ),
          expectedRevision: BuiltValueNullFieldError.checkNotNull(
            expectedRevision,
            r'TeamCreate',
            'expectedRevision',
          ),
          player1Id: BuiltValueNullFieldError.checkNotNull(
            player1Id,
            r'TeamCreate',
            'player1Id',
          ),
          player2Id: BuiltValueNullFieldError.checkNotNull(
            player2Id,
            r'TeamCreate',
            'player2Id',
          ),
          reason: BuiltValueNullFieldError.checkNotNull(
            reason,
            r'TeamCreate',
            'reason',
          ),
          teamId: BuiltValueNullFieldError.checkNotNull(
            teamId,
            r'TeamCreate',
            'teamId',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
