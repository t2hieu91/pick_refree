//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:pickle_referee_api/src/model/api_error.dart';
import 'package:built_collection/built_collection.dart';
import 'package:pickle_referee_api/src/model/processing_status.dart';
import 'package:pickle_referee_api/src/model/accepted_receipt.dart';
import 'package:pickle_referee_api/src/model/execution_head.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'upload_response.g.dart';

/// UploadResponse
///
/// Properties:
/// * [acceptedReceipts] 
/// * [contractVersion] 
/// * [currentHead] 
/// * [error] 
/// * [processingStatus] 
@BuiltValue()
abstract class UploadResponse implements Built<UploadResponse, UploadResponseBuilder> {
  @BuiltValueField(wireName: r'accepted_receipts')
  BuiltList<AcceptedReceipt> get acceptedReceipts;

  @BuiltValueField(wireName: r'contract_version')
  UploadResponseContractVersionEnum get contractVersion;
  // enum contractVersionEnum {  1,  };

  @BuiltValueField(wireName: r'current_head')
  ExecutionHead? get currentHead;

  @BuiltValueField(wireName: r'error')
  ApiError? get error;

  @BuiltValueField(wireName: r'processing_status')
  ProcessingStatus get processingStatus;
  // enum processingStatusEnum {  ACCEPTED,  DUPLICATE,  REANCHOR_REQUIRED,  REJECTED,  REVIEW_REQUIRED,  };

  UploadResponse._();

  factory UploadResponse([void updates(UploadResponseBuilder b)]) = _$UploadResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(UploadResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<UploadResponse> get serializer => _$UploadResponseSerializer();
}

class _$UploadResponseSerializer implements PrimitiveSerializer<UploadResponse> {
  @override
  final Iterable<Type> types = const [UploadResponse, _$UploadResponse];

  @override
  final String wireName = r'UploadResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    UploadResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'accepted_receipts';
    yield serializers.serialize(
      object.acceptedReceipts,
      specifiedType: const FullType(BuiltList, [FullType(AcceptedReceipt)]),
    );
    yield r'contract_version';
    yield serializers.serialize(
      object.contractVersion,
      specifiedType: const FullType(UploadResponseContractVersionEnum),
    );
    yield r'current_head';
    yield object.currentHead == null ? null : serializers.serialize(
      object.currentHead,
      specifiedType: const FullType.nullable(ExecutionHead),
    );
    yield r'error';
    yield object.error == null ? null : serializers.serialize(
      object.error,
      specifiedType: const FullType.nullable(ApiError),
    );
    yield r'processing_status';
    yield serializers.serialize(
      object.processingStatus,
      specifiedType: const FullType(ProcessingStatus),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    UploadResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required UploadResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'accepted_receipts':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(AcceptedReceipt)]),
          ) as BuiltList<AcceptedReceipt>;
          result.acceptedReceipts.replace(valueDes);
          break;
        case r'contract_version':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(UploadResponseContractVersionEnum),
          ) as UploadResponseContractVersionEnum;
          result.contractVersion = valueDes;
          break;
        case r'current_head':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(ExecutionHead),
          ) as ExecutionHead?;
          if (valueDes == null) continue;
          result.currentHead.replace(valueDes);
          break;
        case r'error':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(ApiError),
          ) as ApiError?;
          if (valueDes == null) continue;
          result.error.replace(valueDes);
          break;
        case r'processing_status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ProcessingStatus),
          ) as ProcessingStatus;
          result.processingStatus = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  UploadResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = UploadResponseBuilder();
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




class UploadResponseContractVersionEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'1')
  static const UploadResponseContractVersionEnum n1 = _$uploadResponseContractVersionEnum_n1;

  static Serializer<UploadResponseContractVersionEnum> get serializer => _$uploadResponseContractVersionEnumSerializer;

  const UploadResponseContractVersionEnum._(String name): super(name);

  static BuiltSet<UploadResponseContractVersionEnum> get values => _$uploadResponseContractVersionEnumValues;
  static UploadResponseContractVersionEnum valueOf(String name) => _$uploadResponseContractVersionEnumValueOf(name);
}




