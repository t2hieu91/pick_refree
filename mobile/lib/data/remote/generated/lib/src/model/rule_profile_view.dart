//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'rule_profile_view.g.dart';

/// RuleProfileView
///
/// Properties:
/// * [changeEndsAt] 
/// * [gamesToWin] 
/// * [ruleProfileId] 
/// * [rulesetVersion] 
/// * [scoreCap] 
/// * [scoring] 
/// * [standardTimeoutSeconds] 
/// * [standardTimeoutsPerTeam] 
/// * [targetScore] 
/// * [winBy] 
@BuiltValue()
abstract class RuleProfileView implements Built<RuleProfileView, RuleProfileViewBuilder> {
  @BuiltValueField(wireName: r'change_ends_at')
  int get changeEndsAt;

  @BuiltValueField(wireName: r'games_to_win')
  int get gamesToWin;

  @BuiltValueField(wireName: r'rule_profile_id')
  RuleProfileViewRuleProfileIdEnum get ruleProfileId;
  // enum ruleProfileIdEnum {  SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP,  SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP,  SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP,  };

  @BuiltValueField(wireName: r'ruleset_version')
  String get rulesetVersion;

  @BuiltValueField(wireName: r'score_cap')
  int get scoreCap;

  @BuiltValueField(wireName: r'scoring')
  String get scoring;

  @BuiltValueField(wireName: r'standard_timeout_seconds')
  int get standardTimeoutSeconds;

  @BuiltValueField(wireName: r'standard_timeouts_per_team')
  int get standardTimeoutsPerTeam;

  @BuiltValueField(wireName: r'target_score')
  int get targetScore;

  @BuiltValueField(wireName: r'win_by')
  int get winBy;

  RuleProfileView._();

  factory RuleProfileView([void updates(RuleProfileViewBuilder b)]) = _$RuleProfileView;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RuleProfileViewBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RuleProfileView> get serializer => _$RuleProfileViewSerializer();
}

class _$RuleProfileViewSerializer implements PrimitiveSerializer<RuleProfileView> {
  @override
  final Iterable<Type> types = const [RuleProfileView, _$RuleProfileView];

  @override
  final String wireName = r'RuleProfileView';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RuleProfileView object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'change_ends_at';
    yield serializers.serialize(
      object.changeEndsAt,
      specifiedType: const FullType(int),
    );
    yield r'games_to_win';
    yield serializers.serialize(
      object.gamesToWin,
      specifiedType: const FullType(int),
    );
    yield r'rule_profile_id';
    yield serializers.serialize(
      object.ruleProfileId,
      specifiedType: const FullType(RuleProfileViewRuleProfileIdEnum),
    );
    yield r'ruleset_version';
    yield serializers.serialize(
      object.rulesetVersion,
      specifiedType: const FullType(String),
    );
    yield r'score_cap';
    yield serializers.serialize(
      object.scoreCap,
      specifiedType: const FullType(int),
    );
    yield r'scoring';
    yield serializers.serialize(
      object.scoring,
      specifiedType: const FullType(String),
    );
    yield r'standard_timeout_seconds';
    yield serializers.serialize(
      object.standardTimeoutSeconds,
      specifiedType: const FullType(int),
    );
    yield r'standard_timeouts_per_team';
    yield serializers.serialize(
      object.standardTimeoutsPerTeam,
      specifiedType: const FullType(int),
    );
    yield r'target_score';
    yield serializers.serialize(
      object.targetScore,
      specifiedType: const FullType(int),
    );
    yield r'win_by';
    yield serializers.serialize(
      object.winBy,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    RuleProfileView object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RuleProfileViewBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'change_ends_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.changeEndsAt = valueDes;
          break;
        case r'games_to_win':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.gamesToWin = valueDes;
          break;
        case r'rule_profile_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(RuleProfileViewRuleProfileIdEnum),
          ) as RuleProfileViewRuleProfileIdEnum;
          result.ruleProfileId = valueDes;
          break;
        case r'ruleset_version':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.rulesetVersion = valueDes;
          break;
        case r'score_cap':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.scoreCap = valueDes;
          break;
        case r'scoring':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.scoring = valueDes;
          break;
        case r'standard_timeout_seconds':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.standardTimeoutSeconds = valueDes;
          break;
        case r'standard_timeouts_per_team':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.standardTimeoutsPerTeam = valueDes;
          break;
        case r'target_score':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.targetScore = valueDes;
          break;
        case r'win_by':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.winBy = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RuleProfileView deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RuleProfileViewBuilder();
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





class RuleProfileViewRuleProfileIdEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP')
  static const RuleProfileViewRuleProfileIdEnum SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP = _$ruleProfileViewRuleProfileIdEnum_SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP;
  @BuiltValueEnumConst(wireName: r'SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP')
  static const RuleProfileViewRuleProfileIdEnum SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP = _$ruleProfileViewRuleProfileIdEnum_SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP;
  @BuiltValueEnumConst(wireName: r'SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP')
  static const RuleProfileViewRuleProfileIdEnum SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP = _$ruleProfileViewRuleProfileIdEnum_SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP;

  static Serializer<RuleProfileViewRuleProfileIdEnum> get serializer => _$ruleProfileViewRuleProfileIdEnumSerializer;

  const RuleProfileViewRuleProfileIdEnum._(String name): super(name);

  static BuiltSet<RuleProfileViewRuleProfileIdEnum> get values => _$ruleProfileViewRuleProfileIdEnumValues;
  static RuleProfileViewRuleProfileIdEnum valueOf(String name) => _$ruleProfileViewRuleProfileIdEnumValueOf(name);
}








