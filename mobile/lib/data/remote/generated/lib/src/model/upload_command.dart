//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:pickle_referee_api/src/model/candidates_inner.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'upload_command.g.dart';

/// UploadCommand
///
/// Properties:
/// * [anchorEventSeq] 
/// * [anchorReceiptOrSnapshotId] 
/// * [baseMatchRevision] 
/// * [candidates] 
/// * [contractVersion] 
/// * [deviceId] 
/// * [grantId] 
/// * [manifestId] 
/// * [manifestRevision] 
/// * [matchId] 
/// * [recoveryGeneration] 
/// * [requestId] 
/// * [writerEpoch] 
@BuiltValue()
abstract class UploadCommand implements Built<UploadCommand, UploadCommandBuilder> {
  @BuiltValueField(wireName: r'anchor_event_seq')
  int get anchorEventSeq;

  @BuiltValueField(wireName: r'anchor_receipt_or_snapshot_id')
  String get anchorReceiptOrSnapshotId;

  @BuiltValueField(wireName: r'base_match_revision')
  int get baseMatchRevision;

  @BuiltValueField(wireName: r'candidates')
  BuiltList<CandidatesInner> get candidates;

  @BuiltValueField(wireName: r'contract_version')
  UploadCommandContractVersionEnum get contractVersion;
  // enum contractVersionEnum {  1,  };

  @BuiltValueField(wireName: r'device_id')
  String get deviceId;

  @BuiltValueField(wireName: r'grant_id')
  String get grantId;

  @BuiltValueField(wireName: r'manifest_id')
  String get manifestId;

  @BuiltValueField(wireName: r'manifest_revision')
  int get manifestRevision;

  @BuiltValueField(wireName: r'match_id')
  String get matchId;

  @BuiltValueField(wireName: r'recovery_generation')
  String get recoveryGeneration;

  @BuiltValueField(wireName: r'request_id')
  String get requestId;

  @BuiltValueField(wireName: r'writer_epoch')
  int get writerEpoch;

  UploadCommand._();

  factory UploadCommand([void updates(UploadCommandBuilder b)]) = _$UploadCommand;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(UploadCommandBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<UploadCommand> get serializer => _$UploadCommandSerializer();
}

class _$UploadCommandSerializer implements PrimitiveSerializer<UploadCommand> {
  @override
  final Iterable<Type> types = const [UploadCommand, _$UploadCommand];

  @override
  final String wireName = r'UploadCommand';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    UploadCommand object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'anchor_event_seq';
    yield serializers.serialize(
      object.anchorEventSeq,
      specifiedType: const FullType(int),
    );
    yield r'anchor_receipt_or_snapshot_id';
    yield serializers.serialize(
      object.anchorReceiptOrSnapshotId,
      specifiedType: const FullType(String),
    );
    yield r'base_match_revision';
    yield serializers.serialize(
      object.baseMatchRevision,
      specifiedType: const FullType(int),
    );
    yield r'candidates';
    yield serializers.serialize(
      object.candidates,
      specifiedType: const FullType(BuiltList, [FullType(CandidatesInner)]),
    );
    yield r'contract_version';
    yield serializers.serialize(
      object.contractVersion,
      specifiedType: const FullType(UploadCommandContractVersionEnum),
    );
    yield r'device_id';
    yield serializers.serialize(
      object.deviceId,
      specifiedType: const FullType(String),
    );
    yield r'grant_id';
    yield serializers.serialize(
      object.grantId,
      specifiedType: const FullType(String),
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
    yield r'match_id';
    yield serializers.serialize(
      object.matchId,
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
    yield r'writer_epoch';
    yield serializers.serialize(
      object.writerEpoch,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    UploadCommand object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required UploadCommandBuilder result,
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
        case r'anchor_receipt_or_snapshot_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.anchorReceiptOrSnapshotId = valueDes;
          break;
        case r'base_match_revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.baseMatchRevision = valueDes;
          break;
        case r'candidates':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(CandidatesInner)]),
          ) as BuiltList<CandidatesInner>;
          result.candidates.replace(valueDes);
          break;
        case r'contract_version':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(UploadCommandContractVersionEnum),
          ) as UploadCommandContractVersionEnum;
          result.contractVersion = valueDes;
          break;
        case r'device_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.deviceId = valueDes;
          break;
        case r'grant_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.grantId = valueDes;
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
        case r'match_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.matchId = valueDes;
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
  UploadCommand deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = UploadCommandBuilder();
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







class UploadCommandContractVersionEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'1')
  static const UploadCommandContractVersionEnum n1 = _$uploadCommandContractVersionEnum_n1;

  static Serializer<UploadCommandContractVersionEnum> get serializer => _$uploadCommandContractVersionEnumSerializer;

  const UploadCommandContractVersionEnum._(String name): super(name);

  static BuiltSet<UploadCommandContractVersionEnum> get values => _$uploadCommandContractVersionEnumValues;
  static UploadCommandContractVersionEnum valueOf(String name) => _$uploadCommandContractVersionEnumValueOf(name);
}









