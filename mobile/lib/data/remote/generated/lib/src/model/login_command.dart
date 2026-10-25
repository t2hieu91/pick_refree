//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'login_command.g.dart';

/// LoginCommand
///
/// Properties:
/// * [client] 
/// * [deviceLabel] 
/// * [password] 
/// * [username] 
@BuiltValue()
abstract class LoginCommand implements Built<LoginCommand, LoginCommandBuilder> {
  @BuiltValueField(wireName: r'client')
  LoginCommandClientEnum get client;
  // enum clientEnum {  WEB,  MOBILE,  };

  @BuiltValueField(wireName: r'device_label')
  String? get deviceLabel;

  @BuiltValueField(wireName: r'password')
  String get password;

  @BuiltValueField(wireName: r'username')
  String get username;

  LoginCommand._();

  factory LoginCommand([void updates(LoginCommandBuilder b)]) = _$LoginCommand;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(LoginCommandBuilder b) => b
      ..deviceLabel = 'Mobile';

  @BuiltValueSerializer(custom: true)
  static Serializer<LoginCommand> get serializer => _$LoginCommandSerializer();
}

class _$LoginCommandSerializer implements PrimitiveSerializer<LoginCommand> {
  @override
  final Iterable<Type> types = const [LoginCommand, _$LoginCommand];

  @override
  final String wireName = r'LoginCommand';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    LoginCommand object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'client';
    yield serializers.serialize(
      object.client,
      specifiedType: const FullType(LoginCommandClientEnum),
    );
    if (object.deviceLabel != null) {
      yield r'device_label';
      yield serializers.serialize(
        object.deviceLabel,
        specifiedType: const FullType(String),
      );
    }
    yield r'password';
    yield serializers.serialize(
      object.password,
      specifiedType: const FullType(String),
    );
    yield r'username';
    yield serializers.serialize(
      object.username,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    LoginCommand object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required LoginCommandBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'client':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(LoginCommandClientEnum),
          ) as LoginCommandClientEnum;
          result.client = valueDes;
          break;
        case r'device_label':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.deviceLabel = valueDes;
          break;
        case r'password':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.password = valueDes;
          break;
        case r'username':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.username = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  LoginCommand deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = LoginCommandBuilder();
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



class LoginCommandClientEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'WEB')
  static const LoginCommandClientEnum WEB = _$loginCommandClientEnum_WEB;
  @BuiltValueEnumConst(wireName: r'MOBILE')
  static const LoginCommandClientEnum MOBILE = _$loginCommandClientEnum_MOBILE;

  static Serializer<LoginCommandClientEnum> get serializer => _$loginCommandClientEnumSerializer;

  const LoginCommandClientEnum._(String name): super(name);

  static BuiltSet<LoginCommandClientEnum> get values => _$loginCommandClientEnumValues;
  static LoginCommandClientEnum valueOf(String name) => _$loginCommandClientEnumValueOf(name);
}




