//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'undo_payload.g.dart';

/// UndoPayload
///
/// Properties:
/// * [reason] 
/// * [targetEventId] 
@BuiltValue()
abstract class UndoPayload implements Built<UndoPayload, UndoPayloadBuilder> {
  @BuiltValueField(wireName: r'reason')
  String? get reason;

  @BuiltValueField(wireName: r'target_event_id')
  String get targetEventId;

  UndoPayload._();

  factory UndoPayload([void updates(UndoPayloadBuilder b)]) = _$UndoPayload;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(UndoPayloadBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<UndoPayload> get serializer => _$UndoPayloadSerializer();
}

class _$UndoPayloadSerializer implements PrimitiveSerializer<UndoPayload> {
  @override
  final Iterable<Type> types = const [UndoPayload, _$UndoPayload];

  @override
  final String wireName = r'UndoPayload';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    UndoPayload object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'reason';
    yield object.reason == null ? null : serializers.serialize(
      object.reason,
      specifiedType: const FullType.nullable(String),
    );
    yield r'target_event_id';
    yield serializers.serialize(
      object.targetEventId,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    UndoPayload object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required UndoPayloadBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'reason':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.reason = valueDes;
          break;
        case r'target_event_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.targetEventId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  UndoPayload deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = UndoPayloadBuilder();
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




