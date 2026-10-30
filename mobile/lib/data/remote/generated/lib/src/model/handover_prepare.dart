//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'handover_prepare.g.dart';

/// HandoverPrepare
///
/// Properties:
/// * [anchorEventSeq] 
/// * [commandId] 
/// * [expectedRevision] 
/// * [grantId] 
/// * [handoverConfirmed] 
/// * [manifestId] 
/// * [manifestRevision] 
/// * [pendingCount] 
/// * [reason] 
/// * [recoveryGeneration] 
/// * [requestId] 
/// * [snapshotId] 
/// * [writerEpoch] 
@BuiltValue()
abstract class HandoverPrepare implements Built<HandoverPrepare, HandoverPrepareBuilder> {
  @BuiltValueField(wireName: r'anchor_event_seq')
  int get anchorEventSeq;

  @BuiltValueField(wireName: r'command_id')
  String get commandId;

  @BuiltValueField(wireName: r'expected_revision')
  int get expectedRevision;

  @BuiltValueField(wireName: r'grant_id')
  String get grantId;

  @BuiltValueField(wireName: r'handover_confirmed')
  bool get handoverConfirmed;

  @BuiltValueField(wireName: r'manifest_id')
  String get manifestId;

  @BuiltValueField(wireName: r'manifest_revision')
  int get manifestRevision;

  @BuiltValueField(wireName: r'pending_count')
  int get pendingCount;

  @BuiltValueField(wireName: r'reason')
  String get reason;

  @BuiltValueField(wireName: r'recovery_generation')
  String get recoveryGeneration;

  @BuiltValueField(wireName: r'request_id')
  String get requestId;

  @BuiltValueField(wireName: r'snapshot_id')
  String get snapshotId;

  @BuiltValueField(wireName: r'writer_epoch')
  int get writerEpoch;

  HandoverPrepare._();

  factory HandoverPrepare([void updates(HandoverPrepareBuilder b)]) = _$HandoverPrepare;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(HandoverPrepareBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<HandoverPrepare> get serializer => _$HandoverPrepareSerializer();
}

class _$HandoverPrepareSerializer implements PrimitiveSerializer<HandoverPrepare> {
  @override
  final Iterable<Type> types = const [HandoverPrepare, _$HandoverPrepare];

  @override
  final String wireName = r'HandoverPrepare';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    HandoverPrepare object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'anchor_event_seq';
    yield serializers.serialize(
      object.anchorEventSeq,
      specifiedType: const FullType(int),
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
    yield r'grant_id';
    yield serializers.serialize(
      object.grantId,
      specifiedType: const FullType(String),
    );
    yield r'handover_confirmed';
    yield serializers.serialize(
      object.handoverConfirmed,
      specifiedType: const FullType(bool),
    );
    yield r'manifest_id';
    yield serializers.serialize(
      object.manifestId,
      specifiedType: const FullType(String),
    );
    yield r'manifest_revision';
    yield serializers.serialize(
      object.manifestRevision,
      specifiedType: const FullType(int),
    );
    yield r'pending_count';
    yield serializers.serialize(
      object.pendingCount,
      specifiedType: const FullType(int),
    );
    yield r'reason';
    yield serializers.serialize(
      object.reason,
      specifiedType: const FullType(String),
    );
    yield r'recovery_generation';
    yield serializers.serialize(
      object.recoveryGeneration,
      specifiedType: const FullType(String),
    );
    yield r'request_id';
    yield serializers.serialize(
      object.requestId,
      specifiedType: const FullType(String),
    );
    yield r'snapshot_id';
    yield serializers.serialize(
      object.snapshotId,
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
    HandoverPrepare object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required HandoverPrepareBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'anchor_event_seq':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.anchorEventSeq = valueDes;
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
        case r'grant_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.grantId = valueDes;
          break;
        case r'handover_confirmed':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.handoverConfirmed = valueDes;
          break;
        case r'manifest_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.manifestId = valueDes;
          break;
        case r'manifest_revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.manifestRevision = valueDes;
          break;
        case r'pending_count':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.pendingCount = valueDes;
          break;
        case r'reason':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.reason = valueDes;
          break;
        case r'recovery_generation':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.recoveryGeneration = valueDes;
          break;
        case r'request_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.requestId = valueDes;
          break;
        case r'snapshot_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.snapshotId = valueDes;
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
  HandoverPrepare deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = HandoverPrepareBuilder();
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














