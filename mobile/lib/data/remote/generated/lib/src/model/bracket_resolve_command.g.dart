// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bracket_resolve_command.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BracketResolveCommand extends BracketResolveCommand {
  @override
  final String commandId;
  @override
  final int expectedRevision;
  @override
  final String reason;
  @override
  final String sourceFingerprint;

  factory _$BracketResolveCommand([
    void Function(BracketResolveCommandBuilder)? updates,
  ]) => (BracketResolveCommandBuilder()..update(updates))._build();

  _$BracketResolveCommand._({
    required this.commandId,
    required this.expectedRevision,
    required this.reason,
    required this.sourceFingerprint,
  }) : super._();
  @override
  BracketResolveCommand rebuild(
    void Function(BracketResolveCommandBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  BracketResolveCommandBuilder toBuilder() =>
      BracketResolveCommandBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BracketResolveCommand &&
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
    return (newBuiltValueToStringHelper(r'BracketResolveCommand')
          ..add('commandId', commandId)
          ..add('expectedRevision', expectedRevision)
          ..add('reason', reason)
          ..add('sourceFingerprint', sourceFingerprint))
        .toString();
  }
}

class BracketResolveCommandBuilder
    implements Builder<BracketResolveCommand, BracketResolveCommandBuilder> {
  _$BracketResolveCommand? _$v;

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

  BracketResolveCommandBuilder() {
    BracketResolveCommand._defaults(this);
  }

  BracketResolveCommandBuilder get _$this {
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
  void replace(BracketResolveCommand other) {
    _$v = other as _$BracketResolveCommand;
  }

  @override
  void update(void Function(BracketResolveCommandBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BracketResolveCommand build() => _build();

  _$BracketResolveCommand _build() {
    final _$result =
        _$v ??
        _$BracketResolveCommand._(
          commandId: BuiltValueNullFieldError.checkNotNull(
            commandId,
            r'BracketResolveCommand',
            'commandId',
          ),
          expectedRevision: BuiltValueNullFieldError.checkNotNull(
            expectedRevision,
            r'BracketResolveCommand',
            'expectedRevision',
          ),
          reason: BuiltValueNullFieldError.checkNotNull(
            reason,
            r'BracketResolveCommand',
            'reason',
          ),
          sourceFingerprint: BuiltValueNullFieldError.checkNotNull(
            sourceFingerprint,
            r'BracketResolveCommand',
            'sourceFingerprint',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
