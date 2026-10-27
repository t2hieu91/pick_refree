//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:pickle_referee_api/src/model/bracket_slot.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'bracket_match_draft.g.dart';

/// BracketMatchDraft
///
/// Properties:
/// * [matchId] 
/// * [roundKey] 
/// * [slotA] 
/// * [slotB] 
@BuiltValue()
abstract class BracketMatchDraft implements Built<BracketMatchDraft, BracketMatchDraftBuilder> {
  @BuiltValueField(wireName: r'match_id')
  String get matchId;

  @BuiltValueField(wireName: r'round_key')
  String get roundKey;

  @BuiltValueField(wireName: r'slot_a')
  BracketSlot get slotA;

  @BuiltValueField(wireName: r'slot_b')
  BracketSlot get slotB;

  BracketMatchDraft._();

  factory BracketMatchDraft([void updates(BracketMatchDraftBuilder b)]) = _$BracketMatchDraft;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BracketMatchDraftBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BracketMatchDraft> get serializer => _$BracketMatchDraftSerializer();
}

class _$BracketMatchDraftSerializer implements PrimitiveSerializer<BracketMatchDraft> {
  @override
  final Iterable<Type> types = const [BracketMatchDraft, _$BracketMatchDraft];

  @override
  final String wireName = r'BracketMatchDraft';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BracketMatchDraft object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'match_id';
    yield serializers.serialize(
      object.matchId,
      specifiedType: const FullType(String),
    );
    yield r'round_key';
    yield serializers.serialize(
      object.roundKey,
      specifiedType: const FullType(String),
    );
    yield r'slot_a';
    yield serializers.serialize(
      object.slotA,
      specifiedType: const FullType(BracketSlot),
    );
    yield r'slot_b';
    yield serializers.serialize(
      object.slotB,
      specifiedType: const FullType(BracketSlot),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    BracketMatchDraft object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BracketMatchDraftBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'match_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.matchId = valueDes;
          break;
        case r'round_key':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.roundKey = valueDes;
          break;
        case r'slot_a':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BracketSlot),
          ) as BracketSlot;
          result.slotA.replace(valueDes);
          break;
        case r'slot_b':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BracketSlot),
          ) as BracketSlot;
          result.slotB.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BracketMatchDraft deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BracketMatchDraftBuilder();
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






