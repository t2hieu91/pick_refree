//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'config_version_view.g.dart';

/// ConfigVersionView
///
/// Properties:
/// * [actorId] 
/// * [divisionId] 
/// * [id] 
/// * [reason] 
/// * [recordedAt] 
/// * [ruleProfileId] 
/// * [rulesetVersion] 
/// * [source_] 
/// * [tournamentId] 
/// * [version] 
@BuiltValue()
abstract class ConfigVersionView implements Built<ConfigVersionView, ConfigVersionViewBuilder> {
  @BuiltValueField(wireName: r'actor_id')
  String? get actorId;

  @BuiltValueField(wireName: r'division_id')
  String get divisionId;

  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'reason')
  String get reason;

  @BuiltValueField(wireName: r'recorded_at')
  DateTime get recordedAt;

  @BuiltValueField(wireName: r'rule_profile_id')
  ConfigVersionViewRuleProfileIdEnum? get ruleProfileId;
  // enum ruleProfileIdEnum {  SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP,  SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP,  SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP,  };

  @BuiltValueField(wireName: r'ruleset_version')
  String? get rulesetVersion;

  @BuiltValueField(wireName: r'source')
  ConfigVersionViewSource_Enum get source_;
  // enum source_Enum {  MIGRATION,  COMMAND,  };

  @BuiltValueField(wireName: r'tournament_id')
  String get tournamentId;

  @BuiltValueField(wireName: r'version')
  int get version;

  ConfigVersionView._();

  factory ConfigVersionView([void updates(ConfigVersionViewBuilder b)]) = _$ConfigVersionView;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ConfigVersionViewBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ConfigVersionView> get serializer => _$ConfigVersionViewSerializer();
}

class _$ConfigVersionViewSerializer implements PrimitiveSerializer<ConfigVersionView> {
  @override
  final Iterable<Type> types = const [ConfigVersionView, _$ConfigVersionView];

  @override
  final String wireName = r'ConfigVersionView';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ConfigVersionView object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'actor_id';
    yield object.actorId == null ? null : serializers.serialize(
      object.actorId,
      specifiedType: const FullType.nullable(String),
    );
    yield r'division_id';
    yield serializers.serialize(
      object.divisionId,
      specifiedType: const FullType(String),
    );
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'reason';
    yield serializers.serialize(
      object.reason,
      specifiedType: const FullType(String),
    );
    yield r'recorded_at';
    yield serializers.serialize(
      object.recordedAt,
      specifiedType: const FullType(DateTime),
    );
    yield r'rule_profile_id';
    yield object.ruleProfileId == null ? null : serializers.serialize(
      object.ruleProfileId,
      specifiedType: const FullType.nullable(ConfigVersionViewRuleProfileIdEnum),
    );
    yield r'ruleset_version';
    yield object.rulesetVersion == null ? null : serializers.serialize(
      object.rulesetVersion,
      specifiedType: const FullType.nullable(String),
    );
    yield r'source';
    yield serializers.serialize(
      object.source_,
      specifiedType: const FullType(ConfigVersionViewSource_Enum),
    );
    yield r'tournament_id';
    yield serializers.serialize(
      object.tournamentId,
      specifiedType: const FullType(String),
    );
    yield r'version';
    yield serializers.serialize(
      object.version,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ConfigVersionView object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ConfigVersionViewBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'actor_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.actorId = valueDes;
          break;
        case r'division_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.divisionId = valueDes;
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'reason':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.reason = valueDes;
          break;
        case r'recorded_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.recordedAt = valueDes;
          break;
        case r'rule_profile_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(ConfigVersionViewRuleProfileIdEnum),
          ) as ConfigVersionViewRuleProfileIdEnum?;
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
        case r'source':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ConfigVersionViewSource_Enum),
          ) as ConfigVersionViewSource_Enum;
          result.source_ = valueDes;
          break;
        case r'tournament_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.tournamentId = valueDes;
          break;
        case r'version':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.version = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ConfigVersionView deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ConfigVersionViewBuilder();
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








class ConfigVersionViewRuleProfileIdEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP')
  static const ConfigVersionViewRuleProfileIdEnum SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP = _$configVersionViewRuleProfileIdEnum_SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP;
  @BuiltValueEnumConst(wireName: r'SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP')
  static const ConfigVersionViewRuleProfileIdEnum SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP = _$configVersionViewRuleProfileIdEnum_SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP;
  @BuiltValueEnumConst(wireName: r'SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP')
  static const ConfigVersionViewRuleProfileIdEnum SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP = _$configVersionViewRuleProfileIdEnum_SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP;

  static Serializer<ConfigVersionViewRuleProfileIdEnum> get serializer => _$configVersionViewRuleProfileIdEnumSerializer;

  const ConfigVersionViewRuleProfileIdEnum._(String name): super(name);

  static BuiltSet<ConfigVersionViewRuleProfileIdEnum> get values => _$configVersionViewRuleProfileIdEnumValues;
  static ConfigVersionViewRuleProfileIdEnum valueOf(String name) => _$configVersionViewRuleProfileIdEnumValueOf(name);
}



class ConfigVersionViewSource_Enum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'MIGRATION')
  static const ConfigVersionViewSource_Enum MIGRATION = _$configVersionViewSourceEnum_MIGRATION;
  @BuiltValueEnumConst(wireName: r'COMMAND')
  static const ConfigVersionViewSource_Enum COMMAND = _$configVersionViewSourceEnum_COMMAND;

  static Serializer<ConfigVersionViewSource_Enum> get serializer => _$configVersionViewSourceEnumSerializer;

  const ConfigVersionViewSource_Enum._(String name): super(name);

  static BuiltSet<ConfigVersionViewSource_Enum> get values => _$configVersionViewSourceEnumValues;
  static ConfigVersionViewSource_Enum valueOf(String name) => _$configVersionViewSourceEnumValueOf(name);
}



