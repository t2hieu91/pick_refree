//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'game_setup.g.dart';

/// GameSetup
///
/// Properties:
/// * [firstServingTeamId] 
/// * [gameNumber] 
/// * [startingServerA] 
/// * [startingServerB] 
/// * [teamAEnd] 
@BuiltValue()
abstract class GameSetup implements Built<GameSetup, GameSetupBuilder> {
  @BuiltValueField(wireName: r'first_serving_team_id')
  String get firstServingTeamId;

  @BuiltValueField(wireName: r'game_number')
  int get gameNumber;

  @BuiltValueField(wireName: r'starting_server_a')
  String get startingServerA;

  @BuiltValueField(wireName: r'starting_server_b')
  String get startingServerB;

  @BuiltValueField(wireName: r'team_a_end')
  GameSetupTeamAEndEnum get teamAEnd;
  // enum teamAEndEnum {  END_A,  END_B,  };

  GameSetup._();

  factory GameSetup([void updates(GameSetupBuilder b)]) = _$GameSetup;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(GameSetupBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<GameSetup> get serializer => _$GameSetupSerializer();
}

class _$GameSetupSerializer implements PrimitiveSerializer<GameSetup> {
  @override
  final Iterable<Type> types = const [GameSetup, _$GameSetup];

  @override
  final String wireName = r'GameSetup';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    GameSetup object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'first_serving_team_id';
    yield serializers.serialize(
      object.firstServingTeamId,
      specifiedType: const FullType(String),
    );
    yield r'game_number';
    yield serializers.serialize(
      object.gameNumber,
      specifiedType: const FullType(int),
    );
    yield r'starting_server_a';
    yield serializers.serialize(
      object.startingServerA,
      specifiedType: const FullType(String),
    );
    yield r'starting_server_b';
    yield serializers.serialize(
      object.startingServerB,
      specifiedType: const FullType(String),
    );
    yield r'team_a_end';
    yield serializers.serialize(
      object.teamAEnd,
      specifiedType: const FullType(GameSetupTeamAEndEnum),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    GameSetup object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required GameSetupBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'first_serving_team_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.firstServingTeamId = valueDes;
          break;
        case r'game_number':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.gameNumber = valueDes;
          break;
        case r'starting_server_a':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.startingServerA = valueDes;
          break;
        case r'starting_server_b':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.startingServerB = valueDes;
          break;
        case r'team_a_end':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(GameSetupTeamAEndEnum),
          ) as GameSetupTeamAEndEnum;
          result.teamAEnd = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  GameSetup deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GameSetupBuilder();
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







class GameSetupTeamAEndEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'END_A')
  static const GameSetupTeamAEndEnum END_A = _$gameSetupTeamAEndEnum_END_A;
  @BuiltValueEnumConst(wireName: r'END_B')
  static const GameSetupTeamAEndEnum END_B = _$gameSetupTeamAEndEnum_END_B;

  static Serializer<GameSetupTeamAEndEnum> get serializer => _$gameSetupTeamAEndEnumSerializer;

  const GameSetupTeamAEndEnum._(String name): super(name);

  static BuiltSet<GameSetupTeamAEndEnum> get values => _$gameSetupTeamAEndEnumValues;
  static GameSetupTeamAEndEnum valueOf(String name) => _$gameSetupTeamAEndEnumValueOf(name);
}

