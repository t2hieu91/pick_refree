//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:pickle_referee_api/src/model/reason_payload.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'replay_candidate.g.dart';

/// ReplayCandidate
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
abstract class ReplayCandidate implements Built<ReplayCandidate, ReplayCandidateBuilder> {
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
  ReplayCandidateEventTypeEnum get eventType;
  // enum eventTypeEnum {  REPLAY_RECORDED,  };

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
  ReplayCandidatePayloadVersionEnum get payloadVersion;
  // enum payloadVersionEnum {  1,  };

  @BuiltValueField(wireName: r'recovery_generation_at_creation')
  String get recoveryGenerationAtCreation;

  @BuiltValueField(wireName: r'writer_epoch')
  int get writerEpoch;

  ReplayCandidate._();

  factory ReplayCandidate([void updates(ReplayCandidateBuilder b)]) = _$ReplayCandidate;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ReplayCandidateBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ReplayCandidate> get serializer => _$ReplayCandidateSerializer();
}

class _$ReplayCandidateSerializer implements PrimitiveSerializer<ReplayCandidate> {
  @override
  final Iterable<Type> types = const [ReplayCandidate, _$ReplayCandidate];

  @override
  final String wireName = r'ReplayCandidate';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ReplayCandidate object, {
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
      specifiedType: const FullType(ReplayCandidateEventTypeEnum),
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
      specifiedType: const FullType(ReplayCandidatePayloadVersionEnum),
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
    ReplayCandidate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ReplayCandidateBuilder result,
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
            specifiedType: const FullType(ReplayCandidateEventTypeEnum),
          ) as ReplayCandidateEventTypeEnum;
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
            specifiedType: const FullType(ReplayCandidatePayloadVersionEnum),
          ) as ReplayCandidatePayloadVersionEnum;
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
  ReplayCandidate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ReplayCandidateBuilder();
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










class ReplayCandidateEventTypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'REPLAY_RECORDED')
  static const ReplayCandidateEventTypeEnum REPLAY_RECORDED = _$replayCandidateEventTypeEnum_REPLAY_RECORDED;

  static Serializer<ReplayCandidateEventTypeEnum> get serializer => _$replayCandidateEventTypeEnumSerializer;

  const ReplayCandidateEventTypeEnum._(String name): super(name);

  static BuiltSet<ReplayCandidateEventTypeEnum> get values => _$replayCandidateEventTypeEnumValues;
  static ReplayCandidateEventTypeEnum valueOf(String name) => _$replayCandidateEventTypeEnumValueOf(name);
}







class ReplayCandidatePayloadVersionEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'1')
  static const ReplayCandidatePayloadVersionEnum n1 = _$replayCandidatePayloadVersionEnum_n1;

  static Serializer<ReplayCandidatePayloadVersionEnum> get serializer => _$replayCandidatePayloadVersionEnumSerializer;

  const ReplayCandidatePayloadVersionEnum._(String name): super(name);

  static BuiltSet<ReplayCandidatePayloadVersionEnum> get values => _$replayCandidatePayloadVersionEnumValues;
  static ReplayCandidatePayloadVersionEnum valueOf(String name) => _$replayCandidatePayloadVersionEnumValueOf(name);
}



