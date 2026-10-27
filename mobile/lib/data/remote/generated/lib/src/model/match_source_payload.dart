//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'match_source_payload.g.dart';

/// MatchSourcePayload
///
/// Properties:
/// * [sourceMatchId] 
@BuiltValue()
abstract class MatchSourcePayload implements Built<MatchSourcePayload, MatchSourcePayloadBuilder> {
  @BuiltValueField(wireName: r'source_match_id')
  String get sourceMatchId;

  MatchSourcePayload._();

  factory MatchSourcePayload([void updates(MatchSourcePayloadBuilder b)]) = _$MatchSourcePayload;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(MatchSourcePayloadBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<MatchSourcePayload> get serializer => _$MatchSourcePayloadSerializer();
}

class _$MatchSourcePayloadSerializer implements PrimitiveSerializer<MatchSourcePayload> {
  @override
  final Iterable<Type> types = const [MatchSourcePayload, _$MatchSourcePayload];

  @override
  final String wireName = r'MatchSourcePayload';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    MatchSourcePayload object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'source_match_id';
    yield serializers.serialize(
      object.sourceMatchId,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    MatchSourcePayload object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required MatchSourcePayloadBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'source_match_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.sourceMatchId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  MatchSourcePayload deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = MatchSourcePayloadBuilder();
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



