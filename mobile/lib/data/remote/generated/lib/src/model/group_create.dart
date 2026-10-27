//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'group_create.g.dart';

/// GroupCreate
///
/// Properties:
/// * [allocationMode] 
/// * [commandId] 
/// * [expectedRevision] 
/// * [groupId] 
/// * [memberCount] 
/// * [name] 
/// * [reason] 
/// * [seed] 
/// * [teamIds] 
@BuiltValue()
abstract class GroupCreate implements Built<GroupCreate, GroupCreateBuilder> {
  @BuiltValueField(wireName: r'allocation_mode')
  GroupCreateAllocationModeEnum get allocationMode;
  // enum allocationModeEnum {  MANUAL,  RANDOM,  };

  @BuiltValueField(wireName: r'command_id')
  String get commandId;

  @BuiltValueField(wireName: r'expected_revision')
  int get expectedRevision;

  @BuiltValueField(wireName: r'group_id')
  String get groupId;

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

  GroupCreate._();

  factory GroupCreate([void updates(GroupCreateBuilder b)]) = _$GroupCreate;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(GroupCreateBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<GroupCreate> get serializer => _$GroupCreateSerializer();
}

class _$GroupCreateSerializer implements PrimitiveSerializer<GroupCreate> {
  @override
  final Iterable<Type> types = const [GroupCreate, _$GroupCreate];

  @override
  final String wireName = r'GroupCreate';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    GroupCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'allocation_mode';
    yield serializers.serialize(
      object.allocationMode,
      specifiedType: const FullType(GroupCreateAllocationModeEnum),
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
    yield r'group_id';
    yield serializers.serialize(
      object.groupId,
      specifiedType: const FullType(String),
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
    GroupCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required GroupCreateBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'allocation_mode':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(GroupCreateAllocationModeEnum),
          ) as GroupCreateAllocationModeEnum;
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
        case r'group_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.groupId = valueDes;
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
  GroupCreate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GroupCreateBuilder();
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



class GroupCreateAllocationModeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'MANUAL')
  static const GroupCreateAllocationModeEnum MANUAL = _$groupCreateAllocationModeEnum_MANUAL;
  @BuiltValueEnumConst(wireName: r'RANDOM')
  static const GroupCreateAllocationModeEnum RANDOM = _$groupCreateAllocationModeEnum_RANDOM;

  static Serializer<GroupCreateAllocationModeEnum> get serializer => _$groupCreateAllocationModeEnumSerializer;

  const GroupCreateAllocationModeEnum._(String name): super(name);

  static BuiltSet<GroupCreateAllocationModeEnum> get values => _$groupCreateAllocationModeEnumValues;
  static GroupCreateAllocationModeEnum valueOf(String name) => _$groupCreateAllocationModeEnumValueOf(name);
}









