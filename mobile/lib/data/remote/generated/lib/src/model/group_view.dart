//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:pickle_referee_api/src/model/group_pair_view.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'group_view.g.dart';

/// GroupView
///
/// Properties:
/// * [currentGenerationId] 
/// * [divisionId] 
/// * [generationRevision] 
/// * [id] 
/// * [name] 
/// * [orderedMatchIds] 
/// * [orderingRevision] 
/// * [pairs] 
/// * [rowRevision] 
/// * [teamIds] 
/// * [tournamentId] 
@BuiltValue()
abstract class GroupView implements Built<GroupView, GroupViewBuilder> {
  @BuiltValueField(wireName: r'current_generation_id')
  String? get currentGenerationId;

  @BuiltValueField(wireName: r'division_id')
  String get divisionId;

  @BuiltValueField(wireName: r'generation_revision')
  int get generationRevision;

  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'ordered_match_ids')
  BuiltList<String>? get orderedMatchIds;

  @BuiltValueField(wireName: r'ordering_revision')
  int? get orderingRevision;

  @BuiltValueField(wireName: r'pairs')
  BuiltList<GroupPairView> get pairs;

  @BuiltValueField(wireName: r'row_revision')
  int get rowRevision;

  @BuiltValueField(wireName: r'team_ids')
  BuiltList<String> get teamIds;

  @BuiltValueField(wireName: r'tournament_id')
  String get tournamentId;

  GroupView._();

  factory GroupView([void updates(GroupViewBuilder b)]) = _$GroupView;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(GroupViewBuilder b) => b
      ..orderedMatchIds = ListBuilder()
      ..orderingRevision = 0;

  @BuiltValueSerializer(custom: true)
  static Serializer<GroupView> get serializer => _$GroupViewSerializer();
}

class _$GroupViewSerializer implements PrimitiveSerializer<GroupView> {
  @override
  final Iterable<Type> types = const [GroupView, _$GroupView];

  @override
  final String wireName = r'GroupView';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    GroupView object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'current_generation_id';
    yield object.currentGenerationId == null ? null : serializers.serialize(
      object.currentGenerationId,
      specifiedType: const FullType.nullable(String),
    );
    yield r'division_id';
    yield serializers.serialize(
      object.divisionId,
      specifiedType: const FullType(String),
    );
    yield r'generation_revision';
    yield serializers.serialize(
      object.generationRevision,
      specifiedType: const FullType(int),
    );
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    if (object.orderedMatchIds != null) {
      yield r'ordered_match_ids';
      yield serializers.serialize(
        object.orderedMatchIds,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.orderingRevision != null) {
      yield r'ordering_revision';
      yield serializers.serialize(
        object.orderingRevision,
        specifiedType: const FullType(int),
      );
    }
    yield r'pairs';
    yield serializers.serialize(
      object.pairs,
      specifiedType: const FullType(BuiltList, [FullType(GroupPairView)]),
    );
    yield r'row_revision';
    yield serializers.serialize(
      object.rowRevision,
      specifiedType: const FullType(int),
    );
    yield r'team_ids';
    yield serializers.serialize(
      object.teamIds,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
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
    GroupView object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required GroupViewBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'current_generation_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.currentGenerationId = valueDes;
          break;
        case r'division_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.divisionId = valueDes;
          break;
        case r'generation_revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.generationRevision = valueDes;
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'ordered_match_ids':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
          ) as BuiltList<String>?;
          if (valueDes == null) continue;
          result.orderedMatchIds.replace(valueDes);
          break;
        case r'ordering_revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.orderingRevision = valueDes;
          break;
        case r'pairs':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(GroupPairView)]),
          ) as BuiltList<GroupPairView>;
          result.pairs.replace(valueDes);
          break;
        case r'row_revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.rowRevision = valueDes;
          break;
        case r'team_ids':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.teamIds.replace(valueDes);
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
  GroupView deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GroupViewBuilder();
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













