//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'group_membership_command.g.dart';

/// GroupMembershipCommand
///
/// Properties:
/// * [allocationMode] 
/// * [commandId] 
/// * [expectedRevision] 
/// * [memberCount] 
/// * [name] 
/// * [reason] 
/// * [seed] 
/// * [teamIds] 
@BuiltValue()
abstract class GroupMembershipCommand implements Built<GroupMembershipCommand, GroupMembershipCommandBuilder> {
  @BuiltValueField(wireName: r'allocation_mode')
  GroupMembershipCommandAllocationModeEnum get allocationMode;
  // enum allocationModeEnum {  MANUAL,  RANDOM,  };

  @BuiltValueField(wireName: r'command_id')
  String get commandId;

  @BuiltValueField(wireName: r'expected_revision')
  int get expectedRevision;

  @BuiltValueField(wireName: r'member_count')
  int get memberCount;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'reason')
  String get reason;

  @BuiltValueField(wireName: r'seed')
  int? get seed;

  @BuiltValueField(wireName: r'team_ids')
  BuiltList<String> get teamIds;

  GroupMembershipCommand._();

  factory GroupMembershipCommand([void updates(GroupMembershipCommandBuilder b)]) = _$GroupMembershipCommand;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(GroupMembershipCommandBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<GroupMembershipCommand> get serializer => _$GroupMembershipCommandSerializer();
}

class _$GroupMembershipCommandSerializer implements PrimitiveSerializer<GroupMembershipCommand> {
  @override
  final Iterable<Type> types = const [GroupMembershipCommand, _$GroupMembershipCommand];

  @override
  final String wireName = r'GroupMembershipCommand';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    GroupMembershipCommand object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'allocation_mode';
    yield serializers.serialize(
      object.allocationMode,
      specifiedType: const FullType(GroupMembershipCommandAllocationModeEnum),
    );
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
    yield r'member_count';
    yield serializers.serialize(
      object.memberCount,
      specifiedType: const FullType(int),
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
    yield r'seed';
    yield object.seed == null ? null : serializers.serialize(
      object.seed,
      specifiedType: const FullType.nullable(int),
    );
    yield r'team_ids';
    yield serializers.serialize(
      object.teamIds,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    GroupMembershipCommand object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required GroupMembershipCommandBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'allocation_mode':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(GroupMembershipCommandAllocationModeEnum),
          ) as GroupMembershipCommandAllocationModeEnum;
          result.allocationMode = valueDes;
          break;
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
        case r'member_count':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.memberCount = valueDes;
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
        case r'seed':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.seed = valueDes;
          break;
        case r'team_ids':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.teamIds.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  GroupMembershipCommand deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GroupMembershipCommandBuilder();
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



class GroupMembershipCommandAllocationModeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'MANUAL')
  static const GroupMembershipCommandAllocationModeEnum MANUAL = _$groupMembershipCommandAllocationModeEnum_MANUAL;
  @BuiltValueEnumConst(wireName: r'RANDOM')
  static const GroupMembershipCommandAllocationModeEnum RANDOM = _$groupMembershipCommandAllocationModeEnum_RANDOM;

  static Serializer<GroupMembershipCommandAllocationModeEnum> get serializer => _$groupMembershipCommandAllocationModeEnumSerializer;

  const GroupMembershipCommandAllocationModeEnum._(String name): super(name);

  static BuiltSet<GroupMembershipCommandAllocationModeEnum> get values => _$groupMembershipCommandAllocationModeEnumValues;
  static GroupMembershipCommandAllocationModeEnum valueOf(String name) => _$groupMembershipCommandAllocationModeEnumValueOf(name);
}








