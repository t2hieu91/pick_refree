//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'timer_end_payload.g.dart';

/// TimerEndPayload
///
/// Properties:
/// * [endedAt] 
/// * [startEventId] 
@BuiltValue()
abstract class TimerEndPayload implements Built<TimerEndPayload, TimerEndPayloadBuilder> {
  @BuiltValueField(wireName: r'ended_at')
  DateTime get endedAt;

  @BuiltValueField(wireName: r'start_event_id')
  String get startEventId;

  TimerEndPayload._();

  factory TimerEndPayload([void updates(TimerEndPayloadBuilder b)]) = _$TimerEndPayload;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TimerEndPayloadBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TimerEndPayload> get serializer => _$TimerEndPayloadSerializer();
}

class _$TimerEndPayloadSerializer implements PrimitiveSerializer<TimerEndPayload> {
  @override
  final Iterable<Type> types = const [TimerEndPayload, _$TimerEndPayload];

  @override
  final String wireName = r'TimerEndPayload';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TimerEndPayload object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'ended_at';
    yield serializers.serialize(
      object.endedAt,
      specifiedType: const FullType(DateTime),
    );
    yield r'start_event_id';
    yield serializers.serialize(
      object.startEventId,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    TimerEndPayload object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TimerEndPayloadBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'ended_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.endedAt = valueDes;
          break;
        case r'start_event_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.startEventId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TimerEndPayload deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TimerEndPayloadBuilder();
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




