//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'group_order_preview.g.dart';

/// GroupOrderPreview
///
/// Properties:
/// * [exhaustedStates] 
/// * [generationRevision] 
/// * [groupId] 
/// * [groupRevision] 
/// * [lockedMatchIds] 
/// * [orderedMatchIds] 
/// * [searchBudget] 
/// * [seed] 
/// * [sourceFingerprint] 
/// * [status] 
/// * [steps] 
@BuiltValue()
abstract class GroupOrderPreview implements Built<GroupOrderPreview, GroupOrderPreviewBuilder> {
  @BuiltValueField(wireName: r'exhausted_states')
  int get exhaustedStates;

  @BuiltValueField(wireName: r'generation_revision')
  int get generationRevision;

  @BuiltValueField(wireName: r'group_id')
  String get groupId;

  @BuiltValueField(wireName: r'group_revision')
  int get groupRevision;

  @BuiltValueField(wireName: r'locked_match_ids')
  BuiltList<String> get lockedMatchIds;

  @BuiltValueField(wireName: r'ordered_match_ids')
  BuiltList<String> get orderedMatchIds;

  @BuiltValueField(wireName: r'search_budget')
  int get searchBudget;

  @BuiltValueField(wireName: r'seed')
  int get seed;

  @BuiltValueField(wireName: r'source_fingerprint')
  String get sourceFingerprint;

  @BuiltValueField(wireName: r'status')
  GroupOrderPreviewStatusEnum get status;
  // enum statusEnum {  FOUND,  PROVEN_UNSAT,  SEARCH_LIMIT,  };

  @BuiltValueField(wireName: r'steps')
  int get steps;

  GroupOrderPreview._();

  factory GroupOrderPreview([void updates(GroupOrderPreviewBuilder b)]) = _$GroupOrderPreview;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(GroupOrderPreviewBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<GroupOrderPreview> get serializer => _$GroupOrderPreviewSerializer();
}

class _$GroupOrderPreviewSerializer implements PrimitiveSerializer<GroupOrderPreview> {
  @override
  final Iterable<Type> types = const [GroupOrderPreview, _$GroupOrderPreview];

  @override
  final String wireName = r'GroupOrderPreview';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    GroupOrderPreview object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'exhausted_states';
    yield serializers.serialize(
      object.exhaustedStates,
      specifiedType: const FullType(int),
    );
    yield r'generation_revision';
    yield serializers.serialize(
      object.generationRevision,
      specifiedType: const FullType(int),
    );
    yield r'group_id';
    yield serializers.serialize(
      object.groupId,
      specifiedType: const FullType(String),
    );
    yield r'group_revision';
    yield serializers.serialize(
      object.groupRevision,
      specifiedType: const FullType(int),
    );
    yield r'locked_match_ids';
    yield serializers.serialize(
      object.lockedMatchIds,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
    yield r'ordered_match_ids';
    yield serializers.serialize(
      object.orderedMatchIds,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
    yield r'search_budget';
    yield serializers.serialize(
      object.searchBudget,
      specifiedType: const FullType(int),
    );
    yield r'seed';
    yield serializers.serialize(
      object.seed,
      specifiedType: const FullType(int),
    );
    yield r'source_fingerprint';
    yield serializers.serialize(
      object.sourceFingerprint,
      specifiedType: const FullType(String),
    );
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(GroupOrderPreviewStatusEnum),
    );
    yield r'steps';
    yield serializers.serialize(
      object.steps,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    GroupOrderPreview object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required GroupOrderPreviewBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'exhausted_states':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.exhaustedStates = valueDes;
          break;
        case r'generation_revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.generationRevision = valueDes;
          break;
        case r'group_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.groupId = valueDes;
          break;
        case r'group_revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.groupRevision = valueDes;
          break;
        case r'locked_match_ids':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.lockedMatchIds.replace(valueDes);
          break;
        case r'ordered_match_ids':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.orderedMatchIds.replace(valueDes);
          break;
        case r'search_budget':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.searchBudget = valueDes;
          break;
        case r'seed':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.seed = valueDes;
          break;
        case r'source_fingerprint':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.sourceFingerprint = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(GroupOrderPreviewStatusEnum),
          ) as GroupOrderPreviewStatusEnum;
          result.status = valueDes;
          break;
        case r'steps':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.steps = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  GroupOrderPreview deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GroupOrderPreviewBuilder();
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












class GroupOrderPreviewStatusEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'FOUND')
  static const GroupOrderPreviewStatusEnum FOUND = _$groupOrderPreviewStatusEnum_FOUND;
  @BuiltValueEnumConst(wireName: r'PROVEN_UNSAT')
  static const GroupOrderPreviewStatusEnum PROVEN_UNSAT = _$groupOrderPreviewStatusEnum_PROVEN_UNSAT;
  @BuiltValueEnumConst(wireName: r'SEARCH_LIMIT')
  static const GroupOrderPreviewStatusEnum SEARCH_LIMIT = _$groupOrderPreviewStatusEnum_SEARCH_LIMIT;

  static Serializer<GroupOrderPreviewStatusEnum> get serializer => _$groupOrderPreviewStatusEnumSerializer;

  const GroupOrderPreviewStatusEnum._(String name): super(name);

  static BuiltSet<GroupOrderPreviewStatusEnum> get values => _$groupOrderPreviewStatusEnumValues;
  static GroupOrderPreviewStatusEnum valueOf(String name) => _$groupOrderPreviewStatusEnumValueOf(name);
}


