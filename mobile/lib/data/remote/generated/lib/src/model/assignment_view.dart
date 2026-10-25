//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:pickle_referee_api/src/model/assignment_warning.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'assignment_view.g.dart';

/// AssignmentView
///
/// Properties:
/// * [createdAt] 
/// * [divisionId] 
/// * [id] 
/// * [matchId] 
/// * [plannedCourtId] 
/// * [refereeId] 
/// * [rowRevision] 
/// * [status] 
/// * [tournamentId] 
/// * [updatedAt] 
/// * [warnings] 
@BuiltValue()
abstract class AssignmentView implements Built<AssignmentView, AssignmentViewBuilder> {
  @BuiltValueField(wireName: r'created_at')
  DateTime get createdAt;

  @BuiltValueField(wireName: r'division_id')
  String get divisionId;

  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'match_id')
  String get matchId;

  @BuiltValueField(wireName: r'planned_court_id')
  String? get plannedCourtId;

  @BuiltValueField(wireName: r'referee_id')
  String get refereeId;

  @BuiltValueField(wireName: r'row_revision')
  int get rowRevision;

  @BuiltValueField(wireName: r'status')
  AssignmentViewStatusEnum get status;
  // enum statusEnum {  WAITING,  ACCEPTED,  IN_PROGRESS,  COMPLETED,  CANCELLED,  };

  @BuiltValueField(wireName: r'tournament_id')
  String get tournamentId;

  @BuiltValueField(wireName: r'updated_at')
  DateTime get updatedAt;

  @BuiltValueField(wireName: r'warnings')
  BuiltList<AssignmentWarning> get warnings;

  AssignmentView._();

  factory AssignmentView([void updates(AssignmentViewBuilder b)]) = _$AssignmentView;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AssignmentViewBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AssignmentView> get serializer => _$AssignmentViewSerializer();
}

class _$AssignmentViewSerializer implements PrimitiveSerializer<AssignmentView> {
  @override
  final Iterable<Type> types = const [AssignmentView, _$AssignmentView];

  @override
  final String wireName = r'AssignmentView';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AssignmentView object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'created_at';
    yield serializers.serialize(
      object.createdAt,
      specifiedType: const FullType(DateTime),
    );
    yield r'division_id';
    yield serializers.serialize(
      object.divisionId,
      specifiedType: const FullType(String),
    );
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'match_id';
    yield serializers.serialize(
      object.matchId,
      specifiedType: const FullType(String),
    );
    yield r'planned_court_id';
    yield object.plannedCourtId == null ? null : serializers.serialize(
      object.plannedCourtId,
      specifiedType: const FullType.nullable(String),
    );
    yield r'referee_id';
    yield serializers.serialize(
      object.refereeId,
      specifiedType: const FullType(String),
    );
    yield r'row_revision';
    yield serializers.serialize(
      object.rowRevision,
      specifiedType: const FullType(int),
    );
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(AssignmentViewStatusEnum),
    );
    yield r'tournament_id';
    yield serializers.serialize(
      object.tournamentId,
      specifiedType: const FullType(String),
    );
    yield r'updated_at';
    yield serializers.serialize(
      object.updatedAt,
      specifiedType: const FullType(DateTime),
    );
    yield r'warnings';
    yield serializers.serialize(
      object.warnings,
      specifiedType: const FullType(BuiltList, [FullType(AssignmentWarning)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    AssignmentView object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AssignmentViewBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'created_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.createdAt = valueDes;
          break;
        case r'division_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.divisionId = valueDes;
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'match_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.matchId = valueDes;
          break;
        case r'planned_court_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.plannedCourtId = valueDes;
          break;
        case r'referee_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.refereeId = valueDes;
          break;
        case r'row_revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.rowRevision = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(AssignmentViewStatusEnum),
          ) as AssignmentViewStatusEnum;
          result.status = valueDes;
          break;
        case r'tournament_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.tournamentId = valueDes;
          break;
        case r'updated_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.updatedAt = valueDes;
          break;
        case r'warnings':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(AssignmentWarning)]),
          ) as BuiltList<AssignmentWarning>;
          result.warnings.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AssignmentView deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AssignmentViewBuilder();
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










class AssignmentViewStatusEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'WAITING')
  static const AssignmentViewStatusEnum WAITING = _$assignmentViewStatusEnum_WAITING;
  @BuiltValueEnumConst(wireName: r'ACCEPTED')
  static const AssignmentViewStatusEnum ACCEPTED = _$assignmentViewStatusEnum_ACCEPTED;
  @BuiltValueEnumConst(wireName: r'IN_PROGRESS')
  static const AssignmentViewStatusEnum IN_PROGRESS = _$assignmentViewStatusEnum_IN_PROGRESS;
  @BuiltValueEnumConst(wireName: r'COMPLETED')
  static const AssignmentViewStatusEnum COMPLETED = _$assignmentViewStatusEnum_COMPLETED;
  @BuiltValueEnumConst(wireName: r'CANCELLED')
  static const AssignmentViewStatusEnum CANCELLED = _$assignmentViewStatusEnum_CANCELLED;

  static Serializer<AssignmentViewStatusEnum> get serializer => _$assignmentViewStatusEnumSerializer;

  const AssignmentViewStatusEnum._(String name): super(name);

  static BuiltSet<AssignmentViewStatusEnum> get values => _$assignmentViewStatusEnumValues;
  static AssignmentViewStatusEnum valueOf(String name) => _$assignmentViewStatusEnumValueOf(name);
}




