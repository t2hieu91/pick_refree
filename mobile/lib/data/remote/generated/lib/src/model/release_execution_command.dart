//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'release_execution_command.g.dart';

/// ReleaseExecutionCommand
///
/// Properties:
/// * [commandId] 
/// * [expectedRevision] 
/// * [physicalReleaseConfirmed] 
/// * [reason] 
@BuiltValue()
abstract class ReleaseExecutionCommand implements Built<ReleaseExecutionCommand, ReleaseExecutionCommandBuilder> {
  @BuiltValueField(wireName: r'command_id')
  String get commandId;

  @BuiltValueField(wireName: r'expected_revision')
  int get expectedRevision;

  @BuiltValueField(wireName: r'physical_release_confirmed')
  bool get physicalReleaseConfirmed;

  @BuiltValueField(wireName: r'reason')
  String get reason;

  ReleaseExecutionCommand._();

  factory ReleaseExecutionCommand([void updates(ReleaseExecutionCommandBuilder b)]) = _$ReleaseExecutionCommand;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ReleaseExecutionCommandBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ReleaseExecutionCommand> get serializer => _$ReleaseExecutionCommandSerializer();
}

class _$ReleaseExecutionCommandSerializer implements PrimitiveSerializer<ReleaseExecutionCommand> {
  @override
  final Iterable<Type> types = const [ReleaseExecutionCommand, _$ReleaseExecutionCommand];

  @override
  final String wireName = r'ReleaseExecutionCommand';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ReleaseExecutionCommand object, {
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
    yield r'physical_release_confirmed';
    yield serializers.serialize(
      object.physicalReleaseConfirmed,
      specifiedType: const FullType(bool),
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
    ReleaseExecutionCommand object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ReleaseExecutionCommandBuilder result,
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
        case r'physical_release_confirmed':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.physicalReleaseConfirmed = valueDes;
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
  ReleaseExecutionCommand deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ReleaseExecutionCommandBuilder();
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





