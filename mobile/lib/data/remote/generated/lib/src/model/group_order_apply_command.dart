//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'group_order_apply_command.g.dart';

/// GroupOrderApplyCommand
///
/// Properties:
/// * [commandId] 
/// * [expectedGenerationRevision] 
/// * [expectedRevision] 
/// * [orderedMatchIds] 
/// * [reason] 
/// * [searchBudget] 
/// * [seed] 
/// * [sourceFingerprint] 
@BuiltValue()
abstract class GroupOrderApplyCommand implements Built<GroupOrderApplyCommand, GroupOrderApplyCommandBuilder> {
  @BuiltValueField(wireName: r'command_id')
  String get commandId;

  @BuiltValueField(wireName: r'expected_generation_revision')
  int get expectedGenerationRevision;

  @BuiltValueField(wireName: r'expected_revision')
  int get expectedRevision;

  @BuiltValueField(wireName: r'ordered_match_ids')
  BuiltList<String> get orderedMatchIds;

  @BuiltValueField(wireName: r'reason')
  String get reason;

  @BuiltValueField(wireName: r'search_budget')
  int get searchBudget;

  @BuiltValueField(wireName: r'seed')
  int get seed;

  @BuiltValueField(wireName: r'source_fingerprint')
  String get sourceFingerprint;

  GroupOrderApplyCommand._();

  factory GroupOrderApplyCommand([void updates(GroupOrderApplyCommandBuilder b)]) = _$GroupOrderApplyCommand;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(GroupOrderApplyCommandBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<GroupOrderApplyCommand> get serializer => _$GroupOrderApplyCommandSerializer();
}

class _$GroupOrderApplyCommandSerializer implements PrimitiveSerializer<GroupOrderApplyCommand> {
  @override
  final Iterable<Type> types = const [GroupOrderApplyCommand, _$GroupOrderApplyCommand];

  @override
  final String wireName = r'GroupOrderApplyCommand';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    GroupOrderApplyCommand object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'command_id';
    yield serializers.serialize(
      object.commandId,
      specifiedType: const FullType(String),
    );
    yield r'expected_generation_revision';
    yield serializers.serialize(
      object.expectedGenerationRevision,
      specifiedType: const FullType(int),
    );
    yield r'expected_revision';
    yield serializers.serialize(
      object.expectedRevision,
      specifiedType: const FullType(int),
    );
    yield r'ordered_match_ids';
    yield serializers.serialize(
      object.orderedMatchIds,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
    yield r'reason';
    yield serializers.serialize(
      object.reason,
      specifiedType: const FullType(String),
    );
    yield r'search_budget';
    yield serializers.serialize(
      object.searchBudget,
      specifiedType: const FullType(int),
    );
    yield r'seed';
    yield serializers.serialize(
      object.seed,
      specifiedType: const FullType(int),
    );
    yield r'source_fingerprint';
    yield serializers.serialize(
      object.sourceFingerprint,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    GroupOrderApplyCommand object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required GroupOrderApplyCommandBuilder result,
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
        case r'expected_generation_revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.expectedGenerationRevision = valueDes;
          break;
        case r'expected_revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.expectedRevision = valueDes;
          break;
        case r'ordered_match_ids':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.orderedMatchIds.replace(valueDes);
          break;
        case r'reason':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.reason = valueDes;
          break;
        case r'search_budget':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.searchBudget = valueDes;
          break;
        case r'seed':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.seed = valueDes;
          break;
        case r'source_fingerprint':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.sourceFingerprint = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  GroupOrderApplyCommand deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GroupOrderApplyCommandBuilder();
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










