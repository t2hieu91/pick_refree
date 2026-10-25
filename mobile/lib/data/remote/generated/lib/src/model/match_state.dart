//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:pickle_referee_api/src/model/game_setup.dart';
import 'package:built_collection/built_collection.dart';
import 'package:pickle_referee_api/src/model/game_score.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'match_state.g.dart';

/// Coherent transport state, not a substitute for engine validation.
///
/// Properties:
/// * [gamePhase] 
/// * [gameScores] 
/// * [gameSetup] 
/// * [interruption] 
/// * [lifecycle] 
/// * [receiverPlayerId] 
/// * [serverNumber] 
/// * [serverPlayerId] 
/// * [servingTeamId] 
/// * [teamAEnd] 
/// * [teamARightPlayerId] 
/// * [teamBRightPlayerId] 
/// * [timeoutsUsedA] 
/// * [timeoutsUsedB] 
@BuiltValue()
abstract class MatchState implements Built<MatchState, MatchStateBuilder> {
  @BuiltValueField(wireName: r'game_phase')
  MatchStateGamePhaseEnum get gamePhase;
  // enum gamePhaseEnum {  SETUP,  READY,  PLAYING,  FINISHED,  };

  @BuiltValueField(wireName: r'game_scores')
  BuiltList<GameScore> get gameScores;

  @BuiltValueField(wireName: r'game_setup')
  GameSetup get gameSetup;

  @BuiltValueField(wireName: r'interruption')
  MatchStateInterruptionEnum get interruption;
  // enum interruptionEnum {  NONE,  PAUSED,  TIMEOUT,  CHANGE_ENDS_PENDING,  BETWEEN_GAMES,  };

  @BuiltValueField(wireName: r'lifecycle')
  MatchStateLifecycleEnum get lifecycle;
  // enum lifecycleEnum {  NOT_STARTED,  IN_PROGRESS,  FINISHED,  };

  @BuiltValueField(wireName: r'receiver_player_id')
  String? get receiverPlayerId;

  @BuiltValueField(wireName: r'server_number')
  int? get serverNumber;

  @BuiltValueField(wireName: r'server_player_id')
  String? get serverPlayerId;

  @BuiltValueField(wireName: r'serving_team_id')
  String? get servingTeamId;

  @BuiltValueField(wireName: r'team_a_end')
  MatchStateTeamAEndEnum get teamAEnd;
  // enum teamAEndEnum {  END_A,  END_B,  };

  @BuiltValueField(wireName: r'team_a_right_player_id')
  String? get teamARightPlayerId;

  @BuiltValueField(wireName: r'team_b_right_player_id')
  String? get teamBRightPlayerId;

  @BuiltValueField(wireName: r'timeouts_used_a')
  int get timeoutsUsedA;

  @BuiltValueField(wireName: r'timeouts_used_b')
  int get timeoutsUsedB;

  MatchState._();

  factory MatchState([void updates(MatchStateBuilder b)]) = _$MatchState;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(MatchStateBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<MatchState> get serializer => _$MatchStateSerializer();
}

class _$MatchStateSerializer implements PrimitiveSerializer<MatchState> {
  @override
  final Iterable<Type> types = const [MatchState, _$MatchState];

  @override
  final String wireName = r'MatchState';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    MatchState object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'game_phase';
    yield serializers.serialize(
      object.gamePhase,
      specifiedType: const FullType(MatchStateGamePhaseEnum),
    );
    yield r'game_scores';
    yield serializers.serialize(
      object.gameScores,
      specifiedType: const FullType(BuiltList, [FullType(GameScore)]),
    );
    yield r'game_setup';
    yield serializers.serialize(
      object.gameSetup,
      specifiedType: const FullType(GameSetup),
    );
    yield r'interruption';
    yield serializers.serialize(
      object.interruption,
      specifiedType: const FullType(MatchStateInterruptionEnum),
    );
    yield r'lifecycle';
    yield serializers.serialize(
      object.lifecycle,
      specifiedType: const FullType(MatchStateLifecycleEnum),
    );
    yield r'receiver_player_id';
    yield object.receiverPlayerId == null ? null : serializers.serialize(
      object.receiverPlayerId,
      specifiedType: const FullType.nullable(String),
    );
    yield r'server_number';
    yield object.serverNumber == null ? null : serializers.serialize(
      object.serverNumber,
      specifiedType: const FullType.nullable(int),
    );
    yield r'server_player_id';
    yield object.serverPlayerId == null ? null : serializers.serialize(
      object.serverPlayerId,
      specifiedType: const FullType.nullable(String),
    );
    yield r'serving_team_id';
    yield object.servingTeamId == null ? null : serializers.serialize(
      object.servingTeamId,
      specifiedType: const FullType.nullable(String),
    );
    yield r'team_a_end';
    yield serializers.serialize(
      object.teamAEnd,
      specifiedType: const FullType(MatchStateTeamAEndEnum),
    );
    yield r'team_a_right_player_id';
    yield object.teamARightPlayerId == null ? null : serializers.serialize(
      object.teamARightPlayerId,
      specifiedType: const FullType.nullable(String),
    );
    yield r'team_b_right_player_id';
    yield object.teamBRightPlayerId == null ? null : serializers.serialize(
      object.teamBRightPlayerId,
      specifiedType: const FullType.nullable(String),
    );
    yield r'timeouts_used_a';
    yield serializers.serialize(
      object.timeoutsUsedA,
      specifiedType: const FullType(int),
    );
    yield r'timeouts_used_b';
    yield serializers.serialize(
      object.timeoutsUsedB,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    MatchState object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required MatchStateBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'game_phase':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(MatchStateGamePhaseEnum),
          ) as MatchStateGamePhaseEnum;
          result.gamePhase = valueDes;
          break;
        case r'game_scores':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(GameScore)]),
          ) as BuiltList<GameScore>;
          result.gameScores.replace(valueDes);
          break;
        case r'game_setup':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(GameSetup),
          ) as GameSetup;
          result.gameSetup.replace(valueDes);
          break;
        case r'interruption':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(MatchStateInterruptionEnum),
          ) as MatchStateInterruptionEnum;
          result.interruption = valueDes;
          break;
        case r'lifecycle':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(MatchStateLifecycleEnum),
          ) as MatchStateLifecycleEnum;
          result.lifecycle = valueDes;
          break;
        case r'receiver_player_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.receiverPlayerId = valueDes;
          break;
        case r'server_number':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.serverNumber = valueDes;
          break;
        case r'server_player_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.serverPlayerId = valueDes;
          break;
        case r'serving_team_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.servingTeamId = valueDes;
          break;
        case r'team_a_end':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(MatchStateTeamAEndEnum),
          ) as MatchStateTeamAEndEnum;
          result.teamAEnd = valueDes;
          break;
        case r'team_a_right_player_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.teamARightPlayerId = valueDes;
          break;
        case r'team_b_right_player_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.teamBRightPlayerId = valueDes;
          break;
        case r'timeouts_used_a':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.timeoutsUsedA = valueDes;
          break;
        case r'timeouts_used_b':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.timeoutsUsedB = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  MatchState deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = MatchStateBuilder();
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



class MatchStateGamePhaseEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'SETUP')
  static const MatchStateGamePhaseEnum SETUP = _$matchStateGamePhaseEnum_SETUP;
  @BuiltValueEnumConst(wireName: r'READY')
  static const MatchStateGamePhaseEnum READY = _$matchStateGamePhaseEnum_READY;
  @BuiltValueEnumConst(wireName: r'PLAYING')
  static const MatchStateGamePhaseEnum PLAYING = _$matchStateGamePhaseEnum_PLAYING;
  @BuiltValueEnumConst(wireName: r'FINISHED')
  static const MatchStateGamePhaseEnum FINISHED = _$matchStateGamePhaseEnum_FINISHED;

  static Serializer<MatchStateGamePhaseEnum> get serializer => _$matchStateGamePhaseEnumSerializer;

  const MatchStateGamePhaseEnum._(String name): super(name);

  static BuiltSet<MatchStateGamePhaseEnum> get values => _$matchStateGamePhaseEnumValues;
  static MatchStateGamePhaseEnum valueOf(String name) => _$matchStateGamePhaseEnumValueOf(name);
}




class MatchStateInterruptionEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'NONE')
  static const MatchStateInterruptionEnum NONE = _$matchStateInterruptionEnum_NONE;
  @BuiltValueEnumConst(wireName: r'PAUSED')
  static const MatchStateInterruptionEnum PAUSED = _$matchStateInterruptionEnum_PAUSED;
  @BuiltValueEnumConst(wireName: r'TIMEOUT')
  static const MatchStateInterruptionEnum TIMEOUT = _$matchStateInterruptionEnum_TIMEOUT;
  @BuiltValueEnumConst(wireName: r'CHANGE_ENDS_PENDING')
  static const MatchStateInterruptionEnum CHANGE_ENDS_PENDING = _$matchStateInterruptionEnum_CHANGE_ENDS_PENDING;
  @BuiltValueEnumConst(wireName: r'BETWEEN_GAMES')
  static const MatchStateInterruptionEnum BETWEEN_GAMES = _$matchStateInterruptionEnum_BETWEEN_GAMES;

  static Serializer<MatchStateInterruptionEnum> get serializer => _$matchStateInterruptionEnumSerializer;

  const MatchStateInterruptionEnum._(String name): super(name);

  static BuiltSet<MatchStateInterruptionEnum> get values => _$matchStateInterruptionEnumValues;
  static MatchStateInterruptionEnum valueOf(String name) => _$matchStateInterruptionEnumValueOf(name);
}


class MatchStateLifecycleEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'NOT_STARTED')
  static const MatchStateLifecycleEnum NOT_STARTED = _$matchStateLifecycleEnum_NOT_STARTED;
  @BuiltValueEnumConst(wireName: r'IN_PROGRESS')
  static const MatchStateLifecycleEnum IN_PROGRESS = _$matchStateLifecycleEnum_IN_PROGRESS;
  @BuiltValueEnumConst(wireName: r'FINISHED')
  static const MatchStateLifecycleEnum FINISHED = _$matchStateLifecycleEnum_FINISHED;

  static Serializer<MatchStateLifecycleEnum> get serializer => _$matchStateLifecycleEnumSerializer;

  const MatchStateLifecycleEnum._(String name): super(name);

  static BuiltSet<MatchStateLifecycleEnum> get values => _$matchStateLifecycleEnumValues;
  static MatchStateLifecycleEnum valueOf(String name) => _$matchStateLifecycleEnumValueOf(name);
}






class MatchStateTeamAEndEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'END_A')
  static const MatchStateTeamAEndEnum END_A = _$matchStateTeamAEndEnum_END_A;
  @BuiltValueEnumConst(wireName: r'END_B')
  static const MatchStateTeamAEndEnum END_B = _$matchStateTeamAEndEnum_END_B;

  static Serializer<MatchStateTeamAEndEnum> get serializer => _$matchStateTeamAEndEnumSerializer;

  const MatchStateTeamAEndEnum._(String name): super(name);

  static BuiltSet<MatchStateTeamAEndEnum> get values => _$matchStateTeamAEndEnumValues;
  static MatchStateTeamAEndEnum valueOf(String name) => _$matchStateTeamAEndEnumValueOf(name);
}





