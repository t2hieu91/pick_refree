//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'match_history.g.dart';

/// MatchHistory
///
/// Properties:
/// * [events] 
/// * [headEventSeq] 
/// * [matchId] 
/// * [matchRevision] 
/// * [recoveryGeneration] 
/// * [snapshotCursor] 
/// * [streamId] 
@BuiltValue()
abstract class MatchHistory implements Built<MatchHistory, MatchHistoryBuilder> {
  @BuiltValueField(wireName: r'events')
  BuiltList<BuiltMap<String, JsonObject?>> get events;

  @BuiltValueField(wireName: r'head_event_seq')
  int get headEventSeq;

  @BuiltValueField(wireName: r'match_id')
  String get matchId;

  @BuiltValueField(wireName: r'match_revision')
  int get matchRevision;

  @BuiltValueField(wireName: r'recovery_generation')
  String get recoveryGeneration;

  @BuiltValueField(wireName: r'snapshot_cursor')
  int get snapshotCursor;

  @BuiltValueField(wireName: r'stream_id')
  String get streamId;

  MatchHistory._();

  factory MatchHistory([void updates(MatchHistoryBuilder b)]) = _$MatchHistory;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(MatchHistoryBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<MatchHistory> get serializer => _$MatchHistorySerializer();
}

class _$MatchHistorySerializer implements PrimitiveSerializer<MatchHistory> {
  @override
  final Iterable<Type> types = const [MatchHistory, _$MatchHistory];

  @override
  final String wireName = r'MatchHistory';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    MatchHistory object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'events';
    yield serializers.serialize(
      object.events,
      specifiedType: const FullType(BuiltList, [FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)])]),
    );
    yield r'head_event_seq';
    yield serializers.serialize(
      object.headEventSeq,
      specifiedType: const FullType(int),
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
    yield r'recovery_generation';
    yield serializers.serialize(
      object.recoveryGeneration,
      specifiedType: const FullType(String),
    );
    yield r'snapshot_cursor';
    yield serializers.serialize(
      object.snapshotCursor,
      specifiedType: const FullType(int),
    );
    yield r'stream_id';
    yield serializers.serialize(
      object.streamId,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    MatchHistory object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required MatchHistoryBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'events':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)])]),
          ) as BuiltList<BuiltMap<String, JsonObject?>>;
          result.events.replace(valueDes);
          break;
        case r'head_event_seq':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.headEventSeq = valueDes;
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
        case r'recovery_generation':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.recoveryGeneration = valueDes;
          break;
        case r'snapshot_cursor':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.snapshotCursor = valueDes;
          break;
        case r'stream_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.streamId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  MatchHistory deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = MatchHistoryBuilder();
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









