//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'group_generation_command.g.dart';

/// GroupGenerationCommand
///
/// Properties:
/// * [commandId] 
/// * [expectedGenerationRevision] 
/// * [expectedRevision] 
/// * [reason] 
/// * [sourceFingerprint] 
@BuiltValue()
abstract class GroupGenerationCommand implements Built<GroupGenerationCommand, GroupGenerationCommandBuilder> {
  @BuiltValueField(wireName: r'command_id')
  String get commandId;

  @BuiltValueField(wireName: r'expected_generation_revision')
  int get expectedGenerationRevision;

  @BuiltValueField(wireName: r'expected_revision')
  int get expectedRevision;

  @BuiltValueField(wireName: r'reason')
  String get reason;

  @BuiltValueField(wireName: r'source_fingerprint')
  String get sourceFingerprint;

  GroupGenerationCommand._();

  factory GroupGenerationCommand([void updates(GroupGenerationCommandBuilder b)]) = _$GroupGenerationCommand;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(GroupGenerationCommandBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<GroupGenerationCommand> get serializer => _$GroupGenerationCommandSerializer();
}

class _$GroupGenerationCommandSerializer implements PrimitiveSerializer<GroupGenerationCommand> {
  @override
  final Iterable<Type> types = const [GroupGenerationCommand, _$GroupGenerationCommand];

  @override
  final String wireName = r'GroupGenerationCommand';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    GroupGenerationCommand object, {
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
    yield r'source_fingerprint';
    yield serializers.serialize(
      object.sourceFingerprint,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    GroupGenerationCommand object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required GroupGenerationCommandBuilder result,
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
        case r'source_fingerprint':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.sourceFingerprint = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  GroupGenerationCommand deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GroupGenerationCommandBuilder();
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







