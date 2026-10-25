//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'sequence_details.g.dart';

/// SequenceDetails
///
/// Properties:
/// * [expectedEventSeq] 
/// * [kind] 
/// * [receivedEventSeq] 
@BuiltValue()
abstract class SequenceDetails implements Built<SequenceDetails, SequenceDetailsBuilder> {
  @BuiltValueField(wireName: r'expected_event_seq')
  int get expectedEventSeq;

  @BuiltValueField(wireName: r'kind')
  SequenceDetailsKindEnum get kind;
  // enum kindEnum {  SEQUENCE,  };

  @BuiltValueField(wireName: r'received_event_seq')
  int get receivedEventSeq;

  SequenceDetails._();

  factory SequenceDetails([void updates(SequenceDetailsBuilder b)]) = _$SequenceDetails;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SequenceDetailsBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SequenceDetails> get serializer => _$SequenceDetailsSerializer();
}

class _$SequenceDetailsSerializer implements PrimitiveSerializer<SequenceDetails> {
  @override
  final Iterable<Type> types = const [SequenceDetails, _$SequenceDetails];

  @override
  final String wireName = r'SequenceDetails';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SequenceDetails object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'expected_event_seq';
    yield serializers.serialize(
      object.expectedEventSeq,
      specifiedType: const FullType(int),
    );
    yield r'kind';
    yield serializers.serialize(
      object.kind,
      specifiedType: const FullType(SequenceDetailsKindEnum),
    );
    yield r'received_event_seq';
    yield serializers.serialize(
      object.receivedEventSeq,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    SequenceDetails object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required SequenceDetailsBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'expected_event_seq':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.expectedEventSeq = valueDes;
          break;
        case r'kind':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(SequenceDetailsKindEnum),
          ) as SequenceDetailsKindEnum;
          result.kind = valueDes;
          break;
        case r'received_event_seq':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.receivedEventSeq = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SequenceDetails deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SequenceDetailsBuilder();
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




class SequenceDetailsKindEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'SEQUENCE')
  static const SequenceDetailsKindEnum SEQUENCE = _$sequenceDetailsKindEnum_SEQUENCE;

  static Serializer<SequenceDetailsKindEnum> get serializer => _$sequenceDetailsKindEnumSerializer;

  const SequenceDetailsKindEnum._(String name): super(name);

  static BuiltSet<SequenceDetailsKindEnum> get values => _$sequenceDetailsKindEnumValues;
  static SequenceDetailsKindEnum valueOf(String name) => _$sequenceDetailsKindEnumValueOf(name);
}


