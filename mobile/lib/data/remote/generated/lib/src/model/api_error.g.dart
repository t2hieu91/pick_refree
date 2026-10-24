// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_error.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const ApiErrorContractVersionEnum _$apiErrorContractVersionEnum_n1 =
    const ApiErrorContractVersionEnum._('n1');

ApiErrorContractVersionEnum _$apiErrorContractVersionEnumValueOf(String name) {
  switch (name) {
    case 'n1':
      return _$apiErrorContractVersionEnum_n1;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ApiErrorContractVersionEnum>
_$apiErrorContractVersionEnumValues = BuiltSet<ApiErrorContractVersionEnum>(
  const <ApiErrorContractVersionEnum>[_$apiErrorContractVersionEnum_n1],
);

Serializer<ApiErrorContractVersionEnum>
_$apiErrorContractVersionEnumSerializer =
    _$ApiErrorContractVersionEnumSerializer();

class _$ApiErrorContractVersionEnumSerializer
    implements PrimitiveSerializer<ApiErrorContractVersionEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{'n1': '1'};
  static const Map<Object, String> _fromWire = const <Object, String>{
    '1': 'n1',
  };

  @override
  final Iterable<Type> types = const <Type>[ApiErrorContractVersionEnum];
  @override
  final String wireName = 'ApiErrorContractVersionEnum';

  @override
  Object serialize(
    Serializers serializers,
    ApiErrorContractVersionEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  ApiErrorContractVersionEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => ApiErrorContractVersionEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$ApiError extends ApiError {
  @override
  final ErrorCode code;
  @override
  final ApiErrorContractVersionEnum contractVersion;
  @override
  final String correlationId;
  @override
  final ApiErrorDetails? details;
  @override
  final String messageKey;
  @override
  final BuiltMap<String, String> params;

  factory _$ApiError([void Function(ApiErrorBuilder)? updates]) =>
      (ApiErrorBuilder()..update(updates))._build();

  _$ApiError._({
    required this.code,
    required this.contractVersion,
    required this.correlationId,
    this.details,
    required this.messageKey,
    required this.params,
  }) : super._();
  @override
  ApiError rebuild(void Function(ApiErrorBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ApiErrorBuilder toBuilder() => ApiErrorBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ApiError &&
        code == other.code &&
        contractVersion == other.contractVersion &&
        correlationId == other.correlationId &&
        details == other.details &&
        messageKey == other.messageKey &&
        params == other.params;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, contractVersion.hashCode);
    _$hash = $jc(_$hash, correlationId.hashCode);
    _$hash = $jc(_$hash, details.hashCode);
    _$hash = $jc(_$hash, messageKey.hashCode);
    _$hash = $jc(_$hash, params.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ApiError')
          ..add('code', code)
          ..add('contractVersion', contractVersion)
          ..add('correlationId', correlationId)
          ..add('details', details)
          ..add('messageKey', messageKey)
          ..add('params', params))
        .toString();
  }
}

class ApiErrorBuilder implements Builder<ApiError, ApiErrorBuilder> {
  _$ApiError? _$v;

  ErrorCode? _code;
  ErrorCode? get code => _$this._code;
  set code(ErrorCode? code) => _$this._code = code;

  ApiErrorContractVersionEnum? _contractVersion;
  ApiErrorContractVersionEnum? get contractVersion => _$this._contractVersion;
  set contractVersion(ApiErrorContractVersionEnum? contractVersion) =>
      _$this._contractVersion = contractVersion;

  String? _correlationId;
  String? get correlationId => _$this._correlationId;
  set correlationId(String? correlationId) =>
      _$this._correlationId = correlationId;

  ApiErrorDetailsBuilder? _details;
  ApiErrorDetailsBuilder get details =>
      _$this._details ??= ApiErrorDetailsBuilder();
  set details(ApiErrorDetailsBuilder? details) => _$this._details = details;

  String? _messageKey;
  String? get messageKey => _$this._messageKey;
  set messageKey(String? messageKey) => _$this._messageKey = messageKey;

  MapBuilder<String, String>? _params;
  MapBuilder<String, String> get params =>
      _$this._params ??= MapBuilder<String, String>();
  set params(MapBuilder<String, String>? params) => _$this._params = params;

  ApiErrorBuilder() {
    ApiError._defaults(this);
  }

  ApiErrorBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _code = $v.code;
      _contractVersion = $v.contractVersion;
      _correlationId = $v.correlationId;
      _details = $v.details?.toBuilder();
      _messageKey = $v.messageKey;
      _params = $v.params.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ApiError other) {
    _$v = other as _$ApiError;
  }

  @override
  void update(void Function(ApiErrorBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ApiError build() => _build();

  _$ApiError _build() {
    _$ApiError _$result;
    try {
      _$result =
          _$v ??
          _$ApiError._(
            code: BuiltValueNullFieldError.checkNotNull(
              code,
              r'ApiError',
              'code',
            ),
            contractVersion: BuiltValueNullFieldError.checkNotNull(
              contractVersion,
              r'ApiError',
              'contractVersion',
            ),
            correlationId: BuiltValueNullFieldError.checkNotNull(
              correlationId,
              r'ApiError',
              'correlationId',
            ),
            details: _details?.build(),
            messageKey: BuiltValueNullFieldError.checkNotNull(
              messageKey,
              r'ApiError',
              'messageKey',
            ),
            params: params.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'details';
        _details?.build();

        _$failedField = 'params';
        params.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ApiError',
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
