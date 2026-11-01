//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'correction_preview.g.dart';

/// CorrectionPreview
///
/// Properties:
/// * [afterState]
/// * [beforeState]
/// * [evidenceSource]
/// * [fingerprint]
/// * [id]
/// * [matchRevision]
/// * [reason]
/// * [requestId]
/// * [requestRevision]
@BuiltValue()
abstract class CorrectionPreview implements Built<CorrectionPreview, CorrectionPreviewBuilder> {
  @BuiltValueField(wireName: r'after_state')
  BuiltMap<String, JsonObject?> get afterState;

  @BuiltValueField(wireName: r'before_state')
  BuiltMap<String, JsonObject?> get beforeState;

  @BuiltValueField(wireName: r'evidence_source')
  String get evidenceSource;

  @BuiltValueField(wireName: r'fingerprint')
  String get fingerprint;

  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'match_revision')
  int get matchRevision;

  @BuiltValueField(wireName: r'reason')
  String get reason;

  @BuiltValueField(wireName: r'request_id')
  String get requestId;

  @BuiltValueField(wireName: r'request_revision')
  int get requestRevision;

  CorrectionPreview._();

  factory CorrectionPreview([void updates(CorrectionPreviewBuilder b)]) = _$CorrectionPreview;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CorrectionPreviewBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CorrectionPreview> get serializer => _$CorrectionPreviewSerializer();
}

class _$CorrectionPreviewSerializer implements PrimitiveSerializer<CorrectionPreview> {
  @override
  final Iterable<Type> types = const [CorrectionPreview, _$CorrectionPreview];

  @override
  final String wireName = r'CorrectionPreview';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CorrectionPreview object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'after_state';
    yield serializers.serialize(
      object.afterState,
      specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
    );
    yield r'before_state';
    yield serializers.serialize(
      object.beforeState,
      specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
    );
    yield r'evidence_source';
    yield serializers.serialize(
      object.evidenceSource,
      specifiedType: const FullType(String),
    );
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
    yield r'match_revision';
    yield serializers.serialize(
      object.matchRevision,
      specifiedType: const FullType(int),
    );
    yield r'reason';
    yield serializers.serialize(
      object.reason,
      specifiedType: const FullType(String),
    );
    yield r'request_id';
    yield serializers.serialize(
      object.requestId,
      specifiedType: const FullType(String),
    );
    yield r'request_revision';
    yield serializers.serialize(
      object.requestRevision,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    CorrectionPreview object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CorrectionPreviewBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'after_state':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>;
          result.afterState.replace(valueDes);
          break;
        case r'before_state':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>;
          result.beforeState.replace(valueDes);
          break;
        case r'evidence_source':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.evidenceSource = valueDes;
          break;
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
        case r'match_revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.matchRevision = valueDes;
          break;
        case r'reason':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.reason = valueDes;
          break;
        case r'request_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.requestId = valueDes;
          break;
        case r'request_revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.requestRevision = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CorrectionPreview deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CorrectionPreviewBuilder();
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
