//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'schedule_participants.g.dart';

/// ScheduleParticipants
///
/// Properties:
/// * [candidatePlayerIds] 
/// * [candidateTeamIds] 
/// * [completeness] 
/// * [playerIds] 
/// * [sourceFingerprint] 
/// * [teamIds] 
@BuiltValue()
abstract class ScheduleParticipants implements Built<ScheduleParticipants, ScheduleParticipantsBuilder> {
  @BuiltValueField(wireName: r'candidate_player_ids')
  BuiltList<String> get candidatePlayerIds;

  @BuiltValueField(wireName: r'candidate_team_ids')
  BuiltList<String> get candidateTeamIds;

  @BuiltValueField(wireName: r'completeness')
  ScheduleParticipantsCompletenessEnum get completeness;
  // enum completenessEnum {  KNOWN,  CANDIDATES,  UNKNOWN,  };

  @BuiltValueField(wireName: r'player_ids')
  BuiltList<String> get playerIds;

  @BuiltValueField(wireName: r'source_fingerprint')
  String get sourceFingerprint;

  @BuiltValueField(wireName: r'team_ids')
  BuiltList<String> get teamIds;

  ScheduleParticipants._();

  factory ScheduleParticipants([void updates(ScheduleParticipantsBuilder b)]) = _$ScheduleParticipants;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ScheduleParticipantsBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ScheduleParticipants> get serializer => _$ScheduleParticipantsSerializer();
}

class _$ScheduleParticipantsSerializer implements PrimitiveSerializer<ScheduleParticipants> {
  @override
  final Iterable<Type> types = const [ScheduleParticipants, _$ScheduleParticipants];

  @override
  final String wireName = r'ScheduleParticipants';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ScheduleParticipants object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'candidate_player_ids';
    yield serializers.serialize(
      object.candidatePlayerIds,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
    yield r'candidate_team_ids';
    yield serializers.serialize(
      object.candidateTeamIds,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
    yield r'completeness';
    yield serializers.serialize(
      object.completeness,
      specifiedType: const FullType(ScheduleParticipantsCompletenessEnum),
    );
    yield r'player_ids';
    yield serializers.serialize(
      object.playerIds,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
    yield r'source_fingerprint';
    yield serializers.serialize(
      object.sourceFingerprint,
      specifiedType: const FullType(String),
    );
    yield r'team_ids';
    yield serializers.serialize(
      object.teamIds,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ScheduleParticipants object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ScheduleParticipantsBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'candidate_player_ids':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.candidatePlayerIds.replace(valueDes);
          break;
        case r'candidate_team_ids':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.candidateTeamIds.replace(valueDes);
          break;
        case r'completeness':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ScheduleParticipantsCompletenessEnum),
          ) as ScheduleParticipantsCompletenessEnum;
          result.completeness = valueDes;
          break;
        case r'player_ids':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.playerIds.replace(valueDes);
          break;
        case r'source_fingerprint':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.sourceFingerprint = valueDes;
          break;
        case r'team_ids':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.teamIds.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ScheduleParticipants deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ScheduleParticipantsBuilder();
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





class ScheduleParticipantsCompletenessEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'KNOWN')
  static const ScheduleParticipantsCompletenessEnum KNOWN = _$scheduleParticipantsCompletenessEnum_KNOWN;
  @BuiltValueEnumConst(wireName: r'CANDIDATES')
  static const ScheduleParticipantsCompletenessEnum CANDIDATES = _$scheduleParticipantsCompletenessEnum_CANDIDATES;
  @BuiltValueEnumConst(wireName: r'UNKNOWN')
  static const ScheduleParticipantsCompletenessEnum UNKNOWN = _$scheduleParticipantsCompletenessEnum_UNKNOWN;

  static Serializer<ScheduleParticipantsCompletenessEnum> get serializer => _$scheduleParticipantsCompletenessEnumSerializer;

  const ScheduleParticipantsCompletenessEnum._(String name): super(name);

  static BuiltSet<ScheduleParticipantsCompletenessEnum> get values => _$scheduleParticipantsCompletenessEnumValues;
  static ScheduleParticipantsCompletenessEnum valueOf(String name) => _$scheduleParticipantsCompletenessEnumValueOf(name);
}




