//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'team_create.g.dart';

/// TeamCreate
///
/// Properties:
/// * [commandId] 
/// * [expectedRevision] 
/// * [player1Id] 
/// * [player2Id] 
/// * [reason] 
/// * [teamId] 
@BuiltValue()
abstract class TeamCreate implements Built<TeamCreate, TeamCreateBuilder> {
  @BuiltValueField(wireName: r'command_id')
  String get commandId;

  @BuiltValueField(wireName: r'expected_revision')
  int get expectedRevision;

  @BuiltValueField(wireName: r'player1_id')
  String get player1Id;

  @BuiltValueField(wireName: r'player2_id')
  String get player2Id;

  @BuiltValueField(wireName: r'reason')
  String get reason;

  @BuiltValueField(wireName: r'team_id')
  String get teamId;

  TeamCreate._();

  factory TeamCreate([void updates(TeamCreateBuilder b)]) = _$TeamCreate;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TeamCreateBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TeamCreate> get serializer => _$TeamCreateSerializer();
}

class _$TeamCreateSerializer implements PrimitiveSerializer<TeamCreate> {
  @override
  final Iterable<Type> types = const [TeamCreate, _$TeamCreate];

  @override
  final String wireName = r'TeamCreate';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TeamCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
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
    yield r'player1_id';
    yield serializers.serialize(
      object.player1Id,
      specifiedType: const FullType(String),
    );
    yield r'player2_id';
    yield serializers.serialize(
      object.player2Id,
      specifiedType: const FullType(String),
    );
    yield r'reason';
    yield serializers.serialize(
      object.reason,
      specifiedType: const FullType(String),
    );
    yield r'team_id';
    yield serializers.serialize(
      object.teamId,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    TeamCreate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TeamCreateBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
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
        case r'player1_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.player1Id = valueDes;
          break;
        case r'player2_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.player2Id = valueDes;
          break;
        case r'reason':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.reason = valueDes;
          break;
        case r'team_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.teamId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TeamCreate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TeamCreateBuilder();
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








