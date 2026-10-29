//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'schedule_conflict.g.dart';

/// ScheduleConflict
///
/// Properties:
/// * [kind] 
/// * [relatedMatchId] 
/// * [status] 
@BuiltValue()
abstract class ScheduleConflict implements Built<ScheduleConflict, ScheduleConflictBuilder> {
  @BuiltValueField(wireName: r'kind')
  ScheduleConflictKindEnum get kind;
  // enum kindEnum {  COURT,  TEAM,  PLAYER,  REFEREE,  };

  @BuiltValueField(wireName: r'related_match_id')
  String? get relatedMatchId;

  @BuiltValueField(wireName: r'status')
  ScheduleConflictStatusEnum get status;
  // enum statusEnum {  CHECKED_CLEAR,  CONFIRMED_CONFLICT,  POTENTIAL_CONFLICT,  UNKNOWN,  };

  ScheduleConflict._();

  factory ScheduleConflict([void updates(ScheduleConflictBuilder b)]) = _$ScheduleConflict;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ScheduleConflictBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ScheduleConflict> get serializer => _$ScheduleConflictSerializer();
}

class _$ScheduleConflictSerializer implements PrimitiveSerializer<ScheduleConflict> {
  @override
  final Iterable<Type> types = const [ScheduleConflict, _$ScheduleConflict];

  @override
  final String wireName = r'ScheduleConflict';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ScheduleConflict object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'kind';
    yield serializers.serialize(
      object.kind,
      specifiedType: const FullType(ScheduleConflictKindEnum),
    );
    yield r'related_match_id';
    yield object.relatedMatchId == null ? null : serializers.serialize(
      object.relatedMatchId,
      specifiedType: const FullType.nullable(String),
    );
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(ScheduleConflictStatusEnum),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ScheduleConflict object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ScheduleConflictBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'kind':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ScheduleConflictKindEnum),
          ) as ScheduleConflictKindEnum;
          result.kind = valueDes;
          break;
        case r'related_match_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.relatedMatchId = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ScheduleConflictStatusEnum),
          ) as ScheduleConflictStatusEnum;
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
  ScheduleConflict deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ScheduleConflictBuilder();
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



class ScheduleConflictKindEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'COURT')
  static const ScheduleConflictKindEnum COURT = _$scheduleConflictKindEnum_COURT;
  @BuiltValueEnumConst(wireName: r'TEAM')
  static const ScheduleConflictKindEnum TEAM = _$scheduleConflictKindEnum_TEAM;
  @BuiltValueEnumConst(wireName: r'PLAYER')
  static const ScheduleConflictKindEnum PLAYER = _$scheduleConflictKindEnum_PLAYER;
  @BuiltValueEnumConst(wireName: r'REFEREE')
  static const ScheduleConflictKindEnum REFEREE = _$scheduleConflictKindEnum_REFEREE;

  static Serializer<ScheduleConflictKindEnum> get serializer => _$scheduleConflictKindEnumSerializer;

  const ScheduleConflictKindEnum._(String name): super(name);

  static BuiltSet<ScheduleConflictKindEnum> get values => _$scheduleConflictKindEnumValues;
  static ScheduleConflictKindEnum valueOf(String name) => _$scheduleConflictKindEnumValueOf(name);
}



class ScheduleConflictStatusEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'CHECKED_CLEAR')
  static const ScheduleConflictStatusEnum CHECKED_CLEAR = _$scheduleConflictStatusEnum_CHECKED_CLEAR;
  @BuiltValueEnumConst(wireName: r'CONFIRMED_CONFLICT')
  static const ScheduleConflictStatusEnum CONFIRMED_CONFLICT = _$scheduleConflictStatusEnum_CONFIRMED_CONFLICT;
  @BuiltValueEnumConst(wireName: r'POTENTIAL_CONFLICT')
  static const ScheduleConflictStatusEnum POTENTIAL_CONFLICT = _$scheduleConflictStatusEnum_POTENTIAL_CONFLICT;
  @BuiltValueEnumConst(wireName: r'UNKNOWN')
  static const ScheduleConflictStatusEnum UNKNOWN = _$scheduleConflictStatusEnum_UNKNOWN;

  static Serializer<ScheduleConflictStatusEnum> get serializer => _$scheduleConflictStatusEnumSerializer;

  const ScheduleConflictStatusEnum._(String name): super(name);

  static BuiltSet<ScheduleConflictStatusEnum> get values => _$scheduleConflictStatusEnumValues;
  static ScheduleConflictStatusEnum valueOf(String name) => _$scheduleConflictStatusEnumValueOf(name);
}

