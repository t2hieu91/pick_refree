//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'standing_decision_command.g.dart';

/// StandingDecisionCommand
///
/// Properties:
/// * [commandId] 
/// * [expectedDecisionRevision] 
/// * [expectedRevision] 
/// * [expectedStandingRevision] 
/// * [orderedTeamIds] 
/// * [reason] 
/// * [sourceFingerprint] 
@BuiltValue()
abstract class StandingDecisionCommand implements Built<StandingDecisionCommand, StandingDecisionCommandBuilder> {
  @BuiltValueField(wireName: r'command_id')
  String get commandId;

  @BuiltValueField(wireName: r'expected_decision_revision')
  int get expectedDecisionRevision;

  @BuiltValueField(wireName: r'expected_revision')
  int get expectedRevision;

  @BuiltValueField(wireName: r'expected_standing_revision')
  int get expectedStandingRevision;

  @BuiltValueField(wireName: r'ordered_team_ids')
  BuiltList<String> get orderedTeamIds;

  @BuiltValueField(wireName: r'reason')
  String get reason;

  @BuiltValueField(wireName: r'source_fingerprint')
  String get sourceFingerprint;

  StandingDecisionCommand._();

  factory StandingDecisionCommand([void updates(StandingDecisionCommandBuilder b)]) = _$StandingDecisionCommand;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(StandingDecisionCommandBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<StandingDecisionCommand> get serializer => _$StandingDecisionCommandSerializer();
}

class _$StandingDecisionCommandSerializer implements PrimitiveSerializer<StandingDecisionCommand> {
  @override
  final Iterable<Type> types = const [StandingDecisionCommand, _$StandingDecisionCommand];

  @override
  final String wireName = r'StandingDecisionCommand';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    StandingDecisionCommand object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'command_id';
    yield serializers.serialize(
      object.commandId,
      specifiedType: const FullType(String),
    );
    yield r'expected_decision_revision';
    yield serializers.serialize(
      object.expectedDecisionRevision,
      specifiedType: const FullType(int),
    );
    yield r'expected_revision';
    yield serializers.serialize(
      object.expectedRevision,
      specifiedType: const FullType(int),
    );
    yield r'expected_standing_revision';
    yield serializers.serialize(
      object.expectedStandingRevision,
      specifiedType: const FullType(int),
    );
    yield r'ordered_team_ids';
    yield serializers.serialize(
      object.orderedTeamIds,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
    yield r'reason';
    yield serializers.serialize(
      object.reason,
      specifiedType: const FullType(String),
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
    StandingDecisionCommand object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required StandingDecisionCommandBuilder result,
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
        case r'expected_decision_revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.expectedDecisionRevision = valueDes;
          break;
        case r'expected_revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.expectedRevision = valueDes;
          break;
        case r'expected_standing_revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.expectedStandingRevision = valueDes;
          break;
        case r'ordered_team_ids':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.orderedTeamIds.replace(valueDes);
          break;
        case r'reason':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.reason = valueDes;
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
  StandingDecisionCommand deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = StandingDecisionCommandBuilder();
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









