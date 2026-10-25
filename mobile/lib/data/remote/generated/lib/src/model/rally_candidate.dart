//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:pickle_referee_api/src/model/rally_payload.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'rally_candidate.g.dart';

/// RallyCandidate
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
abstract class RallyCandidate implements Built<RallyCandidate, RallyCandidateBuilder> {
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
  RallyCandidateEventTypeEnum get eventType;
  // enum eventTypeEnum {  RALLY_WON,  };

  @BuiltValueField(wireName: r'grant_id')
  String get grantId;

  @BuiltValueField(wireName: r'manifest_id')
  String get manifestId;

  @BuiltValueField(wireName: r'manifest_revision')
  int get manifestRevision;

  @BuiltValueField(wireName: r'match_id')
  String get matchId;

  @BuiltValueField(wireName: r'payload')
  RallyPayload get payload;

  @BuiltValueField(wireName: r'payload_version')
  RallyCandidatePayloadVersionEnum get payloadVersion;
  // enum payloadVersionEnum {  1,  };

  @BuiltValueField(wireName: r'recovery_generation_at_creation')
  String get recoveryGenerationAtCreation;

  @BuiltValueField(wireName: r'writer_epoch')
  int get writerEpoch;

  RallyCandidate._();

  factory RallyCandidate([void updates(RallyCandidateBuilder b)]) = _$RallyCandidate;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RallyCandidateBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RallyCandidate> get serializer => _$RallyCandidateSerializer();
}

class _$RallyCandidateSerializer implements PrimitiveSerializer<RallyCandidate> {
  @override
  final Iterable<Type> types = const [RallyCandidate, _$RallyCandidate];

  @override
  final String wireName = r'RallyCandidate';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RallyCandidate object, {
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
      specifiedType: const FullType(RallyCandidateEventTypeEnum),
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
      specifiedType: const FullType(RallyPayload),
    );
    yield r'payload_version';
    yield serializers.serialize(
      object.payloadVersion,
      specifiedType: const FullType(RallyCandidatePayloadVersionEnum),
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
    RallyCandidate object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RallyCandidateBuilder result,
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
            specifiedType: const FullType(RallyCandidateEventTypeEnum),
          ) as RallyCandidateEventTypeEnum;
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
            specifiedType: const FullType(RallyPayload),
          ) as RallyPayload;
          result.payload.replace(valueDes);
          break;
        case r'payload_version':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(RallyCandidatePayloadVersionEnum),
          ) as RallyCandidatePayloadVersionEnum;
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
  RallyCandidate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RallyCandidateBuilder();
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










class RallyCandidateEventTypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'RALLY_WON')
  static const RallyCandidateEventTypeEnum RALLY_WON = _$rallyCandidateEventTypeEnum_RALLY_WON;

  static Serializer<RallyCandidateEventTypeEnum> get serializer => _$rallyCandidateEventTypeEnumSerializer;

  const RallyCandidateEventTypeEnum._(String name): super(name);

  static BuiltSet<RallyCandidateEventTypeEnum> get values => _$rallyCandidateEventTypeEnumValues;
  static RallyCandidateEventTypeEnum valueOf(String name) => _$rallyCandidateEventTypeEnumValueOf(name);
}







class RallyCandidatePayloadVersionEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'1')
  static const RallyCandidatePayloadVersionEnum n1 = _$rallyCandidatePayloadVersionEnum_n1;

  static Serializer<RallyCandidatePayloadVersionEnum> get serializer => _$rallyCandidatePayloadVersionEnumSerializer;

  const RallyCandidatePayloadVersionEnum._(String name): super(name);

  static BuiltSet<RallyCandidatePayloadVersionEnum> get values => _$rallyCandidatePayloadVersionEnumValues;
  static RallyCandidatePayloadVersionEnum valueOf(String name) => _$rallyCandidatePayloadVersionEnumValueOf(name);
}



