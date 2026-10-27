// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'match_source_payload.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$MatchSourcePayload extends MatchSourcePayload {
  @override
  final String sourceMatchId;

  factory _$MatchSourcePayload([
    void Function(MatchSourcePayloadBuilder)? updates,
  ]) => (MatchSourcePayloadBuilder()..update(updates))._build();

  _$MatchSourcePayload._({required this.sourceMatchId}) : super._();
  @override
  MatchSourcePayload rebuild(
    void Function(MatchSourcePayloadBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  MatchSourcePayloadBuilder toBuilder() =>
      MatchSourcePayloadBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is MatchSourcePayload && sourceMatchId == other.sourceMatchId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, sourceMatchId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'MatchSourcePayload',
    )..add('sourceMatchId', sourceMatchId)).toString();
  }
}

class MatchSourcePayloadBuilder
    implements Builder<MatchSourcePayload, MatchSourcePayloadBuilder> {
  _$MatchSourcePayload? _$v;

  String? _sourceMatchId;
  String? get sourceMatchId => _$this._sourceMatchId;
  set sourceMatchId(String? sourceMatchId) =>
      _$this._sourceMatchId = sourceMatchId;

  MatchSourcePayloadBuilder() {
    MatchSourcePayload._defaults(this);
  }

  MatchSourcePayloadBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _sourceMatchId = $v.sourceMatchId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(MatchSourcePayload other) {
    _$v = other as _$MatchSourcePayload;
  }

  @override
  void update(void Function(MatchSourcePayloadBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  MatchSourcePayload build() => _build();

  _$MatchSourcePayload _build() {
    final _$result =
        _$v ??
        _$MatchSourcePayload._(
          sourceMatchId: BuiltValueNullFieldError.checkNotNull(
            sourceMatchId,
            r'MatchSourcePayload',
            'sourceMatchId',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
