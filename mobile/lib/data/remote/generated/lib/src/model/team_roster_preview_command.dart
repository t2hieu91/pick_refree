//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'team_roster_preview_command.g.dart';

/// TeamRosterPreviewCommand
///
/// Properties:
/// * [commandId] 
/// * [expectedRevision] 
/// * [player1Id] 
/// * [player2Id] 
/// * [reason] 
@BuiltValue()
abstract class TeamRosterPreviewCommand implements Built<TeamRosterPreviewCommand, TeamRosterPreviewCommandBuilder> {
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

  TeamRosterPreviewCommand._();

  factory TeamRosterPreviewCommand([void updates(TeamRosterPreviewCommandBuilder b)]) = _$TeamRosterPreviewCommand;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TeamRosterPreviewCommandBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TeamRosterPreviewCommand> get serializer => _$TeamRosterPreviewCommandSerializer();
}

class _$TeamRosterPreviewCommandSerializer implements PrimitiveSerializer<TeamRosterPreviewCommand> {
  @override
  final Iterable<Type> types = const [TeamRosterPreviewCommand, _$TeamRosterPreviewCommand];

  @override
  final String wireName = r'TeamRosterPreviewCommand';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TeamRosterPreviewCommand object, {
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
  }

  @override
  Object serialize(
    Serializers serializers,
    TeamRosterPreviewCommand object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TeamRosterPreviewCommandBuilder result,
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
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TeamRosterPreviewCommand deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TeamRosterPreviewCommandBuilder();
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







