//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:pickle_referee_api/src/model/game_score.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'submit_payload.g.dart';

/// SubmitPayload
///
/// Properties:
/// * [confirmedEventSeq] 
/// * [gameScores] 
/// * [winningTeamId] 
@BuiltValue()
abstract class SubmitPayload implements Built<SubmitPayload, SubmitPayloadBuilder> {
  @BuiltValueField(wireName: r'confirmed_event_seq')
  int get confirmedEventSeq;

  @BuiltValueField(wireName: r'game_scores')
  BuiltList<GameScore> get gameScores;

  @BuiltValueField(wireName: r'winning_team_id')
  String get winningTeamId;

  SubmitPayload._();

  factory SubmitPayload([void updates(SubmitPayloadBuilder b)]) = _$SubmitPayload;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SubmitPayloadBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SubmitPayload> get serializer => _$SubmitPayloadSerializer();
}

class _$SubmitPayloadSerializer implements PrimitiveSerializer<SubmitPayload> {
  @override
  final Iterable<Type> types = const [SubmitPayload, _$SubmitPayload];

  @override
  final String wireName = r'SubmitPayload';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SubmitPayload object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'confirmed_event_seq';
    yield serializers.serialize(
      object.confirmedEventSeq,
      specifiedType: const FullType(int),
    );
    yield r'game_scores';
    yield serializers.serialize(
      object.gameScores,
      specifiedType: const FullType(BuiltList, [FullType(GameScore)]),
    );
    yield r'winning_team_id';
    yield serializers.serialize(
      object.winningTeamId,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    SubmitPayload object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required SubmitPayloadBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'confirmed_event_seq':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.confirmedEventSeq = valueDes;
          break;
        case r'game_scores':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(GameScore)]),
          ) as BuiltList<GameScore>;
          result.gameScores.replace(valueDes);
          break;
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
  SubmitPayload deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SubmitPayloadBuilder();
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





