// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bye_payload.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ByePayload extends ByePayload {
  @override
  final String allocationRef;

  factory _$ByePayload([void Function(ByePayloadBuilder)? updates]) =>
      (ByePayloadBuilder()..update(updates))._build();

  _$ByePayload._({required this.allocationRef}) : super._();
  @override
  ByePayload rebuild(void Function(ByePayloadBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ByePayloadBuilder toBuilder() => ByePayloadBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ByePayload && allocationRef == other.allocationRef;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, allocationRef.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'ByePayload',
    )..add('allocationRef', allocationRef)).toString();
  }
}

class ByePayloadBuilder implements Builder<ByePayload, ByePayloadBuilder> {
  _$ByePayload? _$v;

  String? _allocationRef;
  String? get allocationRef => _$this._allocationRef;
  set allocationRef(String? allocationRef) =>
      _$this._allocationRef = allocationRef;

  ByePayloadBuilder() {
    ByePayload._defaults(this);
  }

  ByePayloadBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _allocationRef = $v.allocationRef;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ByePayload other) {
    _$v = other as _$ByePayload;
  }

  @override
  void update(void Function(ByePayloadBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ByePayload build() => _build();

  _$ByePayload _build() {
    final _$result =
        _$v ??
        _$ByePayload._(
          allocationRef: BuiltValueNullFieldError.checkNotNull(
            allocationRef,
            r'ByePayload',
            'allocationRef',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
