//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'forced_reconciliation.g.dart';

/// ForcedReconciliation
///
/// Properties:
/// * [commandId] 
/// * [evidenceFingerprint] 
/// * [evidenceSource] 
/// * [expectedRequestRevision] 
/// * [expectedRevision] 
/// * [fullState] 
/// * [physicalStateConfirmed] 
/// * [reason] 
@BuiltValue()
abstract class ForcedReconciliation implements Built<ForcedReconciliation, ForcedReconciliationBuilder> {
  @BuiltValueField(wireName: r'command_id')
  String get commandId;

  @BuiltValueField(wireName: r'evidence_fingerprint')
  String get evidenceFingerprint;

  @BuiltValueField(wireName: r'evidence_source')
  String get evidenceSource;

  @BuiltValueField(wireName: r'expected_request_revision')
  int get expectedRequestRevision;

  @BuiltValueField(wireName: r'expected_revision')
  int get expectedRevision;

  @BuiltValueField(wireName: r'full_state')
  BuiltMap<String, JsonObject?> get fullState;

  @BuiltValueField(wireName: r'physical_state_confirmed')
  bool get physicalStateConfirmed;

  @BuiltValueField(wireName: r'reason')
  String get reason;

  ForcedReconciliation._();

  factory ForcedReconciliation([void updates(ForcedReconciliationBuilder b)]) = _$ForcedReconciliation;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ForcedReconciliationBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ForcedReconciliation> get serializer => _$ForcedReconciliationSerializer();
}

class _$ForcedReconciliationSerializer implements PrimitiveSerializer<ForcedReconciliation> {
  @override
  final Iterable<Type> types = const [ForcedReconciliation, _$ForcedReconciliation];

  @override
  final String wireName = r'ForcedReconciliation';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ForcedReconciliation object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'command_id';
    yield serializers.serialize(
      object.commandId,
      specifiedType: const FullType(String),
    );
    yield r'evidence_fingerprint';
    yield serializers.serialize(
      object.evidenceFingerprint,
      specifiedType: const FullType(String),
    );
    yield r'evidence_source';
    yield serializers.serialize(
      object.evidenceSource,
      specifiedType: const FullType(String),
    );
    yield r'expected_request_revision';
    yield serializers.serialize(
      object.expectedRequestRevision,
      specifiedType: const FullType(int),
    );
    yield r'expected_revision';
    yield serializers.serialize(
      object.expectedRevision,
      specifiedType: const FullType(int),
    );
    yield r'full_state';
    yield serializers.serialize(
      object.fullState,
      specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
    );
    yield r'physical_state_confirmed';
    yield serializers.serialize(
      object.physicalStateConfirmed,
      specifiedType: const FullType(bool),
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
    ForcedReconciliation object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ForcedReconciliationBuilder result,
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
        case r'evidence_fingerprint':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.evidenceFingerprint = valueDes;
          break;
        case r'evidence_source':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.evidenceSource = valueDes;
          break;
        case r'expected_request_revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.expectedRequestRevision = valueDes;
          break;
        case r'expected_revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.expectedRevision = valueDes;
          break;
        case r'full_state':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>;
          result.fullState.replace(valueDes);
          break;
        case r'physical_state_confirmed':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.physicalStateConfirmed = valueDes;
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
  ForcedReconciliation deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ForcedReconciliationBuilder();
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









