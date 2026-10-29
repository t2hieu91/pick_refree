//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:pickle_referee_api/src/model/bracket_source_dependency.dart';
import 'package:pickle_referee_api/src/model/bracket_override_decision.dart';
import 'package:pickle_referee_api/src/model/model_source.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'bracket_slot_view.g.dart';

/// BracketSlotView
///
/// Properties:
/// * [candidateTeamId] 
/// * [effectiveTeamId] 
/// * [observedSourceFingerprint] 
/// * [overrideDecision] 
/// * [resolutionReason] 
/// * [resolutionRevision] 
/// * [resolutionState] 
/// * [resolvedSourceFingerprint] 
/// * [slotId] 
/// * [source_] 
/// * [sourceDependencies] 
@BuiltValue()
abstract class BracketSlotView implements Built<BracketSlotView, BracketSlotViewBuilder> {
  @BuiltValueField(wireName: r'candidate_team_id')
  String? get candidateTeamId;

  @BuiltValueField(wireName: r'effective_team_id')
  String? get effectiveTeamId;

  @BuiltValueField(wireName: r'observed_source_fingerprint')
  String? get observedSourceFingerprint;

  @BuiltValueField(wireName: r'override_decision')
  BracketOverrideDecision? get overrideDecision;

  @BuiltValueField(wireName: r'resolution_reason')
  String? get resolutionReason;

  @BuiltValueField(wireName: r'resolution_revision')
  int? get resolutionRevision;

  @BuiltValueField(wireName: r'resolution_state')
  BracketSlotViewResolutionStateEnum? get resolutionState;
  // enum resolutionStateEnum {  UNRESOLVED,  CURRENT,  NEEDS_REVIEW,  BLOCKED,  };

  @BuiltValueField(wireName: r'resolved_source_fingerprint')
  String? get resolvedSourceFingerprint;

  @BuiltValueField(wireName: r'slot_id')
  String get slotId;

  @BuiltValueField(wireName: r'source')
  ModelSource get source_;

  @BuiltValueField(wireName: r'source_dependencies')
  BuiltList<BracketSourceDependency>? get sourceDependencies;

  BracketSlotView._();

  factory BracketSlotView([void updates(BracketSlotViewBuilder b)]) = _$BracketSlotView;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BracketSlotViewBuilder b) => b
      ..resolutionRevision = 0
      ..resolutionState = BracketSlotViewResolutionStateEnum.valueOf('UNRESOLVED')
      ..sourceDependencies = ListBuilder();

  @BuiltValueSerializer(custom: true)
  static Serializer<BracketSlotView> get serializer => _$BracketSlotViewSerializer();
}

class _$BracketSlotViewSerializer implements PrimitiveSerializer<BracketSlotView> {
  @override
  final Iterable<Type> types = const [BracketSlotView, _$BracketSlotView];

  @override
  final String wireName = r'BracketSlotView';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BracketSlotView object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.candidateTeamId != null) {
      yield r'candidate_team_id';
      yield serializers.serialize(
        object.candidateTeamId,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.effectiveTeamId != null) {
      yield r'effective_team_id';
      yield serializers.serialize(
        object.effectiveTeamId,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.observedSourceFingerprint != null) {
      yield r'observed_source_fingerprint';
      yield serializers.serialize(
        object.observedSourceFingerprint,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.overrideDecision != null) {
      yield r'override_decision';
      yield serializers.serialize(
        object.overrideDecision,
        specifiedType: const FullType.nullable(BracketOverrideDecision),
      );
    }
    if (object.resolutionReason != null) {
      yield r'resolution_reason';
      yield serializers.serialize(
        object.resolutionReason,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.resolutionRevision != null) {
      yield r'resolution_revision';
      yield serializers.serialize(
        object.resolutionRevision,
        specifiedType: const FullType(int),
      );
    }
    if (object.resolutionState != null) {
      yield r'resolution_state';
      yield serializers.serialize(
        object.resolutionState,
        specifiedType: const FullType(BracketSlotViewResolutionStateEnum),
      );
    }
    if (object.resolvedSourceFingerprint != null) {
      yield r'resolved_source_fingerprint';
      yield serializers.serialize(
        object.resolvedSourceFingerprint,
        specifiedType: const FullType.nullable(String),
      );
    }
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
    if (object.sourceDependencies != null) {
      yield r'source_dependencies';
      yield serializers.serialize(
        object.sourceDependencies,
        specifiedType: const FullType(BuiltList, [FullType(BracketSourceDependency)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    BracketSlotView object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BracketSlotViewBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'candidate_team_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.candidateTeamId = valueDes;
          break;
        case r'effective_team_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.effectiveTeamId = valueDes;
          break;
        case r'observed_source_fingerprint':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.observedSourceFingerprint = valueDes;
          break;
        case r'override_decision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BracketOverrideDecision),
          ) as BracketOverrideDecision?;
          if (valueDes == null) continue;
          result.overrideDecision.replace(valueDes);
          break;
        case r'resolution_reason':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.resolutionReason = valueDes;
          break;
        case r'resolution_revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.resolutionRevision = valueDes;
          break;
        case r'resolution_state':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BracketSlotViewResolutionStateEnum),
          ) as BracketSlotViewResolutionStateEnum?;
          if (valueDes == null) continue;
          result.resolutionState = valueDes;
          break;
        case r'resolved_source_fingerprint':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.resolvedSourceFingerprint = valueDes;
          break;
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
        case r'source_dependencies':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltList, [FullType(BracketSourceDependency)]),
          ) as BuiltList<BracketSourceDependency>?;
          if (valueDes == null) continue;
          result.sourceDependencies.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BracketSlotView deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BracketSlotViewBuilder();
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









class BracketSlotViewResolutionStateEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'UNRESOLVED')
  static const BracketSlotViewResolutionStateEnum UNRESOLVED = _$bracketSlotViewResolutionStateEnum_UNRESOLVED;
  @BuiltValueEnumConst(wireName: r'CURRENT')
  static const BracketSlotViewResolutionStateEnum CURRENT = _$bracketSlotViewResolutionStateEnum_CURRENT;
  @BuiltValueEnumConst(wireName: r'NEEDS_REVIEW')
  static const BracketSlotViewResolutionStateEnum NEEDS_REVIEW = _$bracketSlotViewResolutionStateEnum_NEEDS_REVIEW;
  @BuiltValueEnumConst(wireName: r'BLOCKED')
  static const BracketSlotViewResolutionStateEnum BLOCKED = _$bracketSlotViewResolutionStateEnum_BLOCKED;

  static Serializer<BracketSlotViewResolutionStateEnum> get serializer => _$bracketSlotViewResolutionStateEnumSerializer;

  const BracketSlotViewResolutionStateEnum._(String name): super(name);

  static BuiltSet<BracketSlotViewResolutionStateEnum> get values => _$bracketSlotViewResolutionStateEnumValues;
  static BracketSlotViewResolutionStateEnum valueOf(String name) => _$bracketSlotViewResolutionStateEnumValueOf(name);
}





