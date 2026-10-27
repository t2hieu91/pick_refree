//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:pickle_referee_api/src/model/bracket_match_draft.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'bracket_structure_command.g.dart';

/// BracketStructureCommand
///
/// Properties:
/// * [bracketId] 
/// * [commandId] 
/// * [expectedRevision] 
/// * [matches] 
/// * [name] 
/// * [reason] 
/// * [templateVersion] 
@BuiltValue()
abstract class BracketStructureCommand implements Built<BracketStructureCommand, BracketStructureCommandBuilder> {
  @BuiltValueField(wireName: r'bracket_id')
  String get bracketId;

  @BuiltValueField(wireName: r'command_id')
  String get commandId;

  @BuiltValueField(wireName: r'expected_revision')
  int get expectedRevision;

  @BuiltValueField(wireName: r'matches')
  BuiltList<BracketMatchDraft> get matches;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'reason')
  String get reason;

  @BuiltValueField(wireName: r'template_version')
  String? get templateVersion;

  BracketStructureCommand._();

  factory BracketStructureCommand([void updates(BracketStructureCommandBuilder b)]) = _$BracketStructureCommand;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BracketStructureCommandBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BracketStructureCommand> get serializer => _$BracketStructureCommandSerializer();
}

class _$BracketStructureCommandSerializer implements PrimitiveSerializer<BracketStructureCommand> {
  @override
  final Iterable<Type> types = const [BracketStructureCommand, _$BracketStructureCommand];

  @override
  final String wireName = r'BracketStructureCommand';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BracketStructureCommand object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'bracket_id';
    yield serializers.serialize(
      object.bracketId,
      specifiedType: const FullType(String),
    );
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
    yield r'matches';
    yield serializers.serialize(
      object.matches,
      specifiedType: const FullType(BuiltList, [FullType(BracketMatchDraft)]),
    );
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    yield r'reason';
    yield serializers.serialize(
      object.reason,
      specifiedType: const FullType(String),
    );
    yield r'template_version';
    yield object.templateVersion == null ? null : serializers.serialize(
      object.templateVersion,
      specifiedType: const FullType.nullable(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    BracketStructureCommand object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BracketStructureCommandBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'bracket_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.bracketId = valueDes;
          break;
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
        case r'matches':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(BracketMatchDraft)]),
          ) as BuiltList<BracketMatchDraft>;
          result.matches.replace(valueDes);
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'reason':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.reason = valueDes;
          break;
        case r'template_version':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.templateVersion = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BracketStructureCommand deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BracketStructureCommandBuilder();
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









