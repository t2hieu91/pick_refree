//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'standing_decision_view.g.dart';

/// StandingDecisionView
///
/// Properties:
/// * [actorId] 
/// * [decisionRevision] 
/// * [id] 
/// * [orderedTeamIds] 
/// * [policyVersion] 
/// * [reason] 
/// * [recordedAt] 
/// * [sourceFingerprint] 
/// * [sourceStandingRevision] 
/// * [status] 
@BuiltValue()
abstract class StandingDecisionView implements Built<StandingDecisionView, StandingDecisionViewBuilder> {
  @BuiltValueField(wireName: r'actor_id')
  String get actorId;

  @BuiltValueField(wireName: r'decision_revision')
  int get decisionRevision;

  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'ordered_team_ids')
  BuiltList<String> get orderedTeamIds;

  @BuiltValueField(wireName: r'policy_version')
  String get policyVersion;

  @BuiltValueField(wireName: r'reason')
  String get reason;

  @BuiltValueField(wireName: r'recorded_at')
  DateTime get recordedAt;

  @BuiltValueField(wireName: r'source_fingerprint')
  String get sourceFingerprint;

  @BuiltValueField(wireName: r'source_standing_revision')
  int get sourceStandingRevision;

  @BuiltValueField(wireName: r'status')
  StandingDecisionViewStatusEnum get status;
  // enum statusEnum {  CURRENT,  NEEDS_REVIEW,  SUPERSEDED,  };

  StandingDecisionView._();

  factory StandingDecisionView([void updates(StandingDecisionViewBuilder b)]) = _$StandingDecisionView;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(StandingDecisionViewBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<StandingDecisionView> get serializer => _$StandingDecisionViewSerializer();
}

class _$StandingDecisionViewSerializer implements PrimitiveSerializer<StandingDecisionView> {
  @override
  final Iterable<Type> types = const [StandingDecisionView, _$StandingDecisionView];

  @override
  final String wireName = r'StandingDecisionView';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    StandingDecisionView object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'actor_id';
    yield serializers.serialize(
      object.actorId,
      specifiedType: const FullType(String),
    );
    yield r'decision_revision';
    yield serializers.serialize(
      object.decisionRevision,
      specifiedType: const FullType(int),
    );
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'ordered_team_ids';
    yield serializers.serialize(
      object.orderedTeamIds,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
    yield r'policy_version';
    yield serializers.serialize(
      object.policyVersion,
      specifiedType: const FullType(String),
    );
    yield r'reason';
    yield serializers.serialize(
      object.reason,
      specifiedType: const FullType(String),
    );
    yield r'recorded_at';
    yield serializers.serialize(
      object.recordedAt,
      specifiedType: const FullType(DateTime),
    );
    yield r'source_fingerprint';
    yield serializers.serialize(
      object.sourceFingerprint,
      specifiedType: const FullType(String),
    );
    yield r'source_standing_revision';
    yield serializers.serialize(
      object.sourceStandingRevision,
      specifiedType: const FullType(int),
    );
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(StandingDecisionViewStatusEnum),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    StandingDecisionView object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required StandingDecisionViewBuilder result,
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
        case r'decision_revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.decisionRevision = valueDes;
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'ordered_team_ids':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.orderedTeamIds.replace(valueDes);
          break;
        case r'policy_version':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.policyVersion = valueDes;
          break;
        case r'reason':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.reason = valueDes;
          break;
        case r'recorded_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.recordedAt = valueDes;
          break;
        case r'source_fingerprint':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.sourceFingerprint = valueDes;
          break;
        case r'source_standing_revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.sourceStandingRevision = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(StandingDecisionViewStatusEnum),
          ) as StandingDecisionViewStatusEnum;
          result.status = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  StandingDecisionView deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = StandingDecisionViewBuilder();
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












class StandingDecisionViewStatusEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'CURRENT')
  static const StandingDecisionViewStatusEnum CURRENT = _$standingDecisionViewStatusEnum_CURRENT;
  @BuiltValueEnumConst(wireName: r'NEEDS_REVIEW')
  static const StandingDecisionViewStatusEnum NEEDS_REVIEW = _$standingDecisionViewStatusEnum_NEEDS_REVIEW;
  @BuiltValueEnumConst(wireName: r'SUPERSEDED')
  static const StandingDecisionViewStatusEnum SUPERSEDED = _$standingDecisionViewStatusEnum_SUPERSEDED;

  static Serializer<StandingDecisionViewStatusEnum> get serializer => _$standingDecisionViewStatusEnumSerializer;

  const StandingDecisionViewStatusEnum._(String name): super(name);

  static BuiltSet<StandingDecisionViewStatusEnum> get values => _$standingDecisionViewStatusEnumValues;
  static StandingDecisionViewStatusEnum valueOf(String name) => _$standingDecisionViewStatusEnumValueOf(name);
}

