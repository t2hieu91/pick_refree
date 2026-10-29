// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'court_move_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CourtMoveRequest extends CourtMoveRequest {
  @override
  final String commandId;
  @override
  final int expectedRevision;
  @override
  final String reason;
  @override
  final String targetCourtId;

  factory _$CourtMoveRequest([
    void Function(CourtMoveRequestBuilder)? updates,
  ]) => (CourtMoveRequestBuilder()..update(updates))._build();

  _$CourtMoveRequest._({
    required this.commandId,
    required this.expectedRevision,
    required this.reason,
    required this.targetCourtId,
  }) : super._();
  @override
  CourtMoveRequest rebuild(void Function(CourtMoveRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CourtMoveRequestBuilder toBuilder() =>
      CourtMoveRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CourtMoveRequest &&
        commandId == other.commandId &&
        expectedRevision == other.expectedRevision &&
        reason == other.reason &&
        targetCourtId == other.targetCourtId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, commandId.hashCode);
    _$hash = $jc(_$hash, expectedRevision.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jc(_$hash, targetCourtId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CourtMoveRequest')
          ..add('commandId', commandId)
          ..add('expectedRevision', expectedRevision)
          ..add('reason', reason)
          ..add('targetCourtId', targetCourtId))
        .toString();
  }
}

class CourtMoveRequestBuilder
    implements Builder<CourtMoveRequest, CourtMoveRequestBuilder> {
  _$CourtMoveRequest? _$v;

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

  String? _targetCourtId;
  String? get targetCourtId => _$this._targetCourtId;
  set targetCourtId(String? targetCourtId) =>
      _$this._targetCourtId = targetCourtId;

  CourtMoveRequestBuilder() {
    CourtMoveRequest._defaults(this);
  }

  CourtMoveRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _commandId = $v.commandId;
      _expectedRevision = $v.expectedRevision;
      _reason = $v.reason;
      _targetCourtId = $v.targetCourtId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CourtMoveRequest other) {
    _$v = other as _$CourtMoveRequest;
  }

  @override
  void update(void Function(CourtMoveRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CourtMoveRequest build() => _build();

  _$CourtMoveRequest _build() {
    final _$result =
        _$v ??
        _$CourtMoveRequest._(
          commandId: BuiltValueNullFieldError.checkNotNull(
            commandId,
            r'CourtMoveRequest',
            'commandId',
          ),
          expectedRevision: BuiltValueNullFieldError.checkNotNull(
            expectedRevision,
            r'CourtMoveRequest',
            'expectedRevision',
          ),
          reason: BuiltValueNullFieldError.checkNotNull(
            reason,
            r'CourtMoveRequest',
            'reason',
          ),
          targetCourtId: BuiltValueNullFieldError.checkNotNull(
            targetCourtId,
            r'CourtMoveRequest',
            'targetCourtId',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
