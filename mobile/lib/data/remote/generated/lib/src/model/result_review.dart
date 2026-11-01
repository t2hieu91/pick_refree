//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:pickle_referee_api/src/model/game_score.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'result_review.g.dart';

/// ResultReview
///
/// Properties:
/// * [confirmedEventSeq]
/// * [gameScores]
/// * [matchId]
/// * [matchRevision]
/// * [resultId]
/// * [resultVersion]
/// * [status]
/// * [submissionEventId]
/// * [submissionResultVersion]
/// * [winningSide]
/// * [winningTeamId]
@BuiltValue()
abstract class ResultReview implements Built<ResultReview, ResultReviewBuilder> {
  @BuiltValueField(wireName: r'confirmed_event_seq')
  int get confirmedEventSeq;

  @BuiltValueField(wireName: r'game_scores')
  BuiltList<GameScore> get gameScores;

  @BuiltValueField(wireName: r'match_id')
  String get matchId;

  @BuiltValueField(wireName: r'match_revision')
  int get matchRevision;

  @BuiltValueField(wireName: r'result_id')
  String get resultId;

  @BuiltValueField(wireName: r'result_version')
  int get resultVersion;

  @BuiltValueField(wireName: r'status')
  ResultReviewStatusEnum get status;
  // enum statusEnum {  SUBMITTED,  AWAITING_APPROVAL,  CONFIRMED,  CORRECTION_REQUIRED,  };

  @BuiltValueField(wireName: r'submission_event_id')
  String get submissionEventId;

  @BuiltValueField(wireName: r'submission_result_version')
  int get submissionResultVersion;

  @BuiltValueField(wireName: r'winning_side')
  ResultReviewWinningSideEnum get winningSide;
  // enum winningSideEnum {  A,  B,  };

  @BuiltValueField(wireName: r'winning_team_id')
  String get winningTeamId;

  ResultReview._();

  factory ResultReview([void updates(ResultReviewBuilder b)]) = _$ResultReview;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ResultReviewBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ResultReview> get serializer => _$ResultReviewSerializer();
}

class _$ResultReviewSerializer implements PrimitiveSerializer<ResultReview> {
  @override
  final Iterable<Type> types = const [ResultReview, _$ResultReview];

  @override
  final String wireName = r'ResultReview';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ResultReview object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'confirmed_event_seq';
    yield serializers.serialize(
      object.confirmedEventSeq,
      specifiedType: const FullType(int),
    );
    yield r'game_scores';
    yield serializers.serialize(
      object.gameScores,
      specifiedType: const FullType(BuiltList, [FullType(GameScore)]),
    );
    yield r'match_id';
    yield serializers.serialize(
      object.matchId,
      specifiedType: const FullType(String),
    );
    yield r'match_revision';
    yield serializers.serialize(
      object.matchRevision,
      specifiedType: const FullType(int),
    );
    yield r'result_id';
    yield serializers.serialize(
      object.resultId,
      specifiedType: const FullType(String),
    );
    yield r'result_version';
    yield serializers.serialize(
      object.resultVersion,
      specifiedType: const FullType(int),
    );
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(ResultReviewStatusEnum),
    );
    yield r'submission_event_id';
    yield serializers.serialize(
      object.submissionEventId,
      specifiedType: const FullType(String),
    );
    yield r'submission_result_version';
    yield serializers.serialize(
      object.submissionResultVersion,
      specifiedType: const FullType(int),
    );
    yield r'winning_side';
    yield serializers.serialize(
      object.winningSide,
      specifiedType: const FullType(ResultReviewWinningSideEnum),
    );
    yield r'winning_team_id';
    yield serializers.serialize(
      object.winningTeamId,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ResultReview object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ResultReviewBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'confirmed_event_seq':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.confirmedEventSeq = valueDes;
          break;
        case r'game_scores':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(GameScore)]),
          ) as BuiltList<GameScore>;
          result.gameScores.replace(valueDes);
          break;
        case r'match_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.matchId = valueDes;
          break;
        case r'match_revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.matchRevision = valueDes;
          break;
        case r'result_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.resultId = valueDes;
          break;
        case r'result_version':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.resultVersion = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ResultReviewStatusEnum),
          ) as ResultReviewStatusEnum;
          result.status = valueDes;
          break;
        case r'submission_event_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.submissionEventId = valueDes;
          break;
        case r'submission_result_version':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.submissionResultVersion = valueDes;
          break;
        case r'winning_side':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ResultReviewWinningSideEnum),
          ) as ResultReviewWinningSideEnum;
          result.winningSide = valueDes;
          break;
        case r'winning_team_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.winningTeamId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ResultReview deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ResultReviewBuilder();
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









class ResultReviewStatusEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'SUBMITTED')
  static const ResultReviewStatusEnum SUBMITTED = _$resultReviewStatusEnum_SUBMITTED;
  @BuiltValueEnumConst(wireName: r'AWAITING_APPROVAL')
  static const ResultReviewStatusEnum AWAITING_APPROVAL = _$resultReviewStatusEnum_AWAITING_APPROVAL;
  @BuiltValueEnumConst(wireName: r'CONFIRMED')
  static const ResultReviewStatusEnum CONFIRMED = _$resultReviewStatusEnum_CONFIRMED;
  @BuiltValueEnumConst(wireName: r'CORRECTION_REQUIRED')
  static const ResultReviewStatusEnum CORRECTION_REQUIRED = _$resultReviewStatusEnum_CORRECTION_REQUIRED;

  static Serializer<ResultReviewStatusEnum> get serializer => _$resultReviewStatusEnumSerializer;

  const ResultReviewStatusEnum._(String name): super(name);

  static BuiltSet<ResultReviewStatusEnum> get values => _$resultReviewStatusEnumValues;
  static ResultReviewStatusEnum valueOf(String name) => _$resultReviewStatusEnumValueOf(name);
}




class ResultReviewWinningSideEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'A')
  static const ResultReviewWinningSideEnum A = _$resultReviewWinningSideEnum_A;
  @BuiltValueEnumConst(wireName: r'B')
  static const ResultReviewWinningSideEnum B = _$resultReviewWinningSideEnum_B;

  static Serializer<ResultReviewWinningSideEnum> get serializer => _$resultReviewWinningSideEnumSerializer;

  const ResultReviewWinningSideEnum._(String name): super(name);

  static BuiltSet<ResultReviewWinningSideEnum> get values => _$resultReviewWinningSideEnumValues;
  static ResultReviewWinningSideEnum valueOf(String name) => _$resultReviewWinningSideEnumValueOf(name);
}
