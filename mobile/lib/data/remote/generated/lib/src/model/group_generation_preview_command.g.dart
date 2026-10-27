// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'group_generation_preview_command.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$GroupGenerationPreviewCommand extends GroupGenerationPreviewCommand {
  @override
  final String commandId;
  @override
  final int expectedGenerationRevision;
  @override
  final int expectedRevision;
  @override
  final String reason;

  factory _$GroupGenerationPreviewCommand([
    void Function(GroupGenerationPreviewCommandBuilder)? updates,
  ]) => (GroupGenerationPreviewCommandBuilder()..update(updates))._build();

  _$GroupGenerationPreviewCommand._({
    required this.commandId,
    required this.expectedGenerationRevision,
    required this.expectedRevision,
    required this.reason,
  }) : super._();
  @override
  GroupGenerationPreviewCommand rebuild(
    void Function(GroupGenerationPreviewCommandBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  GroupGenerationPreviewCommandBuilder toBuilder() =>
      GroupGenerationPreviewCommandBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GroupGenerationPreviewCommand &&
        commandId == other.commandId &&
        expectedGenerationRevision == other.expectedGenerationRevision &&
        expectedRevision == other.expectedRevision &&
        reason == other.reason;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, commandId.hashCode);
    _$hash = $jc(_$hash, expectedGenerationRevision.hashCode);
    _$hash = $jc(_$hash, expectedRevision.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GroupGenerationPreviewCommand')
          ..add('commandId', commandId)
          ..add('expectedGenerationRevision', expectedGenerationRevision)
          ..add('expectedRevision', expectedRevision)
          ..add('reason', reason))
        .toString();
  }
}

class GroupGenerationPreviewCommandBuilder
    implements
        Builder<
          GroupGenerationPreviewCommand,
          GroupGenerationPreviewCommandBuilder
        > {
  _$GroupGenerationPreviewCommand? _$v;

  String? _commandId;
  String? get commandId => _$this._commandId;
  set commandId(String? commandId) => _$this._commandId = commandId;

  int? _expectedGenerationRevision;
  int? get expectedGenerationRevision => _$this._expectedGenerationRevision;
  set expectedGenerationRevision(int? expectedGenerationRevision) =>
      _$this._expectedGenerationRevision = expectedGenerationRevision;

  int? _expectedRevision;
  int? get expectedRevision => _$this._expectedRevision;
  set expectedRevision(int? expectedRevision) =>
      _$this._expectedRevision = expectedRevision;

  String? _reason;
  String? get reason => _$this._reason;
  set reason(String? reason) => _$this._reason = reason;

  GroupGenerationPreviewCommandBuilder() {
    GroupGenerationPreviewCommand._defaults(this);
  }

  GroupGenerationPreviewCommandBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _commandId = $v.commandId;
      _expectedGenerationRevision = $v.expectedGenerationRevision;
      _expectedRevision = $v.expectedRevision;
      _reason = $v.reason;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GroupGenerationPreviewCommand other) {
    _$v = other as _$GroupGenerationPreviewCommand;
  }

  @override
  void update(void Function(GroupGenerationPreviewCommandBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GroupGenerationPreviewCommand build() => _build();

  _$GroupGenerationPreviewCommand _build() {
    final _$result =
        _$v ??
        _$GroupGenerationPreviewCommand._(
          commandId: BuiltValueNullFieldError.checkNotNull(
            commandId,
            r'GroupGenerationPreviewCommand',
            'commandId',
          ),
          expectedGenerationRevision: BuiltValueNullFieldError.checkNotNull(
            expectedGenerationRevision,
            r'GroupGenerationPreviewCommand',
            'expectedGenerationRevision',
          ),
          expectedRevision: BuiltValueNullFieldError.checkNotNull(
            expectedRevision,
            r'GroupGenerationPreviewCommand',
            'expectedRevision',
          ),
          reason: BuiltValueNullFieldError.checkNotNull(
            reason,
            r'GroupGenerationPreviewCommand',
            'reason',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
