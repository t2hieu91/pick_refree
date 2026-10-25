//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'logout_response.g.dart';

/// LogoutResponse
///
/// Properties:
/// * [preserveLocalPendingData] 
/// * [revoked] 
@BuiltValue()
abstract class LogoutResponse implements Built<LogoutResponse, LogoutResponseBuilder> {
  @BuiltValueField(wireName: r'preserve_local_pending_data')
  bool? get preserveLocalPendingData;
  // enum preserveLocalPendingDataEnum {  true,  };

  @BuiltValueField(wireName: r'revoked')
  bool? get revoked;
  // enum revokedEnum {  true,  };

  LogoutResponse._();

  factory LogoutResponse([void updates(LogoutResponseBuilder b)]) = _$LogoutResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(LogoutResponseBuilder b) => b
      ..preserveLocalPendingData = true
      ..revoked = true;

  @BuiltValueSerializer(custom: true)
  static Serializer<LogoutResponse> get serializer => _$LogoutResponseSerializer();
}

class _$LogoutResponseSerializer implements PrimitiveSerializer<LogoutResponse> {
  @override
  final Iterable<Type> types = const [LogoutResponse, _$LogoutResponse];

  @override
  final String wireName = r'LogoutResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    LogoutResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.preserveLocalPendingData != null) {
      yield r'preserve_local_pending_data';
      yield serializers.serialize(
        object.preserveLocalPendingData,
        specifiedType: const FullType(bool),
      );
    }
    if (object.revoked != null) {
      yield r'revoked';
      yield serializers.serialize(
        object.revoked,
        specifiedType: const FullType(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    LogoutResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required LogoutResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'preserve_local_pending_data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.preserveLocalPendingData = valueDes;
          break;
        case r'revoked':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.revoked = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  LogoutResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = LogoutResponseBuilder();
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


