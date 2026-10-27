//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'bracket_template_command.g.dart';

/// BracketTemplateCommand
///
/// Properties:
/// * [bracketId] 
/// * [commandId] 
/// * [expectedGroupARevision] 
/// * [expectedGroupBRevision] 
/// * [expectedRevision] 
/// * [groupAId] 
/// * [groupBId] 
/// * [name] 
/// * [reason] 
/// * [templateVersion] 
@BuiltValue()
abstract class BracketTemplateCommand implements Built<BracketTemplateCommand, BracketTemplateCommandBuilder> {
  @BuiltValueField(wireName: r'bracket_id')
  String get bracketId;

  @BuiltValueField(wireName: r'command_id')
  String get commandId;

  @BuiltValueField(wireName: r'expected_group_a_revision')
  int get expectedGroupARevision;

  @BuiltValueField(wireName: r'expected_group_b_revision')
  int get expectedGroupBRevision;

  @BuiltValueField(wireName: r'expected_revision')
  int get expectedRevision;

  @BuiltValueField(wireName: r'group_a_id')
  String get groupAId;

  @BuiltValueField(wireName: r'group_b_id')
  String get groupBId;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'reason')
  String get reason;

  @BuiltValueField(wireName: r'template_version')
  BracketTemplateCommandTemplateVersionEnum get templateVersion;
  // enum templateVersionEnum {  TWO_GROUPS_TOP2_CROSS_SF_FINAL_V1,  };

  BracketTemplateCommand._();

  factory BracketTemplateCommand([void updates(BracketTemplateCommandBuilder b)]) = _$BracketTemplateCommand;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BracketTemplateCommandBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BracketTemplateCommand> get serializer => _$BracketTemplateCommandSerializer();
}

class _$BracketTemplateCommandSerializer implements PrimitiveSerializer<BracketTemplateCommand> {
  @override
  final Iterable<Type> types = const [BracketTemplateCommand, _$BracketTemplateCommand];

  @override
  final String wireName = r'BracketTemplateCommand';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BracketTemplateCommand object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'bracket_id';
    yield serializers.serialize(
      object.bracketId,
      specifiedType: const FullType(String),
    );
    yield r'command_id';
    yield serializers.serialize(
      object.commandId,
      specifiedType: const FullType(String),
    );
    yield r'expected_group_a_revision';
    yield serializers.serialize(
      object.expectedGroupARevision,
      specifiedType: const FullType(int),
    );
    yield r'expected_group_b_revision';
    yield serializers.serialize(
      object.expectedGroupBRevision,
      specifiedType: const FullType(int),
    );
    yield r'expected_revision';
    yield serializers.serialize(
      object.expectedRevision,
      specifiedType: const FullType(int),
    );
    yield r'group_a_id';
    yield serializers.serialize(
      object.groupAId,
      specifiedType: const FullType(String),
    );
    yield r'group_b_id';
    yield serializers.serialize(
      object.groupBId,
      specifiedType: const FullType(String),
    );
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    yield r'reason';
    yield serializers.serialize(
      object.reason,
      specifiedType: const FullType(String),
    );
    yield r'template_version';
    yield serializers.serialize(
      object.templateVersion,
      specifiedType: const FullType(BracketTemplateCommandTemplateVersionEnum),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    BracketTemplateCommand object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BracketTemplateCommandBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'bracket_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.bracketId = valueDes;
          break;
        case r'command_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.commandId = valueDes;
          break;
        case r'expected_group_a_revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.expectedGroupARevision = valueDes;
          break;
        case r'expected_group_b_revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.expectedGroupBRevision = valueDes;
          break;
        case r'expected_revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.expectedRevision = valueDes;
          break;
        case r'group_a_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.groupAId = valueDes;
          break;
        case r'group_b_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.groupBId = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'reason':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.reason = valueDes;
          break;
        case r'template_version':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BracketTemplateCommandTemplateVersionEnum),
          ) as BracketTemplateCommandTemplateVersionEnum;
          result.templateVersion = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BracketTemplateCommand deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BracketTemplateCommandBuilder();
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












class BracketTemplateCommandTemplateVersionEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'TWO_GROUPS_TOP2_CROSS_SF_FINAL_V1')
  static const BracketTemplateCommandTemplateVersionEnum TWO_GROUPS_TOP2_CROSS_SF_FINAL_V1 = _$bracketTemplateCommandTemplateVersionEnum_TWO_GROUPS_TOP2_CROSS_SF_FINAL_V1;

  static Serializer<BracketTemplateCommandTemplateVersionEnum> get serializer => _$bracketTemplateCommandTemplateVersionEnumSerializer;

  const BracketTemplateCommandTemplateVersionEnum._(String name): super(name);

  static BuiltSet<BracketTemplateCommandTemplateVersionEnum> get values => _$bracketTemplateCommandTemplateVersionEnumValues;
  static BracketTemplateCommandTemplateVersionEnum valueOf(String name) => _$bracketTemplateCommandTemplateVersionEnumValueOf(name);
}

