//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'bye_payload.g.dart';

/// ByePayload
///
/// Properties:
/// * [allocationRef] 
@BuiltValue()
abstract class ByePayload implements Built<ByePayload, ByePayloadBuilder> {
  @BuiltValueField(wireName: r'allocation_ref')
  String get allocationRef;

  ByePayload._();

  factory ByePayload([void updates(ByePayloadBuilder b)]) = _$ByePayload;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ByePayloadBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ByePayload> get serializer => _$ByePayloadSerializer();
}

class _$ByePayloadSerializer implements PrimitiveSerializer<ByePayload> {
  @override
  final Iterable<Type> types = const [ByePayload, _$ByePayload];

  @override
  final String wireName = r'ByePayload';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ByePayload object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'allocation_ref';
    yield serializers.serialize(
      object.allocationRef,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ByePayload object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ByePayloadBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'allocation_ref':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.allocationRef = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ByePayload deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ByePayloadBuilder();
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



