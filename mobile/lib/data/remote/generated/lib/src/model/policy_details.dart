//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'policy_details.g.dart';

/// PolicyDetails
///
/// Properties:
/// * [decisionIds] 
/// * [kind] 
@BuiltValue()
abstract class PolicyDetails implements Built<PolicyDetails, PolicyDetailsBuilder> {
  @BuiltValueField(wireName: r'decision_ids')
  BuiltList<String> get decisionIds;

  @BuiltValueField(wireName: r'kind')
  PolicyDetailsKindEnum get kind;
  // enum kindEnum {  POLICY,  };

  PolicyDetails._();

  factory PolicyDetails([void updates(PolicyDetailsBuilder b)]) = _$PolicyDetails;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PolicyDetailsBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PolicyDetails> get serializer => _$PolicyDetailsSerializer();
}

class _$PolicyDetailsSerializer implements PrimitiveSerializer<PolicyDetails> {
  @override
  final Iterable<Type> types = const [PolicyDetails, _$PolicyDetails];

  @override
  final String wireName = r'PolicyDetails';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PolicyDetails object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'decision_ids';
    yield serializers.serialize(
      object.decisionIds,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
    yield r'kind';
    yield serializers.serialize(
      object.kind,
      specifiedType: const FullType(PolicyDetailsKindEnum),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    PolicyDetails object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PolicyDetailsBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'decision_ids':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.decisionIds.replace(valueDes);
          break;
        case r'kind':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(PolicyDetailsKindEnum),
          ) as PolicyDetailsKindEnum;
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
  PolicyDetails deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PolicyDetailsBuilder();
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




class PolicyDetailsKindEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'POLICY')
  static const PolicyDetailsKindEnum POLICY = _$policyDetailsKindEnum_POLICY;

  static Serializer<PolicyDetailsKindEnum> get serializer => _$policyDetailsKindEnumSerializer;

  const PolicyDetailsKindEnum._(String name): super(name);

  static BuiltSet<PolicyDetailsKindEnum> get values => _$policyDetailsKindEnumValues;
  static PolicyDetailsKindEnum valueOf(String name) => _$policyDetailsKindEnumValueOf(name);
}

