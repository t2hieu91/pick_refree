//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:pickle_referee_api/src/model/api_error_details.dart';
import 'package:built_collection/built_collection.dart';
import 'package:pickle_referee_api/src/model/error_code.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'api_error.g.dart';

/// ApiError
///
/// Properties:
/// * [code] 
/// * [contractVersion] 
/// * [correlationId] 
/// * [details] 
/// * [messageKey] 
/// * [params] 
@BuiltValue()
abstract class ApiError implements Built<ApiError, ApiErrorBuilder> {
  @BuiltValueField(wireName: r'code')
  ErrorCode get code;
  // enum codeEnum {  AUTH_REQUIRED,  FORBIDDEN,  VALIDATION_FAILED,  REVISION_CONFLICT,  POLICY_NOT_CONFIGURED,  MATCH_NOT_OFFLINE_READY,  OWNERSHIP_REVOKED,  MISSING_SEQUENCE,  EVENT_ID_PAYLOAD_MISMATCH,  INVALID_TRANSITION,  UNSUPPORTED_VERSION,  DEPENDENCY_LOCKED,  RECOVERY_RECONCILIATION_REQUIRED,  REANCHOR_REQUIRED,  LOG_SEALED,  IDEMPOTENCY_KEY_REUSED,  IMPACT_PREVIEW_STALE,  RESET_REQUIRED,  };

  @BuiltValueField(wireName: r'contract_version')
  ApiErrorContractVersionEnum get contractVersion;
  // enum contractVersionEnum {  1,  };

  @BuiltValueField(wireName: r'correlation_id')
  String get correlationId;

  @BuiltValueField(wireName: r'details')
  ApiErrorDetails? get details;

  @BuiltValueField(wireName: r'message_key')
  String get messageKey;

  @BuiltValueField(wireName: r'params')
  BuiltMap<String, String> get params;

  ApiError._();

  factory ApiError([void updates(ApiErrorBuilder b)]) = _$ApiError;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ApiErrorBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ApiError> get serializer => _$ApiErrorSerializer();
}

class _$ApiErrorSerializer implements PrimitiveSerializer<ApiError> {
  @override
  final Iterable<Type> types = const [ApiError, _$ApiError];

  @override
  final String wireName = r'ApiError';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ApiError object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'code';
    yield serializers.serialize(
      object.code,
      specifiedType: const FullType(ErrorCode),
    );
    yield r'contract_version';
    yield serializers.serialize(
      object.contractVersion,
      specifiedType: const FullType(ApiErrorContractVersionEnum),
    );
    yield r'correlation_id';
    yield serializers.serialize(
      object.correlationId,
      specifiedType: const FullType(String),
    );
    yield r'details';
    yield object.details == null ? null : serializers.serialize(
      object.details,
      specifiedType: const FullType.nullable(ApiErrorDetails),
    );
    yield r'message_key';
    yield serializers.serialize(
      object.messageKey,
      specifiedType: const FullType(String),
    );
    yield r'params';
    yield serializers.serialize(
      object.params,
      specifiedType: const FullType(BuiltMap, [FullType(String), FullType(String)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ApiError object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ApiErrorBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ErrorCode),
          ) as ErrorCode;
          result.code = valueDes;
          break;
        case r'contract_version':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ApiErrorContractVersionEnum),
          ) as ApiErrorContractVersionEnum;
          result.contractVersion = valueDes;
          break;
        case r'correlation_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.correlationId = valueDes;
          break;
        case r'details':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(ApiErrorDetails),
          ) as ApiErrorDetails?;
          if (valueDes == null) continue;
          result.details.replace(valueDes);
          break;
        case r'message_key':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.messageKey = valueDes;
          break;
        case r'params':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltMap, [FullType(String), FullType(String)]),
          ) as BuiltMap<String, String>;
          result.params.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ApiError deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ApiErrorBuilder();
    final serializedList = (serialized as Iterable<Object?>).toList();
    final unhandled = <Object?>[];
    _deserializeProperties(
      serializers,
      serialized,
      specifiedType: specifiedType,
      serializedList: serializedList,
      unhandled: unhandled,
      result: result,
    );
    return result.build();
  }
}




class ApiErrorContractVersionEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'1')
  static const ApiErrorContractVersionEnum n1 = _$apiErrorContractVersionEnum_n1;

  static Serializer<ApiErrorContractVersionEnum> get serializer => _$apiErrorContractVersionEnumSerializer;

  const ApiErrorContractVersionEnum._(String name): super(name);

  static BuiltSet<ApiErrorContractVersionEnum> get values => _$apiErrorContractVersionEnumValues;
  static ApiErrorContractVersionEnum valueOf(String name) => _$apiErrorContractVersionEnumValueOf(name);
}





