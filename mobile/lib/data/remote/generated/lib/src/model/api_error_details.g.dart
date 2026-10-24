// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_error_details.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const ApiErrorDetailsKindEnum _$apiErrorDetailsKindEnum_TRANSITION =
    const ApiErrorDetailsKindEnum._('TRANSITION');

ApiErrorDetailsKindEnum _$apiErrorDetailsKindEnumValueOf(String name) {
  switch (name) {
    case 'TRANSITION':
      return _$apiErrorDetailsKindEnum_TRANSITION;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ApiErrorDetailsKindEnum> _$apiErrorDetailsKindEnumValues =
    BuiltSet<ApiErrorDetailsKindEnum>(const <ApiErrorDetailsKindEnum>[
      _$apiErrorDetailsKindEnum_TRANSITION,
    ]);

Serializer<ApiErrorDetailsKindEnum> _$apiErrorDetailsKindEnumSerializer =
    _$ApiErrorDetailsKindEnumSerializer();

class _$ApiErrorDetailsKindEnumSerializer
    implements PrimitiveSerializer<ApiErrorDetailsKindEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'TRANSITION': 'TRANSITION',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'TRANSITION': 'TRANSITION',
  };

  @override
  final Iterable<Type> types = const <Type>[ApiErrorDetailsKindEnum];
  @override
  final String wireName = 'ApiErrorDetailsKindEnum';

  @override
  Object serialize(
    Serializers serializers,
    ApiErrorDetailsKindEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  ApiErrorDetailsKindEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => ApiErrorDetailsKindEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$ApiErrorDetails extends ApiErrorDetails {
  @override
  final OneOf oneOf;

  factory _$ApiErrorDetails([void Function(ApiErrorDetailsBuilder)? updates]) =>
      (ApiErrorDetailsBuilder()..update(updates))._build();

  _$ApiErrorDetails._({required this.oneOf}) : super._();
  @override
  ApiErrorDetails rebuild(void Function(ApiErrorDetailsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ApiErrorDetailsBuilder toBuilder() => ApiErrorDetailsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ApiErrorDetails && oneOf == other.oneOf;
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
      r'ApiErrorDetails',
    )..add('oneOf', oneOf)).toString();
  }
}

class ApiErrorDetailsBuilder
    implements Builder<ApiErrorDetails, ApiErrorDetailsBuilder> {
  _$ApiErrorDetails? _$v;

  OneOf? _oneOf;
  OneOf? get oneOf => _$this._oneOf;
  set oneOf(OneOf? oneOf) => _$this._oneOf = oneOf;

  ApiErrorDetailsBuilder() {
    ApiErrorDetails._defaults(this);
  }

  ApiErrorDetailsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _oneOf = $v.oneOf;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ApiErrorDetails other) {
    _$v = other as _$ApiErrorDetails;
  }

  @override
  void update(void Function(ApiErrorDetailsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ApiErrorDetails build() => _build();

  _$ApiErrorDetails _build() {
    final _$result =
        _$v ??
        _$ApiErrorDetails._(
          oneOf: BuiltValueNullFieldError.checkNotNull(
            oneOf,
            r'ApiErrorDetails',
            'oneOf',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
