//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:pickle_referee_api/src/model/execution_head.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'correction_view.g.dart';

/// CorrectionView
///
/// Properties:
/// * [beforeState]
/// * [courtName]
/// * [divisionId]
/// * [divisionName]
/// * [evidenceSource]
/// * [frozenInput]
/// * [fullState]
/// * [handoverKind]
/// * [id]
/// * [matchId]
/// * [ownerActorId]
/// * [ownerDeviceId]
/// * [ownerRefereeName]
/// * [preparedHead]
/// * [previewId]
/// * [reason]
/// * [requestRevision]
/// * [requestedAt]
/// * [requestedBy]
/// * [scoreCall]
/// * [snapshotId]
/// * [stale]
/// * [status]
/// * [targetActorId]
/// * [targetDeviceId]
/// * [targetRefereeId]
/// * [targetRefereeName]
/// * [tournamentId]
/// * [writerEpoch]
@BuiltValue()
abstract class CorrectionView implements Built<CorrectionView, CorrectionViewBuilder> {
  @BuiltValueField(wireName: r'before_state')
  BuiltMap<String, JsonObject?> get beforeState;

  @BuiltValueField(wireName: r'court_name')
  String? get courtName;

  @BuiltValueField(wireName: r'division_id')
  String get divisionId;

  @BuiltValueField(wireName: r'division_name')
  String get divisionName;

  @BuiltValueField(wireName: r'evidence_source')
  String? get evidenceSource;

  @BuiltValueField(wireName: r'frozen_input')
  BuiltMap<String, JsonObject?> get frozenInput;

  @BuiltValueField(wireName: r'full_state')
  BuiltMap<String, JsonObject?> get fullState;

  @BuiltValueField(wireName: r'handover_kind')
  CorrectionViewHandoverKindEnum? get handoverKind;
  // enum handoverKindEnum {  NORMAL,  CORRECTION,  };

  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'match_id')
  String get matchId;

  @BuiltValueField(wireName: r'owner_actor_id')
  String get ownerActorId;

  @BuiltValueField(wireName: r'owner_device_id')
  String get ownerDeviceId;

  @BuiltValueField(wireName: r'owner_referee_name')
  String get ownerRefereeName;

  @BuiltValueField(wireName: r'prepared_head')
  ExecutionHead? get preparedHead;

  @BuiltValueField(wireName: r'preview_id')
  String? get previewId;

  @BuiltValueField(wireName: r'reason')
  String get reason;

  @BuiltValueField(wireName: r'request_revision')
  int get requestRevision;

  @BuiltValueField(wireName: r'requested_at')
  DateTime get requestedAt;

  @BuiltValueField(wireName: r'requested_by')
  String get requestedBy;

  @BuiltValueField(wireName: r'score_call')
  String? get scoreCall;

  @BuiltValueField(wireName: r'snapshot_id')
  String? get snapshotId;

  @BuiltValueField(wireName: r'stale')
  bool get stale;

  @BuiltValueField(wireName: r'status')
  CorrectionViewStatusEnum get status;
  // enum statusEnum {  REQUESTED,  PREPARED,  APPROVED,  CANCELLED,  COMPLETED,  };

  @BuiltValueField(wireName: r'target_actor_id')
  String get targetActorId;

  @BuiltValueField(wireName: r'target_device_id')
  String? get targetDeviceId;

  @BuiltValueField(wireName: r'target_referee_id')
  String get targetRefereeId;

  @BuiltValueField(wireName: r'target_referee_name')
  String get targetRefereeName;

  @BuiltValueField(wireName: r'tournament_id')
  String get tournamentId;

  @BuiltValueField(wireName: r'writer_epoch')
  int get writerEpoch;

  CorrectionView._();

  factory CorrectionView([void updates(CorrectionViewBuilder b)]) = _$CorrectionView;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CorrectionViewBuilder b) => b
      ..handoverKind = CorrectionViewHandoverKindEnum.valueOf('NORMAL');

  @BuiltValueSerializer(custom: true)
  static Serializer<CorrectionView> get serializer => _$CorrectionViewSerializer();
}

class _$CorrectionViewSerializer implements PrimitiveSerializer<CorrectionView> {
  @override
  final Iterable<Type> types = const [CorrectionView, _$CorrectionView];

  @override
  final String wireName = r'CorrectionView';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CorrectionView object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'before_state';
    yield serializers.serialize(
      object.beforeState,
      specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
    );
    yield r'court_name';
    yield object.courtName == null ? null : serializers.serialize(
      object.courtName,
      specifiedType: const FullType.nullable(String),
    );
    yield r'division_id';
    yield serializers.serialize(
      object.divisionId,
      specifiedType: const FullType(String),
    );
    yield r'division_name';
    yield serializers.serialize(
      object.divisionName,
      specifiedType: const FullType(String),
    );
    yield r'evidence_source';
    yield object.evidenceSource == null ? null : serializers.serialize(
      object.evidenceSource,
      specifiedType: const FullType.nullable(String),
    );
    yield r'frozen_input';
    yield serializers.serialize(
      object.frozenInput,
      specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
    );
    yield r'full_state';
    yield serializers.serialize(
      object.fullState,
      specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
    );
    if (object.handoverKind != null) {
      yield r'handover_kind';
      yield serializers.serialize(
        object.handoverKind,
        specifiedType: const FullType(CorrectionViewHandoverKindEnum),
      );
    }
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'match_id';
    yield serializers.serialize(
      object.matchId,
      specifiedType: const FullType(String),
    );
    yield r'owner_actor_id';
    yield serializers.serialize(
      object.ownerActorId,
      specifiedType: const FullType(String),
    );
    yield r'owner_device_id';
    yield serializers.serialize(
      object.ownerDeviceId,
      specifiedType: const FullType(String),
    );
    yield r'owner_referee_name';
    yield serializers.serialize(
      object.ownerRefereeName,
      specifiedType: const FullType(String),
    );
    yield r'prepared_head';
    yield object.preparedHead == null ? null : serializers.serialize(
      object.preparedHead,
      specifiedType: const FullType.nullable(ExecutionHead),
    );
    yield r'preview_id';
    yield object.previewId == null ? null : serializers.serialize(
      object.previewId,
      specifiedType: const FullType.nullable(String),
    );
    yield r'reason';
    yield serializers.serialize(
      object.reason,
      specifiedType: const FullType(String),
    );
    yield r'request_revision';
    yield serializers.serialize(
      object.requestRevision,
      specifiedType: const FullType(int),
    );
    yield r'requested_at';
    yield serializers.serialize(
      object.requestedAt,
      specifiedType: const FullType(DateTime),
    );
    yield r'requested_by';
    yield serializers.serialize(
      object.requestedBy,
      specifiedType: const FullType(String),
    );
    yield r'score_call';
    yield object.scoreCall == null ? null : serializers.serialize(
      object.scoreCall,
      specifiedType: const FullType.nullable(String),
    );
    yield r'snapshot_id';
    yield object.snapshotId == null ? null : serializers.serialize(
      object.snapshotId,
      specifiedType: const FullType.nullable(String),
    );
    yield r'stale';
    yield serializers.serialize(
      object.stale,
      specifiedType: const FullType(bool),
    );
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(CorrectionViewStatusEnum),
    );
    yield r'target_actor_id';
    yield serializers.serialize(
      object.targetActorId,
      specifiedType: const FullType(String),
    );
    yield r'target_device_id';
    yield object.targetDeviceId == null ? null : serializers.serialize(
      object.targetDeviceId,
      specifiedType: const FullType.nullable(String),
    );
    yield r'target_referee_id';
    yield serializers.serialize(
      object.targetRefereeId,
      specifiedType: const FullType(String),
    );
    yield r'target_referee_name';
    yield serializers.serialize(
      object.targetRefereeName,
      specifiedType: const FullType(String),
    );
    yield r'tournament_id';
    yield serializers.serialize(
      object.tournamentId,
      specifiedType: const FullType(String),
    );
    yield r'writer_epoch';
    yield serializers.serialize(
      object.writerEpoch,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    CorrectionView object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CorrectionViewBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'before_state':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>;
          result.beforeState.replace(valueDes);
          break;
        case r'court_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.courtName = valueDes;
          break;
        case r'division_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.divisionId = valueDes;
          break;
        case r'division_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.divisionName = valueDes;
          break;
        case r'evidence_source':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.evidenceSource = valueDes;
          break;
        case r'frozen_input':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>;
          result.frozenInput.replace(valueDes);
          break;
        case r'full_state':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>;
          result.fullState.replace(valueDes);
          break;
        case r'handover_kind':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(CorrectionViewHandoverKindEnum),
          ) as CorrectionViewHandoverKindEnum?;
          if (valueDes == null) continue;
          result.handoverKind = valueDes;
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'match_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.matchId = valueDes;
          break;
        case r'owner_actor_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.ownerActorId = valueDes;
          break;
        case r'owner_device_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.ownerDeviceId = valueDes;
          break;
        case r'owner_referee_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.ownerRefereeName = valueDes;
          break;
        case r'prepared_head':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(ExecutionHead),
          ) as ExecutionHead?;
          if (valueDes == null) continue;
          result.preparedHead.replace(valueDes);
          break;
        case r'preview_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.previewId = valueDes;
          break;
        case r'reason':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.reason = valueDes;
          break;
        case r'request_revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.requestRevision = valueDes;
          break;
        case r'requested_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.requestedAt = valueDes;
          break;
        case r'requested_by':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.requestedBy = valueDes;
          break;
        case r'score_call':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.scoreCall = valueDes;
          break;
        case r'snapshot_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.snapshotId = valueDes;
          break;
        case r'stale':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.stale = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(CorrectionViewStatusEnum),
          ) as CorrectionViewStatusEnum;
          result.status = valueDes;
          break;
        case r'target_actor_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.targetActorId = valueDes;
          break;
        case r'target_device_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.targetDeviceId = valueDes;
          break;
        case r'target_referee_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.targetRefereeId = valueDes;
          break;
        case r'target_referee_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.targetRefereeName = valueDes;
          break;
        case r'tournament_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.tournamentId = valueDes;
          break;
        case r'writer_epoch':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.writerEpoch = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CorrectionView deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CorrectionViewBuilder();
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










class CorrectionViewHandoverKindEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'NORMAL')
  static const CorrectionViewHandoverKindEnum NORMAL = _$correctionViewHandoverKindEnum_NORMAL;
  @BuiltValueEnumConst(wireName: r'CORRECTION')
  static const CorrectionViewHandoverKindEnum CORRECTION = _$correctionViewHandoverKindEnum_CORRECTION;

  static Serializer<CorrectionViewHandoverKindEnum> get serializer => _$correctionViewHandoverKindEnumSerializer;

  const CorrectionViewHandoverKindEnum._(String name): super(name);

  static BuiltSet<CorrectionViewHandoverKindEnum> get values => _$correctionViewHandoverKindEnumValues;
  static CorrectionViewHandoverKindEnum valueOf(String name) => _$correctionViewHandoverKindEnumValueOf(name);
}















class CorrectionViewStatusEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'REQUESTED')
  static const CorrectionViewStatusEnum REQUESTED = _$correctionViewStatusEnum_REQUESTED;
  @BuiltValueEnumConst(wireName: r'PREPARED')
  static const CorrectionViewStatusEnum PREPARED = _$correctionViewStatusEnum_PREPARED;
  @BuiltValueEnumConst(wireName: r'APPROVED')
  static const CorrectionViewStatusEnum APPROVED = _$correctionViewStatusEnum_APPROVED;
  @BuiltValueEnumConst(wireName: r'CANCELLED')
  static const CorrectionViewStatusEnum CANCELLED = _$correctionViewStatusEnum_CANCELLED;
  @BuiltValueEnumConst(wireName: r'COMPLETED')
  static const CorrectionViewStatusEnum COMPLETED = _$correctionViewStatusEnum_COMPLETED;

  static Serializer<CorrectionViewStatusEnum> get serializer => _$correctionViewStatusEnumSerializer;

  const CorrectionViewStatusEnum._(String name): super(name);

  static BuiltSet<CorrectionViewStatusEnum> get values => _$correctionViewStatusEnumValues;
  static CorrectionViewStatusEnum valueOf(String name) => _$correctionViewStatusEnumValueOf(name);
}
