// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'handover_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$HandoverRequest extends HandoverRequest {
  @override
  final String commandId;
  @override
  final int expectedRevision;
  @override
  final String reason;
  @override
  final String targetRefereeId;

  factory _$HandoverRequest([void Function(HandoverRequestBuilder)? updates]) =>
      (HandoverRequestBuilder()..update(updates))._build();

  _$HandoverRequest._({
    required this.commandId,
    required this.expectedRevision,
    required this.reason,
    required this.targetRefereeId,
  }) : super._();
  @override
  HandoverRequest rebuild(void Function(HandoverRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  HandoverRequestBuilder toBuilder() => HandoverRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is HandoverRequest &&
        commandId == other.commandId &&
        expectedRevision == other.expectedRevision &&
        reason == other.reason &&
        targetRefereeId == other.targetRefereeId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, commandId.hashCode);
    _$hash = $jc(_$hash, expectedRevision.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jc(_$hash, targetRefereeId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'HandoverRequest')
          ..add('commandId', commandId)
          ..add('expectedRevision', expectedRevision)
          ..add('reason', reason)
          ..add('targetRefereeId', targetRefereeId))
        .toString();
  }
}

class HandoverRequestBuilder
    implements Builder<HandoverRequest, HandoverRequestBuilder> {
  _$HandoverRequest? _$v;

  String? _commandId;
  String? get commandId => _$this._commandId;
  set commandId(String? commandId) => _$this._commandId = commandId;

  int? _expectedRevision;
  int? get expectedRevision => _$this._expectedRevision;
  set expectedRevision(int? expectedRevision) =>
      _$this._expectedRevision = expectedRevision;

  String? _reason;
  String? get reason => _$this._reason;
  set reason(String? reason) => _$this._reason = reason;

  String? _targetRefereeId;
  String? get targetRefereeId => _$this._targetRefereeId;
  set targetRefereeId(String? targetRefereeId) =>
      _$this._targetRefereeId = targetRefereeId;

  HandoverRequestBuilder() {
    HandoverRequest._defaults(this);
  }

  HandoverRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _commandId = $v.commandId;
      _expectedRevision = $v.expectedRevision;
      _reason = $v.reason;
      _targetRefereeId = $v.targetRefereeId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(HandoverRequest other) {
    _$v = other as _$HandoverRequest;
  }

  @override
  void update(void Function(HandoverRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  HandoverRequest build() => _build();

  _$HandoverRequest _build() {
    final _$result =
        _$v ??
        _$HandoverRequest._(
          commandId: BuiltValueNullFieldError.checkNotNull(
            commandId,
            r'HandoverRequest',
            'commandId',
          ),
          expectedRevision: BuiltValueNullFieldError.checkNotNull(
            expectedRevision,
            r'HandoverRequest',
            'expectedRevision',
          ),
          reason: BuiltValueNullFieldError.checkNotNull(
            reason,
            r'HandoverRequest',
            'reason',
          ),
          targetRefereeId: BuiltValueNullFieldError.checkNotNull(
            targetRefereeId,
            r'HandoverRequest',
            'targetRefereeId',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
