//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'correction_accept.g.dart';

/// CorrectionAccept
///
/// Properties:
/// * [acceptanceConfirmed]
/// * [commandId]
/// * [expectedMatchRevision]
/// * [expectedRevision]
/// * [pendingCount]
/// * [physicalResourcesConfirmed]
/// * [reason]
/// * [recoveryGeneration]
/// * [requestId]
/// * [snapshotId]
@BuiltValue()
abstract class CorrectionAccept implements Built<CorrectionAccept, CorrectionAcceptBuilder> {
  @BuiltValueField(wireName: r'acceptance_confirmed')
  bool get acceptanceConfirmed;

  @BuiltValueField(wireName: r'command_id')
  String get commandId;

  @BuiltValueField(wireName: r'expected_match_revision')
  int get expectedMatchRevision;

  @BuiltValueField(wireName: r'expected_revision')
  int get expectedRevision;

  @BuiltValueField(wireName: r'pending_count')
  int get pendingCount;

  @BuiltValueField(wireName: r'physical_resources_confirmed')
  bool get physicalResourcesConfirmed;

  @BuiltValueField(wireName: r'reason')
  String get reason;

  @BuiltValueField(wireName: r'recovery_generation')
  String get recoveryGeneration;

  @BuiltValueField(wireName: r'request_id')
  String get requestId;

  @BuiltValueField(wireName: r'snapshot_id')
  String get snapshotId;

  CorrectionAccept._();

  factory CorrectionAccept([void updates(CorrectionAcceptBuilder b)]) = _$CorrectionAccept;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CorrectionAcceptBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CorrectionAccept> get serializer => _$CorrectionAcceptSerializer();
}

class _$CorrectionAcceptSerializer implements PrimitiveSerializer<CorrectionAccept> {
  @override
  final Iterable<Type> types = const [CorrectionAccept, _$CorrectionAccept];

  @override
  final String wireName = r'CorrectionAccept';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CorrectionAccept object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'acceptance_confirmed';
    yield serializers.serialize(
      object.acceptanceConfirmed,
      specifiedType: const FullType(bool),
    );
    yield r'command_id';
    yield serializers.serialize(
      object.commandId,
      specifiedType: const FullType(String),
    );
    yield r'expected_match_revision';
    yield serializers.serialize(
      object.expectedMatchRevision,
      specifiedType: const FullType(int),
    );
    yield r'expected_revision';
    yield serializers.serialize(
      object.expectedRevision,
      specifiedType: const FullType(int),
    );
    yield r'pending_count';
    yield serializers.serialize(
      object.pendingCount,
      specifiedType: const FullType(int),
    );
    yield r'physical_resources_confirmed';
    yield serializers.serialize(
      object.physicalResourcesConfirmed,
      specifiedType: const FullType(bool),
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
  }

  @override
  Object serialize(
    Serializers serializers,
    CorrectionAccept object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CorrectionAcceptBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'acceptance_confirmed':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.acceptanceConfirmed = valueDes;
          break;
        case r'command_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.commandId = valueDes;
          break;
        case r'expected_match_revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.expectedMatchRevision = valueDes;
          break;
        case r'expected_revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.expectedRevision = valueDes;
          break;
        case r'pending_count':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.pendingCount = valueDes;
          break;
        case r'physical_resources_confirmed':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.physicalResourcesConfirmed = valueDes;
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
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CorrectionAccept deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CorrectionAcceptBuilder();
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
