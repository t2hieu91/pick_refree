//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:pickle_referee_api/src/model/execution_head.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'handover_view.g.dart';

/// HandoverView
///
/// Properties:
/// * [courtName]
/// * [divisionId]
/// * [divisionName]
/// * [handoverKind]
/// * [id]
/// * [matchId]
/// * [ownerActorId]
/// * [ownerDeviceId]
/// * [ownerRefereeName]
/// * [preparedHead]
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
abstract class HandoverView implements Built<HandoverView, HandoverViewBuilder> {
  @BuiltValueField(wireName: r'court_name')
  String? get courtName;

  @BuiltValueField(wireName: r'division_id')
  String get divisionId;

  @BuiltValueField(wireName: r'division_name')
  String get divisionName;

  @BuiltValueField(wireName: r'handover_kind')
  HandoverViewHandoverKindEnum? get handoverKind;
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
  HandoverViewStatusEnum get status;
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

  HandoverView._();

  factory HandoverView([void updates(HandoverViewBuilder b)]) = _$HandoverView;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(HandoverViewBuilder b) => b
      ..handoverKind = HandoverViewHandoverKindEnum.valueOf('NORMAL');

  @BuiltValueSerializer(custom: true)
  static Serializer<HandoverView> get serializer => _$HandoverViewSerializer();
}

class _$HandoverViewSerializer implements PrimitiveSerializer<HandoverView> {
  @override
  final Iterable<Type> types = const [HandoverView, _$HandoverView];

  @override
  final String wireName = r'HandoverView';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    HandoverView object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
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
    if (object.handoverKind != null) {
      yield r'handover_kind';
      yield serializers.serialize(
        object.handoverKind,
        specifiedType: const FullType(HandoverViewHandoverKindEnum),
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
      specifiedType: const FullType(HandoverViewStatusEnum),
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
    HandoverView object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required HandoverViewBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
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
        case r'handover_kind':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(HandoverViewHandoverKindEnum),
          ) as HandoverViewHandoverKindEnum?;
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
            specifiedType: const FullType(HandoverViewStatusEnum),
          ) as HandoverViewStatusEnum;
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
  HandoverView deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = HandoverViewBuilder();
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






class HandoverViewHandoverKindEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'NORMAL')
  static const HandoverViewHandoverKindEnum NORMAL = _$handoverViewHandoverKindEnum_NORMAL;
  @BuiltValueEnumConst(wireName: r'CORRECTION')
  static const HandoverViewHandoverKindEnum CORRECTION = _$handoverViewHandoverKindEnum_CORRECTION;

  static Serializer<HandoverViewHandoverKindEnum> get serializer => _$handoverViewHandoverKindEnumSerializer;

  const HandoverViewHandoverKindEnum._(String name): super(name);

  static BuiltSet<HandoverViewHandoverKindEnum> get values => _$handoverViewHandoverKindEnumValues;
  static HandoverViewHandoverKindEnum valueOf(String name) => _$handoverViewHandoverKindEnumValueOf(name);
}














class HandoverViewStatusEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'REQUESTED')
  static const HandoverViewStatusEnum REQUESTED = _$handoverViewStatusEnum_REQUESTED;
  @BuiltValueEnumConst(wireName: r'PREPARED')
  static const HandoverViewStatusEnum PREPARED = _$handoverViewStatusEnum_PREPARED;
  @BuiltValueEnumConst(wireName: r'APPROVED')
  static const HandoverViewStatusEnum APPROVED = _$handoverViewStatusEnum_APPROVED;
  @BuiltValueEnumConst(wireName: r'CANCELLED')
  static const HandoverViewStatusEnum CANCELLED = _$handoverViewStatusEnum_CANCELLED;
  @BuiltValueEnumConst(wireName: r'COMPLETED')
  static const HandoverViewStatusEnum COMPLETED = _$handoverViewStatusEnum_COMPLETED;

  static Serializer<HandoverViewStatusEnum> get serializer => _$handoverViewStatusEnumSerializer;

  const HandoverViewStatusEnum._(String name): super(name);

  static BuiltSet<HandoverViewStatusEnum> get values => _$handoverViewStatusEnumValues;
  static HandoverViewStatusEnum valueOf(String name) => _$handoverViewStatusEnumValueOf(name);
}
