//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'transition_details.g.dart';

/// TransitionDetails
///
/// Properties:
/// * [eventType] 
/// * [kind] 
/// * [reasonCode] 
@BuiltValue()
abstract class TransitionDetails implements Built<TransitionDetails, TransitionDetailsBuilder> {
  @BuiltValueField(wireName: r'event_type')
  String get eventType;

  @BuiltValueField(wireName: r'kind')
  TransitionDetailsKindEnum get kind;
  // enum kindEnum {  TRANSITION,  };

  @BuiltValueField(wireName: r'reason_code')
  String get reasonCode;

  TransitionDetails._();

  factory TransitionDetails([void updates(TransitionDetailsBuilder b)]) = _$TransitionDetails;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TransitionDetailsBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TransitionDetails> get serializer => _$TransitionDetailsSerializer();
}

class _$TransitionDetailsSerializer implements PrimitiveSerializer<TransitionDetails> {
  @override
  final Iterable<Type> types = const [TransitionDetails, _$TransitionDetails];

  @override
  final String wireName = r'TransitionDetails';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TransitionDetails object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'event_type';
    yield serializers.serialize(
      object.eventType,
      specifiedType: const FullType(String),
    );
    yield r'kind';
    yield serializers.serialize(
      object.kind,
      specifiedType: const FullType(TransitionDetailsKindEnum),
    );
    yield r'reason_code';
    yield serializers.serialize(
      object.reasonCode,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    TransitionDetails object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TransitionDetailsBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'event_type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.eventType = valueDes;
          break;
        case r'kind':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(TransitionDetailsKindEnum),
          ) as TransitionDetailsKindEnum;
          result.kind = valueDes;
          break;
        case r'reason_code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.reasonCode = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TransitionDetails deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TransitionDetailsBuilder();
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




class TransitionDetailsKindEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'TRANSITION')
  static const TransitionDetailsKindEnum TRANSITION = _$transitionDetailsKindEnum_TRANSITION;

  static Serializer<TransitionDetailsKindEnum> get serializer => _$transitionDetailsKindEnumSerializer;

  const TransitionDetailsKindEnum._(String name): super(name);

  static BuiltSet<TransitionDetailsKindEnum> get values => _$transitionDetailsKindEnumValues;
  static TransitionDetailsKindEnum valueOf(String name) => _$transitionDetailsKindEnumValueOf(name);
}


