//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'recovery_decision.g.dart';

/// RecoveryDecision
///
/// Properties:
/// * [allAffectedDevicesAccountedFor]
/// * [commandId]
/// * [decision]
/// * [evidenceSource]
/// * [missingHistoryAcknowledged]
/// * [previewFingerprint]
/// * [reason]
@BuiltValue()
abstract class RecoveryDecision implements Built<RecoveryDecision, RecoveryDecisionBuilder> {
  @BuiltValueField(wireName: r'all_affected_devices_accounted_for')
  bool get allAffectedDevicesAccountedFor;

  @BuiltValueField(wireName: r'command_id')
  String get commandId;

  @BuiltValueField(wireName: r'decision')
  RecoveryDecisionDecisionEnum get decision;
  // enum decisionEnum {  RETAIN_RESTORED_STATE,  };

  @BuiltValueField(wireName: r'evidence_source')
  String get evidenceSource;

  @BuiltValueField(wireName: r'missing_history_acknowledged')
  bool get missingHistoryAcknowledged;

  @BuiltValueField(wireName: r'preview_fingerprint')
  String get previewFingerprint;

  @BuiltValueField(wireName: r'reason')
  String get reason;

  RecoveryDecision._();

  factory RecoveryDecision([void updates(RecoveryDecisionBuilder b)]) = _$RecoveryDecision;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RecoveryDecisionBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RecoveryDecision> get serializer => _$RecoveryDecisionSerializer();
}

class _$RecoveryDecisionSerializer implements PrimitiveSerializer<RecoveryDecision> {
  @override
  final Iterable<Type> types = const [RecoveryDecision, _$RecoveryDecision];

  @override
  final String wireName = r'RecoveryDecision';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RecoveryDecision object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'all_affected_devices_accounted_for';
    yield serializers.serialize(
      object.allAffectedDevicesAccountedFor,
      specifiedType: const FullType(bool),
    );
    yield r'command_id';
    yield serializers.serialize(
      object.commandId,
      specifiedType: const FullType(String),
    );
    yield r'decision';
    yield serializers.serialize(
      object.decision,
      specifiedType: const FullType(RecoveryDecisionDecisionEnum),
    );
    yield r'evidence_source';
    yield serializers.serialize(
      object.evidenceSource,
      specifiedType: const FullType(String),
    );
    yield r'missing_history_acknowledged';
    yield serializers.serialize(
      object.missingHistoryAcknowledged,
      specifiedType: const FullType(bool),
    );
    yield r'preview_fingerprint';
    yield serializers.serialize(
      object.previewFingerprint,
      specifiedType: const FullType(String),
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
    RecoveryDecision object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RecoveryDecisionBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'all_affected_devices_accounted_for':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.allAffectedDevicesAccountedFor = valueDes;
          break;
        case r'command_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.commandId = valueDes;
          break;
        case r'decision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(RecoveryDecisionDecisionEnum),
          ) as RecoveryDecisionDecisionEnum;
          result.decision = valueDes;
          break;
        case r'evidence_source':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.evidenceSource = valueDes;
          break;
        case r'missing_history_acknowledged':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.missingHistoryAcknowledged = valueDes;
          break;
        case r'preview_fingerprint':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.previewFingerprint = valueDes;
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
  RecoveryDecision deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RecoveryDecisionBuilder();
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




class RecoveryDecisionDecisionEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'RETAIN_RESTORED_STATE')
  static const RecoveryDecisionDecisionEnum RETAIN_RESTORED_STATE = _$recoveryDecisionDecisionEnum_RETAIN_RESTORED_STATE;

  static Serializer<RecoveryDecisionDecisionEnum> get serializer => _$recoveryDecisionDecisionEnumSerializer;

  const RecoveryDecisionDecisionEnum._(String name): super(name);

  static BuiltSet<RecoveryDecisionDecisionEnum> get values => _$recoveryDecisionDecisionEnumValues;
  static RecoveryDecisionDecisionEnum valueOf(String name) => _$recoveryDecisionDecisionEnumValueOf(name);
}
