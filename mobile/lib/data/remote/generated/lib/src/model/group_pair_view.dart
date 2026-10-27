//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'group_pair_view.g.dart';

/// GroupPairView
///
/// Properties:
/// * [matchId] 
/// * [teamAId] 
/// * [teamBId] 
@BuiltValue()
abstract class GroupPairView implements Built<GroupPairView, GroupPairViewBuilder> {
  @BuiltValueField(wireName: r'match_id')
  String get matchId;

  @BuiltValueField(wireName: r'team_a_id')
  String get teamAId;

  @BuiltValueField(wireName: r'team_b_id')
  String get teamBId;

  GroupPairView._();

  factory GroupPairView([void updates(GroupPairViewBuilder b)]) = _$GroupPairView;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(GroupPairViewBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<GroupPairView> get serializer => _$GroupPairViewSerializer();
}

class _$GroupPairViewSerializer implements PrimitiveSerializer<GroupPairView> {
  @override
  final Iterable<Type> types = const [GroupPairView, _$GroupPairView];

  @override
  final String wireName = r'GroupPairView';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    GroupPairView object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'match_id';
    yield serializers.serialize(
      object.matchId,
      specifiedType: const FullType(String),
    );
    yield r'team_a_id';
    yield serializers.serialize(
      object.teamAId,
      specifiedType: const FullType(String),
    );
    yield r'team_b_id';
    yield serializers.serialize(
      object.teamBId,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    GroupPairView object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required GroupPairViewBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'match_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.matchId = valueDes;
          break;
        case r'team_a_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.teamAId = valueDes;
          break;
        case r'team_b_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.teamBId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  GroupPairView deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GroupPairViewBuilder();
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





