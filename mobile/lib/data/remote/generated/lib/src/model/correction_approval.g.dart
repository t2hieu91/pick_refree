// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'correction_approval.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CorrectionApproval extends CorrectionApproval {
  @override
  final String commandId;
  @override
  final int expectedRequestRevision;
  @override
  final int expectedRevision;
  @override
  final String previewFingerprint;
  @override
  final String previewId;
  @override
  final String reason;

  factory _$CorrectionApproval([
    void Function(CorrectionApprovalBuilder)? updates,
  ]) => (CorrectionApprovalBuilder()..update(updates))._build();

  _$CorrectionApproval._({
    required this.commandId,
    required this.expectedRequestRevision,
    required this.expectedRevision,
    required this.previewFingerprint,
    required this.previewId,
    required this.reason,
  }) : super._();
  @override
  CorrectionApproval rebuild(
    void Function(CorrectionApprovalBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  CorrectionApprovalBuilder toBuilder() =>
      CorrectionApprovalBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CorrectionApproval &&
        commandId == other.commandId &&
        expectedRequestRevision == other.expectedRequestRevision &&
        expectedRevision == other.expectedRevision &&
        previewFingerprint == other.previewFingerprint &&
        previewId == other.previewId &&
        reason == other.reason;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, commandId.hashCode);
    _$hash = $jc(_$hash, expectedRequestRevision.hashCode);
    _$hash = $jc(_$hash, expectedRevision.hashCode);
    _$hash = $jc(_$hash, previewFingerprint.hashCode);
    _$hash = $jc(_$hash, previewId.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CorrectionApproval')
          ..add('commandId', commandId)
          ..add('expectedRequestRevision', expectedRequestRevision)
          ..add('expectedRevision', expectedRevision)
          ..add('previewFingerprint', previewFingerprint)
          ..add('previewId', previewId)
          ..add('reason', reason))
        .toString();
  }
}

class CorrectionApprovalBuilder
    implements Builder<CorrectionApproval, CorrectionApprovalBuilder> {
  _$CorrectionApproval? _$v;

  String? _commandId;
  String? get commandId => _$this._commandId;
  set commandId(String? commandId) => _$this._commandId = commandId;

  int? _expectedRequestRevision;
  int? get expectedRequestRevision => _$this._expectedRequestRevision;
  set expectedRequestRevision(int? expectedRequestRevision) =>
      _$this._expectedRequestRevision = expectedRequestRevision;

  int? _expectedRevision;
  int? get expectedRevision => _$this._expectedRevision;
  set expectedRevision(int? expectedRevision) =>
      _$this._expectedRevision = expectedRevision;

  String? _previewFingerprint;
  String? get previewFingerprint => _$this._previewFingerprint;
  set previewFingerprint(String? previewFingerprint) =>
      _$this._previewFingerprint = previewFingerprint;

  String? _previewId;
  String? get previewId => _$this._previewId;
  set previewId(String? previewId) => _$this._previewId = previewId;

  String? _reason;
  String? get reason => _$this._reason;
  set reason(String? reason) => _$this._reason = reason;

  CorrectionApprovalBuilder() {
    CorrectionApproval._defaults(this);
  }

  CorrectionApprovalBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _commandId = $v.commandId;
      _expectedRequestRevision = $v.expectedRequestRevision;
      _expectedRevision = $v.expectedRevision;
      _previewFingerprint = $v.previewFingerprint;
      _previewId = $v.previewId;
      _reason = $v.reason;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CorrectionApproval other) {
    _$v = other as _$CorrectionApproval;
  }

  @override
  void update(void Function(CorrectionApprovalBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CorrectionApproval build() => _build();

  _$CorrectionApproval _build() {
    final _$result =
        _$v ??
        _$CorrectionApproval._(
          commandId: BuiltValueNullFieldError.checkNotNull(
            commandId,
            r'CorrectionApproval',
            'commandId',
          ),
          expectedRequestRevision: BuiltValueNullFieldError.checkNotNull(
            expectedRequestRevision,
            r'CorrectionApproval',
            'expectedRequestRevision',
          ),
          expectedRevision: BuiltValueNullFieldError.checkNotNull(
            expectedRevision,
            r'CorrectionApproval',
            'expectedRevision',
          ),
          previewFingerprint: BuiltValueNullFieldError.checkNotNull(
            previewFingerprint,
            r'CorrectionApproval',
            'previewFingerprint',
          ),
          previewId: BuiltValueNullFieldError.checkNotNull(
            previewId,
            r'CorrectionApproval',
            'previewId',
          ),
          reason: BuiltValueNullFieldError.checkNotNull(
            reason,
            r'CorrectionApproval',
            'reason',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
