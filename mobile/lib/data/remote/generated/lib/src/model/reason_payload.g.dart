// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reason_payload.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ReasonPayload extends ReasonPayload {
  @override
  final String? reason;

  factory _$ReasonPayload([void Function(ReasonPayloadBuilder)? updates]) =>
      (ReasonPayloadBuilder()..update(updates))._build();

  _$ReasonPayload._({this.reason}) : super._();
  @override
  ReasonPayload rebuild(void Function(ReasonPayloadBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ReasonPayloadBuilder toBuilder() => ReasonPayloadBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ReasonPayload && reason == other.reason;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'ReasonPayload',
    )..add('reason', reason)).toString();
  }
}

class ReasonPayloadBuilder
    implements Builder<ReasonPayload, ReasonPayloadBuilder> {
  _$ReasonPayload? _$v;

  String? _reason;
  String? get reason => _$this._reason;
  set reason(String? reason) => _$this._reason = reason;

  ReasonPayloadBuilder() {
    ReasonPayload._defaults(this);
  }

  ReasonPayloadBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _reason = $v.reason;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ReasonPayload other) {
    _$v = other as _$ReasonPayload;
  }

  @override
  void update(void Function(ReasonPayloadBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ReasonPayload build() => _build();

  _$ReasonPayload _build() {
    final _$result = _$v ?? _$ReasonPayload._(reason: reason);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
