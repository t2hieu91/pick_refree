//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'config_apply_command.g.dart';

/// ConfigApplyCommand
///
/// Properties:
/// * [commandId] 
/// * [expectedRevision] 
/// * [previewId] 
/// * [reason] 
/// * [ruleProfileId] 
@BuiltValue()
abstract class ConfigApplyCommand implements Built<ConfigApplyCommand, ConfigApplyCommandBuilder> {
  @BuiltValueField(wireName: r'command_id')
  String get commandId;

  @BuiltValueField(wireName: r'expected_revision')
  int get expectedRevision;

  @BuiltValueField(wireName: r'preview_id')
  String get previewId;

  @BuiltValueField(wireName: r'reason')
  String get reason;

  @BuiltValueField(wireName: r'rule_profile_id')
  ConfigApplyCommandRuleProfileIdEnum? get ruleProfileId;
  // enum ruleProfileIdEnum {  SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP,  SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP,  SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP,  };

  ConfigApplyCommand._();

  factory ConfigApplyCommand([void updates(ConfigApplyCommandBuilder b)]) = _$ConfigApplyCommand;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ConfigApplyCommandBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ConfigApplyCommand> get serializer => _$ConfigApplyCommandSerializer();
}

class _$ConfigApplyCommandSerializer implements PrimitiveSerializer<ConfigApplyCommand> {
  @override
  final Iterable<Type> types = const [ConfigApplyCommand, _$ConfigApplyCommand];

  @override
  final String wireName = r'ConfigApplyCommand';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ConfigApplyCommand object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'command_id';
    yield serializers.serialize(
      object.commandId,
      specifiedType: const FullType(String),
    );
    yield r'expected_revision';
    yield serializers.serialize(
      object.expectedRevision,
      specifiedType: const FullType(int),
    );
    yield r'preview_id';
    yield serializers.serialize(
      object.previewId,
      specifiedType: const FullType(String),
    );
    yield r'reason';
    yield serializers.serialize(
      object.reason,
      specifiedType: const FullType(String),
    );
    yield r'rule_profile_id';
    yield object.ruleProfileId == null ? null : serializers.serialize(
      object.ruleProfileId,
      specifiedType: const FullType.nullable(ConfigApplyCommandRuleProfileIdEnum),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ConfigApplyCommand object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ConfigApplyCommandBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'command_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.commandId = valueDes;
          break;
        case r'expected_revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.expectedRevision = valueDes;
          break;
        case r'preview_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.previewId = valueDes;
          break;
        case r'reason':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.reason = valueDes;
          break;
        case r'rule_profile_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(ConfigApplyCommandRuleProfileIdEnum),
          ) as ConfigApplyCommandRuleProfileIdEnum?;
          if (valueDes == null) continue;
          result.ruleProfileId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ConfigApplyCommand deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ConfigApplyCommandBuilder();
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







class ConfigApplyCommandRuleProfileIdEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP')
  static const ConfigApplyCommandRuleProfileIdEnum SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP = _$configApplyCommandRuleProfileIdEnum_SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP;
  @BuiltValueEnumConst(wireName: r'SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP')
  static const ConfigApplyCommandRuleProfileIdEnum SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP = _$configApplyCommandRuleProfileIdEnum_SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP;
  @BuiltValueEnumConst(wireName: r'SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP')
  static const ConfigApplyCommandRuleProfileIdEnum SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP = _$configApplyCommandRuleProfileIdEnum_SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP;

  static Serializer<ConfigApplyCommandRuleProfileIdEnum> get serializer => _$configApplyCommandRuleProfileIdEnumSerializer;

  const ConfigApplyCommandRuleProfileIdEnum._(String name): super(name);

  static BuiltSet<ConfigApplyCommandRuleProfileIdEnum> get values => _$configApplyCommandRuleProfileIdEnumValues;
  static ConfigApplyCommandRuleProfileIdEnum valueOf(String name) => _$configApplyCommandRuleProfileIdEnumValueOf(name);
}

