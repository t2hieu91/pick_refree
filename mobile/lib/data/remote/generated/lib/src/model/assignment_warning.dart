//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'assignment_warning.g.dart';

/// AssignmentWarning
///
/// Properties:
/// * [code] 
/// * [relatedMatchIds] 
@BuiltValue()
abstract class AssignmentWarning implements Built<AssignmentWarning, AssignmentWarningBuilder> {
  @BuiltValueField(wireName: r'code')
  AssignmentWarningCodeEnum get code;
  // enum codeEnum {  SCHEDULE_WINDOW_UNKNOWN,  CONTACT_STATUS_UNKNOWN,  AWAITING_ACCEPTANCE,  OTHER_OUTSTANDING_ASSIGNMENTS,  ACTIVE_OTHER_MATCH,  };

  @BuiltValueField(wireName: r'related_match_ids')
  BuiltList<String> get relatedMatchIds;

  AssignmentWarning._();

  factory AssignmentWarning([void updates(AssignmentWarningBuilder b)]) = _$AssignmentWarning;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AssignmentWarningBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AssignmentWarning> get serializer => _$AssignmentWarningSerializer();
}

class _$AssignmentWarningSerializer implements PrimitiveSerializer<AssignmentWarning> {
  @override
  final Iterable<Type> types = const [AssignmentWarning, _$AssignmentWarning];

  @override
  final String wireName = r'AssignmentWarning';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AssignmentWarning object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'code';
    yield serializers.serialize(
      object.code,
      specifiedType: const FullType(AssignmentWarningCodeEnum),
    );
    yield r'related_match_ids';
    yield serializers.serialize(
      object.relatedMatchIds,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    AssignmentWarning object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AssignmentWarningBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(AssignmentWarningCodeEnum),
          ) as AssignmentWarningCodeEnum;
          result.code = valueDes;
          break;
        case r'related_match_ids':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.relatedMatchIds.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AssignmentWarning deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AssignmentWarningBuilder();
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



class AssignmentWarningCodeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'SCHEDULE_WINDOW_UNKNOWN')
  static const AssignmentWarningCodeEnum SCHEDULE_WINDOW_UNKNOWN = _$assignmentWarningCodeEnum_SCHEDULE_WINDOW_UNKNOWN;
  @BuiltValueEnumConst(wireName: r'CONTACT_STATUS_UNKNOWN')
  static const AssignmentWarningCodeEnum CONTACT_STATUS_UNKNOWN = _$assignmentWarningCodeEnum_CONTACT_STATUS_UNKNOWN;
  @BuiltValueEnumConst(wireName: r'AWAITING_ACCEPTANCE')
  static const AssignmentWarningCodeEnum AWAITING_ACCEPTANCE = _$assignmentWarningCodeEnum_AWAITING_ACCEPTANCE;
  @BuiltValueEnumConst(wireName: r'OTHER_OUTSTANDING_ASSIGNMENTS')
  static const AssignmentWarningCodeEnum OTHER_OUTSTANDING_ASSIGNMENTS = _$assignmentWarningCodeEnum_OTHER_OUTSTANDING_ASSIGNMENTS;
  @BuiltValueEnumConst(wireName: r'ACTIVE_OTHER_MATCH')
  static const AssignmentWarningCodeEnum ACTIVE_OTHER_MATCH = _$assignmentWarningCodeEnum_ACTIVE_OTHER_MATCH;

  static Serializer<AssignmentWarningCodeEnum> get serializer => _$assignmentWarningCodeEnumSerializer;

  const AssignmentWarningCodeEnum._(String name): super(name);

  static BuiltSet<AssignmentWarningCodeEnum> get values => _$assignmentWarningCodeEnumValues;
  static AssignmentWarningCodeEnum valueOf(String name) => _$assignmentWarningCodeEnumValueOf(name);
}


