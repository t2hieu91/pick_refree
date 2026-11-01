//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:pickle_referee_api/src/model/game_score.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'result_record.g.dart';

/// ResultRecord
///
/// Properties:
/// * [actorName]
/// * [evidenceSource]
/// * [gameScores]
/// * [id]
/// * [isCurrent]
/// * [reason]
/// * [recordedAt]
/// * [resultVersion]
/// * [source_]
/// * [status]
/// * [winningTeamId]
@BuiltValue()
abstract class ResultRecord implements Built<ResultRecord, ResultRecordBuilder> {
  @BuiltValueField(wireName: r'actor_name')
  String? get actorName;

  @BuiltValueField(wireName: r'evidence_source')
  String? get evidenceSource;

  @BuiltValueField(wireName: r'game_scores')
  BuiltList<GameScore> get gameScores;

  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'is_current')
  bool get isCurrent;

  @BuiltValueField(wireName: r'reason')
  String? get reason;

  @BuiltValueField(wireName: r'recorded_at')
  DateTime? get recordedAt;

  @BuiltValueField(wireName: r'result_version')
  int get resultVersion;

  @BuiltValueField(wireName: r'source')
  ResultRecordSource_Enum get source_;
  // enum source_Enum {  SUBMISSION,  CONFIRMATION,  CORRECTION,  };

  @BuiltValueField(wireName: r'status')
  String get status;

  @BuiltValueField(wireName: r'winning_team_id')
  String get winningTeamId;

  ResultRecord._();

  factory ResultRecord([void updates(ResultRecordBuilder b)]) = _$ResultRecord;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ResultRecordBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ResultRecord> get serializer => _$ResultRecordSerializer();
}

class _$ResultRecordSerializer implements PrimitiveSerializer<ResultRecord> {
  @override
  final Iterable<Type> types = const [ResultRecord, _$ResultRecord];

  @override
  final String wireName = r'ResultRecord';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ResultRecord object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'actor_name';
    yield object.actorName == null ? null : serializers.serialize(
      object.actorName,
      specifiedType: const FullType.nullable(String),
    );
    yield r'evidence_source';
    yield object.evidenceSource == null ? null : serializers.serialize(
      object.evidenceSource,
      specifiedType: const FullType.nullable(String),
    );
    yield r'game_scores';
    yield serializers.serialize(
      object.gameScores,
      specifiedType: const FullType(BuiltList, [FullType(GameScore)]),
    );
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'is_current';
    yield serializers.serialize(
      object.isCurrent,
      specifiedType: const FullType(bool),
    );
    yield r'reason';
    yield object.reason == null ? null : serializers.serialize(
      object.reason,
      specifiedType: const FullType.nullable(String),
    );
    yield r'recorded_at';
    yield object.recordedAt == null ? null : serializers.serialize(
      object.recordedAt,
      specifiedType: const FullType.nullable(DateTime),
    );
    yield r'result_version';
    yield serializers.serialize(
      object.resultVersion,
      specifiedType: const FullType(int),
    );
    yield r'source';
    yield serializers.serialize(
      object.source_,
      specifiedType: const FullType(ResultRecordSource_Enum),
    );
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(String),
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
    ResultRecord object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ResultRecordBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'actor_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.actorName = valueDes;
          break;
        case r'evidence_source':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.evidenceSource = valueDes;
          break;
        case r'game_scores':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(GameScore)]),
          ) as BuiltList<GameScore>;
          result.gameScores.replace(valueDes);
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'is_current':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isCurrent = valueDes;
          break;
        case r'reason':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.reason = valueDes;
          break;
        case r'recorded_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.recordedAt = valueDes;
          break;
        case r'result_version':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.resultVersion = valueDes;
          break;
        case r'source':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ResultRecordSource_Enum),
          ) as ResultRecordSource_Enum;
          result.source_ = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.status = valueDes;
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
  ResultRecord deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ResultRecordBuilder();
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










class ResultRecordSource_Enum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'SUBMISSION')
  static const ResultRecordSource_Enum SUBMISSION = _$resultRecordSourceEnum_SUBMISSION;
  @BuiltValueEnumConst(wireName: r'CONFIRMATION')
  static const ResultRecordSource_Enum CONFIRMATION = _$resultRecordSourceEnum_CONFIRMATION;
  @BuiltValueEnumConst(wireName: r'CORRECTION')
  static const ResultRecordSource_Enum CORRECTION = _$resultRecordSourceEnum_CORRECTION;

  static Serializer<ResultRecordSource_Enum> get serializer => _$resultRecordSourceEnumSerializer;

  const ResultRecordSource_Enum._(String name): super(name);

  static BuiltSet<ResultRecordSource_Enum> get values => _$resultRecordSourceEnumValues;
  static ResultRecordSource_Enum valueOf(String name) => _$resultRecordSourceEnumValueOf(name);
}
