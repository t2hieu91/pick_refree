//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'group_result_source.g.dart';

/// GroupResultSource
///
/// Properties:
/// * [currentResultId] 
/// * [currentResultVersion] 
/// * [latestResultId] 
/// * [latestResultVersion] 
/// * [latestStatus] 
/// * [matchId] 
@BuiltValue()
abstract class GroupResultSource implements Built<GroupResultSource, GroupResultSourceBuilder> {
  @BuiltValueField(wireName: r'current_result_id')
  String? get currentResultId;

  @BuiltValueField(wireName: r'current_result_version')
  int? get currentResultVersion;

  @BuiltValueField(wireName: r'latest_result_id')
  String? get latestResultId;

  @BuiltValueField(wireName: r'latest_result_version')
  int? get latestResultVersion;

  @BuiltValueField(wireName: r'latest_status')
  String? get latestStatus;

  @BuiltValueField(wireName: r'match_id')
  String get matchId;

  GroupResultSource._();

  factory GroupResultSource([void updates(GroupResultSourceBuilder b)]) = _$GroupResultSource;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(GroupResultSourceBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<GroupResultSource> get serializer => _$GroupResultSourceSerializer();
}

class _$GroupResultSourceSerializer implements PrimitiveSerializer<GroupResultSource> {
  @override
  final Iterable<Type> types = const [GroupResultSource, _$GroupResultSource];

  @override
  final String wireName = r'GroupResultSource';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    GroupResultSource object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'current_result_id';
    yield object.currentResultId == null ? null : serializers.serialize(
      object.currentResultId,
      specifiedType: const FullType.nullable(String),
    );
    yield r'current_result_version';
    yield object.currentResultVersion == null ? null : serializers.serialize(
      object.currentResultVersion,
      specifiedType: const FullType.nullable(int),
    );
    yield r'latest_result_id';
    yield object.latestResultId == null ? null : serializers.serialize(
      object.latestResultId,
      specifiedType: const FullType.nullable(String),
    );
    yield r'latest_result_version';
    yield object.latestResultVersion == null ? null : serializers.serialize(
      object.latestResultVersion,
      specifiedType: const FullType.nullable(int),
    );
    yield r'latest_status';
    yield object.latestStatus == null ? null : serializers.serialize(
      object.latestStatus,
      specifiedType: const FullType.nullable(String),
    );
    yield r'match_id';
    yield serializers.serialize(
      object.matchId,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    GroupResultSource object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required GroupResultSourceBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'current_result_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.currentResultId = valueDes;
          break;
        case r'current_result_version':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.currentResultVersion = valueDes;
          break;
        case r'latest_result_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.latestResultId = valueDes;
          break;
        case r'latest_result_version':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.latestResultVersion = valueDes;
          break;
        case r'latest_status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.latestStatus = valueDes;
          break;
        case r'match_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.matchId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  GroupResultSource deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GroupResultSourceBuilder();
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








