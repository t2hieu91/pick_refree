//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:pickle_referee_api/src/model/bracket_slot_view.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'bracket_match_view.g.dart';

/// BracketMatchView
///
/// Properties:
/// * [executionProtected] 
/// * [lifecycle] 
/// * [managementLocked] 
/// * [matchId] 
/// * [matchRevision] 
/// * [roundKey] 
/// * [slotA] 
/// * [slotB] 
@BuiltValue()
abstract class BracketMatchView implements Built<BracketMatchView, BracketMatchViewBuilder> {
  @BuiltValueField(wireName: r'execution_protected')
  bool? get executionProtected;

  @BuiltValueField(wireName: r'lifecycle')
  BracketMatchViewLifecycleEnum get lifecycle;
  // enum lifecycleEnum {  NOT_STARTED,  IN_PROGRESS,  FINISHED,  };

  @BuiltValueField(wireName: r'management_locked')
  bool? get managementLocked;

  @BuiltValueField(wireName: r'match_id')
  String get matchId;

  @BuiltValueField(wireName: r'match_revision')
  int get matchRevision;

  @BuiltValueField(wireName: r'round_key')
  String get roundKey;

  @BuiltValueField(wireName: r'slot_a')
  BracketSlotView get slotA;

  @BuiltValueField(wireName: r'slot_b')
  BracketSlotView get slotB;

  BracketMatchView._();

  factory BracketMatchView([void updates(BracketMatchViewBuilder b)]) = _$BracketMatchView;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BracketMatchViewBuilder b) => b
      ..executionProtected = false
      ..managementLocked = false;

  @BuiltValueSerializer(custom: true)
  static Serializer<BracketMatchView> get serializer => _$BracketMatchViewSerializer();
}

class _$BracketMatchViewSerializer implements PrimitiveSerializer<BracketMatchView> {
  @override
  final Iterable<Type> types = const [BracketMatchView, _$BracketMatchView];

  @override
  final String wireName = r'BracketMatchView';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BracketMatchView object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.executionProtected != null) {
      yield r'execution_protected';
      yield serializers.serialize(
        object.executionProtected,
        specifiedType: const FullType(bool),
      );
    }
    yield r'lifecycle';
    yield serializers.serialize(
      object.lifecycle,
      specifiedType: const FullType(BracketMatchViewLifecycleEnum),
    );
    if (object.managementLocked != null) {
      yield r'management_locked';
      yield serializers.serialize(
        object.managementLocked,
        specifiedType: const FullType(bool),
      );
    }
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
    yield r'round_key';
    yield serializers.serialize(
      object.roundKey,
      specifiedType: const FullType(String),
    );
    yield r'slot_a';
    yield serializers.serialize(
      object.slotA,
      specifiedType: const FullType(BracketSlotView),
    );
    yield r'slot_b';
    yield serializers.serialize(
      object.slotB,
      specifiedType: const FullType(BracketSlotView),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    BracketMatchView object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BracketMatchViewBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'execution_protected':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.executionProtected = valueDes;
          break;
        case r'lifecycle':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BracketMatchViewLifecycleEnum),
          ) as BracketMatchViewLifecycleEnum;
          result.lifecycle = valueDes;
          break;
        case r'management_locked':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.managementLocked = valueDes;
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
            specifiedType: const FullType(BracketSlotView),
          ) as BracketSlotView;
          result.slotA.replace(valueDes);
          break;
        case r'slot_b':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BracketSlotView),
          ) as BracketSlotView;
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
  BracketMatchView deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BracketMatchViewBuilder();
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



class BracketMatchViewLifecycleEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'NOT_STARTED')
  static const BracketMatchViewLifecycleEnum NOT_STARTED = _$bracketMatchViewLifecycleEnum_NOT_STARTED;
  @BuiltValueEnumConst(wireName: r'IN_PROGRESS')
  static const BracketMatchViewLifecycleEnum IN_PROGRESS = _$bracketMatchViewLifecycleEnum_IN_PROGRESS;
  @BuiltValueEnumConst(wireName: r'FINISHED')
  static const BracketMatchViewLifecycleEnum FINISHED = _$bracketMatchViewLifecycleEnum_FINISHED;

  static Serializer<BracketMatchViewLifecycleEnum> get serializer => _$bracketMatchViewLifecycleEnumSerializer;

  const BracketMatchViewLifecycleEnum._(String name): super(name);

  static BuiltSet<BracketMatchViewLifecycleEnum> get values => _$bracketMatchViewLifecycleEnumValues;
  static BracketMatchViewLifecycleEnum valueOf(String name) => _$bracketMatchViewLifecycleEnumValueOf(name);
}






