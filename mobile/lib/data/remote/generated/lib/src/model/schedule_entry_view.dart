//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:pickle_referee_api/src/model/schedule_conflict.dart';
import 'package:built_collection/built_collection.dart';
import 'package:pickle_referee_api/src/model/schedule_participants.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'schedule_entry_view.g.dart';

/// ScheduleEntryView
///
/// Properties:
/// * [assignmentRevision] 
/// * [checkStatus] 
/// * [completeness] 
/// * [conflicts] 
/// * [courtId] 
/// * [divisionId] 
/// * [executionProtected] 
/// * [lifecycle] 
/// * [matchId] 
/// * [matchRevision] 
/// * [participants] 
/// * [plannedEnd] 
/// * [plannedStart] 
/// * [playingOrder] 
/// * [refereeId] 
/// * [scheduleRevision] 
/// * [tournamentId] 
@BuiltValue()
abstract class ScheduleEntryView implements Built<ScheduleEntryView, ScheduleEntryViewBuilder> {
  @BuiltValueField(wireName: r'assignment_revision')
  int? get assignmentRevision;

  @BuiltValueField(wireName: r'check_status')
  ScheduleEntryViewCheckStatusEnum get checkStatus;
  // enum checkStatusEnum {  CHECKED_CLEAR,  CONFIRMED_CONFLICT,  POTENTIAL_CONFLICT,  UNKNOWN,  };

  @BuiltValueField(wireName: r'completeness')
  ScheduleEntryViewCompletenessEnum get completeness;
  // enum completenessEnum {  TIME_WINDOW_KNOWN,  TIME_WINDOW_UNKNOWN,  };

  @BuiltValueField(wireName: r'conflicts')
  BuiltList<ScheduleConflict> get conflicts;

  @BuiltValueField(wireName: r'court_id')
  String? get courtId;

  @BuiltValueField(wireName: r'division_id')
  String get divisionId;

  @BuiltValueField(wireName: r'execution_protected')
  bool get executionProtected;

  @BuiltValueField(wireName: r'lifecycle')
  ScheduleEntryViewLifecycleEnum get lifecycle;
  // enum lifecycleEnum {  NOT_STARTED,  IN_PROGRESS,  FINISHED,  };

  @BuiltValueField(wireName: r'match_id')
  String get matchId;

  @BuiltValueField(wireName: r'match_revision')
  int get matchRevision;

  @BuiltValueField(wireName: r'participants')
  ScheduleParticipants get participants;

  @BuiltValueField(wireName: r'planned_end')
  DateTime? get plannedEnd;

  @BuiltValueField(wireName: r'planned_start')
  DateTime? get plannedStart;

  @BuiltValueField(wireName: r'playing_order')
  int get playingOrder;

  @BuiltValueField(wireName: r'referee_id')
  String? get refereeId;

  @BuiltValueField(wireName: r'schedule_revision')
  int get scheduleRevision;

  @BuiltValueField(wireName: r'tournament_id')
  String get tournamentId;

  ScheduleEntryView._();

  factory ScheduleEntryView([void updates(ScheduleEntryViewBuilder b)]) = _$ScheduleEntryView;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ScheduleEntryViewBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ScheduleEntryView> get serializer => _$ScheduleEntryViewSerializer();
}

class _$ScheduleEntryViewSerializer implements PrimitiveSerializer<ScheduleEntryView> {
  @override
  final Iterable<Type> types = const [ScheduleEntryView, _$ScheduleEntryView];

  @override
  final String wireName = r'ScheduleEntryView';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ScheduleEntryView object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'assignment_revision';
    yield object.assignmentRevision == null ? null : serializers.serialize(
      object.assignmentRevision,
      specifiedType: const FullType.nullable(int),
    );
    yield r'check_status';
    yield serializers.serialize(
      object.checkStatus,
      specifiedType: const FullType(ScheduleEntryViewCheckStatusEnum),
    );
    yield r'completeness';
    yield serializers.serialize(
      object.completeness,
      specifiedType: const FullType(ScheduleEntryViewCompletenessEnum),
    );
    yield r'conflicts';
    yield serializers.serialize(
      object.conflicts,
      specifiedType: const FullType(BuiltList, [FullType(ScheduleConflict)]),
    );
    yield r'court_id';
    yield object.courtId == null ? null : serializers.serialize(
      object.courtId,
      specifiedType: const FullType.nullable(String),
    );
    yield r'division_id';
    yield serializers.serialize(
      object.divisionId,
      specifiedType: const FullType(String),
    );
    yield r'execution_protected';
    yield serializers.serialize(
      object.executionProtected,
      specifiedType: const FullType(bool),
    );
    yield r'lifecycle';
    yield serializers.serialize(
      object.lifecycle,
      specifiedType: const FullType(ScheduleEntryViewLifecycleEnum),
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
    yield r'participants';
    yield serializers.serialize(
      object.participants,
      specifiedType: const FullType(ScheduleParticipants),
    );
    yield r'planned_end';
    yield object.plannedEnd == null ? null : serializers.serialize(
      object.plannedEnd,
      specifiedType: const FullType.nullable(DateTime),
    );
    yield r'planned_start';
    yield object.plannedStart == null ? null : serializers.serialize(
      object.plannedStart,
      specifiedType: const FullType.nullable(DateTime),
    );
    yield r'playing_order';
    yield serializers.serialize(
      object.playingOrder,
      specifiedType: const FullType(int),
    );
    yield r'referee_id';
    yield object.refereeId == null ? null : serializers.serialize(
      object.refereeId,
      specifiedType: const FullType.nullable(String),
    );
    yield r'schedule_revision';
    yield serializers.serialize(
      object.scheduleRevision,
      specifiedType: const FullType(int),
    );
    yield r'tournament_id';
    yield serializers.serialize(
      object.tournamentId,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ScheduleEntryView object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ScheduleEntryViewBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'assignment_revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.assignmentRevision = valueDes;
          break;
        case r'check_status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ScheduleEntryViewCheckStatusEnum),
          ) as ScheduleEntryViewCheckStatusEnum;
          result.checkStatus = valueDes;
          break;
        case r'completeness':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ScheduleEntryViewCompletenessEnum),
          ) as ScheduleEntryViewCompletenessEnum;
          result.completeness = valueDes;
          break;
        case r'conflicts':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(ScheduleConflict)]),
          ) as BuiltList<ScheduleConflict>;
          result.conflicts.replace(valueDes);
          break;
        case r'court_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.courtId = valueDes;
          break;
        case r'division_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.divisionId = valueDes;
          break;
        case r'execution_protected':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.executionProtected = valueDes;
          break;
        case r'lifecycle':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ScheduleEntryViewLifecycleEnum),
          ) as ScheduleEntryViewLifecycleEnum;
          result.lifecycle = valueDes;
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
        case r'participants':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ScheduleParticipants),
          ) as ScheduleParticipants;
          result.participants.replace(valueDes);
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
        case r'playing_order':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.playingOrder = valueDes;
          break;
        case r'referee_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.refereeId = valueDes;
          break;
        case r'schedule_revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.scheduleRevision = valueDes;
          break;
        case r'tournament_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.tournamentId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ScheduleEntryView deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ScheduleEntryViewBuilder();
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




class ScheduleEntryViewCheckStatusEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'CHECKED_CLEAR')
  static const ScheduleEntryViewCheckStatusEnum CHECKED_CLEAR = _$scheduleEntryViewCheckStatusEnum_CHECKED_CLEAR;
  @BuiltValueEnumConst(wireName: r'CONFIRMED_CONFLICT')
  static const ScheduleEntryViewCheckStatusEnum CONFIRMED_CONFLICT = _$scheduleEntryViewCheckStatusEnum_CONFIRMED_CONFLICT;
  @BuiltValueEnumConst(wireName: r'POTENTIAL_CONFLICT')
  static const ScheduleEntryViewCheckStatusEnum POTENTIAL_CONFLICT = _$scheduleEntryViewCheckStatusEnum_POTENTIAL_CONFLICT;
  @BuiltValueEnumConst(wireName: r'UNKNOWN')
  static const ScheduleEntryViewCheckStatusEnum UNKNOWN = _$scheduleEntryViewCheckStatusEnum_UNKNOWN;

  static Serializer<ScheduleEntryViewCheckStatusEnum> get serializer => _$scheduleEntryViewCheckStatusEnumSerializer;

  const ScheduleEntryViewCheckStatusEnum._(String name): super(name);

  static BuiltSet<ScheduleEntryViewCheckStatusEnum> get values => _$scheduleEntryViewCheckStatusEnumValues;
  static ScheduleEntryViewCheckStatusEnum valueOf(String name) => _$scheduleEntryViewCheckStatusEnumValueOf(name);
}


class ScheduleEntryViewCompletenessEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'TIME_WINDOW_KNOWN')
  static const ScheduleEntryViewCompletenessEnum TIME_WINDOW_KNOWN = _$scheduleEntryViewCompletenessEnum_TIME_WINDOW_KNOWN;
  @BuiltValueEnumConst(wireName: r'TIME_WINDOW_UNKNOWN')
  static const ScheduleEntryViewCompletenessEnum TIME_WINDOW_UNKNOWN = _$scheduleEntryViewCompletenessEnum_TIME_WINDOW_UNKNOWN;

  static Serializer<ScheduleEntryViewCompletenessEnum> get serializer => _$scheduleEntryViewCompletenessEnumSerializer;

  const ScheduleEntryViewCompletenessEnum._(String name): super(name);

  static BuiltSet<ScheduleEntryViewCompletenessEnum> get values => _$scheduleEntryViewCompletenessEnumValues;
  static ScheduleEntryViewCompletenessEnum valueOf(String name) => _$scheduleEntryViewCompletenessEnumValueOf(name);
}





class ScheduleEntryViewLifecycleEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'NOT_STARTED')
  static const ScheduleEntryViewLifecycleEnum NOT_STARTED = _$scheduleEntryViewLifecycleEnum_NOT_STARTED;
  @BuiltValueEnumConst(wireName: r'IN_PROGRESS')
  static const ScheduleEntryViewLifecycleEnum IN_PROGRESS = _$scheduleEntryViewLifecycleEnum_IN_PROGRESS;
  @BuiltValueEnumConst(wireName: r'FINISHED')
  static const ScheduleEntryViewLifecycleEnum FINISHED = _$scheduleEntryViewLifecycleEnum_FINISHED;

  static Serializer<ScheduleEntryViewLifecycleEnum> get serializer => _$scheduleEntryViewLifecycleEnumSerializer;

  const ScheduleEntryViewLifecycleEnum._(String name): super(name);

  static BuiltSet<ScheduleEntryViewLifecycleEnum> get values => _$scheduleEntryViewLifecycleEnumValues;
  static ScheduleEntryViewLifecycleEnum valueOf(String name) => _$scheduleEntryViewLifecycleEnumValueOf(name);
}










