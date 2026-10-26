//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:pickle_referee_api/src/model/journal_change.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'journal_envelope.g.dart';

/// JournalEnvelope
///
/// Properties:
/// * [changes] 
/// * [cursor] 
/// * [streamId] 
@BuiltValue()
abstract class JournalEnvelope implements Built<JournalEnvelope, JournalEnvelopeBuilder> {
  @BuiltValueField(wireName: r'changes')
  BuiltList<JournalChange> get changes;

  @BuiltValueField(wireName: r'cursor')
  int get cursor;

  @BuiltValueField(wireName: r'stream_id')
  String get streamId;

  JournalEnvelope._();

  factory JournalEnvelope([void updates(JournalEnvelopeBuilder b)]) = _$JournalEnvelope;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(JournalEnvelopeBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<JournalEnvelope> get serializer => _$JournalEnvelopeSerializer();
}

class _$JournalEnvelopeSerializer implements PrimitiveSerializer<JournalEnvelope> {
  @override
  final Iterable<Type> types = const [JournalEnvelope, _$JournalEnvelope];

  @override
  final String wireName = r'JournalEnvelope';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    JournalEnvelope object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'changes';
    yield serializers.serialize(
      object.changes,
      specifiedType: const FullType(BuiltList, [FullType(JournalChange)]),
    );
    yield r'cursor';
    yield serializers.serialize(
      object.cursor,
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
    JournalEnvelope object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required JournalEnvelopeBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'changes':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(JournalChange)]),
          ) as BuiltList<JournalChange>;
          result.changes.replace(valueDes);
          break;
        case r'cursor':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.cursor = valueDes;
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
  JournalEnvelope deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = JournalEnvelopeBuilder();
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





