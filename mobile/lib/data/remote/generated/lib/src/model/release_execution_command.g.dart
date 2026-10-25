// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'release_execution_command.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ReleaseExecutionCommand extends ReleaseExecutionCommand {
  @override
  final String commandId;
  @override
  final int expectedRevision;
  @override
  final bool physicalReleaseConfirmed;
  @override
  final String reason;

  factory _$ReleaseExecutionCommand([
    void Function(ReleaseExecutionCommandBuilder)? updates,
  ]) => (ReleaseExecutionCommandBuilder()..update(updates))._build();

  _$ReleaseExecutionCommand._({
    required this.commandId,
    required this.expectedRevision,
    required this.physicalReleaseConfirmed,
    required this.reason,
  }) : super._();
  @override
  ReleaseExecutionCommand rebuild(
    void Function(ReleaseExecutionCommandBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ReleaseExecutionCommandBuilder toBuilder() =>
      ReleaseExecutionCommandBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ReleaseExecutionCommand &&
        commandId == other.commandId &&
        expectedRevision == other.expectedRevision &&
        physicalReleaseConfirmed == other.physicalReleaseConfirmed &&
        reason == other.reason;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, commandId.hashCode);
    _$hash = $jc(_$hash, expectedRevision.hashCode);
    _$hash = $jc(_$hash, physicalReleaseConfirmed.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ReleaseExecutionCommand')
          ..add('commandId', commandId)
          ..add('expectedRevision', expectedRevision)
          ..add('physicalReleaseConfirmed', physicalReleaseConfirmed)
          ..add('reason', reason))
        .toString();
  }
}

class ReleaseExecutionCommandBuilder
    implements
        Builder<ReleaseExecutionCommand, ReleaseExecutionCommandBuilder> {
  _$ReleaseExecutionCommand? _$v;

  String? _commandId;
  String? get commandId => _$this._commandId;
  set commandId(String? commandId) => _$this._commandId = commandId;

  int? _expectedRevision;
  int? get expectedRevision => _$this._expectedRevision;
  set expectedRevision(int? expectedRevision) =>
      _$this._expectedRevision = expectedRevision;

  bool? _physicalReleaseConfirmed;
  bool? get physicalReleaseConfirmed => _$this._physicalReleaseConfirmed;
  set physicalReleaseConfirmed(bool? physicalReleaseConfirmed) =>
      _$this._physicalReleaseConfirmed = physicalReleaseConfirmed;

  String? _reason;
  String? get reason => _$this._reason;
  set reason(String? reason) => _$this._reason = reason;

  ReleaseExecutionCommandBuilder() {
    ReleaseExecutionCommand._defaults(this);
  }

  ReleaseExecutionCommandBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _commandId = $v.commandId;
      _expectedRevision = $v.expectedRevision;
      _physicalReleaseConfirmed = $v.physicalReleaseConfirmed;
      _reason = $v.reason;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ReleaseExecutionCommand other) {
    _$v = other as _$ReleaseExecutionCommand;
  }

  @override
  void update(void Function(ReleaseExecutionCommandBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ReleaseExecutionCommand build() => _build();

  _$ReleaseExecutionCommand _build() {
    final _$result =
        _$v ??
        _$ReleaseExecutionCommand._(
          commandId: BuiltValueNullFieldError.checkNotNull(
            commandId,
            r'ReleaseExecutionCommand',
            'commandId',
          ),
          expectedRevision: BuiltValueNullFieldError.checkNotNull(
            expectedRevision,
            r'ReleaseExecutionCommand',
            'expectedRevision',
          ),
          physicalReleaseConfirmed: BuiltValueNullFieldError.checkNotNull(
            physicalReleaseConfirmed,
            r'ReleaseExecutionCommand',
            'physicalReleaseConfirmed',
          ),
          reason: BuiltValueNullFieldError.checkNotNull(
            reason,
            r'ReleaseExecutionCommand',
            'reason',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
