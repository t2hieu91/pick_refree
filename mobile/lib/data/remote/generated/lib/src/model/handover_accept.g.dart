// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'handover_accept.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$HandoverAccept extends HandoverAccept {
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
  final String reason;
  @override
  final String recoveryGeneration;
  @override
  final String requestId;
  @override
  final String snapshotId;

  factory _$HandoverAccept([void Function(HandoverAcceptBuilder)? updates]) =>
      (HandoverAcceptBuilder()..update(updates))._build();

  _$HandoverAccept._({
    required this.acceptanceConfirmed,
    required this.commandId,
    required this.expectedMatchRevision,
    required this.expectedRevision,
    required this.pendingCount,
    required this.reason,
    required this.recoveryGeneration,
    required this.requestId,
    required this.snapshotId,
  }) : super._();
  @override
  HandoverAccept rebuild(void Function(HandoverAcceptBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  HandoverAcceptBuilder toBuilder() => HandoverAcceptBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is HandoverAccept &&
        acceptanceConfirmed == other.acceptanceConfirmed &&
        commandId == other.commandId &&
        expectedMatchRevision == other.expectedMatchRevision &&
        expectedRevision == other.expectedRevision &&
        pendingCount == other.pendingCount &&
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
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jc(_$hash, recoveryGeneration.hashCode);
    _$hash = $jc(_$hash, requestId.hashCode);
    _$hash = $jc(_$hash, snapshotId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'HandoverAccept')
          ..add('acceptanceConfirmed', acceptanceConfirmed)
          ..add('commandId', commandId)
          ..add('expectedMatchRevision', expectedMatchRevision)
          ..add('expectedRevision', expectedRevision)
          ..add('pendingCount', pendingCount)
          ..add('reason', reason)
          ..add('recoveryGeneration', recoveryGeneration)
          ..add('requestId', requestId)
          ..add('snapshotId', snapshotId))
        .toString();
  }
}

class HandoverAcceptBuilder
    implements Builder<HandoverAccept, HandoverAcceptBuilder> {
  _$HandoverAccept? _$v;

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

  HandoverAcceptBuilder() {
    HandoverAccept._defaults(this);
  }

  HandoverAcceptBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _acceptanceConfirmed = $v.acceptanceConfirmed;
      _commandId = $v.commandId;
      _expectedMatchRevision = $v.expectedMatchRevision;
      _expectedRevision = $v.expectedRevision;
      _pendingCount = $v.pendingCount;
      _reason = $v.reason;
      _recoveryGeneration = $v.recoveryGeneration;
      _requestId = $v.requestId;
      _snapshotId = $v.snapshotId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(HandoverAccept other) {
    _$v = other as _$HandoverAccept;
  }

  @override
  void update(void Function(HandoverAcceptBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  HandoverAccept build() => _build();

  _$HandoverAccept _build() {
    final _$result =
        _$v ??
        _$HandoverAccept._(
          acceptanceConfirmed: BuiltValueNullFieldError.checkNotNull(
            acceptanceConfirmed,
            r'HandoverAccept',
            'acceptanceConfirmed',
          ),
          commandId: BuiltValueNullFieldError.checkNotNull(
            commandId,
            r'HandoverAccept',
            'commandId',
          ),
          expectedMatchRevision: BuiltValueNullFieldError.checkNotNull(
            expectedMatchRevision,
            r'HandoverAccept',
            'expectedMatchRevision',
          ),
          expectedRevision: BuiltValueNullFieldError.checkNotNull(
            expectedRevision,
            r'HandoverAccept',
            'expectedRevision',
          ),
          pendingCount: BuiltValueNullFieldError.checkNotNull(
            pendingCount,
            r'HandoverAccept',
            'pendingCount',
          ),
          reason: BuiltValueNullFieldError.checkNotNull(
            reason,
            r'HandoverAccept',
            'reason',
          ),
          recoveryGeneration: BuiltValueNullFieldError.checkNotNull(
            recoveryGeneration,
            r'HandoverAccept',
            'recoveryGeneration',
          ),
          requestId: BuiltValueNullFieldError.checkNotNull(
            requestId,
            r'HandoverAccept',
            'requestId',
          ),
          snapshotId: BuiltValueNullFieldError.checkNotNull(
            snapshotId,
            r'HandoverAccept',
            'snapshotId',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
