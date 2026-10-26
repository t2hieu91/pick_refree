// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'presence_command.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PresenceCommand extends PresenceCommand {
  @override
  final String grantId;
  @override
  final String recoveryGeneration;
  @override
  final int writerEpoch;

  factory _$PresenceCommand([void Function(PresenceCommandBuilder)? updates]) =>
      (PresenceCommandBuilder()..update(updates))._build();

  _$PresenceCommand._({
    required this.grantId,
    required this.recoveryGeneration,
    required this.writerEpoch,
  }) : super._();
  @override
  PresenceCommand rebuild(void Function(PresenceCommandBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PresenceCommandBuilder toBuilder() => PresenceCommandBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PresenceCommand &&
        grantId == other.grantId &&
        recoveryGeneration == other.recoveryGeneration &&
        writerEpoch == other.writerEpoch;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, grantId.hashCode);
    _$hash = $jc(_$hash, recoveryGeneration.hashCode);
    _$hash = $jc(_$hash, writerEpoch.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PresenceCommand')
          ..add('grantId', grantId)
          ..add('recoveryGeneration', recoveryGeneration)
          ..add('writerEpoch', writerEpoch))
        .toString();
  }
}

class PresenceCommandBuilder
    implements Builder<PresenceCommand, PresenceCommandBuilder> {
  _$PresenceCommand? _$v;

  String? _grantId;
  String? get grantId => _$this._grantId;
  set grantId(String? grantId) => _$this._grantId = grantId;

  String? _recoveryGeneration;
  String? get recoveryGeneration => _$this._recoveryGeneration;
  set recoveryGeneration(String? recoveryGeneration) =>
      _$this._recoveryGeneration = recoveryGeneration;

  int? _writerEpoch;
  int? get writerEpoch => _$this._writerEpoch;
  set writerEpoch(int? writerEpoch) => _$this._writerEpoch = writerEpoch;

  PresenceCommandBuilder() {
    PresenceCommand._defaults(this);
  }

  PresenceCommandBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _grantId = $v.grantId;
      _recoveryGeneration = $v.recoveryGeneration;
      _writerEpoch = $v.writerEpoch;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PresenceCommand other) {
    _$v = other as _$PresenceCommand;
  }

  @override
  void update(void Function(PresenceCommandBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PresenceCommand build() => _build();

  _$PresenceCommand _build() {
    final _$result =
        _$v ??
        _$PresenceCommand._(
          grantId: BuiltValueNullFieldError.checkNotNull(
            grantId,
            r'PresenceCommand',
            'grantId',
          ),
          recoveryGeneration: BuiltValueNullFieldError.checkNotNull(
            recoveryGeneration,
            r'PresenceCommand',
            'recoveryGeneration',
          ),
          writerEpoch: BuiltValueNullFieldError.checkNotNull(
            writerEpoch,
            r'PresenceCommand',
            'writerEpoch',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
