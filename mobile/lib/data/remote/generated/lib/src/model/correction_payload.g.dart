// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'correction_payload.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CorrectionPayload extends CorrectionPayload {
  @override
  final BuiltList<String> evidenceRefs;
  @override
  final String reason;
  @override
  final MatchState state;

  factory _$CorrectionPayload([
    void Function(CorrectionPayloadBuilder)? updates,
  ]) => (CorrectionPayloadBuilder()..update(updates))._build();

  _$CorrectionPayload._({
    required this.evidenceRefs,
    required this.reason,
    required this.state,
  }) : super._();
  @override
  CorrectionPayload rebuild(void Function(CorrectionPayloadBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CorrectionPayloadBuilder toBuilder() =>
      CorrectionPayloadBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CorrectionPayload &&
        evidenceRefs == other.evidenceRefs &&
        reason == other.reason &&
        state == other.state;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, evidenceRefs.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jc(_$hash, state.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CorrectionPayload')
          ..add('evidenceRefs', evidenceRefs)
          ..add('reason', reason)
          ..add('state', state))
        .toString();
  }
}

class CorrectionPayloadBuilder
    implements Builder<CorrectionPayload, CorrectionPayloadBuilder> {
  _$CorrectionPayload? _$v;

  ListBuilder<String>? _evidenceRefs;
  ListBuilder<String> get evidenceRefs =>
      _$this._evidenceRefs ??= ListBuilder<String>();
  set evidenceRefs(ListBuilder<String>? evidenceRefs) =>
      _$this._evidenceRefs = evidenceRefs;

  String? _reason;
  String? get reason => _$this._reason;
  set reason(String? reason) => _$this._reason = reason;

  MatchStateBuilder? _state;
  MatchStateBuilder get state => _$this._state ??= MatchStateBuilder();
  set state(MatchStateBuilder? state) => _$this._state = state;

  CorrectionPayloadBuilder() {
    CorrectionPayload._defaults(this);
  }

  CorrectionPayloadBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _evidenceRefs = $v.evidenceRefs.toBuilder();
      _reason = $v.reason;
      _state = $v.state.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CorrectionPayload other) {
    _$v = other as _$CorrectionPayload;
  }

  @override
  void update(void Function(CorrectionPayloadBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CorrectionPayload build() => _build();

  _$CorrectionPayload _build() {
    _$CorrectionPayload _$result;
    try {
      _$result =
          _$v ??
          _$CorrectionPayload._(
            evidenceRefs: evidenceRefs.build(),
            reason: BuiltValueNullFieldError.checkNotNull(
              reason,
              r'CorrectionPayload',
              'reason',
            ),
            state: state.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'evidenceRefs';
        evidenceRefs.build();

        _$failedField = 'state';
        state.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'CorrectionPayload',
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
