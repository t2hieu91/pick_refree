//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'bracket_create_command.g.dart';

/// BracketCreateCommand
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
/// * [sourceFingerprint] 
/// * [templateVersion] 
@BuiltValue()
abstract class BracketCreateCommand implements Built<BracketCreateCommand, BracketCreateCommandBuilder> {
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

  @BuiltValueField(wireName: r'source_fingerprint')
  String get sourceFingerprint;

  @BuiltValueField(wireName: r'template_version')
  BracketCreateCommandTemplateVersionEnum get templateVersion;
  // enum templateVersionEnum {  TWO_GROUPS_TOP2_CROSS_SF_FINAL_V1,  };

  BracketCreateCommand._();

  factory BracketCreateCommand([void updates(BracketCreateCommandBuilder b)]) = _$BracketCreateCommand;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BracketCreateCommandBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BracketCreateCommand> get serializer => _$BracketCreateCommandSerializer();
}

class _$BracketCreateCommandSerializer implements PrimitiveSerializer<BracketCreateCommand> {
  @override
  final Iterable<Type> types = const [BracketCreateCommand, _$BracketCreateCommand];

  @override
  final String wireName = r'BracketCreateCommand';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BracketCreateCommand object, {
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
    yield r'source_fingerprint';
    yield serializers.serialize(
      object.sourceFingerprint,
      specifiedType: const FullType(String),
    );
    yield r'template_version';
    yield serializers.serialize(
      object.templateVersion,
      specifiedType: const FullType(BracketCreateCommandTemplateVersionEnum),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    BracketCreateCommand object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BracketCreateCommandBuilder result,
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
        case r'source_fingerprint':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.sourceFingerprint = valueDes;
          break;
        case r'template_version':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BracketCreateCommandTemplateVersionEnum),
          ) as BracketCreateCommandTemplateVersionEnum;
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
  BracketCreateCommand deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BracketCreateCommandBuilder();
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













class BracketCreateCommandTemplateVersionEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'TWO_GROUPS_TOP2_CROSS_SF_FINAL_V1')
  static const BracketCreateCommandTemplateVersionEnum TWO_GROUPS_TOP2_CROSS_SF_FINAL_V1 = _$bracketCreateCommandTemplateVersionEnum_TWO_GROUPS_TOP2_CROSS_SF_FINAL_V1;

  static Serializer<BracketCreateCommandTemplateVersionEnum> get serializer => _$bracketCreateCommandTemplateVersionEnumSerializer;

  const BracketCreateCommandTemplateVersionEnum._(String name): super(name);

  static BuiltSet<BracketCreateCommandTemplateVersionEnum> get values => _$bracketCreateCommandTemplateVersionEnumValues;
  static BracketCreateCommandTemplateVersionEnum valueOf(String name) => _$bracketCreateCommandTemplateVersionEnumValueOf(name);
}

