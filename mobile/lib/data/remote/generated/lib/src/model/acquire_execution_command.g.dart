// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'acquire_execution_command.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AcquireExecutionCommand extends AcquireExecutionCommand {
  @override
  final int anchorEventSeq;
  @override
  final String commandId;
  @override
  final String courtId;
  @override
  final int expectedRevision;
  @override
  final String grantId;
  @override
  final String manifestId;
  @override
  final int manifestRevision;
  @override
  final int pendingCount;
  @override
  final String reason;
  @override
  final String recoveryGeneration;
  @override
  final int writerEpoch;

  factory _$AcquireExecutionCommand([
    void Function(AcquireExecutionCommandBuilder)? updates,
  ]) => (AcquireExecutionCommandBuilder()..update(updates))._build();

  _$AcquireExecutionCommand._({
    required this.anchorEventSeq,
    required this.commandId,
    required this.courtId,
    required this.expectedRevision,
    required this.grantId,
    required this.manifestId,
    required this.manifestRevision,
    required this.pendingCount,
    required this.reason,
    required this.recoveryGeneration,
    required this.writerEpoch,
  }) : super._();
  @override
  AcquireExecutionCommand rebuild(
    void Function(AcquireExecutionCommandBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  AcquireExecutionCommandBuilder toBuilder() =>
      AcquireExecutionCommandBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AcquireExecutionCommand &&
        anchorEventSeq == other.anchorEventSeq &&
        commandId == other.commandId &&
        courtId == other.courtId &&
        expectedRevision == other.expectedRevision &&
        grantId == other.grantId &&
        manifestId == other.manifestId &&
        manifestRevision == other.manifestRevision &&
        pendingCount == other.pendingCount &&
        reason == other.reason &&
        recoveryGeneration == other.recoveryGeneration &&
        writerEpoch == other.writerEpoch;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, anchorEventSeq.hashCode);
    _$hash = $jc(_$hash, commandId.hashCode);
    _$hash = $jc(_$hash, courtId.hashCode);
    _$hash = $jc(_$hash, expectedRevision.hashCode);
    _$hash = $jc(_$hash, grantId.hashCode);
    _$hash = $jc(_$hash, manifestId.hashCode);
    _$hash = $jc(_$hash, manifestRevision.hashCode);
    _$hash = $jc(_$hash, pendingCount.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jc(_$hash, recoveryGeneration.hashCode);
    _$hash = $jc(_$hash, writerEpoch.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AcquireExecutionCommand')
          ..add('anchorEventSeq', anchorEventSeq)
          ..add('commandId', commandId)
          ..add('courtId', courtId)
          ..add('expectedRevision', expectedRevision)
          ..add('grantId', grantId)
          ..add('manifestId', manifestId)
          ..add('manifestRevision', manifestRevision)
          ..add('pendingCount', pendingCount)
          ..add('reason', reason)
          ..add('recoveryGeneration', recoveryGeneration)
          ..add('writerEpoch', writerEpoch))
        .toString();
  }
}

class AcquireExecutionCommandBuilder
    implements
        Builder<AcquireExecutionCommand, AcquireExecutionCommandBuilder> {
  _$AcquireExecutionCommand? _$v;

  int? _anchorEventSeq;
  int? get anchorEventSeq => _$this._anchorEventSeq;
  set anchorEventSeq(int? anchorEventSeq) =>
      _$this._anchorEventSeq = anchorEventSeq;

  String? _commandId;
  String? get commandId => _$this._commandId;
  set commandId(String? commandId) => _$this._commandId = commandId;

  String? _courtId;
  String? get courtId => _$this._courtId;
  set courtId(String? courtId) => _$this._courtId = courtId;

  int? _expectedRevision;
  int? get expectedRevision => _$this._expectedRevision;
  set expectedRevision(int? expectedRevision) =>
      _$this._expectedRevision = expectedRevision;

  String? _grantId;
  String? get grantId => _$this._grantId;
  set grantId(String? grantId) => _$this._grantId = grantId;

  String? _manifestId;
  String? get manifestId => _$this._manifestId;
  set manifestId(String? manifestId) => _$this._manifestId = manifestId;

  int? _manifestRevision;
  int? get manifestRevision => _$this._manifestRevision;
  set manifestRevision(int? manifestRevision) =>
      _$this._manifestRevision = manifestRevision;

  int? _pendingCount;
  int? get pendingCount => _$this._pendingCount;
  set pendingCount(int? pendingCount) => _$this._pendingCount = pendingCount;

  String? _reason;
  String? get reason => _$this._reason;
  set reason(String? reason) => _$this._reason = reason;

  String? _recoveryGeneration;
  String? get recoveryGeneration => _$this._recoveryGeneration;
  set recoveryGeneration(String? recoveryGeneration) =>
      _$this._recoveryGeneration = recoveryGeneration;

  int? _writerEpoch;
  int? get writerEpoch => _$this._writerEpoch;
  set writerEpoch(int? writerEpoch) => _$this._writerEpoch = writerEpoch;

  AcquireExecutionCommandBuilder() {
    AcquireExecutionCommand._defaults(this);
  }

  AcquireExecutionCommandBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _anchorEventSeq = $v.anchorEventSeq;
      _commandId = $v.commandId;
      _courtId = $v.courtId;
      _expectedRevision = $v.expectedRevision;
      _grantId = $v.grantId;
      _manifestId = $v.manifestId;
      _manifestRevision = $v.manifestRevision;
      _pendingCount = $v.pendingCount;
      _reason = $v.reason;
      _recoveryGeneration = $v.recoveryGeneration;
      _writerEpoch = $v.writerEpoch;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AcquireExecutionCommand other) {
    _$v = other as _$AcquireExecutionCommand;
  }

  @override
  void update(void Function(AcquireExecutionCommandBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AcquireExecutionCommand build() => _build();

  _$AcquireExecutionCommand _build() {
    final _$result =
        _$v ??
        _$AcquireExecutionCommand._(
          anchorEventSeq: BuiltValueNullFieldError.checkNotNull(
            anchorEventSeq,
            r'AcquireExecutionCommand',
            'anchorEventSeq',
          ),
          commandId: BuiltValueNullFieldError.checkNotNull(
            commandId,
            r'AcquireExecutionCommand',
            'commandId',
          ),
          courtId: BuiltValueNullFieldError.checkNotNull(
            courtId,
            r'AcquireExecutionCommand',
            'courtId',
          ),
          expectedRevision: BuiltValueNullFieldError.checkNotNull(
            expectedRevision,
            r'AcquireExecutionCommand',
            'expectedRevision',
          ),
          grantId: BuiltValueNullFieldError.checkNotNull(
            grantId,
            r'AcquireExecutionCommand',
            'grantId',
          ),
          manifestId: BuiltValueNullFieldError.checkNotNull(
            manifestId,
            r'AcquireExecutionCommand',
            'manifestId',
          ),
          manifestRevision: BuiltValueNullFieldError.checkNotNull(
            manifestRevision,
            r'AcquireExecutionCommand',
            'manifestRevision',
          ),
          pendingCount: BuiltValueNullFieldError.checkNotNull(
            pendingCount,
            r'AcquireExecutionCommand',
            'pendingCount',
          ),
          reason: BuiltValueNullFieldError.checkNotNull(
            reason,
            r'AcquireExecutionCommand',
            'reason',
          ),
          recoveryGeneration: BuiltValueNullFieldError.checkNotNull(
            recoveryGeneration,
            r'AcquireExecutionCommand',
            'recoveryGeneration',
          ),
          writerEpoch: BuiltValueNullFieldError.checkNotNull(
            writerEpoch,
            r'AcquireExecutionCommand',
            'writerEpoch',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
