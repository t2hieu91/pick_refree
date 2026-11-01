// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'result_impact_apply.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ResultImpactApply extends ResultImpactApply {
  @override
  final String commandId;
  @override
  final int expectedRevision;
  @override
  final String impactFingerprint;
  @override
  final String previewId;
  @override
  final String reason;
  @override
  final bool reviewConfirmed;

  factory _$ResultImpactApply([
    void Function(ResultImpactApplyBuilder)? updates,
  ]) => (ResultImpactApplyBuilder()..update(updates))._build();

  _$ResultImpactApply._({
    required this.commandId,
    required this.expectedRevision,
    required this.impactFingerprint,
    required this.previewId,
    required this.reason,
    required this.reviewConfirmed,
  }) : super._();
  @override
  ResultImpactApply rebuild(void Function(ResultImpactApplyBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ResultImpactApplyBuilder toBuilder() =>
      ResultImpactApplyBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ResultImpactApply &&
        commandId == other.commandId &&
        expectedRevision == other.expectedRevision &&
        impactFingerprint == other.impactFingerprint &&
        previewId == other.previewId &&
        reason == other.reason &&
        reviewConfirmed == other.reviewConfirmed;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, commandId.hashCode);
    _$hash = $jc(_$hash, expectedRevision.hashCode);
    _$hash = $jc(_$hash, impactFingerprint.hashCode);
    _$hash = $jc(_$hash, previewId.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jc(_$hash, reviewConfirmed.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ResultImpactApply')
          ..add('commandId', commandId)
          ..add('expectedRevision', expectedRevision)
          ..add('impactFingerprint', impactFingerprint)
          ..add('previewId', previewId)
          ..add('reason', reason)
          ..add('reviewConfirmed', reviewConfirmed))
        .toString();
  }
}

class ResultImpactApplyBuilder
    implements Builder<ResultImpactApply, ResultImpactApplyBuilder> {
  _$ResultImpactApply? _$v;

  String? _commandId;
  String? get commandId => _$this._commandId;
  set commandId(String? commandId) => _$this._commandId = commandId;

  int? _expectedRevision;
  int? get expectedRevision => _$this._expectedRevision;
  set expectedRevision(int? expectedRevision) =>
      _$this._expectedRevision = expectedRevision;

  String? _impactFingerprint;
  String? get impactFingerprint => _$this._impactFingerprint;
  set impactFingerprint(String? impactFingerprint) =>
      _$this._impactFingerprint = impactFingerprint;

  String? _previewId;
  String? get previewId => _$this._previewId;
  set previewId(String? previewId) => _$this._previewId = previewId;

  String? _reason;
  String? get reason => _$this._reason;
  set reason(String? reason) => _$this._reason = reason;

  bool? _reviewConfirmed;
  bool? get reviewConfirmed => _$this._reviewConfirmed;
  set reviewConfirmed(bool? reviewConfirmed) =>
      _$this._reviewConfirmed = reviewConfirmed;

  ResultImpactApplyBuilder() {
    ResultImpactApply._defaults(this);
  }

  ResultImpactApplyBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _commandId = $v.commandId;
      _expectedRevision = $v.expectedRevision;
      _impactFingerprint = $v.impactFingerprint;
      _previewId = $v.previewId;
      _reason = $v.reason;
      _reviewConfirmed = $v.reviewConfirmed;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ResultImpactApply other) {
    _$v = other as _$ResultImpactApply;
  }

  @override
  void update(void Function(ResultImpactApplyBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ResultImpactApply build() => _build();

  _$ResultImpactApply _build() {
    final _$result =
        _$v ??
        _$ResultImpactApply._(
          commandId: BuiltValueNullFieldError.checkNotNull(
            commandId,
            r'ResultImpactApply',
            'commandId',
          ),
          expectedRevision: BuiltValueNullFieldError.checkNotNull(
            expectedRevision,
            r'ResultImpactApply',
            'expectedRevision',
          ),
          impactFingerprint: BuiltValueNullFieldError.checkNotNull(
            impactFingerprint,
            r'ResultImpactApply',
            'impactFingerprint',
          ),
          previewId: BuiltValueNullFieldError.checkNotNull(
            previewId,
            r'ResultImpactApply',
            'previewId',
          ),
          reason: BuiltValueNullFieldError.checkNotNull(
            reason,
            r'ResultImpactApply',
            'reason',
          ),
          reviewConfirmed: BuiltValueNullFieldError.checkNotNull(
            reviewConfirmed,
            r'ResultImpactApply',
            'reviewConfirmed',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
