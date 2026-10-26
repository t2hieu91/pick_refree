//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:pickle_referee_api/src/model/preparation_player.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'match_preparation.g.dart';

/// MatchPreparation
///
/// Properties:
/// * [courtId] 
/// * [courtName] 
/// * [divisionId] 
/// * [divisionName] 
/// * [lifecycle] 
/// * [matchId] 
/// * [plannedStart] 
/// * [playersA] 
/// * [playersB] 
/// * [roundName] 
/// * [ruleProfileId] 
/// * [rulesetVersion] 
/// * [teamAId] 
/// * [teamBId] 
/// * [tournamentId] 
/// * [tournamentName] 
@BuiltValue()
abstract class MatchPreparation implements Built<MatchPreparation, MatchPreparationBuilder> {
  @BuiltValueField(wireName: r'court_id')
  String? get courtId;

  @BuiltValueField(wireName: r'court_name')
  String? get courtName;

  @BuiltValueField(wireName: r'division_id')
  String get divisionId;

  @BuiltValueField(wireName: r'division_name')
  String get divisionName;

  @BuiltValueField(wireName: r'lifecycle')
  String get lifecycle;

  @BuiltValueField(wireName: r'match_id')
  String get matchId;

  @BuiltValueField(wireName: r'planned_start')
  DateTime? get plannedStart;

  @BuiltValueField(wireName: r'players_a')
  BuiltList<PreparationPlayer> get playersA;

  @BuiltValueField(wireName: r'players_b')
  BuiltList<PreparationPlayer> get playersB;

  @BuiltValueField(wireName: r'round_name')
  String? get roundName;

  @BuiltValueField(wireName: r'rule_profile_id')
  String? get ruleProfileId;

  @BuiltValueField(wireName: r'ruleset_version')
  String? get rulesetVersion;

  @BuiltValueField(wireName: r'team_a_id')
  String? get teamAId;

  @BuiltValueField(wireName: r'team_b_id')
  String? get teamBId;

  @BuiltValueField(wireName: r'tournament_id')
  String get tournamentId;

  @BuiltValueField(wireName: r'tournament_name')
  String get tournamentName;

  MatchPreparation._();

  factory MatchPreparation([void updates(MatchPreparationBuilder b)]) = _$MatchPreparation;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(MatchPreparationBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<MatchPreparation> get serializer => _$MatchPreparationSerializer();
}

class _$MatchPreparationSerializer implements PrimitiveSerializer<MatchPreparation> {
  @override
  final Iterable<Type> types = const [MatchPreparation, _$MatchPreparation];

  @override
  final String wireName = r'MatchPreparation';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    MatchPreparation object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'court_id';
    yield object.courtId == null ? null : serializers.serialize(
      object.courtId,
      specifiedType: const FullType.nullable(String),
    );
    yield r'court_name';
    yield object.courtName == null ? null : serializers.serialize(
      object.courtName,
      specifiedType: const FullType.nullable(String),
    );
    yield r'division_id';
    yield serializers.serialize(
      object.divisionId,
      specifiedType: const FullType(String),
    );
    yield r'division_name';
    yield serializers.serialize(
      object.divisionName,
      specifiedType: const FullType(String),
    );
    yield r'lifecycle';
    yield serializers.serialize(
      object.lifecycle,
      specifiedType: const FullType(String),
    );
    yield r'match_id';
    yield serializers.serialize(
      object.matchId,
      specifiedType: const FullType(String),
    );
    if (object.plannedStart != null) {
      yield r'planned_start';
      yield serializers.serialize(
        object.plannedStart,
        specifiedType: const FullType.nullable(DateTime),
      );
    }
    yield r'players_a';
    yield serializers.serialize(
      object.playersA,
      specifiedType: const FullType(BuiltList, [FullType(PreparationPlayer)]),
    );
    yield r'players_b';
    yield serializers.serialize(
      object.playersB,
      specifiedType: const FullType(BuiltList, [FullType(PreparationPlayer)]),
    );
    if (object.roundName != null) {
      yield r'round_name';
      yield serializers.serialize(
        object.roundName,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'rule_profile_id';
    yield object.ruleProfileId == null ? null : serializers.serialize(
      object.ruleProfileId,
      specifiedType: const FullType.nullable(String),
    );
    yield r'ruleset_version';
    yield object.rulesetVersion == null ? null : serializers.serialize(
      object.rulesetVersion,
      specifiedType: const FullType.nullable(String),
    );
    yield r'team_a_id';
    yield object.teamAId == null ? null : serializers.serialize(
      object.teamAId,
      specifiedType: const FullType.nullable(String),
    );
    yield r'team_b_id';
    yield object.teamBId == null ? null : serializers.serialize(
      object.teamBId,
      specifiedType: const FullType.nullable(String),
    );
    yield r'tournament_id';
    yield serializers.serialize(
      object.tournamentId,
      specifiedType: const FullType(String),
    );
    yield r'tournament_name';
    yield serializers.serialize(
      object.tournamentName,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    MatchPreparation object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required MatchPreparationBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'court_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.courtId = valueDes;
          break;
        case r'court_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.courtName = valueDes;
          break;
        case r'division_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.divisionId = valueDes;
          break;
        case r'division_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.divisionName = valueDes;
          break;
        case r'lifecycle':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.lifecycle = valueDes;
          break;
        case r'match_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.matchId = valueDes;
          break;
        case r'planned_start':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.plannedStart = valueDes;
          break;
        case r'players_a':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(PreparationPlayer)]),
          ) as BuiltList<PreparationPlayer>;
          result.playersA.replace(valueDes);
          break;
        case r'players_b':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(PreparationPlayer)]),
          ) as BuiltList<PreparationPlayer>;
          result.playersB.replace(valueDes);
          break;
        case r'round_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.roundName = valueDes;
          break;
        case r'rule_profile_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.ruleProfileId = valueDes;
          break;
        case r'ruleset_version':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.rulesetVersion = valueDes;
          break;
        case r'team_a_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.teamAId = valueDes;
          break;
        case r'team_b_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.teamBId = valueDes;
          break;
        case r'tournament_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.tournamentId = valueDes;
          break;
        case r'tournament_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.tournamentName = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  MatchPreparation deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = MatchPreparationBuilder();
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


















