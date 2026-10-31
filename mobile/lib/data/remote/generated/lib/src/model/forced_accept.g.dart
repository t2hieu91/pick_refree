// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'forced_accept.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ForcedAccept extends ForcedAccept {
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

  factory _$ForcedAccept([void Function(ForcedAcceptBuilder)? updates]) =>
      (ForcedAcceptBuilder()..update(updates))._build();

  _$ForcedAccept._({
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
  ForcedAccept rebuild(void Function(ForcedAcceptBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ForcedAcceptBuilder toBuilder() => ForcedAcceptBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ForcedAccept &&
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
    return (newBuiltValueToStringHelper(r'ForcedAccept')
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

class ForcedAcceptBuilder
    implements Builder<ForcedAccept, ForcedAcceptBuilder> {
  _$ForcedAccept? _$v;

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

  ForcedAcceptBuilder() {
    ForcedAccept._defaults(this);
  }

  ForcedAcceptBuilder get _$this {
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
  void replace(ForcedAccept other) {
    _$v = other as _$ForcedAccept;
  }

  @override
  void update(void Function(ForcedAcceptBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ForcedAccept build() => _build();

  _$ForcedAccept _build() {
    final _$result =
        _$v ??
        _$ForcedAccept._(
          acceptanceConfirmed: BuiltValueNullFieldError.checkNotNull(
            acceptanceConfirmed,
            r'ForcedAccept',
            'acceptanceConfirmed',
          ),
          commandId: BuiltValueNullFieldError.checkNotNull(
            commandId,
            r'ForcedAccept',
            'commandId',
          ),
          expectedMatchRevision: BuiltValueNullFieldError.checkNotNull(
            expectedMatchRevision,
            r'ForcedAccept',
            'expectedMatchRevision',
          ),
          expectedRevision: BuiltValueNullFieldError.checkNotNull(
            expectedRevision,
            r'ForcedAccept',
            'expectedRevision',
          ),
          pendingCount: BuiltValueNullFieldError.checkNotNull(
            pendingCount,
            r'ForcedAccept',
            'pendingCount',
          ),
          physicalResourcesConfirmed: BuiltValueNullFieldError.checkNotNull(
            physicalResourcesConfirmed,
            r'ForcedAccept',
            'physicalResourcesConfirmed',
          ),
          reason: BuiltValueNullFieldError.checkNotNull(
            reason,
            r'ForcedAccept',
            'reason',
          ),
          recoveryGeneration: BuiltValueNullFieldError.checkNotNull(
            recoveryGeneration,
            r'ForcedAccept',
            'recoveryGeneration',
          ),
          requestId: BuiltValueNullFieldError.checkNotNull(
            requestId,
            r'ForcedAccept',
            'requestId',
          ),
          snapshotId: BuiltValueNullFieldError.checkNotNull(
            snapshotId,
            r'ForcedAccept',
            'snapshotId',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
