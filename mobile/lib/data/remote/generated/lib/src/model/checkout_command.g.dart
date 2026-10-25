// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'checkout_command.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CheckoutCommand extends CheckoutCommand {
  @override
  final String commandId;
  @override
  final int expectedRevision;
  @override
  final String reason;
  @override
  final String sourceFingerprint;

  factory _$CheckoutCommand([void Function(CheckoutCommandBuilder)? updates]) =>
      (CheckoutCommandBuilder()..update(updates))._build();

  _$CheckoutCommand._({
    required this.commandId,
    required this.expectedRevision,
    required this.reason,
    required this.sourceFingerprint,
  }) : super._();
  @override
  CheckoutCommand rebuild(void Function(CheckoutCommandBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CheckoutCommandBuilder toBuilder() => CheckoutCommandBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CheckoutCommand &&
        commandId == other.commandId &&
        expectedRevision == other.expectedRevision &&
        reason == other.reason &&
        sourceFingerprint == other.sourceFingerprint;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, commandId.hashCode);
    _$hash = $jc(_$hash, expectedRevision.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jc(_$hash, sourceFingerprint.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CheckoutCommand')
          ..add('commandId', commandId)
          ..add('expectedRevision', expectedRevision)
          ..add('reason', reason)
          ..add('sourceFingerprint', sourceFingerprint))
        .toString();
  }
}

class CheckoutCommandBuilder
    implements Builder<CheckoutCommand, CheckoutCommandBuilder> {
  _$CheckoutCommand? _$v;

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

  String? _sourceFingerprint;
  String? get sourceFingerprint => _$this._sourceFingerprint;
  set sourceFingerprint(String? sourceFingerprint) =>
      _$this._sourceFingerprint = sourceFingerprint;

  CheckoutCommandBuilder() {
    CheckoutCommand._defaults(this);
  }

  CheckoutCommandBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _commandId = $v.commandId;
      _expectedRevision = $v.expectedRevision;
      _reason = $v.reason;
      _sourceFingerprint = $v.sourceFingerprint;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CheckoutCommand other) {
    _$v = other as _$CheckoutCommand;
  }

  @override
  void update(void Function(CheckoutCommandBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CheckoutCommand build() => _build();

  _$CheckoutCommand _build() {
    final _$result =
        _$v ??
        _$CheckoutCommand._(
          commandId: BuiltValueNullFieldError.checkNotNull(
            commandId,
            r'CheckoutCommand',
            'commandId',
          ),
          expectedRevision: BuiltValueNullFieldError.checkNotNull(
            expectedRevision,
            r'CheckoutCommand',
            'expectedRevision',
          ),
          reason: BuiltValueNullFieldError.checkNotNull(
            reason,
            r'CheckoutCommand',
            'reason',
          ),
          sourceFingerprint: BuiltValueNullFieldError.checkNotNull(
            sourceFingerprint,
            r'CheckoutCommand',
            'sourceFingerprint',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
