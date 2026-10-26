//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:pickle_referee_api/src/model/dashboard_match.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'dashboard_snapshot.g.dart';

/// DashboardSnapshot
///
/// Properties:
/// * [contractVersion] 
/// * [matches] 
/// * [observedAt] 
/// * [presenceStaleSeconds] 
/// * [recoveryGeneration] 
/// * [snapshotCursor] 
/// * [streamId] 
/// * [timezone] 
/// * [tournamentId] 
@BuiltValue()
abstract class DashboardSnapshot implements Built<DashboardSnapshot, DashboardSnapshotBuilder> {
  @BuiltValueField(wireName: r'contract_version')
  DashboardSnapshotContractVersionEnum? get contractVersion;
  // enum contractVersionEnum {  1,  };

  @BuiltValueField(wireName: r'matches')
  BuiltList<DashboardMatch> get matches;

  @BuiltValueField(wireName: r'observed_at')
  DateTime get observedAt;

  @BuiltValueField(wireName: r'presence_stale_seconds')
  int? get presenceStaleSeconds;

  @BuiltValueField(wireName: r'recovery_generation')
  String get recoveryGeneration;

  @BuiltValueField(wireName: r'snapshot_cursor')
  int get snapshotCursor;

  @BuiltValueField(wireName: r'stream_id')
  String get streamId;

  @BuiltValueField(wireName: r'timezone')
  String get timezone;

  @BuiltValueField(wireName: r'tournament_id')
  String get tournamentId;

  DashboardSnapshot._();

  factory DashboardSnapshot([void updates(DashboardSnapshotBuilder b)]) = _$DashboardSnapshot;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DashboardSnapshotBuilder b) => b
      ..contractVersion = DashboardSnapshotContractVersionEnum.valueOf('1');

  @BuiltValueSerializer(custom: true)
  static Serializer<DashboardSnapshot> get serializer => _$DashboardSnapshotSerializer();
}

class _$DashboardSnapshotSerializer implements PrimitiveSerializer<DashboardSnapshot> {
  @override
  final Iterable<Type> types = const [DashboardSnapshot, _$DashboardSnapshot];

  @override
  final String wireName = r'DashboardSnapshot';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    DashboardSnapshot object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.contractVersion != null) {
      yield r'contract_version';
      yield serializers.serialize(
        object.contractVersion,
        specifiedType: const FullType(DashboardSnapshotContractVersionEnum),
      );
    }
    yield r'matches';
    yield serializers.serialize(
      object.matches,
      specifiedType: const FullType(BuiltList, [FullType(DashboardMatch)]),
    );
    yield r'observed_at';
    yield serializers.serialize(
      object.observedAt,
      specifiedType: const FullType(DateTime),
    );
    if (object.presenceStaleSeconds != null) {
      yield r'presence_stale_seconds';
      yield serializers.serialize(
        object.presenceStaleSeconds,
        specifiedType: const FullType.nullable(int),
      );
    }
    yield r'recovery_generation';
    yield serializers.serialize(
      object.recoveryGeneration,
      specifiedType: const FullType(String),
    );
    yield r'snapshot_cursor';
    yield serializers.serialize(
      object.snapshotCursor,
      specifiedType: const FullType(int),
    );
    yield r'stream_id';
    yield serializers.serialize(
      object.streamId,
      specifiedType: const FullType(String),
    );
    yield r'timezone';
    yield serializers.serialize(
      object.timezone,
      specifiedType: const FullType(String),
    );
    yield r'tournament_id';
    yield serializers.serialize(
      object.tournamentId,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    DashboardSnapshot object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required DashboardSnapshotBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'contract_version':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DashboardSnapshotContractVersionEnum),
          ) as DashboardSnapshotContractVersionEnum?;
          if (valueDes == null) continue;
          result.contractVersion = valueDes;
          break;
        case r'matches':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(DashboardMatch)]),
          ) as BuiltList<DashboardMatch>;
          result.matches.replace(valueDes);
          break;
        case r'observed_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.observedAt = valueDes;
          break;
        case r'presence_stale_seconds':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.presenceStaleSeconds = valueDes;
          break;
        case r'recovery_generation':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.recoveryGeneration = valueDes;
          break;
        case r'snapshot_cursor':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.snapshotCursor = valueDes;
          break;
        case r'stream_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.streamId = valueDes;
          break;
        case r'timezone':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.timezone = valueDes;
          break;
        case r'tournament_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.tournamentId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  DashboardSnapshot deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DashboardSnapshotBuilder();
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



class DashboardSnapshotContractVersionEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'1')
  static const DashboardSnapshotContractVersionEnum n1 = _$dashboardSnapshotContractVersionEnum_n1;

  static Serializer<DashboardSnapshotContractVersionEnum> get serializer => _$dashboardSnapshotContractVersionEnumSerializer;

  const DashboardSnapshotContractVersionEnum._(String name): super(name);

  static BuiltSet<DashboardSnapshotContractVersionEnum> get values => _$dashboardSnapshotContractVersionEnumValues;
  static DashboardSnapshotContractVersionEnum valueOf(String name) => _$dashboardSnapshotContractVersionEnumValueOf(name);
}









