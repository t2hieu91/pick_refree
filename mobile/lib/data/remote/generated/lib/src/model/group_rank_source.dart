//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:pickle_referee_api/src/model/group_rank_payload.dart';
import 'package:pickle_referee_api/src/model/bracket_source_dependency.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'group_rank_source.g.dart';

/// GroupRankSource
///
/// Properties:
/// * [payload] 
/// * [policyVersion] 
/// * [sourceDependencies] 
/// * [type] 
@BuiltValue()
abstract class GroupRankSource implements Built<GroupRankSource, GroupRankSourceBuilder> {
  @BuiltValueField(wireName: r'payload')
  GroupRankPayload get payload;

  @BuiltValueField(wireName: r'policy_version')
  String? get policyVersion;

  @BuiltValueField(wireName: r'source_dependencies')
  BuiltList<BracketSourceDependency> get sourceDependencies;

  @BuiltValueField(wireName: r'type')
  GroupRankSourceTypeEnum get type;
  // enum typeEnum {  GROUP_RANK,  };

  GroupRankSource._();

  factory GroupRankSource([void updates(GroupRankSourceBuilder b)]) = _$GroupRankSource;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(GroupRankSourceBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<GroupRankSource> get serializer => _$GroupRankSourceSerializer();
}

class _$GroupRankSourceSerializer implements PrimitiveSerializer<GroupRankSource> {
  @override
  final Iterable<Type> types = const [GroupRankSource, _$GroupRankSource];

  @override
  final String wireName = r'GroupRankSource';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    GroupRankSource object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'payload';
    yield serializers.serialize(
      object.payload,
      specifiedType: const FullType(GroupRankPayload),
    );
    yield r'policy_version';
    yield object.policyVersion == null ? null : serializers.serialize(
      object.policyVersion,
      specifiedType: const FullType.nullable(String),
    );
    yield r'source_dependencies';
    yield serializers.serialize(
      object.sourceDependencies,
      specifiedType: const FullType(BuiltList, [FullType(BracketSourceDependency)]),
    );
    yield r'type';
    yield serializers.serialize(
      object.type,
      specifiedType: const FullType(GroupRankSourceTypeEnum),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    GroupRankSource object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required GroupRankSourceBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'payload':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(GroupRankPayload),
          ) as GroupRankPayload;
          result.payload.replace(valueDes);
          break;
        case r'policy_version':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.policyVersion = valueDes;
          break;
        case r'source_dependencies':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(BracketSourceDependency)]),
          ) as BuiltList<BracketSourceDependency>;
          result.sourceDependencies.replace(valueDes);
          break;
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(GroupRankSourceTypeEnum),
          ) as GroupRankSourceTypeEnum;
          result.type = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  GroupRankSource deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GroupRankSourceBuilder();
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






class GroupRankSourceTypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'GROUP_RANK')
  static const GroupRankSourceTypeEnum GROUP_RANK = _$groupRankSourceTypeEnum_GROUP_RANK;

  static Serializer<GroupRankSourceTypeEnum> get serializer => _$groupRankSourceTypeEnumSerializer;

  const GroupRankSourceTypeEnum._(String name): super(name);

  static BuiltSet<GroupRankSourceTypeEnum> get values => _$groupRankSourceTypeEnumValues;
  static GroupRankSourceTypeEnum valueOf(String name) => _$groupRankSourceTypeEnumValueOf(name);
}

