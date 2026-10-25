//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:pickle_referee_api/src/model/scope_grant.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'session_view.g.dart';

/// SessionView
///
/// Properties:
/// * [accessExpiresAt] 
/// * [actorId] 
/// * [client] 
/// * [csrfToken] 
/// * [deviceId] 
/// * [familyExpiresAt] 
/// * [grants] 
@BuiltValue()
abstract class SessionView implements Built<SessionView, SessionViewBuilder> {
  @BuiltValueField(wireName: r'access_expires_at')
  DateTime get accessExpiresAt;

  @BuiltValueField(wireName: r'actor_id')
  String get actorId;

  @BuiltValueField(wireName: r'client')
  SessionViewClientEnum get client;
  // enum clientEnum {  WEB,  MOBILE,  };

  @BuiltValueField(wireName: r'csrf_token')
  String? get csrfToken;

  @BuiltValueField(wireName: r'device_id')
  String? get deviceId;

  @BuiltValueField(wireName: r'family_expires_at')
  DateTime get familyExpiresAt;

  @BuiltValueField(wireName: r'grants')
  BuiltList<ScopeGrant> get grants;

  SessionView._();

  factory SessionView([void updates(SessionViewBuilder b)]) = _$SessionView;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SessionViewBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SessionView> get serializer => _$SessionViewSerializer();
}

class _$SessionViewSerializer implements PrimitiveSerializer<SessionView> {
  @override
  final Iterable<Type> types = const [SessionView, _$SessionView];

  @override
  final String wireName = r'SessionView';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SessionView object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'access_expires_at';
    yield serializers.serialize(
      object.accessExpiresAt,
      specifiedType: const FullType(DateTime),
    );
    yield r'actor_id';
    yield serializers.serialize(
      object.actorId,
      specifiedType: const FullType(String),
    );
    yield r'client';
    yield serializers.serialize(
      object.client,
      specifiedType: const FullType(SessionViewClientEnum),
    );
    yield r'csrf_token';
    yield object.csrfToken == null ? null : serializers.serialize(
      object.csrfToken,
      specifiedType: const FullType.nullable(String),
    );
    yield r'device_id';
    yield object.deviceId == null ? null : serializers.serialize(
      object.deviceId,
      specifiedType: const FullType.nullable(String),
    );
    yield r'family_expires_at';
    yield serializers.serialize(
      object.familyExpiresAt,
      specifiedType: const FullType(DateTime),
    );
    yield r'grants';
    yield serializers.serialize(
      object.grants,
      specifiedType: const FullType(BuiltList, [FullType(ScopeGrant)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    SessionView object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required SessionViewBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'access_expires_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.accessExpiresAt = valueDes;
          break;
        case r'actor_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.actorId = valueDes;
          break;
        case r'client':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(SessionViewClientEnum),
          ) as SessionViewClientEnum;
          result.client = valueDes;
          break;
        case r'csrf_token':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.csrfToken = valueDes;
          break;
        case r'device_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.deviceId = valueDes;
          break;
        case r'family_expires_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.familyExpiresAt = valueDes;
          break;
        case r'grants':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(ScopeGrant)]),
          ) as BuiltList<ScopeGrant>;
          result.grants.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SessionView deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SessionViewBuilder();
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





class SessionViewClientEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'WEB')
  static const SessionViewClientEnum WEB = _$sessionViewClientEnum_WEB;
  @BuiltValueEnumConst(wireName: r'MOBILE')
  static const SessionViewClientEnum MOBILE = _$sessionViewClientEnum_MOBILE;

  static Serializer<SessionViewClientEnum> get serializer => _$sessionViewClientEnumSerializer;

  const SessionViewClientEnum._(String name): super(name);

  static BuiltSet<SessionViewClientEnum> get values => _$sessionViewClientEnumValues;
  static SessionViewClientEnum valueOf(String name) => _$sessionViewClientEnumValueOf(name);
}





