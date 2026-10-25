//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:pickle_referee_api/src/model/offline_grant_view.dart';
import 'package:built_collection/built_collection.dart';
import 'package:pickle_referee_api/src/model/execution_head.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'offline_package.g.dart';

/// OfflinePackage
///
/// Properties:
/// * [contractVersion] 
/// * [fullState] 
/// * [grant] 
/// * [head] 
/// * [manifest] 
/// * [setupRequired] 
/// * [snapshotId] 
/// * [stateVersion] 
@BuiltValue()
abstract class OfflinePackage implements Built<OfflinePackage, OfflinePackageBuilder> {
  @BuiltValueField(wireName: r'contract_version')
  OfflinePackageContractVersionEnum? get contractVersion;
  // enum contractVersionEnum {  1,  };

  @BuiltValueField(wireName: r'full_state')
  BuiltMap<String, JsonObject?>? get fullState;

  @BuiltValueField(wireName: r'grant')
  OfflineGrantView get grant;

  @BuiltValueField(wireName: r'head')
  ExecutionHead get head;

  @BuiltValueField(wireName: r'manifest')
  BuiltMap<String, JsonObject?> get manifest;

  @BuiltValueField(wireName: r'setup_required')
  bool get setupRequired;

  @BuiltValueField(wireName: r'snapshot_id')
  String get snapshotId;

  @BuiltValueField(wireName: r'state_version')
  OfflinePackageStateVersionEnum? get stateVersion;
  // enum stateVersionEnum {  2,  };

  OfflinePackage._();

  factory OfflinePackage([void updates(OfflinePackageBuilder b)]) = _$OfflinePackage;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(OfflinePackageBuilder b) => b
      ..contractVersion = OfflinePackageContractVersionEnum.valueOf('1')
      ..stateVersion = OfflinePackageStateVersionEnum.valueOf('2');

  @BuiltValueSerializer(custom: true)
  static Serializer<OfflinePackage> get serializer => _$OfflinePackageSerializer();
}

class _$OfflinePackageSerializer implements PrimitiveSerializer<OfflinePackage> {
  @override
  final Iterable<Type> types = const [OfflinePackage, _$OfflinePackage];

  @override
  final String wireName = r'OfflinePackage';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    OfflinePackage object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.contractVersion != null) {
      yield r'contract_version';
      yield serializers.serialize(
        object.contractVersion,
        specifiedType: const FullType(OfflinePackageContractVersionEnum),
      );
    }
    yield r'full_state';
    yield object.fullState == null ? null : serializers.serialize(
      object.fullState,
      specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
    );
    yield r'grant';
    yield serializers.serialize(
      object.grant,
      specifiedType: const FullType(OfflineGrantView),
    );
    yield r'head';
    yield serializers.serialize(
      object.head,
      specifiedType: const FullType(ExecutionHead),
    );
    yield r'manifest';
    yield serializers.serialize(
      object.manifest,
      specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
    );
    yield r'setup_required';
    yield serializers.serialize(
      object.setupRequired,
      specifiedType: const FullType(bool),
    );
    yield r'snapshot_id';
    yield serializers.serialize(
      object.snapshotId,
      specifiedType: const FullType(String),
    );
    if (object.stateVersion != null) {
      yield r'state_version';
      yield serializers.serialize(
        object.stateVersion,
        specifiedType: const FullType(OfflinePackageStateVersionEnum),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    OfflinePackage object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required OfflinePackageBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'contract_version':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(OfflinePackageContractVersionEnum),
          ) as OfflinePackageContractVersionEnum?;
          if (valueDes == null) continue;
          result.contractVersion = valueDes;
          break;
        case r'full_state':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>?;
          if (valueDes == null) continue;
          result.fullState.replace(valueDes);
          break;
        case r'grant':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(OfflineGrantView),
          ) as OfflineGrantView;
          result.grant.replace(valueDes);
          break;
        case r'head':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ExecutionHead),
          ) as ExecutionHead;
          result.head.replace(valueDes);
          break;
        case r'manifest':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>;
          result.manifest.replace(valueDes);
          break;
        case r'setup_required':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.setupRequired = valueDes;
          break;
        case r'snapshot_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.snapshotId = valueDes;
          break;
        case r'state_version':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(OfflinePackageStateVersionEnum),
          ) as OfflinePackageStateVersionEnum?;
          if (valueDes == null) continue;
          result.stateVersion = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  OfflinePackage deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = OfflinePackageBuilder();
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



class OfflinePackageContractVersionEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'1')
  static const OfflinePackageContractVersionEnum n1 = _$offlinePackageContractVersionEnum_n1;

  static Serializer<OfflinePackageContractVersionEnum> get serializer => _$offlinePackageContractVersionEnumSerializer;

  const OfflinePackageContractVersionEnum._(String name): super(name);

  static BuiltSet<OfflinePackageContractVersionEnum> get values => _$offlinePackageContractVersionEnumValues;
  static OfflinePackageContractVersionEnum valueOf(String name) => _$offlinePackageContractVersionEnumValueOf(name);
}







class OfflinePackageStateVersionEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'2')
  static const OfflinePackageStateVersionEnum n2 = _$offlinePackageStateVersionEnum_n2;

  static Serializer<OfflinePackageStateVersionEnum> get serializer => _$offlinePackageStateVersionEnumSerializer;

  const OfflinePackageStateVersionEnum._(String name): super(name);

  static BuiltSet<OfflinePackageStateVersionEnum> get values => _$offlinePackageStateVersionEnumValues;
  static OfflinePackageStateVersionEnum valueOf(String name) => _$offlinePackageStateVersionEnumValueOf(name);
}

