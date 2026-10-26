//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'presence_command.g.dart';

/// PresenceCommand
///
/// Properties:
/// * [grantId] 
/// * [recoveryGeneration] 
/// * [writerEpoch] 
@BuiltValue()
abstract class PresenceCommand implements Built<PresenceCommand, PresenceCommandBuilder> {
  @BuiltValueField(wireName: r'grant_id')
  String get grantId;

  @BuiltValueField(wireName: r'recovery_generation')
  String get recoveryGeneration;

  @BuiltValueField(wireName: r'writer_epoch')
  int get writerEpoch;

  PresenceCommand._();

  factory PresenceCommand([void updates(PresenceCommandBuilder b)]) = _$PresenceCommand;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PresenceCommandBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PresenceCommand> get serializer => _$PresenceCommandSerializer();
}

class _$PresenceCommandSerializer implements PrimitiveSerializer<PresenceCommand> {
  @override
  final Iterable<Type> types = const [PresenceCommand, _$PresenceCommand];

  @override
  final String wireName = r'PresenceCommand';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PresenceCommand object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'grant_id';
    yield serializers.serialize(
      object.grantId,
      specifiedType: const FullType(String),
    );
    yield r'recovery_generation';
    yield serializers.serialize(
      object.recoveryGeneration,
      specifiedType: const FullType(String),
    );
    yield r'writer_epoch';
    yield serializers.serialize(
      object.writerEpoch,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    PresenceCommand object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PresenceCommandBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'grant_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.grantId = valueDes;
          break;
        case r'recovery_generation':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.recoveryGeneration = valueDes;
          break;
        case r'writer_epoch':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.writerEpoch = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PresenceCommand deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PresenceCommandBuilder();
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





