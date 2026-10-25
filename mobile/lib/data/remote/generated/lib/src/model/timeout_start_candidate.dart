//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:pickle_referee_api/src/model/timeout_start_payload.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'timeout_start_candidate.g.dart';

/// TimeoutStartCandidate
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
abstract class TimeoutStartCandidate implements Built<TimeoutStartCandidate, TimeoutStartCandidateBuilder> {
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
  TimeoutStartCandidateEventTypeEnum get eventType;
  // enum eventTypeEnum {  TIMEOUT_STARTED,  };

  @BuiltValueField(wireName: r'grant_id')
  String get grantId;

  @BuiltValueField(wireName: r'manifest_id')
  String get manifestId;

  @BuiltValueField(wireName: r'manifest_revision')
  int get manifestRevision;

  @BuiltValueField(wireName: r'match_id')
  String get matchId;

  @BuiltValueField(wireName: r'payload')
  TimeoutStartPayload get payload;

  @BuiltValueField(wireName: r'payload_version')
  TimeoutStartCandidatePayloadVersionEnum get payloadVersion;
  // enum payloadVersionEnum {  1,  };

  @BuiltValueField(wireName: r'recovery_generation_at_creation')
  String get recoveryGenerationAtCreation;

  @BuiltValueField(wireName: r'writer_epoch')
  int get writerEpoch;

  TimeoutStartCandidate._();

  factory TimeoutStartCandidate([void updates(TimeoutStartCandidateBuilder b)]) = _$TimeoutStartCandidate;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TimeoutStartCandidateBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TimeoutStartCandidate> get serializer => _$TimeoutStartCandidateSerializer();
}

class _$TimeoutStartCandidateSerializer implements PrimitiveSerializer<TimeoutStartCandidate> {
  @override
  final Iterable<Type> types = const [TimeoutStartCandidate, _$TimeoutStartCandidate];

  @override
  final String wireName = r'TimeoutStartCandidate';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TimeoutStartCandidate object, {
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
      specifiedType: const FullType(TimeoutStartCandidateEventTypeEnum),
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
      specifiedType: const FullType(TimeoutStartPayload),
    );
    yield r'payload_version';
    yield serializers.serialize(
      object.payloadVersion,
      specifiedType: const FullType(TimeoutStartCandidatePayloadVersionEnum),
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
    TimeoutStartCandidate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TimeoutStartCandidateBuilder result,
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
            specifiedType: const FullType(TimeoutStartCandidateEventTypeEnum),
          ) as TimeoutStartCandidateEventTypeEnum;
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
            specifiedType: const FullType(TimeoutStartPayload),
          ) as TimeoutStartPayload;
          result.payload.replace(valueDes);
          break;
        case r'payload_version':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(TimeoutStartCandidatePayloadVersionEnum),
          ) as TimeoutStartCandidatePayloadVersionEnum;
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
  TimeoutStartCandidate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TimeoutStartCandidateBuilder();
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










class TimeoutStartCandidateEventTypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'TIMEOUT_STARTED')
  static const TimeoutStartCandidateEventTypeEnum TIMEOUT_STARTED = _$timeoutStartCandidateEventTypeEnum_TIMEOUT_STARTED;

  static Serializer<TimeoutStartCandidateEventTypeEnum> get serializer => _$timeoutStartCandidateEventTypeEnumSerializer;

  const TimeoutStartCandidateEventTypeEnum._(String name): super(name);

  static BuiltSet<TimeoutStartCandidateEventTypeEnum> get values => _$timeoutStartCandidateEventTypeEnumValues;
  static TimeoutStartCandidateEventTypeEnum valueOf(String name) => _$timeoutStartCandidateEventTypeEnumValueOf(name);
}







class TimeoutStartCandidatePayloadVersionEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'1')
  static const TimeoutStartCandidatePayloadVersionEnum n1 = _$timeoutStartCandidatePayloadVersionEnum_n1;

  static Serializer<TimeoutStartCandidatePayloadVersionEnum> get serializer => _$timeoutStartCandidatePayloadVersionEnumSerializer;

  const TimeoutStartCandidatePayloadVersionEnum._(String name): super(name);

  static BuiltSet<TimeoutStartCandidatePayloadVersionEnum> get values => _$timeoutStartCandidatePayloadVersionEnumValues;
  static TimeoutStartCandidatePayloadVersionEnum valueOf(String name) => _$timeoutStartCandidatePayloadVersionEnumValueOf(name);
}



