// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'correction_preview.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CorrectionPreview extends CorrectionPreview {
  @override
  final BuiltMap<String, JsonObject?> afterState;
  @override
  final BuiltMap<String, JsonObject?> beforeState;
  @override
  final String evidenceSource;
  @override
  final String fingerprint;
  @override
  final String id;
  @override
  final int matchRevision;
  @override
  final String reason;
  @override
  final String requestId;
  @override
  final int requestRevision;

  factory _$CorrectionPreview([
    void Function(CorrectionPreviewBuilder)? updates,
  ]) => (CorrectionPreviewBuilder()..update(updates))._build();

  _$CorrectionPreview._({
    required this.afterState,
    required this.beforeState,
    required this.evidenceSource,
    required this.fingerprint,
    required this.id,
    required this.matchRevision,
    required this.reason,
    required this.requestId,
    required this.requestRevision,
  }) : super._();
  @override
  CorrectionPreview rebuild(void Function(CorrectionPreviewBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CorrectionPreviewBuilder toBuilder() =>
      CorrectionPreviewBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CorrectionPreview &&
        afterState == other.afterState &&
        beforeState == other.beforeState &&
        evidenceSource == other.evidenceSource &&
        fingerprint == other.fingerprint &&
        id == other.id &&
        matchRevision == other.matchRevision &&
        reason == other.reason &&
        requestId == other.requestId &&
        requestRevision == other.requestRevision;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, afterState.hashCode);
    _$hash = $jc(_$hash, beforeState.hashCode);
    _$hash = $jc(_$hash, evidenceSource.hashCode);
    _$hash = $jc(_$hash, fingerprint.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, matchRevision.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jc(_$hash, requestId.hashCode);
    _$hash = $jc(_$hash, requestRevision.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CorrectionPreview')
          ..add('afterState', afterState)
          ..add('beforeState', beforeState)
          ..add('evidenceSource', evidenceSource)
          ..add('fingerprint', fingerprint)
          ..add('id', id)
          ..add('matchRevision', matchRevision)
          ..add('reason', reason)
          ..add('requestId', requestId)
          ..add('requestRevision', requestRevision))
        .toString();
  }
}

class CorrectionPreviewBuilder
    implements Builder<CorrectionPreview, CorrectionPreviewBuilder> {
  _$CorrectionPreview? _$v;

  MapBuilder<String, JsonObject?>? _afterState;
  MapBuilder<String, JsonObject?> get afterState =>
      _$this._afterState ??= MapBuilder<String, JsonObject?>();
  set afterState(MapBuilder<String, JsonObject?>? afterState) =>
      _$this._afterState = afterState;

  MapBuilder<String, JsonObject?>? _beforeState;
  MapBuilder<String, JsonObject?> get beforeState =>
      _$this._beforeState ??= MapBuilder<String, JsonObject?>();
  set beforeState(MapBuilder<String, JsonObject?>? beforeState) =>
      _$this._beforeState = beforeState;

  String? _evidenceSource;
  String? get evidenceSource => _$this._evidenceSource;
  set evidenceSource(String? evidenceSource) =>
      _$this._evidenceSource = evidenceSource;

  String? _fingerprint;
  String? get fingerprint => _$this._fingerprint;
  set fingerprint(String? fingerprint) => _$this._fingerprint = fingerprint;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  int? _matchRevision;
  int? get matchRevision => _$this._matchRevision;
  set matchRevision(int? matchRevision) =>
      _$this._matchRevision = matchRevision;

  String? _reason;
  String? get reason => _$this._reason;
  set reason(String? reason) => _$this._reason = reason;

  String? _requestId;
  String? get requestId => _$this._requestId;
  set requestId(String? requestId) => _$this._requestId = requestId;

  int? _requestRevision;
  int? get requestRevision => _$this._requestRevision;
  set requestRevision(int? requestRevision) =>
      _$this._requestRevision = requestRevision;

  CorrectionPreviewBuilder() {
    CorrectionPreview._defaults(this);
  }

  CorrectionPreviewBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _afterState = $v.afterState.toBuilder();
      _beforeState = $v.beforeState.toBuilder();
      _evidenceSource = $v.evidenceSource;
      _fingerprint = $v.fingerprint;
      _id = $v.id;
      _matchRevision = $v.matchRevision;
      _reason = $v.reason;
      _requestId = $v.requestId;
      _requestRevision = $v.requestRevision;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CorrectionPreview other) {
    _$v = other as _$CorrectionPreview;
  }

  @override
  void update(void Function(CorrectionPreviewBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CorrectionPreview build() => _build();

  _$CorrectionPreview _build() {
    _$CorrectionPreview _$result;
    try {
      _$result =
          _$v ??
          _$CorrectionPreview._(
            afterState: afterState.build(),
            beforeState: beforeState.build(),
            evidenceSource: BuiltValueNullFieldError.checkNotNull(
              evidenceSource,
              r'CorrectionPreview',
              'evidenceSource',
            ),
            fingerprint: BuiltValueNullFieldError.checkNotNull(
              fingerprint,
              r'CorrectionPreview',
              'fingerprint',
            ),
            id: BuiltValueNullFieldError.checkNotNull(
              id,
              r'CorrectionPreview',
              'id',
            ),
            matchRevision: BuiltValueNullFieldError.checkNotNull(
              matchRevision,
              r'CorrectionPreview',
              'matchRevision',
            ),
            reason: BuiltValueNullFieldError.checkNotNull(
              reason,
              r'CorrectionPreview',
              'reason',
            ),
            requestId: BuiltValueNullFieldError.checkNotNull(
              requestId,
              r'CorrectionPreview',
              'requestId',
            ),
            requestRevision: BuiltValueNullFieldError.checkNotNull(
              requestRevision,
              r'CorrectionPreview',
              'requestRevision',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'afterState';
        afterState.build();
        _$failedField = 'beforeState';
        beforeState.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'CorrectionPreview',
          _$failedField,
          e.toString(),
        );
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
