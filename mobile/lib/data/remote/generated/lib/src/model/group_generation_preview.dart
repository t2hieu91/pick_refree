//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:pickle_referee_api/src/model/group_pair_view.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'group_generation_preview.g.dart';

/// GroupGenerationPreview
///
/// Properties:
/// * [generationRevision] 
/// * [groupId] 
/// * [groupRevision] 
/// * [lockedMatchIds] 
/// * [pairs] 
/// * [sourceFingerprint] 
/// * [teamIds] 
@BuiltValue()
abstract class GroupGenerationPreview implements Built<GroupGenerationPreview, GroupGenerationPreviewBuilder> {
  @BuiltValueField(wireName: r'generation_revision')
  int get generationRevision;

  @BuiltValueField(wireName: r'group_id')
  String get groupId;

  @BuiltValueField(wireName: r'group_revision')
  int get groupRevision;

  @BuiltValueField(wireName: r'locked_match_ids')
  BuiltList<String> get lockedMatchIds;

  @BuiltValueField(wireName: r'pairs')
  BuiltList<GroupPairView> get pairs;

  @BuiltValueField(wireName: r'source_fingerprint')
  String get sourceFingerprint;

  @BuiltValueField(wireName: r'team_ids')
  BuiltList<String> get teamIds;

  GroupGenerationPreview._();

  factory GroupGenerationPreview([void updates(GroupGenerationPreviewBuilder b)]) = _$GroupGenerationPreview;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(GroupGenerationPreviewBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<GroupGenerationPreview> get serializer => _$GroupGenerationPreviewSerializer();
}

class _$GroupGenerationPreviewSerializer implements PrimitiveSerializer<GroupGenerationPreview> {
  @override
  final Iterable<Type> types = const [GroupGenerationPreview, _$GroupGenerationPreview];

  @override
  final String wireName = r'GroupGenerationPreview';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    GroupGenerationPreview object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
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
    yield r'pairs';
    yield serializers.serialize(
      object.pairs,
      specifiedType: const FullType(BuiltList, [FullType(GroupPairView)]),
    );
    yield r'source_fingerprint';
    yield serializers.serialize(
      object.sourceFingerprint,
      specifiedType: const FullType(String),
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
    GroupGenerationPreview object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required GroupGenerationPreviewBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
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
        case r'pairs':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(GroupPairView)]),
          ) as BuiltList<GroupPairView>;
          result.pairs.replace(valueDes);
          break;
        case r'source_fingerprint':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.sourceFingerprint = valueDes;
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
  GroupGenerationPreview deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GroupGenerationPreviewBuilder();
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









