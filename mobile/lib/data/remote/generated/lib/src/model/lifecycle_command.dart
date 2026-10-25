//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'lifecycle_command.g.dart';

/// LifecycleCommand
///
/// Properties:
/// * [commandId] 
/// * [expectedRevision] 
/// * [lifecycle] 
/// * [reason] 
@BuiltValue()
abstract class LifecycleCommand implements Built<LifecycleCommand, LifecycleCommandBuilder> {
  @BuiltValueField(wireName: r'command_id')
  String get commandId;

  @BuiltValueField(wireName: r'expected_revision')
  int get expectedRevision;

  @BuiltValueField(wireName: r'lifecycle')
  LifecycleCommandLifecycleEnum get lifecycle;
  // enum lifecycleEnum {  DRAFT,  PREPARING,  RUNNING,  COMPLETED,  };

  @BuiltValueField(wireName: r'reason')
  String get reason;

  LifecycleCommand._();

  factory LifecycleCommand([void updates(LifecycleCommandBuilder b)]) = _$LifecycleCommand;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(LifecycleCommandBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<LifecycleCommand> get serializer => _$LifecycleCommandSerializer();
}

class _$LifecycleCommandSerializer implements PrimitiveSerializer<LifecycleCommand> {
  @override
  final Iterable<Type> types = const [LifecycleCommand, _$LifecycleCommand];

  @override
  final String wireName = r'LifecycleCommand';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    LifecycleCommand object, {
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
    yield r'lifecycle';
    yield serializers.serialize(
      object.lifecycle,
      specifiedType: const FullType(LifecycleCommandLifecycleEnum),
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
    LifecycleCommand object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required LifecycleCommandBuilder result,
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
        case r'lifecycle':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(LifecycleCommandLifecycleEnum),
          ) as LifecycleCommandLifecycleEnum;
          result.lifecycle = valueDes;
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
  LifecycleCommand deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = LifecycleCommandBuilder();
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





class LifecycleCommandLifecycleEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'DRAFT')
  static const LifecycleCommandLifecycleEnum DRAFT = _$lifecycleCommandLifecycleEnum_DRAFT;
  @BuiltValueEnumConst(wireName: r'PREPARING')
  static const LifecycleCommandLifecycleEnum PREPARING = _$lifecycleCommandLifecycleEnum_PREPARING;
  @BuiltValueEnumConst(wireName: r'RUNNING')
  static const LifecycleCommandLifecycleEnum RUNNING = _$lifecycleCommandLifecycleEnum_RUNNING;
  @BuiltValueEnumConst(wireName: r'COMPLETED')
  static const LifecycleCommandLifecycleEnum COMPLETED = _$lifecycleCommandLifecycleEnum_COMPLETED;

  static Serializer<LifecycleCommandLifecycleEnum> get serializer => _$lifecycleCommandLifecycleEnumSerializer;

  const LifecycleCommandLifecycleEnum._(String name): super(name);

  static BuiltSet<LifecycleCommandLifecycleEnum> get values => _$lifecycleCommandLifecycleEnumValues;
  static LifecycleCommandLifecycleEnum valueOf(String name) => _$lifecycleCommandLifecycleEnumValueOf(name);
}


