// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'player_update.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PlayerUpdate extends PlayerUpdate {
  @override
  final String commandId;
  @override
  final String displayName;
  @override
  final int expectedRevision;
  @override
  final String reason;
  @override
  final String? shortName;

  factory _$PlayerUpdate([void Function(PlayerUpdateBuilder)? updates]) =>
      (PlayerUpdateBuilder()..update(updates))._build();

  _$PlayerUpdate._({
    required this.commandId,
    required this.displayName,
    required this.expectedRevision,
    required this.reason,
    this.shortName,
  }) : super._();
  @override
  PlayerUpdate rebuild(void Function(PlayerUpdateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PlayerUpdateBuilder toBuilder() => PlayerUpdateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PlayerUpdate &&
        commandId == other.commandId &&
        displayName == other.displayName &&
        expectedRevision == other.expectedRevision &&
        reason == other.reason &&
        shortName == other.shortName;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, commandId.hashCode);
    _$hash = $jc(_$hash, displayName.hashCode);
    _$hash = $jc(_$hash, expectedRevision.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jc(_$hash, shortName.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PlayerUpdate')
          ..add('commandId', commandId)
          ..add('displayName', displayName)
          ..add('expectedRevision', expectedRevision)
          ..add('reason', reason)
          ..add('shortName', shortName))
        .toString();
  }
}

class PlayerUpdateBuilder
    implements Builder<PlayerUpdate, PlayerUpdateBuilder> {
  _$PlayerUpdate? _$v;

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

  String? _reason;
  String? get reason => _$this._reason;
  set reason(String? reason) => _$this._reason = reason;

  String? _shortName;
  String? get shortName => _$this._shortName;
  set shortName(String? shortName) => _$this._shortName = shortName;

  PlayerUpdateBuilder() {
    PlayerUpdate._defaults(this);
  }

  PlayerUpdateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _commandId = $v.commandId;
      _displayName = $v.displayName;
      _expectedRevision = $v.expectedRevision;
      _reason = $v.reason;
      _shortName = $v.shortName;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PlayerUpdate other) {
    _$v = other as _$PlayerUpdate;
  }

  @override
  void update(void Function(PlayerUpdateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PlayerUpdate build() => _build();

  _$PlayerUpdate _build() {
    final _$result =
        _$v ??
        _$PlayerUpdate._(
          commandId: BuiltValueNullFieldError.checkNotNull(
            commandId,
            r'PlayerUpdate',
            'commandId',
          ),
          displayName: BuiltValueNullFieldError.checkNotNull(
            displayName,
            r'PlayerUpdate',
            'displayName',
          ),
          expectedRevision: BuiltValueNullFieldError.checkNotNull(
            expectedRevision,
            r'PlayerUpdate',
            'expectedRevision',
          ),
          reason: BuiltValueNullFieldError.checkNotNull(
            reason,
            r'PlayerUpdate',
            'reason',
          ),
          shortName: shortName,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
