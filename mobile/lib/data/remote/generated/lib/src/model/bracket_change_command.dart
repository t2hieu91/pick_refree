//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'bracket_change_command.g.dart';

/// BracketChangeCommand
///
/// Properties:
/// * [commandId] 
/// * [expectedRevision] 
/// * [matchId] 
/// * [operation] 
/// * [otherSlotId] 
/// * [reason] 
/// * [slotId] 
/// * [teamId] 
@BuiltValue()
abstract class BracketChangeCommand implements Built<BracketChangeCommand, BracketChangeCommandBuilder> {
  @BuiltValueField(wireName: r'command_id')
  String get commandId;

  @BuiltValueField(wireName: r'expected_revision')
  int get expectedRevision;

  @BuiltValueField(wireName: r'match_id')
  String? get matchId;

  @BuiltValueField(wireName: r'operation')
  BracketChangeCommandOperationEnum get operation;
  // enum operationEnum {  ASSIGN,  SWAP,  REMOVE,  REBASE,  LOCK,  UNLOCK,  };

  @BuiltValueField(wireName: r'other_slot_id')
  String? get otherSlotId;

  @BuiltValueField(wireName: r'reason')
  String get reason;

  @BuiltValueField(wireName: r'slot_id')
  String? get slotId;

  @BuiltValueField(wireName: r'team_id')
  String? get teamId;

  BracketChangeCommand._();

  factory BracketChangeCommand([void updates(BracketChangeCommandBuilder b)]) = _$BracketChangeCommand;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BracketChangeCommandBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BracketChangeCommand> get serializer => _$BracketChangeCommandSerializer();
}

class _$BracketChangeCommandSerializer implements PrimitiveSerializer<BracketChangeCommand> {
  @override
  final Iterable<Type> types = const [BracketChangeCommand, _$BracketChangeCommand];

  @override
  final String wireName = r'BracketChangeCommand';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BracketChangeCommand object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'command_id';
    yield serializers.serialize(
      object.commandId,
      specifiedType: const FullType(String),
    );
    yield r'expected_revision';
    yield serializers.serialize(
      object.expectedRevision,
      specifiedType: const FullType(int),
    );
    if (object.matchId != null) {
      yield r'match_id';
      yield serializers.serialize(
        object.matchId,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'operation';
    yield serializers.serialize(
      object.operation,
      specifiedType: const FullType(BracketChangeCommandOperationEnum),
    );
    if (object.otherSlotId != null) {
      yield r'other_slot_id';
      yield serializers.serialize(
        object.otherSlotId,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'reason';
    yield serializers.serialize(
      object.reason,
      specifiedType: const FullType(String),
    );
    if (object.slotId != null) {
      yield r'slot_id';
      yield serializers.serialize(
        object.slotId,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.teamId != null) {
      yield r'team_id';
      yield serializers.serialize(
        object.teamId,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    BracketChangeCommand object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BracketChangeCommandBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'command_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.commandId = valueDes;
          break;
        case r'expected_revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.expectedRevision = valueDes;
          break;
        case r'match_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.matchId = valueDes;
          break;
        case r'operation':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BracketChangeCommandOperationEnum),
          ) as BracketChangeCommandOperationEnum;
          result.operation = valueDes;
          break;
        case r'other_slot_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.otherSlotId = valueDes;
          break;
        case r'reason':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.reason = valueDes;
          break;
        case r'slot_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.slotId = valueDes;
          break;
        case r'team_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.teamId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BracketChangeCommand deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BracketChangeCommandBuilder();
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






class BracketChangeCommandOperationEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'ASSIGN')
  static const BracketChangeCommandOperationEnum ASSIGN = _$bracketChangeCommandOperationEnum_ASSIGN;
  @BuiltValueEnumConst(wireName: r'SWAP')
  static const BracketChangeCommandOperationEnum SWAP = _$bracketChangeCommandOperationEnum_SWAP;
  @BuiltValueEnumConst(wireName: r'REMOVE')
  static const BracketChangeCommandOperationEnum REMOVE = _$bracketChangeCommandOperationEnum_REMOVE;
  @BuiltValueEnumConst(wireName: r'REBASE')
  static const BracketChangeCommandOperationEnum REBASE = _$bracketChangeCommandOperationEnum_REBASE;
  @BuiltValueEnumConst(wireName: r'LOCK')
  static const BracketChangeCommandOperationEnum LOCK = _$bracketChangeCommandOperationEnum_LOCK;
  @BuiltValueEnumConst(wireName: r'UNLOCK')
  static const BracketChangeCommandOperationEnum UNLOCK = _$bracketChangeCommandOperationEnum_UNLOCK;

  static Serializer<BracketChangeCommandOperationEnum> get serializer => _$bracketChangeCommandOperationEnumSerializer;

  const BracketChangeCommandOperationEnum._(String name): super(name);

  static BuiltSet<BracketChangeCommandOperationEnum> get values => _$bracketChangeCommandOperationEnumValues;
  static BracketChangeCommandOperationEnum valueOf(String name) => _$bracketChangeCommandOperationEnumValueOf(name);
}





