//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'timeout_start_payload.g.dart';

/// TimeoutStartPayload
///
/// Properties:
/// * [startedAt] 
/// * [teamId] 
@BuiltValue()
abstract class TimeoutStartPayload implements Built<TimeoutStartPayload, TimeoutStartPayloadBuilder> {
  @BuiltValueField(wireName: r'started_at')
  DateTime get startedAt;

  @BuiltValueField(wireName: r'team_id')
  String get teamId;

  TimeoutStartPayload._();

  factory TimeoutStartPayload([void updates(TimeoutStartPayloadBuilder b)]) = _$TimeoutStartPayload;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TimeoutStartPayloadBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TimeoutStartPayload> get serializer => _$TimeoutStartPayloadSerializer();
}

class _$TimeoutStartPayloadSerializer implements PrimitiveSerializer<TimeoutStartPayload> {
  @override
  final Iterable<Type> types = const [TimeoutStartPayload, _$TimeoutStartPayload];

  @override
  final String wireName = r'TimeoutStartPayload';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TimeoutStartPayload object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'started_at';
    yield serializers.serialize(
      object.startedAt,
      specifiedType: const FullType(DateTime),
    );
    yield r'team_id';
    yield serializers.serialize(
      object.teamId,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    TimeoutStartPayload object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TimeoutStartPayloadBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'started_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.startedAt = valueDes;
          break;
        case r'team_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.teamId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TimeoutStartPayload deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TimeoutStartPayloadBuilder();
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




