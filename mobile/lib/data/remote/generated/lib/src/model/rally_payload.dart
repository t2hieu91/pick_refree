//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'rally_payload.g.dart';

/// RallyPayload
///
/// Properties:
/// * [winningTeamId] 
@BuiltValue()
abstract class RallyPayload implements Built<RallyPayload, RallyPayloadBuilder> {
  @BuiltValueField(wireName: r'winning_team_id')
  String get winningTeamId;

  RallyPayload._();

  factory RallyPayload([void updates(RallyPayloadBuilder b)]) = _$RallyPayload;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RallyPayloadBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RallyPayload> get serializer => _$RallyPayloadSerializer();
}

class _$RallyPayloadSerializer implements PrimitiveSerializer<RallyPayload> {
  @override
  final Iterable<Type> types = const [RallyPayload, _$RallyPayload];

  @override
  final String wireName = r'RallyPayload';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RallyPayload object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'winning_team_id';
    yield serializers.serialize(
      object.winningTeamId,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    RallyPayload object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RallyPayloadBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'winning_team_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.winningTeamId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RallyPayload deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RallyPayloadBuilder();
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



