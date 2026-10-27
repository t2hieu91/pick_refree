// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'group_generation_command.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$GroupGenerationCommand extends GroupGenerationCommand {
  @override
  final String commandId;
  @override
  final int expectedGenerationRevision;
  @override
  final int expectedRevision;
  @override
  final String reason;
  @override
  final String sourceFingerprint;

  factory _$GroupGenerationCommand([
    void Function(GroupGenerationCommandBuilder)? updates,
  ]) => (GroupGenerationCommandBuilder()..update(updates))._build();

  _$GroupGenerationCommand._({
    required this.commandId,
    required this.expectedGenerationRevision,
    required this.expectedRevision,
    required this.reason,
    required this.sourceFingerprint,
  }) : super._();
  @override
  GroupGenerationCommand rebuild(
    void Function(GroupGenerationCommandBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  GroupGenerationCommandBuilder toBuilder() =>
      GroupGenerationCommandBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GroupGenerationCommand &&
        commandId == other.commandId &&
        expectedGenerationRevision == other.expectedGenerationRevision &&
        expectedRevision == other.expectedRevision &&
        reason == other.reason &&
        sourceFingerprint == other.sourceFingerprint;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, commandId.hashCode);
    _$hash = $jc(_$hash, expectedGenerationRevision.hashCode);
    _$hash = $jc(_$hash, expectedRevision.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jc(_$hash, sourceFingerprint.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GroupGenerationCommand')
          ..add('commandId', commandId)
          ..add('expectedGenerationRevision', expectedGenerationRevision)
          ..add('expectedRevision', expectedRevision)
          ..add('reason', reason)
          ..add('sourceFingerprint', sourceFingerprint))
        .toString();
  }
}

class GroupGenerationCommandBuilder
    implements Builder<GroupGenerationCommand, GroupGenerationCommandBuilder> {
  _$GroupGenerationCommand? _$v;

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

  String? _sourceFingerprint;
  String? get sourceFingerprint => _$this._sourceFingerprint;
  set sourceFingerprint(String? sourceFingerprint) =>
      _$this._sourceFingerprint = sourceFingerprint;

  GroupGenerationCommandBuilder() {
    GroupGenerationCommand._defaults(this);
  }

  GroupGenerationCommandBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _commandId = $v.commandId;
      _expectedGenerationRevision = $v.expectedGenerationRevision;
      _expectedRevision = $v.expectedRevision;
      _reason = $v.reason;
      _sourceFingerprint = $v.sourceFingerprint;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GroupGenerationCommand other) {
    _$v = other as _$GroupGenerationCommand;
  }

  @override
  void update(void Function(GroupGenerationCommandBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GroupGenerationCommand build() => _build();

  _$GroupGenerationCommand _build() {
    final _$result =
        _$v ??
        _$GroupGenerationCommand._(
          commandId: BuiltValueNullFieldError.checkNotNull(
            commandId,
            r'GroupGenerationCommand',
            'commandId',
          ),
          expectedGenerationRevision: BuiltValueNullFieldError.checkNotNull(
            expectedGenerationRevision,
            r'GroupGenerationCommand',
            'expectedGenerationRevision',
          ),
          expectedRevision: BuiltValueNullFieldError.checkNotNull(
            expectedRevision,
            r'GroupGenerationCommand',
            'expectedRevision',
          ),
          reason: BuiltValueNullFieldError.checkNotNull(
            reason,
            r'GroupGenerationCommand',
            'reason',
          ),
          sourceFingerprint: BuiltValueNullFieldError.checkNotNull(
            sourceFingerprint,
            r'GroupGenerationCommand',
            'sourceFingerprint',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
