// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recovery_review.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RecoveryReview extends RecoveryReview {
  @override
  final BuiltList<BuiltMap<String, JsonObject?>?> evidence;
  @override
  final String generation;
  @override
  final bool held;
  @override
  final String matchId;
  @override
  final String previewFingerprint;
  @override
  final BuiltMap<String, JsonObject?> state;

  factory _$RecoveryReview([void Function(RecoveryReviewBuilder)? updates]) =>
      (RecoveryReviewBuilder()..update(updates))._build();

  _$RecoveryReview._({
    required this.evidence,
    required this.generation,
    required this.held,
    required this.matchId,
    required this.previewFingerprint,
    required this.state,
  }) : super._();
  @override
  RecoveryReview rebuild(void Function(RecoveryReviewBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RecoveryReviewBuilder toBuilder() => RecoveryReviewBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RecoveryReview &&
        evidence == other.evidence &&
        generation == other.generation &&
        held == other.held &&
        matchId == other.matchId &&
        previewFingerprint == other.previewFingerprint &&
        state == other.state;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, evidence.hashCode);
    _$hash = $jc(_$hash, generation.hashCode);
    _$hash = $jc(_$hash, held.hashCode);
    _$hash = $jc(_$hash, matchId.hashCode);
    _$hash = $jc(_$hash, previewFingerprint.hashCode);
    _$hash = $jc(_$hash, state.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RecoveryReview')
          ..add('evidence', evidence)
          ..add('generation', generation)
          ..add('held', held)
          ..add('matchId', matchId)
          ..add('previewFingerprint', previewFingerprint)
          ..add('state', state))
        .toString();
  }
}

class RecoveryReviewBuilder
    implements Builder<RecoveryReview, RecoveryReviewBuilder> {
  _$RecoveryReview? _$v;

  ListBuilder<BuiltMap<String, JsonObject?>?>? _evidence;
  ListBuilder<BuiltMap<String, JsonObject?>?> get evidence =>
      _$this._evidence ??= ListBuilder<BuiltMap<String, JsonObject?>?>();
  set evidence(ListBuilder<BuiltMap<String, JsonObject?>?>? evidence) =>
      _$this._evidence = evidence;

  String? _generation;
  String? get generation => _$this._generation;
  set generation(String? generation) => _$this._generation = generation;

  bool? _held;
  bool? get held => _$this._held;
  set held(bool? held) => _$this._held = held;

  String? _matchId;
  String? get matchId => _$this._matchId;
  set matchId(String? matchId) => _$this._matchId = matchId;

  String? _previewFingerprint;
  String? get previewFingerprint => _$this._previewFingerprint;
  set previewFingerprint(String? previewFingerprint) =>
      _$this._previewFingerprint = previewFingerprint;

  MapBuilder<String, JsonObject?>? _state;
  MapBuilder<String, JsonObject?> get state =>
      _$this._state ??= MapBuilder<String, JsonObject?>();
  set state(MapBuilder<String, JsonObject?>? state) => _$this._state = state;

  RecoveryReviewBuilder() {
    RecoveryReview._defaults(this);
  }

  RecoveryReviewBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _evidence = $v.evidence.toBuilder();
      _generation = $v.generation;
      _held = $v.held;
      _matchId = $v.matchId;
      _previewFingerprint = $v.previewFingerprint;
      _state = $v.state.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RecoveryReview other) {
    _$v = other as _$RecoveryReview;
  }

  @override
  void update(void Function(RecoveryReviewBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RecoveryReview build() => _build();

  _$RecoveryReview _build() {
    _$RecoveryReview _$result;
    try {
      _$result =
          _$v ??
          _$RecoveryReview._(
            evidence: evidence.build(),
            generation: BuiltValueNullFieldError.checkNotNull(
              generation,
              r'RecoveryReview',
              'generation',
            ),
            held: BuiltValueNullFieldError.checkNotNull(
              held,
              r'RecoveryReview',
              'held',
            ),
            matchId: BuiltValueNullFieldError.checkNotNull(
              matchId,
              r'RecoveryReview',
              'matchId',
            ),
            previewFingerprint: BuiltValueNullFieldError.checkNotNull(
              previewFingerprint,
              r'RecoveryReview',
              'previewFingerprint',
            ),
            state: state.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'evidence';
        evidence.build();

        _$failedField = 'state';
        state.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'RecoveryReview',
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
