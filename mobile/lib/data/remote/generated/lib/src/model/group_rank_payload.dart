//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'group_rank_payload.g.dart';

/// GroupRankPayload
///
/// Properties:
/// * [groupId] 
/// * [rank] 
@BuiltValue()
abstract class GroupRankPayload implements Built<GroupRankPayload, GroupRankPayloadBuilder> {
  @BuiltValueField(wireName: r'group_id')
  String get groupId;

  @BuiltValueField(wireName: r'rank')
  int get rank;

  GroupRankPayload._();

  factory GroupRankPayload([void updates(GroupRankPayloadBuilder b)]) = _$GroupRankPayload;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(GroupRankPayloadBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<GroupRankPayload> get serializer => _$GroupRankPayloadSerializer();
}

class _$GroupRankPayloadSerializer implements PrimitiveSerializer<GroupRankPayload> {
  @override
  final Iterable<Type> types = const [GroupRankPayload, _$GroupRankPayload];

  @override
  final String wireName = r'GroupRankPayload';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    GroupRankPayload object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'group_id';
    yield serializers.serialize(
      object.groupId,
      specifiedType: const FullType(String),
    );
    yield r'rank';
    yield serializers.serialize(
      object.rank,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    GroupRankPayload object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required GroupRankPayloadBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'group_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.groupId = valueDes;
          break;
        case r'rank':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.rank = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  GroupRankPayload deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GroupRankPayloadBuilder();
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




