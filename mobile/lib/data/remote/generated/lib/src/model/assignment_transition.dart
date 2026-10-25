//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'assignment_transition.g.dart';

/// AssignmentTransition
///
/// Properties:
/// * [commandId] 
/// * [expectedRevision] 
/// * [reason] 
/// * [status] 
@BuiltValue()
abstract class AssignmentTransition implements Built<AssignmentTransition, AssignmentTransitionBuilder> {
  @BuiltValueField(wireName: r'command_id')
  String get commandId;

  @BuiltValueField(wireName: r'expected_revision')
  int get expectedRevision;

  @BuiltValueField(wireName: r'reason')
  String get reason;

  @BuiltValueField(wireName: r'status')
  AssignmentTransitionStatusEnum get status;
  // enum statusEnum {  WAITING,  ACCEPTED,  IN_PROGRESS,  COMPLETED,  CANCELLED,  };

  AssignmentTransition._();

  factory AssignmentTransition([void updates(AssignmentTransitionBuilder b)]) = _$AssignmentTransition;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AssignmentTransitionBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AssignmentTransition> get serializer => _$AssignmentTransitionSerializer();
}

class _$AssignmentTransitionSerializer implements PrimitiveSerializer<AssignmentTransition> {
  @override
  final Iterable<Type> types = const [AssignmentTransition, _$AssignmentTransition];

  @override
  final String wireName = r'AssignmentTransition';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AssignmentTransition object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'command_id';
    yield serializers.serialize(
      object.commandId,
      specifiedType: const FullType(String),
    );
    yield r'expected_revision';
    yield serializers.serialize(
      object.expectedRevision,
      specifiedType: const FullType(int),
    );
    yield r'reason';
    yield serializers.serialize(
      object.reason,
      specifiedType: const FullType(String),
    );
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(AssignmentTransitionStatusEnum),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    AssignmentTransition object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AssignmentTransitionBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'command_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.commandId = valueDes;
          break;
        case r'expected_revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.expectedRevision = valueDes;
          break;
        case r'reason':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.reason = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(AssignmentTransitionStatusEnum),
          ) as AssignmentTransitionStatusEnum;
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
  AssignmentTransition deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AssignmentTransitionBuilder();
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






class AssignmentTransitionStatusEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'WAITING')
  static const AssignmentTransitionStatusEnum WAITING = _$assignmentTransitionStatusEnum_WAITING;
  @BuiltValueEnumConst(wireName: r'ACCEPTED')
  static const AssignmentTransitionStatusEnum ACCEPTED = _$assignmentTransitionStatusEnum_ACCEPTED;
  @BuiltValueEnumConst(wireName: r'IN_PROGRESS')
  static const AssignmentTransitionStatusEnum IN_PROGRESS = _$assignmentTransitionStatusEnum_IN_PROGRESS;
  @BuiltValueEnumConst(wireName: r'COMPLETED')
  static const AssignmentTransitionStatusEnum COMPLETED = _$assignmentTransitionStatusEnum_COMPLETED;
  @BuiltValueEnumConst(wireName: r'CANCELLED')
  static const AssignmentTransitionStatusEnum CANCELLED = _$assignmentTransitionStatusEnum_CANCELLED;

  static Serializer<AssignmentTransitionStatusEnum> get serializer => _$assignmentTransitionStatusEnumSerializer;

  const AssignmentTransitionStatusEnum._(String name): super(name);

  static BuiltSet<AssignmentTransitionStatusEnum> get values => _$assignmentTransitionStatusEnumValues;
  static AssignmentTransitionStatusEnum valueOf(String name) => _$assignmentTransitionStatusEnumValueOf(name);
}

