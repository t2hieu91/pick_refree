// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'standing_refresh_command.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$StandingRefreshCommand extends StandingRefreshCommand {
  @override
  final String commandId;
  @override
  final int expectedRevision;
  @override
  final int expectedStandingRevision;
  @override
  final String reason;
  @override
  final String sourceFingerprint;

  factory _$StandingRefreshCommand([
    void Function(StandingRefreshCommandBuilder)? updates,
  ]) => (StandingRefreshCommandBuilder()..update(updates))._build();

  _$StandingRefreshCommand._({
    required this.commandId,
    required this.expectedRevision,
    required this.expectedStandingRevision,
    required this.reason,
    required this.sourceFingerprint,
  }) : super._();
  @override
  StandingRefreshCommand rebuild(
    void Function(StandingRefreshCommandBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  StandingRefreshCommandBuilder toBuilder() =>
      StandingRefreshCommandBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is StandingRefreshCommand &&
        commandId == other.commandId &&
        expectedRevision == other.expectedRevision &&
        expectedStandingRevision == other.expectedStandingRevision &&
        reason == other.reason &&
        sourceFingerprint == other.sourceFingerprint;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, commandId.hashCode);
    _$hash = $jc(_$hash, expectedRevision.hashCode);
    _$hash = $jc(_$hash, expectedStandingRevision.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jc(_$hash, sourceFingerprint.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'StandingRefreshCommand')
          ..add('commandId', commandId)
          ..add('expectedRevision', expectedRevision)
          ..add('expectedStandingRevision', expectedStandingRevision)
          ..add('reason', reason)
          ..add('sourceFingerprint', sourceFingerprint))
        .toString();
  }
}

class StandingRefreshCommandBuilder
    implements Builder<StandingRefreshCommand, StandingRefreshCommandBuilder> {
  _$StandingRefreshCommand? _$v;

  String? _commandId;
  String? get commandId => _$this._commandId;
  set commandId(String? commandId) => _$this._commandId = commandId;

  int? _expectedRevision;
  int? get expectedRevision => _$this._expectedRevision;
  set expectedRevision(int? expectedRevision) =>
      _$this._expectedRevision = expectedRevision;

  int? _expectedStandingRevision;
  int? get expectedStandingRevision => _$this._expectedStandingRevision;
  set expectedStandingRevision(int? expectedStandingRevision) =>
      _$this._expectedStandingRevision = expectedStandingRevision;

  String? _reason;
  String? get reason => _$this._reason;
  set reason(String? reason) => _$this._reason = reason;

  String? _sourceFingerprint;
  String? get sourceFingerprint => _$this._sourceFingerprint;
  set sourceFingerprint(String? sourceFingerprint) =>
      _$this._sourceFingerprint = sourceFingerprint;

  StandingRefreshCommandBuilder() {
    StandingRefreshCommand._defaults(this);
  }

  StandingRefreshCommandBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _commandId = $v.commandId;
      _expectedRevision = $v.expectedRevision;
      _expectedStandingRevision = $v.expectedStandingRevision;
      _reason = $v.reason;
      _sourceFingerprint = $v.sourceFingerprint;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(StandingRefreshCommand other) {
    _$v = other as _$StandingRefreshCommand;
  }

  @override
  void update(void Function(StandingRefreshCommandBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  StandingRefreshCommand build() => _build();

  _$StandingRefreshCommand _build() {
    final _$result =
        _$v ??
        _$StandingRefreshCommand._(
          commandId: BuiltValueNullFieldError.checkNotNull(
            commandId,
            r'StandingRefreshCommand',
            'commandId',
          ),
          expectedRevision: BuiltValueNullFieldError.checkNotNull(
            expectedRevision,
            r'StandingRefreshCommand',
            'expectedRevision',
          ),
          expectedStandingRevision: BuiltValueNullFieldError.checkNotNull(
            expectedStandingRevision,
            r'StandingRefreshCommand',
            'expectedStandingRevision',
          ),
          reason: BuiltValueNullFieldError.checkNotNull(
            reason,
            r'StandingRefreshCommand',
            'reason',
          ),
          sourceFingerprint: BuiltValueNullFieldError.checkNotNull(
            sourceFingerprint,
            r'StandingRefreshCommand',
            'sourceFingerprint',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
