//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:pickle_referee_api/src/model/validation_issue.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'validation_details.g.dart';

/// ValidationDetails
///
/// Properties:
/// * [issues] 
/// * [kind] 
@BuiltValue()
abstract class ValidationDetails implements Built<ValidationDetails, ValidationDetailsBuilder> {
  @BuiltValueField(wireName: r'issues')
  BuiltList<ValidationIssue> get issues;

  @BuiltValueField(wireName: r'kind')
  ValidationDetailsKindEnum get kind;
  // enum kindEnum {  VALIDATION,  };

  ValidationDetails._();

  factory ValidationDetails([void updates(ValidationDetailsBuilder b)]) = _$ValidationDetails;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ValidationDetailsBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ValidationDetails> get serializer => _$ValidationDetailsSerializer();
}

class _$ValidationDetailsSerializer implements PrimitiveSerializer<ValidationDetails> {
  @override
  final Iterable<Type> types = const [ValidationDetails, _$ValidationDetails];

  @override
  final String wireName = r'ValidationDetails';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ValidationDetails object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'issues';
    yield serializers.serialize(
      object.issues,
      specifiedType: const FullType(BuiltList, [FullType(ValidationIssue)]),
    );
    yield r'kind';
    yield serializers.serialize(
      object.kind,
      specifiedType: const FullType(ValidationDetailsKindEnum),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ValidationDetails object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ValidationDetailsBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'issues':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(ValidationIssue)]),
          ) as BuiltList<ValidationIssue>;
          result.issues.replace(valueDes);
          break;
        case r'kind':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ValidationDetailsKindEnum),
          ) as ValidationDetailsKindEnum;
          result.kind = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ValidationDetails deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ValidationDetailsBuilder();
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




class ValidationDetailsKindEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'VALIDATION')
  static const ValidationDetailsKindEnum VALIDATION = _$validationDetailsKindEnum_VALIDATION;

  static Serializer<ValidationDetailsKindEnum> get serializer => _$validationDetailsKindEnumSerializer;

  const ValidationDetailsKindEnum._(String name): super(name);

  static BuiltSet<ValidationDetailsKindEnum> get values => _$validationDetailsKindEnumValues;
  static ValidationDetailsKindEnum valueOf(String name) => _$validationDetailsKindEnumValueOf(name);
}

