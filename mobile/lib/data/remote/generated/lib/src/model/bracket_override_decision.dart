//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:pickle_referee_api/src/model/bracket_source_dependency.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'bracket_override_decision.g.dart';

/// BracketOverrideDecision
///
/// Properties:
/// * [actorId] 
/// * [automaticSourceFingerprint] 
/// * [decidedAt] 
/// * [decisionId] 
/// * [decisionRevision] 
/// * [dependencies] 
/// * [reason] 
/// * [teamId] 
/// * [teamRevision] 
@BuiltValue()
abstract class BracketOverrideDecision implements Built<BracketOverrideDecision, BracketOverrideDecisionBuilder> {
  @BuiltValueField(wireName: r'actor_id')
  String get actorId;

  @BuiltValueField(wireName: r'automatic_source_fingerprint')
  String get automaticSourceFingerprint;

  @BuiltValueField(wireName: r'decided_at')
  DateTime get decidedAt;

  @BuiltValueField(wireName: r'decision_id')
  String get decisionId;

  @BuiltValueField(wireName: r'decision_revision')
  int get decisionRevision;

  @BuiltValueField(wireName: r'dependencies')
  BuiltList<BracketSourceDependency> get dependencies;

  @BuiltValueField(wireName: r'reason')
  String get reason;

  @BuiltValueField(wireName: r'team_id')
  String get teamId;

  @BuiltValueField(wireName: r'team_revision')
  int get teamRevision;

  BracketOverrideDecision._();

  factory BracketOverrideDecision([void updates(BracketOverrideDecisionBuilder b)]) = _$BracketOverrideDecision;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BracketOverrideDecisionBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BracketOverrideDecision> get serializer => _$BracketOverrideDecisionSerializer();
}

class _$BracketOverrideDecisionSerializer implements PrimitiveSerializer<BracketOverrideDecision> {
  @override
  final Iterable<Type> types = const [BracketOverrideDecision, _$BracketOverrideDecision];

  @override
  final String wireName = r'BracketOverrideDecision';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BracketOverrideDecision object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'actor_id';
    yield serializers.serialize(
      object.actorId,
      specifiedType: const FullType(String),
    );
    yield r'automatic_source_fingerprint';
    yield serializers.serialize(
      object.automaticSourceFingerprint,
      specifiedType: const FullType(String),
    );
    yield r'decided_at';
    yield serializers.serialize(
      object.decidedAt,
      specifiedType: const FullType(DateTime),
    );
    yield r'decision_id';
    yield serializers.serialize(
      object.decisionId,
      specifiedType: const FullType(String),
    );
    yield r'decision_revision';
    yield serializers.serialize(
      object.decisionRevision,
      specifiedType: const FullType(int),
    );
    yield r'dependencies';
    yield serializers.serialize(
      object.dependencies,
      specifiedType: const FullType(BuiltList, [FullType(BracketSourceDependency)]),
    );
    yield r'reason';
    yield serializers.serialize(
      object.reason,
      specifiedType: const FullType(String),
    );
    yield r'team_id';
    yield serializers.serialize(
      object.teamId,
      specifiedType: const FullType(String),
    );
    yield r'team_revision';
    yield serializers.serialize(
      object.teamRevision,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    BracketOverrideDecision object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BracketOverrideDecisionBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'actor_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.actorId = valueDes;
          break;
        case r'automatic_source_fingerprint':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.automaticSourceFingerprint = valueDes;
          break;
        case r'decided_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.decidedAt = valueDes;
          break;
        case r'decision_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.decisionId = valueDes;
          break;
        case r'decision_revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.decisionRevision = valueDes;
          break;
        case r'dependencies':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(BracketSourceDependency)]),
          ) as BuiltList<BracketSourceDependency>;
          result.dependencies.replace(valueDes);
          break;
        case r'reason':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.reason = valueDes;
          break;
        case r'team_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.teamId = valueDes;
          break;
        case r'team_revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.teamRevision = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BracketOverrideDecision deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BracketOverrideDecisionBuilder();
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











