//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'direct_team_payload.g.dart';

/// DirectTeamPayload
///
/// Properties:
/// * [teamId] 
@BuiltValue()
abstract class DirectTeamPayload implements Built<DirectTeamPayload, DirectTeamPayloadBuilder> {
  @BuiltValueField(wireName: r'team_id')
  String get teamId;

  DirectTeamPayload._();

  factory DirectTeamPayload([void updates(DirectTeamPayloadBuilder b)]) = _$DirectTeamPayload;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DirectTeamPayloadBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<DirectTeamPayload> get serializer => _$DirectTeamPayloadSerializer();
}

class _$DirectTeamPayloadSerializer implements PrimitiveSerializer<DirectTeamPayload> {
  @override
  final Iterable<Type> types = const [DirectTeamPayload, _$DirectTeamPayload];

  @override
  final String wireName = r'DirectTeamPayload';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    DirectTeamPayload object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'team_id';
    yield serializers.serialize(
      object.teamId,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    DirectTeamPayload object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required DirectTeamPayloadBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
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
  DirectTeamPayload deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DirectTeamPayloadBuilder();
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



