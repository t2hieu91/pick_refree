//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'schedule_apply_command.g.dart';

/// ScheduleApplyCommand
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
/// * [sourceFingerprint] 
@BuiltValue()
abstract class ScheduleApplyCommand implements Built<ScheduleApplyCommand, ScheduleApplyCommandBuilder> {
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

  @BuiltValueField(wireName: r'source_fingerprint')
  String get sourceFingerprint;

  ScheduleApplyCommand._();

  factory ScheduleApplyCommand([void updates(ScheduleApplyCommandBuilder b)]) = _$ScheduleApplyCommand;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ScheduleApplyCommandBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ScheduleApplyCommand> get serializer => _$ScheduleApplyCommandSerializer();
}

class _$ScheduleApplyCommandSerializer implements PrimitiveSerializer<ScheduleApplyCommand> {
  @override
  final Iterable<Type> types = const [ScheduleApplyCommand, _$ScheduleApplyCommand];

  @override
  final String wireName = r'ScheduleApplyCommand';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ScheduleApplyCommand object, {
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
    yield r'source_fingerprint';
    yield serializers.serialize(
      object.sourceFingerprint,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ScheduleApplyCommand object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ScheduleApplyCommandBuilder result,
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
        case r'source_fingerprint':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.sourceFingerprint = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ScheduleApplyCommand deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ScheduleApplyCommandBuilder();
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











