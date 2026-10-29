//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'schedule_plan_command.g.dart';

/// SchedulePlanCommand
///
/// Properties:
/// * [commandId] 
/// * [courtId] 
/// * [expectedMatchRevision] 
/// * [expectedRevision] 
/// * [plannedEnd] 
/// * [plannedStart] 
/// * [playingOrder] 
/// * [reason] 
@BuiltValue()
abstract class SchedulePlanCommand implements Built<SchedulePlanCommand, SchedulePlanCommandBuilder> {
  @BuiltValueField(wireName: r'command_id')
  String get commandId;

  @BuiltValueField(wireName: r'court_id')
  String? get courtId;

  @BuiltValueField(wireName: r'expected_match_revision')
  int get expectedMatchRevision;

  @BuiltValueField(wireName: r'expected_revision')
  int get expectedRevision;

  @BuiltValueField(wireName: r'planned_end')
  DateTime? get plannedEnd;

  @BuiltValueField(wireName: r'planned_start')
  DateTime? get plannedStart;

  @BuiltValueField(wireName: r'playing_order')
  int get playingOrder;

  @BuiltValueField(wireName: r'reason')
  String get reason;

  SchedulePlanCommand._();

  factory SchedulePlanCommand([void updates(SchedulePlanCommandBuilder b)]) = _$SchedulePlanCommand;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SchedulePlanCommandBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SchedulePlanCommand> get serializer => _$SchedulePlanCommandSerializer();
}

class _$SchedulePlanCommandSerializer implements PrimitiveSerializer<SchedulePlanCommand> {
  @override
  final Iterable<Type> types = const [SchedulePlanCommand, _$SchedulePlanCommand];

  @override
  final String wireName = r'SchedulePlanCommand';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SchedulePlanCommand object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'command_id';
    yield serializers.serialize(
      object.commandId,
      specifiedType: const FullType(String),
    );
    yield r'court_id';
    yield object.courtId == null ? null : serializers.serialize(
      object.courtId,
      specifiedType: const FullType.nullable(String),
    );
    yield r'expected_match_revision';
    yield serializers.serialize(
      object.expectedMatchRevision,
      specifiedType: const FullType(int),
    );
    yield r'expected_revision';
    yield serializers.serialize(
      object.expectedRevision,
      specifiedType: const FullType(int),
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
    yield r'reason';
    yield serializers.serialize(
      object.reason,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    SchedulePlanCommand object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required SchedulePlanCommandBuilder result,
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
        case r'court_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.courtId = valueDes;
          break;
        case r'expected_match_revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.expectedMatchRevision = valueDes;
          break;
        case r'expected_revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.expectedRevision = valueDes;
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
        case r'reason':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.reason = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SchedulePlanCommand deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SchedulePlanCommandBuilder();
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










