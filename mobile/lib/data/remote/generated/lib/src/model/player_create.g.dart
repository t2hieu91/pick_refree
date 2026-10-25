// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'player_create.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PlayerCreate extends PlayerCreate {
  @override
  final String commandId;
  @override
  final String displayName;
  @override
  final int expectedRevision;
  @override
  final String playerId;
  @override
  final String reason;
  @override
  final String? shortName;

  factory _$PlayerCreate([void Function(PlayerCreateBuilder)? updates]) =>
      (PlayerCreateBuilder()..update(updates))._build();

  _$PlayerCreate._({
    required this.commandId,
    required this.displayName,
    required this.expectedRevision,
    required this.playerId,
    required this.reason,
    this.shortName,
  }) : super._();
  @override
  PlayerCreate rebuild(void Function(PlayerCreateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PlayerCreateBuilder toBuilder() => PlayerCreateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PlayerCreate &&
        commandId == other.commandId &&
        displayName == other.displayName &&
        expectedRevision == other.expectedRevision &&
        playerId == other.playerId &&
        reason == other.reason &&
        shortName == other.shortName;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, commandId.hashCode);
    _$hash = $jc(_$hash, displayName.hashCode);
    _$hash = $jc(_$hash, expectedRevision.hashCode);
    _$hash = $jc(_$hash, playerId.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jc(_$hash, shortName.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PlayerCreate')
          ..add('commandId', commandId)
          ..add('displayName', displayName)
          ..add('expectedRevision', expectedRevision)
          ..add('playerId', playerId)
          ..add('reason', reason)
          ..add('shortName', shortName))
        .toString();
  }
}

class PlayerCreateBuilder
    implements Builder<PlayerCreate, PlayerCreateBuilder> {
  _$PlayerCreate? _$v;

  String? _commandId;
  String? get commandId => _$this._commandId;
  set commandId(String? commandId) => _$this._commandId = commandId;

  String? _displayName;
  String? get displayName => _$this._displayName;
  set displayName(String? displayName) => _$this._displayName = displayName;

  int? _expectedRevision;
  int? get expectedRevision => _$this._expectedRevision;
  set expectedRevision(int? expectedRevision) =>
      _$this._expectedRevision = expectedRevision;

  String? _playerId;
  String? get playerId => _$this._playerId;
  set playerId(String? playerId) => _$this._playerId = playerId;

  String? _reason;
  String? get reason => _$this._reason;
  set reason(String? reason) => _$this._reason = reason;

  String? _shortName;
  String? get shortName => _$this._shortName;
  set shortName(String? shortName) => _$this._shortName = shortName;

  PlayerCreateBuilder() {
    PlayerCreate._defaults(this);
  }

  PlayerCreateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _commandId = $v.commandId;
      _displayName = $v.displayName;
      _expectedRevision = $v.expectedRevision;
      _playerId = $v.playerId;
      _reason = $v.reason;
      _shortName = $v.shortName;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PlayerCreate other) {
    _$v = other as _$PlayerCreate;
  }

  @override
  void update(void Function(PlayerCreateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PlayerCreate build() => _build();

  _$PlayerCreate _build() {
    final _$result =
        _$v ??
        _$PlayerCreate._(
          commandId: BuiltValueNullFieldError.checkNotNull(
            commandId,
            r'PlayerCreate',
            'commandId',
          ),
          displayName: BuiltValueNullFieldError.checkNotNull(
            displayName,
            r'PlayerCreate',
            'displayName',
          ),
          expectedRevision: BuiltValueNullFieldError.checkNotNull(
            expectedRevision,
            r'PlayerCreate',
            'expectedRevision',
          ),
          playerId: BuiltValueNullFieldError.checkNotNull(
            playerId,
            r'PlayerCreate',
            'playerId',
          ),
          reason: BuiltValueNullFieldError.checkNotNull(
            reason,
            r'PlayerCreate',
            'reason',
          ),
          shortName: shortName,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
