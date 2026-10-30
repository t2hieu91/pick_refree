// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'handover_prepare.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$HandoverPrepare extends HandoverPrepare {
  @override
  final int anchorEventSeq;
  @override
  final String commandId;
  @override
  final int expectedRevision;
  @override
  final String grantId;
  @override
  final bool handoverConfirmed;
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
  final String requestId;
  @override
  final String snapshotId;
  @override
  final int writerEpoch;

  factory _$HandoverPrepare([void Function(HandoverPrepareBuilder)? updates]) =>
      (HandoverPrepareBuilder()..update(updates))._build();

  _$HandoverPrepare._({
    required this.anchorEventSeq,
    required this.commandId,
    required this.expectedRevision,
    required this.grantId,
    required this.handoverConfirmed,
    required this.manifestId,
    required this.manifestRevision,
    required this.pendingCount,
    required this.reason,
    required this.recoveryGeneration,
    required this.requestId,
    required this.snapshotId,
    required this.writerEpoch,
  }) : super._();
  @override
  HandoverPrepare rebuild(void Function(HandoverPrepareBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  HandoverPrepareBuilder toBuilder() => HandoverPrepareBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is HandoverPrepare &&
        anchorEventSeq == other.anchorEventSeq &&
        commandId == other.commandId &&
        expectedRevision == other.expectedRevision &&
        grantId == other.grantId &&
        handoverConfirmed == other.handoverConfirmed &&
        manifestId == other.manifestId &&
        manifestRevision == other.manifestRevision &&
        pendingCount == other.pendingCount &&
        reason == other.reason &&
        recoveryGeneration == other.recoveryGeneration &&
        requestId == other.requestId &&
        snapshotId == other.snapshotId &&
        writerEpoch == other.writerEpoch;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, anchorEventSeq.hashCode);
    _$hash = $jc(_$hash, commandId.hashCode);
    _$hash = $jc(_$hash, expectedRevision.hashCode);
    _$hash = $jc(_$hash, grantId.hashCode);
    _$hash = $jc(_$hash, handoverConfirmed.hashCode);
    _$hash = $jc(_$hash, manifestId.hashCode);
    _$hash = $jc(_$hash, manifestRevision.hashCode);
    _$hash = $jc(_$hash, pendingCount.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jc(_$hash, recoveryGeneration.hashCode);
    _$hash = $jc(_$hash, requestId.hashCode);
    _$hash = $jc(_$hash, snapshotId.hashCode);
    _$hash = $jc(_$hash, writerEpoch.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'HandoverPrepare')
          ..add('anchorEventSeq', anchorEventSeq)
          ..add('commandId', commandId)
          ..add('expectedRevision', expectedRevision)
          ..add('grantId', grantId)
          ..add('handoverConfirmed', handoverConfirmed)
          ..add('manifestId', manifestId)
          ..add('manifestRevision', manifestRevision)
          ..add('pendingCount', pendingCount)
          ..add('reason', reason)
          ..add('recoveryGeneration', recoveryGeneration)
          ..add('requestId', requestId)
          ..add('snapshotId', snapshotId)
          ..add('writerEpoch', writerEpoch))
        .toString();
  }
}

class HandoverPrepareBuilder
    implements Builder<HandoverPrepare, HandoverPrepareBuilder> {
  _$HandoverPrepare? _$v;

  int? _anchorEventSeq;
  int? get anchorEventSeq => _$this._anchorEventSeq;
  set anchorEventSeq(int? anchorEventSeq) =>
      _$this._anchorEventSeq = anchorEventSeq;

  String? _commandId;
  String? get commandId => _$this._commandId;
  set commandId(String? commandId) => _$this._commandId = commandId;

  int? _expectedRevision;
  int? get expectedRevision => _$this._expectedRevision;
  set expectedRevision(int? expectedRevision) =>
      _$this._expectedRevision = expectedRevision;

  String? _grantId;
  String? get grantId => _$this._grantId;
  set grantId(String? grantId) => _$this._grantId = grantId;

  bool? _handoverConfirmed;
  bool? get handoverConfirmed => _$this._handoverConfirmed;
  set handoverConfirmed(bool? handoverConfirmed) =>
      _$this._handoverConfirmed = handoverConfirmed;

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

  String? _requestId;
  String? get requestId => _$this._requestId;
  set requestId(String? requestId) => _$this._requestId = requestId;

  String? _snapshotId;
  String? get snapshotId => _$this._snapshotId;
  set snapshotId(String? snapshotId) => _$this._snapshotId = snapshotId;

  int? _writerEpoch;
  int? get writerEpoch => _$this._writerEpoch;
  set writerEpoch(int? writerEpoch) => _$this._writerEpoch = writerEpoch;

  HandoverPrepareBuilder() {
    HandoverPrepare._defaults(this);
  }

  HandoverPrepareBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _anchorEventSeq = $v.anchorEventSeq;
      _commandId = $v.commandId;
      _expectedRevision = $v.expectedRevision;
      _grantId = $v.grantId;
      _handoverConfirmed = $v.handoverConfirmed;
      _manifestId = $v.manifestId;
      _manifestRevision = $v.manifestRevision;
      _pendingCount = $v.pendingCount;
      _reason = $v.reason;
      _recoveryGeneration = $v.recoveryGeneration;
      _requestId = $v.requestId;
      _snapshotId = $v.snapshotId;
      _writerEpoch = $v.writerEpoch;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(HandoverPrepare other) {
    _$v = other as _$HandoverPrepare;
  }

  @override
  void update(void Function(HandoverPrepareBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  HandoverPrepare build() => _build();

  _$HandoverPrepare _build() {
    final _$result =
        _$v ??
        _$HandoverPrepare._(
          anchorEventSeq: BuiltValueNullFieldError.checkNotNull(
            anchorEventSeq,
            r'HandoverPrepare',
            'anchorEventSeq',
          ),
          commandId: BuiltValueNullFieldError.checkNotNull(
            commandId,
            r'HandoverPrepare',
            'commandId',
          ),
          expectedRevision: BuiltValueNullFieldError.checkNotNull(
            expectedRevision,
            r'HandoverPrepare',
            'expectedRevision',
          ),
          grantId: BuiltValueNullFieldError.checkNotNull(
            grantId,
            r'HandoverPrepare',
            'grantId',
          ),
          handoverConfirmed: BuiltValueNullFieldError.checkNotNull(
            handoverConfirmed,
            r'HandoverPrepare',
            'handoverConfirmed',
          ),
          manifestId: BuiltValueNullFieldError.checkNotNull(
            manifestId,
            r'HandoverPrepare',
            'manifestId',
          ),
          manifestRevision: BuiltValueNullFieldError.checkNotNull(
            manifestRevision,
            r'HandoverPrepare',
            'manifestRevision',
          ),
          pendingCount: BuiltValueNullFieldError.checkNotNull(
            pendingCount,
            r'HandoverPrepare',
            'pendingCount',
          ),
          reason: BuiltValueNullFieldError.checkNotNull(
            reason,
            r'HandoverPrepare',
            'reason',
          ),
          recoveryGeneration: BuiltValueNullFieldError.checkNotNull(
            recoveryGeneration,
            r'HandoverPrepare',
            'recoveryGeneration',
          ),
          requestId: BuiltValueNullFieldError.checkNotNull(
            requestId,
            r'HandoverPrepare',
            'requestId',
          ),
          snapshotId: BuiltValueNullFieldError.checkNotNull(
            snapshotId,
            r'HandoverPrepare',
            'snapshotId',
          ),
          writerEpoch: BuiltValueNullFieldError.checkNotNull(
            writerEpoch,
            r'HandoverPrepare',
            'writerEpoch',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
