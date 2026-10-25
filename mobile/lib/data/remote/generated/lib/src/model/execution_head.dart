//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'execution_head.g.dart';

/// ExecutionHead
///
/// Properties:
/// * [eventSeq] 
/// * [matchId] 
/// * [matchRevision] 
/// * [recoveryGeneration] 
/// * [writerEpoch] 
@BuiltValue()
abstract class ExecutionHead implements Built<ExecutionHead, ExecutionHeadBuilder> {
  @BuiltValueField(wireName: r'event_seq')
  int get eventSeq;

  @BuiltValueField(wireName: r'match_id')
  String get matchId;

  @BuiltValueField(wireName: r'match_revision')
  int get matchRevision;

  @BuiltValueField(wireName: r'recovery_generation')
  String get recoveryGeneration;

  @BuiltValueField(wireName: r'writer_epoch')
  int get writerEpoch;

  ExecutionHead._();

  factory ExecutionHead([void updates(ExecutionHeadBuilder b)]) = _$ExecutionHead;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ExecutionHeadBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ExecutionHead> get serializer => _$ExecutionHeadSerializer();
}

class _$ExecutionHeadSerializer implements PrimitiveSerializer<ExecutionHead> {
  @override
  final Iterable<Type> types = const [ExecutionHead, _$ExecutionHead];

  @override
  final String wireName = r'ExecutionHead';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ExecutionHead object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'event_seq';
    yield serializers.serialize(
      object.eventSeq,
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
    yield r'writer_epoch';
    yield serializers.serialize(
      object.writerEpoch,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ExecutionHead object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ExecutionHeadBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'event_seq':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.eventSeq = valueDes;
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
        case r'writer_epoch':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.writerEpoch = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ExecutionHead deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ExecutionHeadBuilder();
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







