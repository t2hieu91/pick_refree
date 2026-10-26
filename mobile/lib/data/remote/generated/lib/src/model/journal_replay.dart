//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:pickle_referee_api/src/model/journal_envelope.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'journal_replay.g.dart';

/// JournalReplay
///
/// Properties:
/// * [caughtUpCursor] 
/// * [events] 
/// * [observedAt] 
/// * [recoveryGeneration] 
/// * [streamId] 
/// * [tournamentId] 
@BuiltValue()
abstract class JournalReplay implements Built<JournalReplay, JournalReplayBuilder> {
  @BuiltValueField(wireName: r'caught_up_cursor')
  int get caughtUpCursor;

  @BuiltValueField(wireName: r'events')
  BuiltList<JournalEnvelope> get events;

  @BuiltValueField(wireName: r'observed_at')
  DateTime get observedAt;

  @BuiltValueField(wireName: r'recovery_generation')
  String get recoveryGeneration;

  @BuiltValueField(wireName: r'stream_id')
  String get streamId;

  @BuiltValueField(wireName: r'tournament_id')
  String get tournamentId;

  JournalReplay._();

  factory JournalReplay([void updates(JournalReplayBuilder b)]) = _$JournalReplay;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(JournalReplayBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<JournalReplay> get serializer => _$JournalReplaySerializer();
}

class _$JournalReplaySerializer implements PrimitiveSerializer<JournalReplay> {
  @override
  final Iterable<Type> types = const [JournalReplay, _$JournalReplay];

  @override
  final String wireName = r'JournalReplay';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    JournalReplay object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'caught_up_cursor';
    yield serializers.serialize(
      object.caughtUpCursor,
      specifiedType: const FullType(int),
    );
    yield r'events';
    yield serializers.serialize(
      object.events,
      specifiedType: const FullType(BuiltList, [FullType(JournalEnvelope)]),
    );
    yield r'observed_at';
    yield serializers.serialize(
      object.observedAt,
      specifiedType: const FullType(DateTime),
    );
    yield r'recovery_generation';
    yield serializers.serialize(
      object.recoveryGeneration,
      specifiedType: const FullType(String),
    );
    yield r'stream_id';
    yield serializers.serialize(
      object.streamId,
      specifiedType: const FullType(String),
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
    JournalReplay object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required JournalReplayBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'caught_up_cursor':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.caughtUpCursor = valueDes;
          break;
        case r'events':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(JournalEnvelope)]),
          ) as BuiltList<JournalEnvelope>;
          result.events.replace(valueDes);
          break;
        case r'observed_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.observedAt = valueDes;
          break;
        case r'recovery_generation':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.recoveryGeneration = valueDes;
          break;
        case r'stream_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.streamId = valueDes;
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
  JournalReplay deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = JournalReplayBuilder();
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








