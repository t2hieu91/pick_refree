//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'group_generation_preview_command.g.dart';

/// GroupGenerationPreviewCommand
///
/// Properties:
/// * [commandId] 
/// * [expectedGenerationRevision] 
/// * [expectedRevision] 
/// * [reason] 
@BuiltValue()
abstract class GroupGenerationPreviewCommand implements Built<GroupGenerationPreviewCommand, GroupGenerationPreviewCommandBuilder> {
  @BuiltValueField(wireName: r'command_id')
  String get commandId;

  @BuiltValueField(wireName: r'expected_generation_revision')
  int get expectedGenerationRevision;

  @BuiltValueField(wireName: r'expected_revision')
  int get expectedRevision;

  @BuiltValueField(wireName: r'reason')
  String get reason;

  GroupGenerationPreviewCommand._();

  factory GroupGenerationPreviewCommand([void updates(GroupGenerationPreviewCommandBuilder b)]) = _$GroupGenerationPreviewCommand;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(GroupGenerationPreviewCommandBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<GroupGenerationPreviewCommand> get serializer => _$GroupGenerationPreviewCommandSerializer();
}

class _$GroupGenerationPreviewCommandSerializer implements PrimitiveSerializer<GroupGenerationPreviewCommand> {
  @override
  final Iterable<Type> types = const [GroupGenerationPreviewCommand, _$GroupGenerationPreviewCommand];

  @override
  final String wireName = r'GroupGenerationPreviewCommand';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    GroupGenerationPreviewCommand object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'command_id';
    yield serializers.serialize(
      object.commandId,
      specifiedType: const FullType(String),
    );
    yield r'expected_generation_revision';
    yield serializers.serialize(
      object.expectedGenerationRevision,
      specifiedType: const FullType(int),
    );
    yield r'expected_revision';
    yield serializers.serialize(
      object.expectedRevision,
      specifiedType: const FullType(int),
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
    GroupGenerationPreviewCommand object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required GroupGenerationPreviewCommandBuilder result,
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
        case r'expected_generation_revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.expectedGenerationRevision = valueDes;
          break;
        case r'expected_revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.expectedRevision = valueDes;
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
  GroupGenerationPreviewCommand deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GroupGenerationPreviewCommandBuilder();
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






