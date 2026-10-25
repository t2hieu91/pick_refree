//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'assignment_history_view.g.dart';

/// AssignmentHistoryView
///
/// Properties:
/// * [actorId] 
/// * [assignmentId] 
/// * [id] 
/// * [reason] 
/// * [recordedAt] 
/// * [rowRevision] 
/// * [status] 
@BuiltValue()
abstract class AssignmentHistoryView implements Built<AssignmentHistoryView, AssignmentHistoryViewBuilder> {
  @BuiltValueField(wireName: r'actor_id')
  String get actorId;

  @BuiltValueField(wireName: r'assignment_id')
  String get assignmentId;

  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'reason')
  String get reason;

  @BuiltValueField(wireName: r'recorded_at')
  DateTime get recordedAt;

  @BuiltValueField(wireName: r'row_revision')
  int get rowRevision;

  @BuiltValueField(wireName: r'status')
  AssignmentHistoryViewStatusEnum get status;
  // enum statusEnum {  WAITING,  ACCEPTED,  IN_PROGRESS,  COMPLETED,  CANCELLED,  };

  AssignmentHistoryView._();

  factory AssignmentHistoryView([void updates(AssignmentHistoryViewBuilder b)]) = _$AssignmentHistoryView;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AssignmentHistoryViewBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AssignmentHistoryView> get serializer => _$AssignmentHistoryViewSerializer();
}

class _$AssignmentHistoryViewSerializer implements PrimitiveSerializer<AssignmentHistoryView> {
  @override
  final Iterable<Type> types = const [AssignmentHistoryView, _$AssignmentHistoryView];

  @override
  final String wireName = r'AssignmentHistoryView';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AssignmentHistoryView object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'actor_id';
    yield serializers.serialize(
      object.actorId,
      specifiedType: const FullType(String),
    );
    yield r'assignment_id';
    yield serializers.serialize(
      object.assignmentId,
      specifiedType: const FullType(String),
    );
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'reason';
    yield serializers.serialize(
      object.reason,
      specifiedType: const FullType(String),
    );
    yield r'recorded_at';
    yield serializers.serialize(
      object.recordedAt,
      specifiedType: const FullType(DateTime),
    );
    yield r'row_revision';
    yield serializers.serialize(
      object.rowRevision,
      specifiedType: const FullType(int),
    );
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(AssignmentHistoryViewStatusEnum),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    AssignmentHistoryView object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AssignmentHistoryViewBuilder result,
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
        case r'assignment_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.assignmentId = valueDes;
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'reason':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.reason = valueDes;
          break;
        case r'recorded_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.recordedAt = valueDes;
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
            specifiedType: const FullType(AssignmentHistoryViewStatusEnum),
          ) as AssignmentHistoryViewStatusEnum;
          result.status = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AssignmentHistoryView deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AssignmentHistoryViewBuilder();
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









class AssignmentHistoryViewStatusEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'WAITING')
  static const AssignmentHistoryViewStatusEnum WAITING = _$assignmentHistoryViewStatusEnum_WAITING;
  @BuiltValueEnumConst(wireName: r'ACCEPTED')
  static const AssignmentHistoryViewStatusEnum ACCEPTED = _$assignmentHistoryViewStatusEnum_ACCEPTED;
  @BuiltValueEnumConst(wireName: r'IN_PROGRESS')
  static const AssignmentHistoryViewStatusEnum IN_PROGRESS = _$assignmentHistoryViewStatusEnum_IN_PROGRESS;
  @BuiltValueEnumConst(wireName: r'COMPLETED')
  static const AssignmentHistoryViewStatusEnum COMPLETED = _$assignmentHistoryViewStatusEnum_COMPLETED;
  @BuiltValueEnumConst(wireName: r'CANCELLED')
  static const AssignmentHistoryViewStatusEnum CANCELLED = _$assignmentHistoryViewStatusEnum_CANCELLED;

  static Serializer<AssignmentHistoryViewStatusEnum> get serializer => _$assignmentHistoryViewStatusEnumSerializer;

  const AssignmentHistoryViewStatusEnum._(String name): super(name);

  static BuiltSet<AssignmentHistoryViewStatusEnum> get values => _$assignmentHistoryViewStatusEnumValues;
  static AssignmentHistoryViewStatusEnum valueOf(String name) => _$assignmentHistoryViewStatusEnumValueOf(name);
}

