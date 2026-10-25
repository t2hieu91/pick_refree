//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'game_score.g.dart';

/// GameScore
///
/// Properties:
/// * [gameNumber] 
/// * [teamAScore] 
/// * [teamBScore] 
@BuiltValue()
abstract class GameScore implements Built<GameScore, GameScoreBuilder> {
  @BuiltValueField(wireName: r'game_number')
  int get gameNumber;

  @BuiltValueField(wireName: r'team_a_score')
  int get teamAScore;

  @BuiltValueField(wireName: r'team_b_score')
  int get teamBScore;

  GameScore._();

  factory GameScore([void updates(GameScoreBuilder b)]) = _$GameScore;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(GameScoreBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<GameScore> get serializer => _$GameScoreSerializer();
}

class _$GameScoreSerializer implements PrimitiveSerializer<GameScore> {
  @override
  final Iterable<Type> types = const [GameScore, _$GameScore];

  @override
  final String wireName = r'GameScore';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    GameScore object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'game_number';
    yield serializers.serialize(
      object.gameNumber,
      specifiedType: const FullType(int),
    );
    yield r'team_a_score';
    yield serializers.serialize(
      object.teamAScore,
      specifiedType: const FullType(int),
    );
    yield r'team_b_score';
    yield serializers.serialize(
      object.teamBScore,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    GameScore object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required GameScoreBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'game_number':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.gameNumber = valueDes;
          break;
        case r'team_a_score':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.teamAScore = valueDes;
          break;
        case r'team_b_score':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.teamBScore = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  GameScore deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GameScoreBuilder();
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





