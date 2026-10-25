//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:pickle_referee_api/src/model/game_setup.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'setup_payload.g.dart';

/// SetupPayload
///
/// Properties:
/// * [setup] 
@BuiltValue()
abstract class SetupPayload implements Built<SetupPayload, SetupPayloadBuilder> {
  @BuiltValueField(wireName: r'setup')
  GameSetup get setup;

  SetupPayload._();

  factory SetupPayload([void updates(SetupPayloadBuilder b)]) = _$SetupPayload;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SetupPayloadBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SetupPayload> get serializer => _$SetupPayloadSerializer();
}

class _$SetupPayloadSerializer implements PrimitiveSerializer<SetupPayload> {
  @override
  final Iterable<Type> types = const [SetupPayload, _$SetupPayload];

  @override
  final String wireName = r'SetupPayload';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SetupPayload object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'setup';
    yield serializers.serialize(
      object.setup,
      specifiedType: const FullType(GameSetup),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    SetupPayload object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required SetupPayloadBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'setup':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(GameSetup),
          ) as GameSetup;
          result.setup.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SetupPayload deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SetupPayloadBuilder();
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



