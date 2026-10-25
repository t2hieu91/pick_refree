//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:pickle_referee_api/src/model/submit_payload.dart';
import 'package:pickle_referee_api/src/model/setup_candidate.dart';
import 'package:pickle_referee_api/src/model/rally_candidate.dart';
import 'package:pickle_referee_api/src/model/timeout_start_candidate.dart';
import 'package:pickle_referee_api/src/model/pause_end_candidate.dart';
import 'package:pickle_referee_api/src/model/timeout_end_candidate.dart';
import 'package:pickle_referee_api/src/model/start_candidate.dart';
import 'package:pickle_referee_api/src/model/undo_candidate.dart';
import 'package:pickle_referee_api/src/model/correction_candidate.dart';
import 'package:pickle_referee_api/src/model/replay_candidate.dart';
import 'package:pickle_referee_api/src/model/end_change_candidate.dart';
import 'package:built_collection/built_collection.dart';
import 'package:pickle_referee_api/src/model/submit_candidate.dart';
import 'package:pickle_referee_api/src/model/pause_start_candidate.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:one_of/one_of.dart';

part 'candidates_inner.g.dart';

/// CandidatesInner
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
abstract class CandidatesInner implements Built<CandidatesInner, CandidatesInnerBuilder> {
  /// One Of [CorrectionCandidate], [EndChangeCandidate], [PauseEndCandidate], [PauseStartCandidate], [RallyCandidate], [ReplayCandidate], [SetupCandidate], [StartCandidate], [SubmitCandidate], [TimeoutEndCandidate], [TimeoutStartCandidate], [UndoCandidate]
  OneOf get oneOf;

  static const String discriminatorFieldName = r'event_type';

  static const Map<String, Type> discriminatorMapping = {
    r'END_CHANGE_CONFIRMED': EndChangeCandidate,
    r'GAME_SETUP_RECORDED': SetupCandidate,
    r'GAME_STARTED': StartCandidate,
    r'PAUSE_ENDED': PauseEndCandidate,
    r'PAUSE_STARTED': PauseStartCandidate,
    r'RALLY_WON': RallyCandidate,
    r'REPLAY_RECORDED': ReplayCandidate,
    r'STATE_CORRECTION_APPLIED': CorrectionCandidate,
    r'SUBMIT_RESULT': SubmitCandidate,
    r'TIMEOUT_ENDED': TimeoutEndCandidate,
    r'TIMEOUT_STARTED': TimeoutStartCandidate,
    r'UNDO_APPLIED': UndoCandidate,
  };

  CandidatesInner._();

  factory CandidatesInner([void updates(CandidatesInnerBuilder b)]) = _$CandidatesInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CandidatesInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CandidatesInner> get serializer => _$CandidatesInnerSerializer();
}

extension CandidatesInnerDiscriminatorExt on CandidatesInner {
    String? get discriminatorValue {
        if (this is EndChangeCandidate) {
            return r'END_CHANGE_CONFIRMED';
        }
        if (this is SetupCandidate) {
            return r'GAME_SETUP_RECORDED';
        }
        if (this is StartCandidate) {
            return r'GAME_STARTED';
        }
        if (this is PauseEndCandidate) {
            return r'PAUSE_ENDED';
        }
        if (this is PauseStartCandidate) {
            return r'PAUSE_STARTED';
        }
        if (this is RallyCandidate) {
            return r'RALLY_WON';
        }
        if (this is ReplayCandidate) {
            return r'REPLAY_RECORDED';
        }
        if (this is CorrectionCandidate) {
            return r'STATE_CORRECTION_APPLIED';
        }
        if (this is SubmitCandidate) {
            return r'SUBMIT_RESULT';
        }
        if (this is TimeoutEndCandidate) {
            return r'TIMEOUT_ENDED';
        }
        if (this is TimeoutStartCandidate) {
            return r'TIMEOUT_STARTED';
        }
        if (this is UndoCandidate) {
            return r'UNDO_APPLIED';
        }
        return null;
    }
}
extension CandidatesInnerBuilderDiscriminatorExt on CandidatesInnerBuilder {
    String? get discriminatorValue {
        if (this is EndChangeCandidateBuilder) {
            return r'END_CHANGE_CONFIRMED';
        }
        if (this is SetupCandidateBuilder) {
            return r'GAME_SETUP_RECORDED';
        }
        if (this is StartCandidateBuilder) {
            return r'GAME_STARTED';
        }
        if (this is PauseEndCandidateBuilder) {
            return r'PAUSE_ENDED';
        }
        if (this is PauseStartCandidateBuilder) {
            return r'PAUSE_STARTED';
        }
        if (this is RallyCandidateBuilder) {
            return r'RALLY_WON';
        }
        if (this is ReplayCandidateBuilder) {
            return r'REPLAY_RECORDED';
        }
        if (this is CorrectionCandidateBuilder) {
            return r'STATE_CORRECTION_APPLIED';
        }
        if (this is SubmitCandidateBuilder) {
            return r'SUBMIT_RESULT';
        }
        if (this is TimeoutEndCandidateBuilder) {
            return r'TIMEOUT_ENDED';
        }
        if (this is TimeoutStartCandidateBuilder) {
            return r'TIMEOUT_STARTED';
        }
        if (this is UndoCandidateBuilder) {
            return r'UNDO_APPLIED';
        }
        return null;
    }
}

class _$CandidatesInnerSerializer implements PrimitiveSerializer<CandidatesInner> {
  @override
  final Iterable<Type> types = const [CandidatesInner, _$CandidatesInner];

  @override
  final String wireName = r'CandidatesInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CandidatesInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
  }

  @override
  Object serialize(
    Serializers serializers,
    CandidatesInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final oneOf = object.oneOf;
    return serializers.serialize(oneOf.value, specifiedType: FullType(oneOf.valueType))!;
  }

  @override
  CandidatesInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CandidatesInnerBuilder();
    Object? oneOfDataSrc;
    final serializedList = (serialized as Iterable<Object?>).toList();
    final discIndex = serializedList.indexOf(CandidatesInner.discriminatorFieldName) + 1;
    final discValue = serializers.deserialize(serializedList[discIndex], specifiedType: FullType(String)) as String;
    oneOfDataSrc = serialized;
    final oneOfTypes = [EndChangeCandidate, SetupCandidate, StartCandidate, PauseEndCandidate, PauseStartCandidate, RallyCandidate, ReplayCandidate, CorrectionCandidate, SubmitCandidate, TimeoutEndCandidate, TimeoutStartCandidate, UndoCandidate, ];
    Object oneOfResult;
    Type oneOfType;
    switch (discValue) {
      case r'END_CHANGE_CONFIRMED':
        oneOfResult = serializers.deserialize(
          oneOfDataSrc,
          specifiedType: FullType(EndChangeCandidate),
        ) as EndChangeCandidate;
        oneOfType = EndChangeCandidate;
        break;
      case r'GAME_SETUP_RECORDED':
        oneOfResult = serializers.deserialize(
          oneOfDataSrc,
          specifiedType: FullType(SetupCandidate),
        ) as SetupCandidate;
        oneOfType = SetupCandidate;
        break;
      case r'GAME_STARTED':
        oneOfResult = serializers.deserialize(
          oneOfDataSrc,
          specifiedType: FullType(StartCandidate),
        ) as StartCandidate;
        oneOfType = StartCandidate;
        break;
      case r'PAUSE_ENDED':
        oneOfResult = serializers.deserialize(
          oneOfDataSrc,
          specifiedType: FullType(PauseEndCandidate),
        ) as PauseEndCandidate;
        oneOfType = PauseEndCandidate;
        break;
      case r'PAUSE_STARTED':
        oneOfResult = serializers.deserialize(
          oneOfDataSrc,
          specifiedType: FullType(PauseStartCandidate),
        ) as PauseStartCandidate;
        oneOfType = PauseStartCandidate;
        break;
      case r'RALLY_WON':
        oneOfResult = serializers.deserialize(
          oneOfDataSrc,
          specifiedType: FullType(RallyCandidate),
        ) as RallyCandidate;
        oneOfType = RallyCandidate;
        break;
      case r'REPLAY_RECORDED':
        oneOfResult = serializers.deserialize(
          oneOfDataSrc,
          specifiedType: FullType(ReplayCandidate),
        ) as ReplayCandidate;
        oneOfType = ReplayCandidate;
        break;
      case r'STATE_CORRECTION_APPLIED':
        oneOfResult = serializers.deserialize(
          oneOfDataSrc,
          specifiedType: FullType(CorrectionCandidate),
        ) as CorrectionCandidate;
        oneOfType = CorrectionCandidate;
        break;
      case r'SUBMIT_RESULT':
        oneOfResult = serializers.deserialize(
          oneOfDataSrc,
          specifiedType: FullType(SubmitCandidate),
        ) as SubmitCandidate;
        oneOfType = SubmitCandidate;
        break;
      case r'TIMEOUT_ENDED':
        oneOfResult = serializers.deserialize(
          oneOfDataSrc,
          specifiedType: FullType(TimeoutEndCandidate),
        ) as TimeoutEndCandidate;
        oneOfType = TimeoutEndCandidate;
        break;
      case r'TIMEOUT_STARTED':
        oneOfResult = serializers.deserialize(
          oneOfDataSrc,
          specifiedType: FullType(TimeoutStartCandidate),
        ) as TimeoutStartCandidate;
        oneOfType = TimeoutStartCandidate;
        break;
      case r'UNDO_APPLIED':
        oneOfResult = serializers.deserialize(
          oneOfDataSrc,
          specifiedType: FullType(UndoCandidate),
        ) as UndoCandidate;
        oneOfType = UndoCandidate;
        break;
      default:
        throw UnsupportedError("Couldn't deserialize oneOf for the discriminator value: ${discValue}");
    }
    result.oneOf = OneOfDynamic(typeIndex: oneOfTypes.indexOf(oneOfType), types: oneOfTypes, value: oneOfResult);
    return result.build();
  }
}










class CandidatesInnerEventTypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'SUBMIT_RESULT')
  static const CandidatesInnerEventTypeEnum SUBMIT_RESULT = _$candidatesInnerEventTypeEnum_SUBMIT_RESULT;

  static Serializer<CandidatesInnerEventTypeEnum> get serializer => _$candidatesInnerEventTypeEnumSerializer;

  const CandidatesInnerEventTypeEnum._(String name): super(name);

  static BuiltSet<CandidatesInnerEventTypeEnum> get values => _$candidatesInnerEventTypeEnumValues;
  static CandidatesInnerEventTypeEnum valueOf(String name) => _$candidatesInnerEventTypeEnumValueOf(name);
}







class CandidatesInnerPayloadVersionEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'1')
  static const CandidatesInnerPayloadVersionEnum n1 = _$candidatesInnerPayloadVersionEnum_n1;

  static Serializer<CandidatesInnerPayloadVersionEnum> get serializer => _$candidatesInnerPayloadVersionEnumSerializer;

  const CandidatesInnerPayloadVersionEnum._(String name): super(name);

  static BuiltSet<CandidatesInnerPayloadVersionEnum> get values => _$candidatesInnerPayloadVersionEnumValues;
  static CandidatesInnerPayloadVersionEnum valueOf(String name) => _$candidatesInnerPayloadVersionEnumValueOf(name);
}



