//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'accepted_receipt.g.dart';

/// AcceptedReceipt
///
/// Properties:
/// * [acceptedAt] 
/// * [acceptedMatchRevision] 
/// * [acceptedRecoveryGeneration] 
/// * [eventId] 
/// * [eventSeq] 
/// * [fingerprint] 
/// * [matchId] 
/// * [writerEpochAtAcceptance] 
@BuiltValue()
abstract class AcceptedReceipt implements Built<AcceptedReceipt, AcceptedReceiptBuilder> {
  @BuiltValueField(wireName: r'accepted_at')
  DateTime get acceptedAt;

  @BuiltValueField(wireName: r'accepted_match_revision')
  int get acceptedMatchRevision;

  @BuiltValueField(wireName: r'accepted_recovery_generation')
  String get acceptedRecoveryGeneration;

  @BuiltValueField(wireName: r'event_id')
  String get eventId;

  @BuiltValueField(wireName: r'event_seq')
  int get eventSeq;

  @BuiltValueField(wireName: r'fingerprint')
  String get fingerprint;

  @BuiltValueField(wireName: r'match_id')
  String get matchId;

  @BuiltValueField(wireName: r'writer_epoch_at_acceptance')
  int get writerEpochAtAcceptance;

  AcceptedReceipt._();

  factory AcceptedReceipt([void updates(AcceptedReceiptBuilder b)]) = _$AcceptedReceipt;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AcceptedReceiptBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AcceptedReceipt> get serializer => _$AcceptedReceiptSerializer();
}

class _$AcceptedReceiptSerializer implements PrimitiveSerializer<AcceptedReceipt> {
  @override
  final Iterable<Type> types = const [AcceptedReceipt, _$AcceptedReceipt];

  @override
  final String wireName = r'AcceptedReceipt';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AcceptedReceipt object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'accepted_at';
    yield serializers.serialize(
      object.acceptedAt,
      specifiedType: const FullType(DateTime),
    );
    yield r'accepted_match_revision';
    yield serializers.serialize(
      object.acceptedMatchRevision,
      specifiedType: const FullType(int),
    );
    yield r'accepted_recovery_generation';
    yield serializers.serialize(
      object.acceptedRecoveryGeneration,
      specifiedType: const FullType(String),
    );
    yield r'event_id';
    yield serializers.serialize(
      object.eventId,
      specifiedType: const FullType(String),
    );
    yield r'event_seq';
    yield serializers.serialize(
      object.eventSeq,
      specifiedType: const FullType(int),
    );
    yield r'fingerprint';
    yield serializers.serialize(
      object.fingerprint,
      specifiedType: const FullType(String),
    );
    yield r'match_id';
    yield serializers.serialize(
      object.matchId,
      specifiedType: const FullType(String),
    );
    yield r'writer_epoch_at_acceptance';
    yield serializers.serialize(
      object.writerEpochAtAcceptance,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    AcceptedReceipt object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AcceptedReceiptBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'accepted_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.acceptedAt = valueDes;
          break;
        case r'accepted_match_revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.acceptedMatchRevision = valueDes;
          break;
        case r'accepted_recovery_generation':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.acceptedRecoveryGeneration = valueDes;
          break;
        case r'event_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.eventId = valueDes;
          break;
        case r'event_seq':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.eventSeq = valueDes;
          break;
        case r'fingerprint':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.fingerprint = valueDes;
          break;
        case r'match_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.matchId = valueDes;
          break;
        case r'writer_epoch_at_acceptance':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.writerEpochAtAcceptance = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AcceptedReceipt deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AcceptedReceiptBuilder();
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










