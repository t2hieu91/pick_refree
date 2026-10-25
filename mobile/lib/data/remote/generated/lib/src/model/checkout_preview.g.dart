// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'checkout_preview.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CheckoutPreview extends CheckoutPreview {
  @override
  final String matchId;
  @override
  final int matchRevision;
  @override
  final BuiltMap<String, JsonObject?> source_;
  @override
  final String sourceFingerprint;

  factory _$CheckoutPreview([void Function(CheckoutPreviewBuilder)? updates]) =>
      (CheckoutPreviewBuilder()..update(updates))._build();

  _$CheckoutPreview._({
    required this.matchId,
    required this.matchRevision,
    required this.source_,
    required this.sourceFingerprint,
  }) : super._();
  @override
  CheckoutPreview rebuild(void Function(CheckoutPreviewBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CheckoutPreviewBuilder toBuilder() => CheckoutPreviewBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CheckoutPreview &&
        matchId == other.matchId &&
        matchRevision == other.matchRevision &&
        source_ == other.source_ &&
        sourceFingerprint == other.sourceFingerprint;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, matchId.hashCode);
    _$hash = $jc(_$hash, matchRevision.hashCode);
    _$hash = $jc(_$hash, source_.hashCode);
    _$hash = $jc(_$hash, sourceFingerprint.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CheckoutPreview')
          ..add('matchId', matchId)
          ..add('matchRevision', matchRevision)
          ..add('source_', source_)
          ..add('sourceFingerprint', sourceFingerprint))
        .toString();
  }
}

class CheckoutPreviewBuilder
    implements Builder<CheckoutPreview, CheckoutPreviewBuilder> {
  _$CheckoutPreview? _$v;

  String? _matchId;
  String? get matchId => _$this._matchId;
  set matchId(String? matchId) => _$this._matchId = matchId;

  int? _matchRevision;
  int? get matchRevision => _$this._matchRevision;
  set matchRevision(int? matchRevision) =>
      _$this._matchRevision = matchRevision;

  MapBuilder<String, JsonObject?>? _source_;
  MapBuilder<String, JsonObject?> get source_ =>
      _$this._source_ ??= MapBuilder<String, JsonObject?>();
  set source_(MapBuilder<String, JsonObject?>? source_) =>
      _$this._source_ = source_;

  String? _sourceFingerprint;
  String? get sourceFingerprint => _$this._sourceFingerprint;
  set sourceFingerprint(String? sourceFingerprint) =>
      _$this._sourceFingerprint = sourceFingerprint;

  CheckoutPreviewBuilder() {
    CheckoutPreview._defaults(this);
  }

  CheckoutPreviewBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _matchId = $v.matchId;
      _matchRevision = $v.matchRevision;
      _source_ = $v.source_.toBuilder();
      _sourceFingerprint = $v.sourceFingerprint;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CheckoutPreview other) {
    _$v = other as _$CheckoutPreview;
  }

  @override
  void update(void Function(CheckoutPreviewBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CheckoutPreview build() => _build();

  _$CheckoutPreview _build() {
    _$CheckoutPreview _$result;
    try {
      _$result =
          _$v ??
          _$CheckoutPreview._(
            matchId: BuiltValueNullFieldError.checkNotNull(
              matchId,
              r'CheckoutPreview',
              'matchId',
            ),
            matchRevision: BuiltValueNullFieldError.checkNotNull(
              matchRevision,
              r'CheckoutPreview',
              'matchRevision',
            ),
            source_: source_.build(),
            sourceFingerprint: BuiltValueNullFieldError.checkNotNull(
              sourceFingerprint,
              r'CheckoutPreview',
              'sourceFingerprint',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'source_';
        source_.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'CheckoutPreview',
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
