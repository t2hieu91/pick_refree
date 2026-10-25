//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'refresh_command.g.dart';

/// RefreshCommand
///
/// Properties:
/// * [deviceId] 
/// * [refreshToken] 
@BuiltValue()
abstract class RefreshCommand implements Built<RefreshCommand, RefreshCommandBuilder> {
  @BuiltValueField(wireName: r'device_id')
  String get deviceId;

  @BuiltValueField(wireName: r'refresh_token')
  String get refreshToken;

  RefreshCommand._();

  factory RefreshCommand([void updates(RefreshCommandBuilder b)]) = _$RefreshCommand;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RefreshCommandBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RefreshCommand> get serializer => _$RefreshCommandSerializer();
}

class _$RefreshCommandSerializer implements PrimitiveSerializer<RefreshCommand> {
  @override
  final Iterable<Type> types = const [RefreshCommand, _$RefreshCommand];

  @override
  final String wireName = r'RefreshCommand';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RefreshCommand object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'device_id';
    yield serializers.serialize(
      object.deviceId,
      specifiedType: const FullType(String),
    );
    yield r'refresh_token';
    yield serializers.serialize(
      object.refreshToken,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    RefreshCommand object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RefreshCommandBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'device_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.deviceId = valueDes;
          break;
        case r'refresh_token':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.refreshToken = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RefreshCommand deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RefreshCommandBuilder();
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




