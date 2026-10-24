// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'candidates_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const CandidatesInnerEventTypeEnum
_$candidatesInnerEventTypeEnum_SUBMIT_RESULT =
    const CandidatesInnerEventTypeEnum._('SUBMIT_RESULT');

CandidatesInnerEventTypeEnum _$candidatesInnerEventTypeEnumValueOf(
  String name,
) {
  switch (name) {
    case 'SUBMIT_RESULT':
      return _$candidatesInnerEventTypeEnum_SUBMIT_RESULT;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<CandidatesInnerEventTypeEnum>
_$candidatesInnerEventTypeEnumValues = BuiltSet<CandidatesInnerEventTypeEnum>(
  const <CandidatesInnerEventTypeEnum>[
    _$candidatesInnerEventTypeEnum_SUBMIT_RESULT,
  ],
);

const CandidatesInnerPayloadVersionEnum _$candidatesInnerPayloadVersionEnum_n1 =
    const CandidatesInnerPayloadVersionEnum._('n1');

CandidatesInnerPayloadVersionEnum _$candidatesInnerPayloadVersionEnumValueOf(
  String name,
) {
  switch (name) {
    case 'n1':
      return _$candidatesInnerPayloadVersionEnum_n1;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<CandidatesInnerPayloadVersionEnum>
_$candidatesInnerPayloadVersionEnumValues =
    BuiltSet<CandidatesInnerPayloadVersionEnum>(
      const <CandidatesInnerPayloadVersionEnum>[
        _$candidatesInnerPayloadVersionEnum_n1,
      ],
    );

Serializer<CandidatesInnerEventTypeEnum>
_$candidatesInnerEventTypeEnumSerializer =
    _$CandidatesInnerEventTypeEnumSerializer();
Serializer<CandidatesInnerPayloadVersionEnum>
_$candidatesInnerPayloadVersionEnumSerializer =
    _$CandidatesInnerPayloadVersionEnumSerializer();

class _$CandidatesInnerEventTypeEnumSerializer
    implements PrimitiveSerializer<CandidatesInnerEventTypeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'SUBMIT_RESULT': 'SUBMIT_RESULT',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'SUBMIT_RESULT': 'SUBMIT_RESULT',
  };

  @override
  final Iterable<Type> types = const <Type>[CandidatesInnerEventTypeEnum];
  @override
  final String wireName = 'CandidatesInnerEventTypeEnum';

  @override
  Object serialize(
    Serializers serializers,
    CandidatesInnerEventTypeEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  CandidatesInnerEventTypeEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => CandidatesInnerEventTypeEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$CandidatesInnerPayloadVersionEnumSerializer
    implements PrimitiveSerializer<CandidatesInnerPayloadVersionEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{'n1': '1'};
  static const Map<Object, String> _fromWire = const <Object, String>{
    '1': 'n1',
  };

  @override
  final Iterable<Type> types = const <Type>[CandidatesInnerPayloadVersionEnum];
  @override
  final String wireName = 'CandidatesInnerPayloadVersionEnum';

  @override
  Object serialize(
    Serializers serializers,
    CandidatesInnerPayloadVersionEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  CandidatesInnerPayloadVersionEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => CandidatesInnerPayloadVersionEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$CandidatesInner extends CandidatesInner {
  @override
  final OneOf oneOf;

  factory _$CandidatesInner([void Function(CandidatesInnerBuilder)? updates]) =>
      (CandidatesInnerBuilder()..update(updates))._build();

  _$CandidatesInner._({required this.oneOf}) : super._();
  @override
  CandidatesInner rebuild(void Function(CandidatesInnerBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CandidatesInnerBuilder toBuilder() => CandidatesInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CandidatesInner && oneOf == other.oneOf;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, oneOf.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'CandidatesInner',
    )..add('oneOf', oneOf)).toString();
  }
}

class CandidatesInnerBuilder
    implements Builder<CandidatesInner, CandidatesInnerBuilder> {
  _$CandidatesInner? _$v;

  OneOf? _oneOf;
  OneOf? get oneOf => _$this._oneOf;
  set oneOf(OneOf? oneOf) => _$this._oneOf = oneOf;

  CandidatesInnerBuilder() {
    CandidatesInner._defaults(this);
  }

  CandidatesInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _oneOf = $v.oneOf;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CandidatesInner other) {
    _$v = other as _$CandidatesInner;
  }

  @override
  void update(void Function(CandidatesInnerBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CandidatesInner build() => _build();

  _$CandidatesInner _build() {
    final _$result =
        _$v ??
        _$CandidatesInner._(
          oneOf: BuiltValueNullFieldError.checkNotNull(
            oneOf,
            r'CandidatesInner',
            'oneOf',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
