//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'recovery_details.g.dart';

/// RecoveryDetails
///
/// Properties:
/// * [currentGeneration] 
/// * [kind] 
@BuiltValue()
abstract class RecoveryDetails implements Built<RecoveryDetails, RecoveryDetailsBuilder> {
  @BuiltValueField(wireName: r'current_generation')
  String get currentGeneration;

  @BuiltValueField(wireName: r'kind')
  RecoveryDetailsKindEnum get kind;
  // enum kindEnum {  RECOVERY,  };

  RecoveryDetails._();

  factory RecoveryDetails([void updates(RecoveryDetailsBuilder b)]) = _$RecoveryDetails;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RecoveryDetailsBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RecoveryDetails> get serializer => _$RecoveryDetailsSerializer();
}

class _$RecoveryDetailsSerializer implements PrimitiveSerializer<RecoveryDetails> {
  @override
  final Iterable<Type> types = const [RecoveryDetails, _$RecoveryDetails];

  @override
  final String wireName = r'RecoveryDetails';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RecoveryDetails object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'current_generation';
    yield serializers.serialize(
      object.currentGeneration,
      specifiedType: const FullType(String),
    );
    yield r'kind';
    yield serializers.serialize(
      object.kind,
      specifiedType: const FullType(RecoveryDetailsKindEnum),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    RecoveryDetails object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RecoveryDetailsBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'current_generation':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.currentGeneration = valueDes;
          break;
        case r'kind':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(RecoveryDetailsKindEnum),
          ) as RecoveryDetailsKindEnum;
          result.kind = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RecoveryDetails deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RecoveryDetailsBuilder();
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




class RecoveryDetailsKindEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'RECOVERY')
  static const RecoveryDetailsKindEnum RECOVERY = _$recoveryDetailsKindEnum_RECOVERY;

  static Serializer<RecoveryDetailsKindEnum> get serializer => _$recoveryDetailsKindEnumSerializer;

  const RecoveryDetailsKindEnum._(String name): super(name);

  static BuiltSet<RecoveryDetailsKindEnum> get values => _$recoveryDetailsKindEnumValues;
  static RecoveryDetailsKindEnum valueOf(String name) => _$recoveryDetailsKindEnumValueOf(name);
}

