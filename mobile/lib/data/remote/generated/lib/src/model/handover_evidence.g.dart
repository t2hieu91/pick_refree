// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'handover_evidence.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$HandoverEvidence extends HandoverEvidence {
  @override
  final String fingerprint;
  @override
  final String id;
  @override
  final BuiltMap<String, JsonObject?> originalBody;
  @override
  final String processingStatus;

  factory _$HandoverEvidence([
    void Function(HandoverEvidenceBuilder)? updates,
  ]) => (HandoverEvidenceBuilder()..update(updates))._build();

  _$HandoverEvidence._({
    required this.fingerprint,
    required this.id,
    required this.originalBody,
    required this.processingStatus,
  }) : super._();
  @override
  HandoverEvidence rebuild(void Function(HandoverEvidenceBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  HandoverEvidenceBuilder toBuilder() =>
      HandoverEvidenceBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is HandoverEvidence &&
        fingerprint == other.fingerprint &&
        id == other.id &&
        originalBody == other.originalBody &&
        processingStatus == other.processingStatus;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, fingerprint.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, originalBody.hashCode);
    _$hash = $jc(_$hash, processingStatus.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'HandoverEvidence')
          ..add('fingerprint', fingerprint)
          ..add('id', id)
          ..add('originalBody', originalBody)
          ..add('processingStatus', processingStatus))
        .toString();
  }
}

class HandoverEvidenceBuilder
    implements Builder<HandoverEvidence, HandoverEvidenceBuilder> {
  _$HandoverEvidence? _$v;

  String? _fingerprint;
  String? get fingerprint => _$this._fingerprint;
  set fingerprint(String? fingerprint) => _$this._fingerprint = fingerprint;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  MapBuilder<String, JsonObject?>? _originalBody;
  MapBuilder<String, JsonObject?> get originalBody =>
      _$this._originalBody ??= MapBuilder<String, JsonObject?>();
  set originalBody(MapBuilder<String, JsonObject?>? originalBody) =>
      _$this._originalBody = originalBody;

  String? _processingStatus;
  String? get processingStatus => _$this._processingStatus;
  set processingStatus(String? processingStatus) =>
      _$this._processingStatus = processingStatus;

  HandoverEvidenceBuilder() {
    HandoverEvidence._defaults(this);
  }

  HandoverEvidenceBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _fingerprint = $v.fingerprint;
      _id = $v.id;
      _originalBody = $v.originalBody.toBuilder();
      _processingStatus = $v.processingStatus;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(HandoverEvidence other) {
    _$v = other as _$HandoverEvidence;
  }

  @override
  void update(void Function(HandoverEvidenceBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  HandoverEvidence build() => _build();

  _$HandoverEvidence _build() {
    _$HandoverEvidence _$result;
    try {
      _$result =
          _$v ??
          _$HandoverEvidence._(
            fingerprint: BuiltValueNullFieldError.checkNotNull(
              fingerprint,
              r'HandoverEvidence',
              'fingerprint',
            ),
            id: BuiltValueNullFieldError.checkNotNull(
              id,
              r'HandoverEvidence',
              'id',
            ),
            originalBody: originalBody.build(),
            processingStatus: BuiltValueNullFieldError.checkNotNull(
              processingStatus,
              r'HandoverEvidence',
              'processingStatus',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'originalBody';
        originalBody.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'HandoverEvidence',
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
