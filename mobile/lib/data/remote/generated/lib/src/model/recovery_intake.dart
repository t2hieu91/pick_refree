//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:pickle_referee_api/src/model/candidates_inner.dart';
import 'package:built_collection/built_collection.dart';
import 'package:pickle_referee_api/src/model/accepted_receipt.dart';
import 'package:pickle_referee_api/src/model/execution_head.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'recovery_intake.g.dart';

/// RecoveryIntake
///
/// Properties:
/// * [candidates]
/// * [commandId]
/// * [receipts]
/// * [reportedHead]
/// * [sourceActorId]
/// * [sourceDeviceId]
@BuiltValue()
abstract class RecoveryIntake implements Built<RecoveryIntake, RecoveryIntakeBuilder> {
  @BuiltValueField(wireName: r'candidates')
  BuiltList<CandidatesInner> get candidates;

  @BuiltValueField(wireName: r'command_id')
  String get commandId;

  @BuiltValueField(wireName: r'receipts')
  BuiltList<AcceptedReceipt> get receipts;

  @BuiltValueField(wireName: r'reported_head')
  ExecutionHead get reportedHead;

  @BuiltValueField(wireName: r'source_actor_id')
  String get sourceActorId;

  @BuiltValueField(wireName: r'source_device_id')
  String get sourceDeviceId;

  RecoveryIntake._();

  factory RecoveryIntake([void updates(RecoveryIntakeBuilder b)]) = _$RecoveryIntake;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RecoveryIntakeBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RecoveryIntake> get serializer => _$RecoveryIntakeSerializer();
}

class _$RecoveryIntakeSerializer implements PrimitiveSerializer<RecoveryIntake> {
  @override
  final Iterable<Type> types = const [RecoveryIntake, _$RecoveryIntake];

  @override
  final String wireName = r'RecoveryIntake';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RecoveryIntake object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'candidates';
    yield serializers.serialize(
      object.candidates,
      specifiedType: const FullType(BuiltList, [FullType(CandidatesInner)]),
    );
    yield r'command_id';
    yield serializers.serialize(
      object.commandId,
      specifiedType: const FullType(String),
    );
    yield r'receipts';
    yield serializers.serialize(
      object.receipts,
      specifiedType: const FullType(BuiltList, [FullType(AcceptedReceipt)]),
    );
    yield r'reported_head';
    yield serializers.serialize(
      object.reportedHead,
      specifiedType: const FullType(ExecutionHead),
    );
    yield r'source_actor_id';
    yield serializers.serialize(
      object.sourceActorId,
      specifiedType: const FullType(String),
    );
    yield r'source_device_id';
    yield serializers.serialize(
      object.sourceDeviceId,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    RecoveryIntake object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RecoveryIntakeBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'candidates':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(CandidatesInner)]),
          ) as BuiltList<CandidatesInner>;
          result.candidates.replace(valueDes);
          break;
        case r'command_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.commandId = valueDes;
          break;
        case r'receipts':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(AcceptedReceipt)]),
          ) as BuiltList<AcceptedReceipt>;
          result.receipts.replace(valueDes);
          break;
        case r'reported_head':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ExecutionHead),
          ) as ExecutionHead;
          result.reportedHead.replace(valueDes);
          break;
        case r'source_actor_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.sourceActorId = valueDes;
          break;
        case r'source_device_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.sourceDeviceId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RecoveryIntake deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RecoveryIntakeBuilder();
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
