//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'config_preview_command.g.dart';

/// ConfigPreviewCommand
///
/// Properties:
/// * [commandId] 
/// * [expectedRevision] 
/// * [reason] 
/// * [ruleProfileId] 
@BuiltValue()
abstract class ConfigPreviewCommand implements Built<ConfigPreviewCommand, ConfigPreviewCommandBuilder> {
  @BuiltValueField(wireName: r'command_id')
  String get commandId;

  @BuiltValueField(wireName: r'expected_revision')
  int get expectedRevision;

  @BuiltValueField(wireName: r'reason')
  String get reason;

  @BuiltValueField(wireName: r'rule_profile_id')
  ConfigPreviewCommandRuleProfileIdEnum? get ruleProfileId;
  // enum ruleProfileIdEnum {  SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP,  SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP,  SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP,  };

  ConfigPreviewCommand._();

  factory ConfigPreviewCommand([void updates(ConfigPreviewCommandBuilder b)]) = _$ConfigPreviewCommand;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ConfigPreviewCommandBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ConfigPreviewCommand> get serializer => _$ConfigPreviewCommandSerializer();
}

class _$ConfigPreviewCommandSerializer implements PrimitiveSerializer<ConfigPreviewCommand> {
  @override
  final Iterable<Type> types = const [ConfigPreviewCommand, _$ConfigPreviewCommand];

  @override
  final String wireName = r'ConfigPreviewCommand';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ConfigPreviewCommand object, {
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
    yield r'reason';
    yield serializers.serialize(
      object.reason,
      specifiedType: const FullType(String),
    );
    yield r'rule_profile_id';
    yield object.ruleProfileId == null ? null : serializers.serialize(
      object.ruleProfileId,
      specifiedType: const FullType.nullable(ConfigPreviewCommandRuleProfileIdEnum),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ConfigPreviewCommand object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ConfigPreviewCommandBuilder result,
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
            specifiedType: const FullType.nullable(ConfigPreviewCommandRuleProfileIdEnum),
          ) as ConfigPreviewCommandRuleProfileIdEnum?;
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
  ConfigPreviewCommand deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ConfigPreviewCommandBuilder();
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






class ConfigPreviewCommandRuleProfileIdEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP')
  static const ConfigPreviewCommandRuleProfileIdEnum SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP = _$configPreviewCommandRuleProfileIdEnum_SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP;
  @BuiltValueEnumConst(wireName: r'SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP')
  static const ConfigPreviewCommandRuleProfileIdEnum SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP = _$configPreviewCommandRuleProfileIdEnum_SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP;
  @BuiltValueEnumConst(wireName: r'SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP')
  static const ConfigPreviewCommandRuleProfileIdEnum SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP = _$configPreviewCommandRuleProfileIdEnum_SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP;

  static Serializer<ConfigPreviewCommandRuleProfileIdEnum> get serializer => _$configPreviewCommandRuleProfileIdEnumSerializer;

  const ConfigPreviewCommandRuleProfileIdEnum._(String name): super(name);

  static BuiltSet<ConfigPreviewCommandRuleProfileIdEnum> get values => _$configPreviewCommandRuleProfileIdEnumValues;
  static ConfigPreviewCommandRuleProfileIdEnum valueOf(String name) => _$configPreviewCommandRuleProfileIdEnumValueOf(name);
}

