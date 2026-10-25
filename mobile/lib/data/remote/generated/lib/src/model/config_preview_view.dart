//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'config_preview_view.g.dart';

/// ConfigPreviewView
///
/// Properties:
/// * [divisionId] 
/// * [expectedRevision] 
/// * [frozenMatchIds] 
/// * [futureMatchIds] 
/// * [previewId] 
/// * [ruleProfileId] 
/// * [tournamentId] 
@BuiltValue()
abstract class ConfigPreviewView implements Built<ConfigPreviewView, ConfigPreviewViewBuilder> {
  @BuiltValueField(wireName: r'division_id')
  String get divisionId;

  @BuiltValueField(wireName: r'expected_revision')
  int get expectedRevision;

  @BuiltValueField(wireName: r'frozen_match_ids')
  BuiltList<String> get frozenMatchIds;

  @BuiltValueField(wireName: r'future_match_ids')
  BuiltList<String> get futureMatchIds;

  @BuiltValueField(wireName: r'preview_id')
  String get previewId;

  @BuiltValueField(wireName: r'rule_profile_id')
  ConfigPreviewViewRuleProfileIdEnum? get ruleProfileId;
  // enum ruleProfileIdEnum {  SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP,  SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP,  SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP,  };

  @BuiltValueField(wireName: r'tournament_id')
  String get tournamentId;

  ConfigPreviewView._();

  factory ConfigPreviewView([void updates(ConfigPreviewViewBuilder b)]) = _$ConfigPreviewView;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ConfigPreviewViewBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ConfigPreviewView> get serializer => _$ConfigPreviewViewSerializer();
}

class _$ConfigPreviewViewSerializer implements PrimitiveSerializer<ConfigPreviewView> {
  @override
  final Iterable<Type> types = const [ConfigPreviewView, _$ConfigPreviewView];

  @override
  final String wireName = r'ConfigPreviewView';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ConfigPreviewView object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'division_id';
    yield serializers.serialize(
      object.divisionId,
      specifiedType: const FullType(String),
    );
    yield r'expected_revision';
    yield serializers.serialize(
      object.expectedRevision,
      specifiedType: const FullType(int),
    );
    yield r'frozen_match_ids';
    yield serializers.serialize(
      object.frozenMatchIds,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
    yield r'future_match_ids';
    yield serializers.serialize(
      object.futureMatchIds,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
    yield r'preview_id';
    yield serializers.serialize(
      object.previewId,
      specifiedType: const FullType(String),
    );
    yield r'rule_profile_id';
    yield object.ruleProfileId == null ? null : serializers.serialize(
      object.ruleProfileId,
      specifiedType: const FullType.nullable(ConfigPreviewViewRuleProfileIdEnum),
    );
    yield r'tournament_id';
    yield serializers.serialize(
      object.tournamentId,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ConfigPreviewView object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ConfigPreviewViewBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'division_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.divisionId = valueDes;
          break;
        case r'expected_revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.expectedRevision = valueDes;
          break;
        case r'frozen_match_ids':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.frozenMatchIds.replace(valueDes);
          break;
        case r'future_match_ids':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.futureMatchIds.replace(valueDes);
          break;
        case r'preview_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.previewId = valueDes;
          break;
        case r'rule_profile_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(ConfigPreviewViewRuleProfileIdEnum),
          ) as ConfigPreviewViewRuleProfileIdEnum?;
          if (valueDes == null) continue;
          result.ruleProfileId = valueDes;
          break;
        case r'tournament_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.tournamentId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ConfigPreviewView deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ConfigPreviewViewBuilder();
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








class ConfigPreviewViewRuleProfileIdEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP')
  static const ConfigPreviewViewRuleProfileIdEnum SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP = _$configPreviewViewRuleProfileIdEnum_SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP;
  @BuiltValueEnumConst(wireName: r'SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP')
  static const ConfigPreviewViewRuleProfileIdEnum SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP = _$configPreviewViewRuleProfileIdEnum_SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP;
  @BuiltValueEnumConst(wireName: r'SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP')
  static const ConfigPreviewViewRuleProfileIdEnum SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP = _$configPreviewViewRuleProfileIdEnum_SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP;

  static Serializer<ConfigPreviewViewRuleProfileIdEnum> get serializer => _$configPreviewViewRuleProfileIdEnumSerializer;

  const ConfigPreviewViewRuleProfileIdEnum._(String name): super(name);

  static BuiltSet<ConfigPreviewViewRuleProfileIdEnum> get values => _$configPreviewViewRuleProfileIdEnumValues;
  static ConfigPreviewViewRuleProfileIdEnum valueOf(String name) => _$configPreviewViewRuleProfileIdEnumValueOf(name);
}


