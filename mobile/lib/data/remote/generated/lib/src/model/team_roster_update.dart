//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'team_roster_update.g.dart';

/// TeamRosterUpdate
///
/// Properties:
/// * [commandId] 
/// * [expectedRevision] 
/// * [player1Id] 
/// * [player2Id] 
/// * [previewId] 
/// * [reason] 
@BuiltValue()
abstract class TeamRosterUpdate implements Built<TeamRosterUpdate, TeamRosterUpdateBuilder> {
  @BuiltValueField(wireName: r'command_id')
  String get commandId;

  @BuiltValueField(wireName: r'expected_revision')
  int get expectedRevision;

  @BuiltValueField(wireName: r'player1_id')
  String get player1Id;

  @BuiltValueField(wireName: r'player2_id')
  String get player2Id;

  @BuiltValueField(wireName: r'preview_id')
  String get previewId;

  @BuiltValueField(wireName: r'reason')
  String get reason;

  TeamRosterUpdate._();

  factory TeamRosterUpdate([void updates(TeamRosterUpdateBuilder b)]) = _$TeamRosterUpdate;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TeamRosterUpdateBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TeamRosterUpdate> get serializer => _$TeamRosterUpdateSerializer();
}

class _$TeamRosterUpdateSerializer implements PrimitiveSerializer<TeamRosterUpdate> {
  @override
  final Iterable<Type> types = const [TeamRosterUpdate, _$TeamRosterUpdate];

  @override
  final String wireName = r'TeamRosterUpdate';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TeamRosterUpdate object, {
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
    yield r'preview_id';
    yield serializers.serialize(
      object.previewId,
      specifiedType: const FullType(String),
    );
    yield r'reason';
    yield serializers.serialize(
      object.reason,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    TeamRosterUpdate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TeamRosterUpdateBuilder result,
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
        case r'preview_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.previewId = valueDes;
          break;
        case r'reason':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.reason = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TeamRosterUpdate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TeamRosterUpdateBuilder();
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








