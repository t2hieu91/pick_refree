// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'registration_command.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RegistrationCommand extends RegistrationCommand {
  @override
  final String commandId;
  @override
  final int expectedRevision;
  @override
  final String reason;

  factory _$RegistrationCommand([
    void Function(RegistrationCommandBuilder)? updates,
  ]) => (RegistrationCommandBuilder()..update(updates))._build();

  _$RegistrationCommand._({
    required this.commandId,
    required this.expectedRevision,
    required this.reason,
  }) : super._();
  @override
  RegistrationCommand rebuild(
    void Function(RegistrationCommandBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  RegistrationCommandBuilder toBuilder() =>
      RegistrationCommandBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RegistrationCommand &&
        commandId == other.commandId &&
        expectedRevision == other.expectedRevision &&
        reason == other.reason;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, commandId.hashCode);
    _$hash = $jc(_$hash, expectedRevision.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RegistrationCommand')
          ..add('commandId', commandId)
          ..add('expectedRevision', expectedRevision)
          ..add('reason', reason))
        .toString();
  }
}

class RegistrationCommandBuilder
    implements Builder<RegistrationCommand, RegistrationCommandBuilder> {
  _$RegistrationCommand? _$v;

  String? _commandId;
  String? get commandId => _$this._commandId;
  set commandId(String? commandId) => _$this._commandId = commandId;

  int? _expectedRevision;
  int? get expectedRevision => _$this._expectedRevision;
  set expectedRevision(int? expectedRevision) =>
      _$this._expectedRevision = expectedRevision;

  String? _reason;
  String? get reason => _$this._reason;
  set reason(String? reason) => _$this._reason = reason;

  RegistrationCommandBuilder() {
    RegistrationCommand._defaults(this);
  }

  RegistrationCommandBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _commandId = $v.commandId;
      _expectedRevision = $v.expectedRevision;
      _reason = $v.reason;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RegistrationCommand other) {
    _$v = other as _$RegistrationCommand;
  }

  @override
  void update(void Function(RegistrationCommandBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RegistrationCommand build() => _build();

  _$RegistrationCommand _build() {
    final _$result =
        _$v ??
        _$RegistrationCommand._(
          commandId: BuiltValueNullFieldError.checkNotNull(
            commandId,
            r'RegistrationCommand',
            'commandId',
          ),
          expectedRevision: BuiltValueNullFieldError.checkNotNull(
            expectedRevision,
            r'RegistrationCommand',
            'expectedRevision',
          ),
          reason: BuiltValueNullFieldError.checkNotNull(
            reason,
            r'RegistrationCommand',
            'reason',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
