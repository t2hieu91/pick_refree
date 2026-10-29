//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'dashboard_match.g.dart';

/// DashboardMatch
///
/// Properties:
/// * [actualCourtId] 
/// * [actualCourtName] 
/// * [courtHeld] 
/// * [courtId] 
/// * [courtName] 
/// * [divisionId] 
/// * [divisionName] 
/// * [gameScores] 
/// * [headEventSeq] 
/// * [id] 
/// * [interruption] 
/// * [lastAcceptedAt] 
/// * [lastDeviceSeenAt] 
/// * [lifecycle] 
/// * [matchRevision] 
/// * [officialStatus] 
/// * [plannedCourtId] 
/// * [plannedCourtName] 
/// * [plannedEnd] 
/// * [plannedStart] 
/// * [refereeId] 
/// * [refereeName] 
/// * [reviewWarning] 
/// * [scheduleRevision] 
/// * [scoreCall] 
/// * [sourceStatus] 
/// * [teamA] 
/// * [teamB] 
/// * [writerEpoch] 
@BuiltValue()
abstract class DashboardMatch implements Built<DashboardMatch, DashboardMatchBuilder> {
  @BuiltValueField(wireName: r'actual_court_id')
  String? get actualCourtId;

  @BuiltValueField(wireName: r'actual_court_name')
  String? get actualCourtName;

  @BuiltValueField(wireName: r'court_held')
  bool? get courtHeld;

  @BuiltValueField(wireName: r'court_id')
  String? get courtId;

  @BuiltValueField(wireName: r'court_name')
  String? get courtName;

  @BuiltValueField(wireName: r'division_id')
  String get divisionId;

  @BuiltValueField(wireName: r'division_name')
  String get divisionName;

  @BuiltValueField(wireName: r'game_scores')
  BuiltList<BuiltMap<String, int>> get gameScores;

  @BuiltValueField(wireName: r'head_event_seq')
  int get headEventSeq;

  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'interruption')
  String get interruption;

  @BuiltValueField(wireName: r'last_accepted_at')
  DateTime? get lastAcceptedAt;

  @BuiltValueField(wireName: r'last_device_seen_at')
  DateTime? get lastDeviceSeenAt;

  @BuiltValueField(wireName: r'lifecycle')
  DashboardMatchLifecycleEnum get lifecycle;
  // enum lifecycleEnum {  NOT_STARTED,  IN_PROGRESS,  FINISHED,  };

  @BuiltValueField(wireName: r'match_revision')
  int get matchRevision;

  @BuiltValueField(wireName: r'official_status')
  DashboardMatchOfficialStatusEnum get officialStatus;
  // enum officialStatusEnum {  NOT_SUBMITTED,  PENDING,  CONFIRMED,  };

  @BuiltValueField(wireName: r'planned_court_id')
  String? get plannedCourtId;

  @BuiltValueField(wireName: r'planned_court_name')
  String? get plannedCourtName;

  @BuiltValueField(wireName: r'planned_end')
  DateTime? get plannedEnd;

  @BuiltValueField(wireName: r'planned_start')
  DateTime? get plannedStart;

  @BuiltValueField(wireName: r'referee_id')
  String? get refereeId;

  @BuiltValueField(wireName: r'referee_name')
  String? get refereeName;

  @BuiltValueField(wireName: r'review_warning')
  bool get reviewWarning;

  @BuiltValueField(wireName: r'schedule_revision')
  int? get scheduleRevision;

  @BuiltValueField(wireName: r'score_call')
  String? get scoreCall;

  @BuiltValueField(wireName: r'source_status')
  DashboardMatchSourceStatusEnum get sourceStatus;
  // enum sourceStatusEnum {  UNKNOWN,  RECENT,  STALE,  };

  @BuiltValueField(wireName: r'team_a')
  BuiltList<String> get teamA;

  @BuiltValueField(wireName: r'team_b')
  BuiltList<String> get teamB;

  @BuiltValueField(wireName: r'writer_epoch')
  int get writerEpoch;

  DashboardMatch._();

  factory DashboardMatch([void updates(DashboardMatchBuilder b)]) = _$DashboardMatch;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DashboardMatchBuilder b) => b
      ..courtHeld = false
      ..scheduleRevision = 0;

  @BuiltValueSerializer(custom: true)
  static Serializer<DashboardMatch> get serializer => _$DashboardMatchSerializer();
}

class _$DashboardMatchSerializer implements PrimitiveSerializer<DashboardMatch> {
  @override
  final Iterable<Type> types = const [DashboardMatch, _$DashboardMatch];

  @override
  final String wireName = r'DashboardMatch';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    DashboardMatch object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.actualCourtId != null) {
      yield r'actual_court_id';
      yield serializers.serialize(
        object.actualCourtId,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.actualCourtName != null) {
      yield r'actual_court_name';
      yield serializers.serialize(
        object.actualCourtName,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.courtHeld != null) {
      yield r'court_held';
      yield serializers.serialize(
        object.courtHeld,
        specifiedType: const FullType(bool),
      );
    }
    yield r'court_id';
    yield object.courtId == null ? null : serializers.serialize(
      object.courtId,
      specifiedType: const FullType.nullable(String),
    );
    yield r'court_name';
    yield object.courtName == null ? null : serializers.serialize(
      object.courtName,
      specifiedType: const FullType.nullable(String),
    );
    yield r'division_id';
    yield serializers.serialize(
      object.divisionId,
      specifiedType: const FullType(String),
    );
    yield r'division_name';
    yield serializers.serialize(
      object.divisionName,
      specifiedType: const FullType(String),
    );
    yield r'game_scores';
    yield serializers.serialize(
      object.gameScores,
      specifiedType: const FullType(BuiltList, [FullType(BuiltMap, [FullType(String), FullType(int)])]),
    );
    yield r'head_event_seq';
    yield serializers.serialize(
      object.headEventSeq,
      specifiedType: const FullType(int),
    );
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'interruption';
    yield serializers.serialize(
      object.interruption,
      specifiedType: const FullType(String),
    );
    yield r'last_accepted_at';
    yield object.lastAcceptedAt == null ? null : serializers.serialize(
      object.lastAcceptedAt,
      specifiedType: const FullType.nullable(DateTime),
    );
    yield r'last_device_seen_at';
    yield object.lastDeviceSeenAt == null ? null : serializers.serialize(
      object.lastDeviceSeenAt,
      specifiedType: const FullType.nullable(DateTime),
    );
    yield r'lifecycle';
    yield serializers.serialize(
      object.lifecycle,
      specifiedType: const FullType(DashboardMatchLifecycleEnum),
    );
    yield r'match_revision';
    yield serializers.serialize(
      object.matchRevision,
      specifiedType: const FullType(int),
    );
    yield r'official_status';
    yield serializers.serialize(
      object.officialStatus,
      specifiedType: const FullType(DashboardMatchOfficialStatusEnum),
    );
    if (object.plannedCourtId != null) {
      yield r'planned_court_id';
      yield serializers.serialize(
        object.plannedCourtId,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.plannedCourtName != null) {
      yield r'planned_court_name';
      yield serializers.serialize(
        object.plannedCourtName,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.plannedEnd != null) {
      yield r'planned_end';
      yield serializers.serialize(
        object.plannedEnd,
        specifiedType: const FullType.nullable(DateTime),
      );
    }
    if (object.plannedStart != null) {
      yield r'planned_start';
      yield serializers.serialize(
        object.plannedStart,
        specifiedType: const FullType.nullable(DateTime),
      );
    }
    yield r'referee_id';
    yield object.refereeId == null ? null : serializers.serialize(
      object.refereeId,
      specifiedType: const FullType.nullable(String),
    );
    yield r'referee_name';
    yield object.refereeName == null ? null : serializers.serialize(
      object.refereeName,
      specifiedType: const FullType.nullable(String),
    );
    yield r'review_warning';
    yield serializers.serialize(
      object.reviewWarning,
      specifiedType: const FullType(bool),
    );
    if (object.scheduleRevision != null) {
      yield r'schedule_revision';
      yield serializers.serialize(
        object.scheduleRevision,
        specifiedType: const FullType(int),
      );
    }
    yield r'score_call';
    yield object.scoreCall == null ? null : serializers.serialize(
      object.scoreCall,
      specifiedType: const FullType.nullable(String),
    );
    yield r'source_status';
    yield serializers.serialize(
      object.sourceStatus,
      specifiedType: const FullType(DashboardMatchSourceStatusEnum),
    );
    yield r'team_a';
    yield serializers.serialize(
      object.teamA,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
    yield r'team_b';
    yield serializers.serialize(
      object.teamB,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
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
    DashboardMatch object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required DashboardMatchBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'actual_court_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.actualCourtId = valueDes;
          break;
        case r'actual_court_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.actualCourtName = valueDes;
          break;
        case r'court_held':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.courtHeld = valueDes;
          break;
        case r'court_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.courtId = valueDes;
          break;
        case r'court_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.courtName = valueDes;
          break;
        case r'division_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.divisionId = valueDes;
          break;
        case r'division_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.divisionName = valueDes;
          break;
        case r'game_scores':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(BuiltMap, [FullType(String), FullType(int)])]),
          ) as BuiltList<BuiltMap<String, int>>;
          result.gameScores.replace(valueDes);
          break;
        case r'head_event_seq':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.headEventSeq = valueDes;
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'interruption':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.interruption = valueDes;
          break;
        case r'last_accepted_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.lastAcceptedAt = valueDes;
          break;
        case r'last_device_seen_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.lastDeviceSeenAt = valueDes;
          break;
        case r'lifecycle':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DashboardMatchLifecycleEnum),
          ) as DashboardMatchLifecycleEnum;
          result.lifecycle = valueDes;
          break;
        case r'match_revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.matchRevision = valueDes;
          break;
        case r'official_status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DashboardMatchOfficialStatusEnum),
          ) as DashboardMatchOfficialStatusEnum;
          result.officialStatus = valueDes;
          break;
        case r'planned_court_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.plannedCourtId = valueDes;
          break;
        case r'planned_court_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.plannedCourtName = valueDes;
          break;
        case r'planned_end':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.plannedEnd = valueDes;
          break;
        case r'planned_start':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.plannedStart = valueDes;
          break;
        case r'referee_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.refereeId = valueDes;
          break;
        case r'referee_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.refereeName = valueDes;
          break;
        case r'review_warning':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.reviewWarning = valueDes;
          break;
        case r'schedule_revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.scheduleRevision = valueDes;
          break;
        case r'score_call':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.scoreCall = valueDes;
          break;
        case r'source_status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DashboardMatchSourceStatusEnum),
          ) as DashboardMatchSourceStatusEnum;
          result.sourceStatus = valueDes;
          break;
        case r'team_a':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.teamA.replace(valueDes);
          break;
        case r'team_b':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.teamB.replace(valueDes);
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
  DashboardMatch deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DashboardMatchBuilder();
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















class DashboardMatchLifecycleEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'NOT_STARTED')
  static const DashboardMatchLifecycleEnum NOT_STARTED = _$dashboardMatchLifecycleEnum_NOT_STARTED;
  @BuiltValueEnumConst(wireName: r'IN_PROGRESS')
  static const DashboardMatchLifecycleEnum IN_PROGRESS = _$dashboardMatchLifecycleEnum_IN_PROGRESS;
  @BuiltValueEnumConst(wireName: r'FINISHED')
  static const DashboardMatchLifecycleEnum FINISHED = _$dashboardMatchLifecycleEnum_FINISHED;

  static Serializer<DashboardMatchLifecycleEnum> get serializer => _$dashboardMatchLifecycleEnumSerializer;

  const DashboardMatchLifecycleEnum._(String name): super(name);

  static BuiltSet<DashboardMatchLifecycleEnum> get values => _$dashboardMatchLifecycleEnumValues;
  static DashboardMatchLifecycleEnum valueOf(String name) => _$dashboardMatchLifecycleEnumValueOf(name);
}



class DashboardMatchOfficialStatusEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'NOT_SUBMITTED')
  static const DashboardMatchOfficialStatusEnum NOT_SUBMITTED = _$dashboardMatchOfficialStatusEnum_NOT_SUBMITTED;
  @BuiltValueEnumConst(wireName: r'PENDING')
  static const DashboardMatchOfficialStatusEnum PENDING = _$dashboardMatchOfficialStatusEnum_PENDING;
  @BuiltValueEnumConst(wireName: r'CONFIRMED')
  static const DashboardMatchOfficialStatusEnum CONFIRMED = _$dashboardMatchOfficialStatusEnum_CONFIRMED;

  static Serializer<DashboardMatchOfficialStatusEnum> get serializer => _$dashboardMatchOfficialStatusEnumSerializer;

  const DashboardMatchOfficialStatusEnum._(String name): super(name);

  static BuiltSet<DashboardMatchOfficialStatusEnum> get values => _$dashboardMatchOfficialStatusEnumValues;
  static DashboardMatchOfficialStatusEnum valueOf(String name) => _$dashboardMatchOfficialStatusEnumValueOf(name);
}










class DashboardMatchSourceStatusEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'UNKNOWN')
  static const DashboardMatchSourceStatusEnum UNKNOWN = _$dashboardMatchSourceStatusEnum_UNKNOWN;
  @BuiltValueEnumConst(wireName: r'RECENT')
  static const DashboardMatchSourceStatusEnum RECENT = _$dashboardMatchSourceStatusEnum_RECENT;
  @BuiltValueEnumConst(wireName: r'STALE')
  static const DashboardMatchSourceStatusEnum STALE = _$dashboardMatchSourceStatusEnum_STALE;

  static Serializer<DashboardMatchSourceStatusEnum> get serializer => _$dashboardMatchSourceStatusEnumSerializer;

  const DashboardMatchSourceStatusEnum._(String name): super(name);

  static BuiltSet<DashboardMatchSourceStatusEnum> get values => _$dashboardMatchSourceStatusEnumValues;
  static DashboardMatchSourceStatusEnum valueOf(String name) => _$dashboardMatchSourceStatusEnumValueOf(name);
}




