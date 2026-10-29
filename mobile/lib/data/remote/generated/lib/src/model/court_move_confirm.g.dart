// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'court_move_confirm.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CourtMoveConfirm extends CourtMoveConfirm {
  @override
  final int anchorEventSeq;
  @override
  final String commandId;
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
  final bool physicalMoveConfirmed;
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

  factory _$CourtMoveConfirm([
    void Function(CourtMoveConfirmBuilder)? updates,
  ]) => (CourtMoveConfirmBuilder()..update(updates))._build();

  _$CourtMoveConfirm._({
    required this.anchorEventSeq,
    required this.commandId,
    required this.expectedRevision,
    required this.grantId,
    required this.manifestId,
    required this.manifestRevision,
    required this.pendingCount,
    required this.physicalMoveConfirmed,
    required this.reason,
    required this.recoveryGeneration,
    required this.requestId,
    required this.snapshotId,
    required this.writerEpoch,
  }) : super._();
  @override
  CourtMoveConfirm rebuild(void Function(CourtMoveConfirmBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CourtMoveConfirmBuilder toBuilder() =>
      CourtMoveConfirmBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CourtMoveConfirm &&
        anchorEventSeq == other.anchorEventSeq &&
        commandId == other.commandId &&
        expectedRevision == other.expectedRevision &&
        grantId == other.grantId &&
        manifestId == other.manifestId &&
        manifestRevision == other.manifestRevision &&
        pendingCount == other.pendingCount &&
        physicalMoveConfirmed == other.physicalMoveConfirmed &&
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
    _$hash = $jc(_$hash, manifestId.hashCode);
    _$hash = $jc(_$hash, manifestRevision.hashCode);
    _$hash = $jc(_$hash, pendingCount.hashCode);
    _$hash = $jc(_$hash, physicalMoveConfirmed.hashCode);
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
    return (newBuiltValueToStringHelper(r'CourtMoveConfirm')
          ..add('anchorEventSeq', anchorEventSeq)
          ..add('commandId', commandId)
          ..add('expectedRevision', expectedRevision)
          ..add('grantId', grantId)
          ..add('manifestId', manifestId)
          ..add('manifestRevision', manifestRevision)
          ..add('pendingCount', pendingCount)
          ..add('physicalMoveConfirmed', physicalMoveConfirmed)
          ..add('reason', reason)
          ..add('recoveryGeneration', recoveryGeneration)
          ..add('requestId', requestId)
          ..add('snapshotId', snapshotId)
          ..add('writerEpoch', writerEpoch))
        .toString();
  }
}

class CourtMoveConfirmBuilder
    implements Builder<CourtMoveConfirm, CourtMoveConfirmBuilder> {
  _$CourtMoveConfirm? _$v;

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

  bool? _physicalMoveConfirmed;
  bool? get physicalMoveConfirmed => _$this._physicalMoveConfirmed;
  set physicalMoveConfirmed(bool? physicalMoveConfirmed) =>
      _$this._physicalMoveConfirmed = physicalMoveConfirmed;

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

  CourtMoveConfirmBuilder() {
    CourtMoveConfirm._defaults(this);
  }

  CourtMoveConfirmBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _anchorEventSeq = $v.anchorEventSeq;
      _commandId = $v.commandId;
      _expectedRevision = $v.expectedRevision;
      _grantId = $v.grantId;
      _manifestId = $v.manifestId;
      _manifestRevision = $v.manifestRevision;
      _pendingCount = $v.pendingCount;
      _physicalMoveConfirmed = $v.physicalMoveConfirmed;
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
  void replace(CourtMoveConfirm other) {
    _$v = other as _$CourtMoveConfirm;
  }

  @override
  void update(void Function(CourtMoveConfirmBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CourtMoveConfirm build() => _build();

  _$CourtMoveConfirm _build() {
    final _$result =
        _$v ??
        _$CourtMoveConfirm._(
          anchorEventSeq: BuiltValueNullFieldError.checkNotNull(
            anchorEventSeq,
            r'CourtMoveConfirm',
            'anchorEventSeq',
          ),
          commandId: BuiltValueNullFieldError.checkNotNull(
            commandId,
            r'CourtMoveConfirm',
            'commandId',
          ),
          expectedRevision: BuiltValueNullFieldError.checkNotNull(
            expectedRevision,
            r'CourtMoveConfirm',
            'expectedRevision',
          ),
          grantId: BuiltValueNullFieldError.checkNotNull(
            grantId,
            r'CourtMoveConfirm',
            'grantId',
          ),
          manifestId: BuiltValueNullFieldError.checkNotNull(
            manifestId,
            r'CourtMoveConfirm',
            'manifestId',
          ),
          manifestRevision: BuiltValueNullFieldError.checkNotNull(
            manifestRevision,
            r'CourtMoveConfirm',
            'manifestRevision',
          ),
          pendingCount: BuiltValueNullFieldError.checkNotNull(
            pendingCount,
            r'CourtMoveConfirm',
            'pendingCount',
          ),
          physicalMoveConfirmed: BuiltValueNullFieldError.checkNotNull(
            physicalMoveConfirmed,
            r'CourtMoveConfirm',
            'physicalMoveConfirmed',
          ),
          reason: BuiltValueNullFieldError.checkNotNull(
            reason,
            r'CourtMoveConfirm',
            'reason',
          ),
          recoveryGeneration: BuiltValueNullFieldError.checkNotNull(
            recoveryGeneration,
            r'CourtMoveConfirm',
            'recoveryGeneration',
          ),
          requestId: BuiltValueNullFieldError.checkNotNull(
            requestId,
            r'CourtMoveConfirm',
            'requestId',
          ),
          snapshotId: BuiltValueNullFieldError.checkNotNull(
            snapshotId,
            r'CourtMoveConfirm',
            'snapshotId',
          ),
          writerEpoch: BuiltValueNullFieldError.checkNotNull(
            writerEpoch,
            r'CourtMoveConfirm',
            'writerEpoch',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
