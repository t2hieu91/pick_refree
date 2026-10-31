//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'handover_evidence.g.dart';

/// HandoverEvidence
///
/// Properties:
/// * [fingerprint] 
/// * [id] 
/// * [originalBody] 
/// * [processingStatus] 
@BuiltValue()
abstract class HandoverEvidence implements Built<HandoverEvidence, HandoverEvidenceBuilder> {
  @BuiltValueField(wireName: r'fingerprint')
  String get fingerprint;

  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'original_body')
  BuiltMap<String, JsonObject?> get originalBody;

  @BuiltValueField(wireName: r'processing_status')
  String get processingStatus;

  HandoverEvidence._();

  factory HandoverEvidence([void updates(HandoverEvidenceBuilder b)]) = _$HandoverEvidence;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(HandoverEvidenceBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<HandoverEvidence> get serializer => _$HandoverEvidenceSerializer();
}

class _$HandoverEvidenceSerializer implements PrimitiveSerializer<HandoverEvidence> {
  @override
  final Iterable<Type> types = const [HandoverEvidence, _$HandoverEvidence];

  @override
  final String wireName = r'HandoverEvidence';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    HandoverEvidence object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'fingerprint';
    yield serializers.serialize(
      object.fingerprint,
      specifiedType: const FullType(String),
    );
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'original_body';
    yield serializers.serialize(
      object.originalBody,
      specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
    );
    yield r'processing_status';
    yield serializers.serialize(
      object.processingStatus,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    HandoverEvidence object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required HandoverEvidenceBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'fingerprint':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.fingerprint = valueDes;
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'original_body':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>;
          result.originalBody.replace(valueDes);
          break;
        case r'processing_status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.processingStatus = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  HandoverEvidence deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = HandoverEvidenceBuilder();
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






