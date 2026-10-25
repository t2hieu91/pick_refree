// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'team_roster_preview_command.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TeamRosterPreviewCommand extends TeamRosterPreviewCommand {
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

  factory _$TeamRosterPreviewCommand([
    void Function(TeamRosterPreviewCommandBuilder)? updates,
  ]) => (TeamRosterPreviewCommandBuilder()..update(updates))._build();

  _$TeamRosterPreviewCommand._({
    required this.commandId,
    required this.expectedRevision,
    required this.player1Id,
    required this.player2Id,
    required this.reason,
  }) : super._();
  @override
  TeamRosterPreviewCommand rebuild(
    void Function(TeamRosterPreviewCommandBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  TeamRosterPreviewCommandBuilder toBuilder() =>
      TeamRosterPreviewCommandBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TeamRosterPreviewCommand &&
        commandId == other.commandId &&
        expectedRevision == other.expectedRevision &&
        player1Id == other.player1Id &&
        player2Id == other.player2Id &&
        reason == other.reason;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, commandId.hashCode);
    _$hash = $jc(_$hash, expectedRevision.hashCode);
    _$hash = $jc(_$hash, player1Id.hashCode);
    _$hash = $jc(_$hash, player2Id.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'TeamRosterPreviewCommand')
          ..add('commandId', commandId)
          ..add('expectedRevision', expectedRevision)
          ..add('player1Id', player1Id)
          ..add('player2Id', player2Id)
          ..add('reason', reason))
        .toString();
  }
}

class TeamRosterPreviewCommandBuilder
    implements
        Builder<TeamRosterPreviewCommand, TeamRosterPreviewCommandBuilder> {
  _$TeamRosterPreviewCommand? _$v;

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

  TeamRosterPreviewCommandBuilder() {
    TeamRosterPreviewCommand._defaults(this);
  }

  TeamRosterPreviewCommandBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _commandId = $v.commandId;
      _expectedRevision = $v.expectedRevision;
      _player1Id = $v.player1Id;
      _player2Id = $v.player2Id;
      _reason = $v.reason;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TeamRosterPreviewCommand other) {
    _$v = other as _$TeamRosterPreviewCommand;
  }

  @override
  void update(void Function(TeamRosterPreviewCommandBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TeamRosterPreviewCommand build() => _build();

  _$TeamRosterPreviewCommand _build() {
    final _$result =
        _$v ??
        _$TeamRosterPreviewCommand._(
          commandId: BuiltValueNullFieldError.checkNotNull(
            commandId,
            r'TeamRosterPreviewCommand',
            'commandId',
          ),
          expectedRevision: BuiltValueNullFieldError.checkNotNull(
            expectedRevision,
            r'TeamRosterPreviewCommand',
            'expectedRevision',
          ),
          player1Id: BuiltValueNullFieldError.checkNotNull(
            player1Id,
            r'TeamRosterPreviewCommand',
            'player1Id',
          ),
          player2Id: BuiltValueNullFieldError.checkNotNull(
            player2Id,
            r'TeamRosterPreviewCommand',
            'player2Id',
          ),
          reason: BuiltValueNullFieldError.checkNotNull(
            reason,
            r'TeamRosterPreviewCommand',
            'reason',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
