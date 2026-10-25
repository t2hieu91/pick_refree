//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:pickle_referee_api/src/model/reason_payload.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'pause_start_candidate.g.dart';

/// PauseStartCandidate
///
/// Properties:
/// * [actorId] 
/// * [anchorEventSeqAtCreation] 
/// * [baseMatchRevisionAtCreation] 
/// * [clientCreatedAt] 
/// * [deviceId] 
/// * [eventId] 
/// * [eventSeq] 
/// * [eventType] 
/// * [grantId] 
/// * [manifestId] 
/// * [manifestRevision] 
/// * [matchId] 
/// * [payload] 
/// * [payloadVersion] 
/// * [recoveryGenerationAtCreation] 
/// * [writerEpoch] 
@BuiltValue()
abstract class PauseStartCandidate implements Built<PauseStartCandidate, PauseStartCandidateBuilder> {
  @BuiltValueField(wireName: r'actor_id')
  String get actorId;

  @BuiltValueField(wireName: r'anchor_event_seq_at_creation')
  int get anchorEventSeqAtCreation;

  @BuiltValueField(wireName: r'base_match_revision_at_creation')
  int get baseMatchRevisionAtCreation;

  @BuiltValueField(wireName: r'client_created_at')
  DateTime get clientCreatedAt;

  @BuiltValueField(wireName: r'device_id')
  String get deviceId;

  @BuiltValueField(wireName: r'event_id')
  String get eventId;

  @BuiltValueField(wireName: r'event_seq')
  int get eventSeq;

  @BuiltValueField(wireName: r'event_type')
  PauseStartCandidateEventTypeEnum get eventType;
  // enum eventTypeEnum {  PAUSE_STARTED,  };

  @BuiltValueField(wireName: r'grant_id')
  String get grantId;

  @BuiltValueField(wireName: r'manifest_id')
  String get manifestId;

  @BuiltValueField(wireName: r'manifest_revision')
  int get manifestRevision;

  @BuiltValueField(wireName: r'match_id')
  String get matchId;

  @BuiltValueField(wireName: r'payload')
  ReasonPayload get payload;

  @BuiltValueField(wireName: r'payload_version')
  PauseStartCandidatePayloadVersionEnum get payloadVersion;
  // enum payloadVersionEnum {  1,  };

  @BuiltValueField(wireName: r'recovery_generation_at_creation')
  String get recoveryGenerationAtCreation;

  @BuiltValueField(wireName: r'writer_epoch')
  int get writerEpoch;

  PauseStartCandidate._();

  factory PauseStartCandidate([void updates(PauseStartCandidateBuilder b)]) = _$PauseStartCandidate;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PauseStartCandidateBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PauseStartCandidate> get serializer => _$PauseStartCandidateSerializer();
}

class _$PauseStartCandidateSerializer implements PrimitiveSerializer<PauseStartCandidate> {
  @override
  final Iterable<Type> types = const [PauseStartCandidate, _$PauseStartCandidate];

  @override
  final String wireName = r'PauseStartCandidate';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PauseStartCandidate object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'actor_id';
    yield serializers.serialize(
      object.actorId,
      specifiedType: const FullType(String),
    );
    yield r'anchor_event_seq_at_creation';
    yield serializers.serialize(
      object.anchorEventSeqAtCreation,
      specifiedType: const FullType(int),
    );
    yield r'base_match_revision_at_creation';
    yield serializers.serialize(
      object.baseMatchRevisionAtCreation,
      specifiedType: const FullType(int),
    );
    yield r'client_created_at';
    yield serializers.serialize(
      object.clientCreatedAt,
      specifiedType: const FullType(DateTime),
    );
    yield r'device_id';
    yield serializers.serialize(
      object.deviceId,
      specifiedType: const FullType(String),
    );
    yield r'event_id';
    yield serializers.serialize(
      object.eventId,
      specifiedType: const FullType(String),
    );
    yield r'event_seq';
    yield serializers.serialize(
      object.eventSeq,
      specifiedType: const FullType(int),
    );
    yield r'event_type';
    yield serializers.serialize(
      object.eventType,
      specifiedType: const FullType(PauseStartCandidateEventTypeEnum),
    );
    yield r'grant_id';
    yield serializers.serialize(
      object.grantId,
      specifiedType: const FullType(String),
    );
    yield r'manifest_id';
    yield serializers.serialize(
      object.manifestId,
      specifiedType: const FullType(String),
    );
    yield r'manifest_revision';
    yield serializers.serialize(
      object.manifestRevision,
      specifiedType: const FullType(int),
    );
    yield r'match_id';
    yield serializers.serialize(
      object.matchId,
      specifiedType: const FullType(String),
    );
    yield r'payload';
    yield serializers.serialize(
      object.payload,
      specifiedType: const FullType(ReasonPayload),
    );
    yield r'payload_version';
    yield serializers.serialize(
      object.payloadVersion,
      specifiedType: const FullType(PauseStartCandidatePayloadVersionEnum),
    );
    yield r'recovery_generation_at_creation';
    yield serializers.serialize(
      object.recoveryGenerationAtCreation,
      specifiedType: const FullType(String),
    );
    yield r'writer_epoch';
    yield serializers.serialize(
      object.writerEpoch,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    PauseStartCandidate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PauseStartCandidateBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'actor_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.actorId = valueDes;
          break;
        case r'anchor_event_seq_at_creation':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.anchorEventSeqAtCreation = valueDes;
          break;
        case r'base_match_revision_at_creation':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.baseMatchRevisionAtCreation = valueDes;
          break;
        case r'client_created_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.clientCreatedAt = valueDes;
          break;
        case r'device_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.deviceId = valueDes;
          break;
        case r'event_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.eventId = valueDes;
          break;
        case r'event_seq':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.eventSeq = valueDes;
          break;
        case r'event_type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(PauseStartCandidateEventTypeEnum),
          ) as PauseStartCandidateEventTypeEnum;
          result.eventType = valueDes;
          break;
        case r'grant_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.grantId = valueDes;
          break;
        case r'manifest_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.manifestId = valueDes;
          break;
        case r'manifest_revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.manifestRevision = valueDes;
          break;
        case r'match_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.matchId = valueDes;
          break;
        case r'payload':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ReasonPayload),
          ) as ReasonPayload;
          result.payload.replace(valueDes);
          break;
        case r'payload_version':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(PauseStartCandidatePayloadVersionEnum),
          ) as PauseStartCandidatePayloadVersionEnum;
          result.payloadVersion = valueDes;
          break;
        case r'recovery_generation_at_creation':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.recoveryGenerationAtCreation = valueDes;
          break;
        case r'writer_epoch':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.writerEpoch = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PauseStartCandidate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PauseStartCandidateBuilder();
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










class PauseStartCandidateEventTypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'PAUSE_STARTED')
  static const PauseStartCandidateEventTypeEnum PAUSE_STARTED = _$pauseStartCandidateEventTypeEnum_PAUSE_STARTED;

  static Serializer<PauseStartCandidateEventTypeEnum> get serializer => _$pauseStartCandidateEventTypeEnumSerializer;

  const PauseStartCandidateEventTypeEnum._(String name): super(name);

  static BuiltSet<PauseStartCandidateEventTypeEnum> get values => _$pauseStartCandidateEventTypeEnumValues;
  static PauseStartCandidateEventTypeEnum valueOf(String name) => _$pauseStartCandidateEventTypeEnumValueOf(name);
}







class PauseStartCandidatePayloadVersionEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'1')
  static const PauseStartCandidatePayloadVersionEnum n1 = _$pauseStartCandidatePayloadVersionEnum_n1;

  static Serializer<PauseStartCandidatePayloadVersionEnum> get serializer => _$pauseStartCandidatePayloadVersionEnumSerializer;

  const PauseStartCandidatePayloadVersionEnum._(String name): super(name);

  static BuiltSet<PauseStartCandidatePayloadVersionEnum> get values => _$pauseStartCandidatePayloadVersionEnumValues;
  static PauseStartCandidatePayloadVersionEnum valueOf(String name) => _$pauseStartCandidatePayloadVersionEnumValueOf(name);
}



