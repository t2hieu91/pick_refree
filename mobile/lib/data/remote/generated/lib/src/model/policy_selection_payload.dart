//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'policy_selection_payload.g.dart';

/// PolicySelectionPayload
///
/// Properties:
/// * [inputIds] 
/// * [policyId] 
@BuiltValue()
abstract class PolicySelectionPayload implements Built<PolicySelectionPayload, PolicySelectionPayloadBuilder> {
  @BuiltValueField(wireName: r'input_ids')
  BuiltList<String> get inputIds;

  @BuiltValueField(wireName: r'policy_id')
  String get policyId;

  PolicySelectionPayload._();

  factory PolicySelectionPayload([void updates(PolicySelectionPayloadBuilder b)]) = _$PolicySelectionPayload;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PolicySelectionPayloadBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PolicySelectionPayload> get serializer => _$PolicySelectionPayloadSerializer();
}

class _$PolicySelectionPayloadSerializer implements PrimitiveSerializer<PolicySelectionPayload> {
  @override
  final Iterable<Type> types = const [PolicySelectionPayload, _$PolicySelectionPayload];

  @override
  final String wireName = r'PolicySelectionPayload';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PolicySelectionPayload object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'input_ids';
    yield serializers.serialize(
      object.inputIds,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
    yield r'policy_id';
    yield serializers.serialize(
      object.policyId,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    PolicySelectionPayload object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PolicySelectionPayloadBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'input_ids':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.inputIds.replace(valueDes);
          break;
        case r'policy_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.policyId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PolicySelectionPayload deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PolicySelectionPayloadBuilder();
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




