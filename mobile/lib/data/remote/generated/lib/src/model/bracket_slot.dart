//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:pickle_referee_api/src/model/model_source.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'bracket_slot.g.dart';

/// BracketSlot
///
/// Properties:
/// * [slotId] 
/// * [source_] 
@BuiltValue()
abstract class BracketSlot implements Built<BracketSlot, BracketSlotBuilder> {
  @BuiltValueField(wireName: r'slot_id')
  String get slotId;

  @BuiltValueField(wireName: r'source')
  ModelSource get source_;

  BracketSlot._();

  factory BracketSlot([void updates(BracketSlotBuilder b)]) = _$BracketSlot;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BracketSlotBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BracketSlot> get serializer => _$BracketSlotSerializer();
}

class _$BracketSlotSerializer implements PrimitiveSerializer<BracketSlot> {
  @override
  final Iterable<Type> types = const [BracketSlot, _$BracketSlot];

  @override
  final String wireName = r'BracketSlot';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BracketSlot object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'slot_id';
    yield serializers.serialize(
      object.slotId,
      specifiedType: const FullType(String),
    );
    yield r'source';
    yield serializers.serialize(
      object.source_,
      specifiedType: const FullType(ModelSource),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    BracketSlot object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BracketSlotBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'slot_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.slotId = valueDes;
          break;
        case r'source':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ModelSource),
          ) as ModelSource;
          result.source_.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BracketSlot deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BracketSlotBuilder();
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




