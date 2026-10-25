//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:pickle_referee_api/src/model/policy_details.dart';
import 'package:built_collection/built_collection.dart';
import 'package:pickle_referee_api/src/model/sequence_details.dart';
import 'package:pickle_referee_api/src/model/validation_issue.dart';
import 'package:pickle_referee_api/src/model/validation_details.dart';
import 'package:pickle_referee_api/src/model/recovery_details.dart';
import 'package:pickle_referee_api/src/model/revision_details.dart';
import 'package:pickle_referee_api/src/model/transition_details.dart';
import 'package:pickle_referee_api/src/model/execution_head.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:one_of/one_of.dart';

part 'api_error_details.g.dart';

/// ApiErrorDetails
///
/// Properties:
/// * [currentHead] 
/// * [kind] 
/// * [expectedEventSeq] 
/// * [receivedEventSeq] 
/// * [decisionIds] 
/// * [issues] 
/// * [currentGeneration] 
/// * [eventType] 
/// * [reasonCode] 
@BuiltValue()
abstract class ApiErrorDetails implements Built<ApiErrorDetails, ApiErrorDetailsBuilder> {
  /// One Of [PolicyDetails], [RecoveryDetails], [RevisionDetails], [SequenceDetails], [TransitionDetails], [ValidationDetails]
  OneOf get oneOf;

  static const String discriminatorFieldName = r'kind';

  static const Map<String, Type> discriminatorMapping = {
    r'POLICY': PolicyDetails,
    r'RECOVERY': RecoveryDetails,
    r'REVISION': RevisionDetails,
    r'SEQUENCE': SequenceDetails,
    r'TRANSITION': TransitionDetails,
    r'VALIDATION': ValidationDetails,
  };

  ApiErrorDetails._();

  factory ApiErrorDetails([void updates(ApiErrorDetailsBuilder b)]) = _$ApiErrorDetails;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ApiErrorDetailsBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ApiErrorDetails> get serializer => _$ApiErrorDetailsSerializer();
}

extension ApiErrorDetailsDiscriminatorExt on ApiErrorDetails {
    String? get discriminatorValue {
        if (this is PolicyDetails) {
            return r'POLICY';
        }
        if (this is RecoveryDetails) {
            return r'RECOVERY';
        }
        if (this is RevisionDetails) {
            return r'REVISION';
        }
        if (this is SequenceDetails) {
            return r'SEQUENCE';
        }
        if (this is TransitionDetails) {
            return r'TRANSITION';
        }
        if (this is ValidationDetails) {
            return r'VALIDATION';
        }
        return null;
    }
}
extension ApiErrorDetailsBuilderDiscriminatorExt on ApiErrorDetailsBuilder {
    String? get discriminatorValue {
        if (this is PolicyDetailsBuilder) {
            return r'POLICY';
        }
        if (this is RecoveryDetailsBuilder) {
            return r'RECOVERY';
        }
        if (this is RevisionDetailsBuilder) {
            return r'REVISION';
        }
        if (this is SequenceDetailsBuilder) {
            return r'SEQUENCE';
        }
        if (this is TransitionDetailsBuilder) {
            return r'TRANSITION';
        }
        if (this is ValidationDetailsBuilder) {
            return r'VALIDATION';
        }
        return null;
    }
}

class _$ApiErrorDetailsSerializer implements PrimitiveSerializer<ApiErrorDetails> {
  @override
  final Iterable<Type> types = const [ApiErrorDetails, _$ApiErrorDetails];

  @override
  final String wireName = r'ApiErrorDetails';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ApiErrorDetails object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
  }

  @override
  Object serialize(
    Serializers serializers,
    ApiErrorDetails object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final oneOf = object.oneOf;
    return serializers.serialize(oneOf.value, specifiedType: FullType(oneOf.valueType))!;
  }

  @override
  ApiErrorDetails deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ApiErrorDetailsBuilder();
    Object? oneOfDataSrc;
    final serializedList = (serialized as Iterable<Object?>).toList();
    final discIndex = serializedList.indexOf(ApiErrorDetails.discriminatorFieldName) + 1;
    final discValue = serializers.deserialize(serializedList[discIndex], specifiedType: FullType(String)) as String;
    oneOfDataSrc = serialized;
    final oneOfTypes = [PolicyDetails, RecoveryDetails, RevisionDetails, SequenceDetails, TransitionDetails, ValidationDetails, ];
    Object oneOfResult;
    Type oneOfType;
    switch (discValue) {
      case r'POLICY':
        oneOfResult = serializers.deserialize(
          oneOfDataSrc,
          specifiedType: FullType(PolicyDetails),
        ) as PolicyDetails;
        oneOfType = PolicyDetails;
        break;
      case r'RECOVERY':
        oneOfResult = serializers.deserialize(
          oneOfDataSrc,
          specifiedType: FullType(RecoveryDetails),
        ) as RecoveryDetails;
        oneOfType = RecoveryDetails;
        break;
      case r'REVISION':
        oneOfResult = serializers.deserialize(
          oneOfDataSrc,
          specifiedType: FullType(RevisionDetails),
        ) as RevisionDetails;
        oneOfType = RevisionDetails;
        break;
      case r'SEQUENCE':
        oneOfResult = serializers.deserialize(
          oneOfDataSrc,
          specifiedType: FullType(SequenceDetails),
        ) as SequenceDetails;
        oneOfType = SequenceDetails;
        break;
      case r'TRANSITION':
        oneOfResult = serializers.deserialize(
          oneOfDataSrc,
          specifiedType: FullType(TransitionDetails),
        ) as TransitionDetails;
        oneOfType = TransitionDetails;
        break;
      case r'VALIDATION':
        oneOfResult = serializers.deserialize(
          oneOfDataSrc,
          specifiedType: FullType(ValidationDetails),
        ) as ValidationDetails;
        oneOfType = ValidationDetails;
        break;
      default:
        throw UnsupportedError("Couldn't deserialize oneOf for the discriminator value: ${discValue}");
    }
    result.oneOf = OneOfDynamic(typeIndex: oneOfTypes.indexOf(oneOfType), types: oneOfTypes, value: oneOfResult);
    return result.build();
  }
}




class ApiErrorDetailsKindEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'TRANSITION')
  static const ApiErrorDetailsKindEnum TRANSITION = _$apiErrorDetailsKindEnum_TRANSITION;

  static Serializer<ApiErrorDetailsKindEnum> get serializer => _$apiErrorDetailsKindEnumSerializer;

  const ApiErrorDetailsKindEnum._(String name): super(name);

  static BuiltSet<ApiErrorDetailsKindEnum> get values => _$apiErrorDetailsKindEnumValues;
  static ApiErrorDetailsKindEnum valueOf(String name) => _$apiErrorDetailsKindEnumValueOf(name);
}








