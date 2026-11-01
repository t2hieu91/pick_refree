// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'correction_accept.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CorrectionAccept extends CorrectionAccept {
  @override
  final bool acceptanceConfirmed;
  @override
  final String commandId;
  @override
  final int expectedMatchRevision;
  @override
  final int expectedRevision;
  @override
  final int pendingCount;
  @override
  final bool physicalResourcesConfirmed;
  @override
  final String reason;
  @override
  final String recoveryGeneration;
  @override
  final String requestId;
  @override
  final String snapshotId;

  factory _$CorrectionAccept([
    void Function(CorrectionAcceptBuilder)? updates,
  ]) => (CorrectionAcceptBuilder()..update(updates))._build();

  _$CorrectionAccept._({
    required this.acceptanceConfirmed,
    required this.commandId,
    required this.expectedMatchRevision,
    required this.expectedRevision,
    required this.pendingCount,
    required this.physicalResourcesConfirmed,
    required this.reason,
    required this.recoveryGeneration,
    required this.requestId,
    required this.snapshotId,
  }) : super._();
  @override
  CorrectionAccept rebuild(void Function(CorrectionAcceptBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CorrectionAcceptBuilder toBuilder() =>
      CorrectionAcceptBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CorrectionAccept &&
        acceptanceConfirmed == other.acceptanceConfirmed &&
        commandId == other.commandId &&
        expectedMatchRevision == other.expectedMatchRevision &&
        expectedRevision == other.expectedRevision &&
        pendingCount == other.pendingCount &&
        physicalResourcesConfirmed == other.physicalResourcesConfirmed &&
        reason == other.reason &&
        recoveryGeneration == other.recoveryGeneration &&
        requestId == other.requestId &&
        snapshotId == other.snapshotId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, acceptanceConfirmed.hashCode);
    _$hash = $jc(_$hash, commandId.hashCode);
    _$hash = $jc(_$hash, expectedMatchRevision.hashCode);
    _$hash = $jc(_$hash, expectedRevision.hashCode);
    _$hash = $jc(_$hash, pendingCount.hashCode);
    _$hash = $jc(_$hash, physicalResourcesConfirmed.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jc(_$hash, recoveryGeneration.hashCode);
    _$hash = $jc(_$hash, requestId.hashCode);
    _$hash = $jc(_$hash, snapshotId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CorrectionAccept')
          ..add('acceptanceConfirmed', acceptanceConfirmed)
          ..add('commandId', commandId)
          ..add('expectedMatchRevision', expectedMatchRevision)
          ..add('expectedRevision', expectedRevision)
          ..add('pendingCount', pendingCount)
          ..add('physicalResourcesConfirmed', physicalResourcesConfirmed)
          ..add('reason', reason)
          ..add('recoveryGeneration', recoveryGeneration)
          ..add('requestId', requestId)
          ..add('snapshotId', snapshotId))
        .toString();
  }
}

class CorrectionAcceptBuilder
    implements Builder<CorrectionAccept, CorrectionAcceptBuilder> {
  _$CorrectionAccept? _$v;

  bool? _acceptanceConfirmed;
  bool? get acceptanceConfirmed => _$this._acceptanceConfirmed;
  set acceptanceConfirmed(bool? acceptanceConfirmed) =>
      _$this._acceptanceConfirmed = acceptanceConfirmed;

  String? _commandId;
  String? get commandId => _$this._commandId;
  set commandId(String? commandId) => _$this._commandId = commandId;

  int? _expectedMatchRevision;
  int? get expectedMatchRevision => _$this._expectedMatchRevision;
  set expectedMatchRevision(int? expectedMatchRevision) =>
      _$this._expectedMatchRevision = expectedMatchRevision;

  int? _expectedRevision;
  int? get expectedRevision => _$this._expectedRevision;
  set expectedRevision(int? expectedRevision) =>
      _$this._expectedRevision = expectedRevision;

  int? _pendingCount;
  int? get pendingCount => _$this._pendingCount;
  set pendingCount(int? pendingCount) => _$this._pendingCount = pendingCount;

  bool? _physicalResourcesConfirmed;
  bool? get physicalResourcesConfirmed => _$this._physicalResourcesConfirmed;
  set physicalResourcesConfirmed(bool? physicalResourcesConfirmed) =>
      _$this._physicalResourcesConfirmed = physicalResourcesConfirmed;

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

  CorrectionAcceptBuilder() {
    CorrectionAccept._defaults(this);
  }

  CorrectionAcceptBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _acceptanceConfirmed = $v.acceptanceConfirmed;
      _commandId = $v.commandId;
      _expectedMatchRevision = $v.expectedMatchRevision;
      _expectedRevision = $v.expectedRevision;
      _pendingCount = $v.pendingCount;
      _physicalResourcesConfirmed = $v.physicalResourcesConfirmed;
      _reason = $v.reason;
      _recoveryGeneration = $v.recoveryGeneration;
      _requestId = $v.requestId;
      _snapshotId = $v.snapshotId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CorrectionAccept other) {
    _$v = other as _$CorrectionAccept;
  }

  @override
  void update(void Function(CorrectionAcceptBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CorrectionAccept build() => _build();

  _$CorrectionAccept _build() {
    final _$result =
        _$v ??
        _$CorrectionAccept._(
          acceptanceConfirmed: BuiltValueNullFieldError.checkNotNull(
            acceptanceConfirmed,
            r'CorrectionAccept',
            'acceptanceConfirmed',
          ),
          commandId: BuiltValueNullFieldError.checkNotNull(
            commandId,
            r'CorrectionAccept',
            'commandId',
          ),
          expectedMatchRevision: BuiltValueNullFieldError.checkNotNull(
            expectedMatchRevision,
            r'CorrectionAccept',
            'expectedMatchRevision',
          ),
          expectedRevision: BuiltValueNullFieldError.checkNotNull(
            expectedRevision,
            r'CorrectionAccept',
            'expectedRevision',
          ),
          pendingCount: BuiltValueNullFieldError.checkNotNull(
            pendingCount,
            r'CorrectionAccept',
            'pendingCount',
          ),
          physicalResourcesConfirmed: BuiltValueNullFieldError.checkNotNull(
            physicalResourcesConfirmed,
            r'CorrectionAccept',
            'physicalResourcesConfirmed',
          ),
          reason: BuiltValueNullFieldError.checkNotNull(
            reason,
            r'CorrectionAccept',
            'reason',
          ),
          recoveryGeneration: BuiltValueNullFieldError.checkNotNull(
            recoveryGeneration,
            r'CorrectionAccept',
            'recoveryGeneration',
          ),
          requestId: BuiltValueNullFieldError.checkNotNull(
            requestId,
            r'CorrectionAccept',
            'requestId',
          ),
          snapshotId: BuiltValueNullFieldError.checkNotNull(
            snapshotId,
            r'CorrectionAccept',
            'snapshotId',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
