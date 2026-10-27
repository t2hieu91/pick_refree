//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:pickle_referee_api/src/model/group_result_source.dart';
import 'package:pickle_referee_api/src/model/standing_decision_view.dart';
import 'package:pickle_referee_api/src/model/group_standing_row.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'group_standings_view.g.dart';

/// GroupStandingsView
///
/// Properties:
/// * [completeness] 
/// * [confirmedMatches] 
/// * [expectedMatches] 
/// * [generationId] 
/// * [groupId] 
/// * [groupRevision] 
/// * [manualDecision] 
/// * [policyVersion] 
/// * [qualificationReady] 
/// * [rankStatus] 
/// * [resultSources] 
/// * [reviewMatchIds] 
/// * [rows] 
/// * [sourceFingerprint] 
/// * [standingRevision] 
/// * [storedStandingRevision] 
@BuiltValue()
abstract class GroupStandingsView implements Built<GroupStandingsView, GroupStandingsViewBuilder> {
  @BuiltValueField(wireName: r'completeness')
  GroupStandingsViewCompletenessEnum get completeness;
  // enum completenessEnum {  INCOMPLETE,  COMPLETE,  };

  @BuiltValueField(wireName: r'confirmed_matches')
  int get confirmedMatches;

  @BuiltValueField(wireName: r'expected_matches')
  int get expectedMatches;

  @BuiltValueField(wireName: r'generation_id')
  String? get generationId;

  @BuiltValueField(wireName: r'group_id')
  String get groupId;

  @BuiltValueField(wireName: r'group_revision')
  int get groupRevision;

  @BuiltValueField(wireName: r'manual_decision')
  StandingDecisionView? get manualDecision;

  @BuiltValueField(wireName: r'policy_version')
  String? get policyVersion;

  @BuiltValueField(wireName: r'qualification_ready')
  bool? get qualificationReady;

  @BuiltValueField(wireName: r'rank_status')
  GroupStandingsViewRankStatusEnum? get rankStatus;
  // enum rankStatusEnum {  POLICY_NOT_CONFIGURED,  INCOMPLETE,  TIE_UNRESOLVED,  CURRENT,  NEEDS_REVIEW,  };

  @BuiltValueField(wireName: r'result_sources')
  BuiltList<GroupResultSource> get resultSources;

  @BuiltValueField(wireName: r'review_match_ids')
  BuiltList<String> get reviewMatchIds;

  @BuiltValueField(wireName: r'rows')
  BuiltList<GroupStandingRow> get rows;

  @BuiltValueField(wireName: r'source_fingerprint')
  String get sourceFingerprint;

  @BuiltValueField(wireName: r'standing_revision')
  int? get standingRevision;

  @BuiltValueField(wireName: r'stored_standing_revision')
  int? get storedStandingRevision;

  GroupStandingsView._();

  factory GroupStandingsView([void updates(GroupStandingsViewBuilder b)]) = _$GroupStandingsView;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(GroupStandingsViewBuilder b) => b
      ..qualificationReady = false
      ..rankStatus = GroupStandingsViewRankStatusEnum.valueOf('POLICY_NOT_CONFIGURED')
      ..storedStandingRevision = 0;

  @BuiltValueSerializer(custom: true)
  static Serializer<GroupStandingsView> get serializer => _$GroupStandingsViewSerializer();
}

class _$GroupStandingsViewSerializer implements PrimitiveSerializer<GroupStandingsView> {
  @override
  final Iterable<Type> types = const [GroupStandingsView, _$GroupStandingsView];

  @override
  final String wireName = r'GroupStandingsView';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    GroupStandingsView object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'completeness';
    yield serializers.serialize(
      object.completeness,
      specifiedType: const FullType(GroupStandingsViewCompletenessEnum),
    );
    yield r'confirmed_matches';
    yield serializers.serialize(
      object.confirmedMatches,
      specifiedType: const FullType(int),
    );
    yield r'expected_matches';
    yield serializers.serialize(
      object.expectedMatches,
      specifiedType: const FullType(int),
    );
    yield r'generation_id';
    yield object.generationId == null ? null : serializers.serialize(
      object.generationId,
      specifiedType: const FullType.nullable(String),
    );
    yield r'group_id';
    yield serializers.serialize(
      object.groupId,
      specifiedType: const FullType(String),
    );
    yield r'group_revision';
    yield serializers.serialize(
      object.groupRevision,
      specifiedType: const FullType(int),
    );
    if (object.manualDecision != null) {
      yield r'manual_decision';
      yield serializers.serialize(
        object.manualDecision,
        specifiedType: const FullType.nullable(StandingDecisionView),
      );
    }
    if (object.policyVersion != null) {
      yield r'policy_version';
      yield serializers.serialize(
        object.policyVersion,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.qualificationReady != null) {
      yield r'qualification_ready';
      yield serializers.serialize(
        object.qualificationReady,
        specifiedType: const FullType(bool),
      );
    }
    if (object.rankStatus != null) {
      yield r'rank_status';
      yield serializers.serialize(
        object.rankStatus,
        specifiedType: const FullType(GroupStandingsViewRankStatusEnum),
      );
    }
    yield r'result_sources';
    yield serializers.serialize(
      object.resultSources,
      specifiedType: const FullType(BuiltList, [FullType(GroupResultSource)]),
    );
    yield r'review_match_ids';
    yield serializers.serialize(
      object.reviewMatchIds,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
    yield r'rows';
    yield serializers.serialize(
      object.rows,
      specifiedType: const FullType(BuiltList, [FullType(GroupStandingRow)]),
    );
    yield r'source_fingerprint';
    yield serializers.serialize(
      object.sourceFingerprint,
      specifiedType: const FullType(String),
    );
    if (object.standingRevision != null) {
      yield r'standing_revision';
      yield serializers.serialize(
        object.standingRevision,
        specifiedType: const FullType.nullable(int),
      );
    }
    if (object.storedStandingRevision != null) {
      yield r'stored_standing_revision';
      yield serializers.serialize(
        object.storedStandingRevision,
        specifiedType: const FullType(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    GroupStandingsView object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required GroupStandingsViewBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'completeness':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(GroupStandingsViewCompletenessEnum),
          ) as GroupStandingsViewCompletenessEnum;
          result.completeness = valueDes;
          break;
        case r'confirmed_matches':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.confirmedMatches = valueDes;
          break;
        case r'expected_matches':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.expectedMatches = valueDes;
          break;
        case r'generation_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.generationId = valueDes;
          break;
        case r'group_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.groupId = valueDes;
          break;
        case r'group_revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.groupRevision = valueDes;
          break;
        case r'manual_decision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(StandingDecisionView),
          ) as StandingDecisionView?;
          if (valueDes == null) continue;
          result.manualDecision.replace(valueDes);
          break;
        case r'policy_version':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.policyVersion = valueDes;
          break;
        case r'qualification_ready':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.qualificationReady = valueDes;
          break;
        case r'rank_status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(GroupStandingsViewRankStatusEnum),
          ) as GroupStandingsViewRankStatusEnum?;
          if (valueDes == null) continue;
          result.rankStatus = valueDes;
          break;
        case r'result_sources':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(GroupResultSource)]),
          ) as BuiltList<GroupResultSource>;
          result.resultSources.replace(valueDes);
          break;
        case r'review_match_ids':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.reviewMatchIds.replace(valueDes);
          break;
        case r'rows':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(GroupStandingRow)]),
          ) as BuiltList<GroupStandingRow>;
          result.rows.replace(valueDes);
          break;
        case r'source_fingerprint':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.sourceFingerprint = valueDes;
          break;
        case r'standing_revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.standingRevision = valueDes;
          break;
        case r'stored_standing_revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.storedStandingRevision = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  GroupStandingsView deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GroupStandingsViewBuilder();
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



class GroupStandingsViewCompletenessEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'INCOMPLETE')
  static const GroupStandingsViewCompletenessEnum INCOMPLETE = _$groupStandingsViewCompletenessEnum_INCOMPLETE;
  @BuiltValueEnumConst(wireName: r'COMPLETE')
  static const GroupStandingsViewCompletenessEnum COMPLETE = _$groupStandingsViewCompletenessEnum_COMPLETE;

  static Serializer<GroupStandingsViewCompletenessEnum> get serializer => _$groupStandingsViewCompletenessEnumSerializer;

  const GroupStandingsViewCompletenessEnum._(String name): super(name);

  static BuiltSet<GroupStandingsViewCompletenessEnum> get values => _$groupStandingsViewCompletenessEnumValues;
  static GroupStandingsViewCompletenessEnum valueOf(String name) => _$groupStandingsViewCompletenessEnumValueOf(name);
}









class GroupStandingsViewRankStatusEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'POLICY_NOT_CONFIGURED')
  static const GroupStandingsViewRankStatusEnum POLICY_NOT_CONFIGURED = _$groupStandingsViewRankStatusEnum_POLICY_NOT_CONFIGURED;
  @BuiltValueEnumConst(wireName: r'INCOMPLETE')
  static const GroupStandingsViewRankStatusEnum INCOMPLETE = _$groupStandingsViewRankStatusEnum_INCOMPLETE;
  @BuiltValueEnumConst(wireName: r'TIE_UNRESOLVED')
  static const GroupStandingsViewRankStatusEnum TIE_UNRESOLVED = _$groupStandingsViewRankStatusEnum_TIE_UNRESOLVED;
  @BuiltValueEnumConst(wireName: r'CURRENT')
  static const GroupStandingsViewRankStatusEnum CURRENT = _$groupStandingsViewRankStatusEnum_CURRENT;
  @BuiltValueEnumConst(wireName: r'NEEDS_REVIEW')
  static const GroupStandingsViewRankStatusEnum NEEDS_REVIEW = _$groupStandingsViewRankStatusEnum_NEEDS_REVIEW;

  static Serializer<GroupStandingsViewRankStatusEnum> get serializer => _$groupStandingsViewRankStatusEnumSerializer;

  const GroupStandingsViewRankStatusEnum._(String name): super(name);

  static BuiltSet<GroupStandingsViewRankStatusEnum> get values => _$groupStandingsViewRankStatusEnumValues;
  static GroupStandingsViewRankStatusEnum valueOf(String name) => _$groupStandingsViewRankStatusEnumValueOf(name);
}







