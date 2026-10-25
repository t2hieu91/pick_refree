// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'team_roster_update.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TeamRosterUpdate extends TeamRosterUpdate {
  @override
  final String commandId;
  @override
  final int expectedRevision;
  @override
  final String player1Id;
  @override
  final String player2Id;
  @override
  final String previewId;
  @override
  final String reason;

  factory _$TeamRosterUpdate([
    void Function(TeamRosterUpdateBuilder)? updates,
  ]) => (TeamRosterUpdateBuilder()..update(updates))._build();

  _$TeamRosterUpdate._({
    required this.commandId,
    required this.expectedRevision,
    required this.player1Id,
    required this.player2Id,
    required this.previewId,
    required this.reason,
  }) : super._();
  @override
  TeamRosterUpdate rebuild(void Function(TeamRosterUpdateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TeamRosterUpdateBuilder toBuilder() =>
      TeamRosterUpdateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TeamRosterUpdate &&
        commandId == other.commandId &&
        expectedRevision == other.expectedRevision &&
        player1Id == other.player1Id &&
        player2Id == other.player2Id &&
        previewId == other.previewId &&
        reason == other.reason;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, commandId.hashCode);
    _$hash = $jc(_$hash, expectedRevision.hashCode);
    _$hash = $jc(_$hash, player1Id.hashCode);
    _$hash = $jc(_$hash, player2Id.hashCode);
    _$hash = $jc(_$hash, previewId.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'TeamRosterUpdate')
          ..add('commandId', commandId)
          ..add('expectedRevision', expectedRevision)
          ..add('player1Id', player1Id)
          ..add('player2Id', player2Id)
          ..add('previewId', previewId)
          ..add('reason', reason))
        .toString();
  }
}

class TeamRosterUpdateBuilder
    implements Builder<TeamRosterUpdate, TeamRosterUpdateBuilder> {
  _$TeamRosterUpdate? _$v;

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

  String? _previewId;
  String? get previewId => _$this._previewId;
  set previewId(String? previewId) => _$this._previewId = previewId;

  String? _reason;
  String? get reason => _$this._reason;
  set reason(String? reason) => _$this._reason = reason;

  TeamRosterUpdateBuilder() {
    TeamRosterUpdate._defaults(this);
  }

  TeamRosterUpdateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _commandId = $v.commandId;
      _expectedRevision = $v.expectedRevision;
      _player1Id = $v.player1Id;
      _player2Id = $v.player2Id;
      _previewId = $v.previewId;
      _reason = $v.reason;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TeamRosterUpdate other) {
    _$v = other as _$TeamRosterUpdate;
  }

  @override
  void update(void Function(TeamRosterUpdateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TeamRosterUpdate build() => _build();

  _$TeamRosterUpdate _build() {
    final _$result =
        _$v ??
        _$TeamRosterUpdate._(
          commandId: BuiltValueNullFieldError.checkNotNull(
            commandId,
            r'TeamRosterUpdate',
            'commandId',
          ),
          expectedRevision: BuiltValueNullFieldError.checkNotNull(
            expectedRevision,
            r'TeamRosterUpdate',
            'expectedRevision',
          ),
          player1Id: BuiltValueNullFieldError.checkNotNull(
            player1Id,
            r'TeamRosterUpdate',
            'player1Id',
          ),
          player2Id: BuiltValueNullFieldError.checkNotNull(
            player2Id,
            r'TeamRosterUpdate',
            'player2Id',
          ),
          previewId: BuiltValueNullFieldError.checkNotNull(
            previewId,
            r'TeamRosterUpdate',
            'previewId',
          ),
          reason: BuiltValueNullFieldError.checkNotNull(
            reason,
            r'TeamRosterUpdate',
            'reason',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
