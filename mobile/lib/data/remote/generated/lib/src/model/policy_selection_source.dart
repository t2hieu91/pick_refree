//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:pickle_referee_api/src/model/policy_selection_payload.dart';
import 'package:built_collection/built_collection.dart';
import 'package:pickle_referee_api/src/model/bracket_source_dependency.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'policy_selection_source.g.dart';

/// PolicySelectionSource
///
/// Properties:
/// * [payload] 
/// * [policyVersion] 
/// * [sourceDependencies] 
/// * [type] 
@BuiltValue()
abstract class PolicySelectionSource implements Built<PolicySelectionSource, PolicySelectionSourceBuilder> {
  @BuiltValueField(wireName: r'payload')
  PolicySelectionPayload get payload;

  @BuiltValueField(wireName: r'policy_version')
  String? get policyVersion;

  @BuiltValueField(wireName: r'source_dependencies')
  BuiltList<BracketSourceDependency> get sourceDependencies;

  @BuiltValueField(wireName: r'type')
  PolicySelectionSourceTypeEnum get type;
  // enum typeEnum {  POLICY_SELECTION,  };

  PolicySelectionSource._();

  factory PolicySelectionSource([void updates(PolicySelectionSourceBuilder b)]) = _$PolicySelectionSource;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PolicySelectionSourceBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PolicySelectionSource> get serializer => _$PolicySelectionSourceSerializer();
}

class _$PolicySelectionSourceSerializer implements PrimitiveSerializer<PolicySelectionSource> {
  @override
  final Iterable<Type> types = const [PolicySelectionSource, _$PolicySelectionSource];

  @override
  final String wireName = r'PolicySelectionSource';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PolicySelectionSource object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'payload';
    yield serializers.serialize(
      object.payload,
      specifiedType: const FullType(PolicySelectionPayload),
    );
    yield r'policy_version';
    yield object.policyVersion == null ? null : serializers.serialize(
      object.policyVersion,
      specifiedType: const FullType.nullable(String),
    );
    yield r'source_dependencies';
    yield serializers.serialize(
      object.sourceDependencies,
      specifiedType: const FullType(BuiltList, [FullType(BracketSourceDependency)]),
    );
    yield r'type';
    yield serializers.serialize(
      object.type,
      specifiedType: const FullType(PolicySelectionSourceTypeEnum),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    PolicySelectionSource object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PolicySelectionSourceBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'payload':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(PolicySelectionPayload),
          ) as PolicySelectionPayload;
          result.payload.replace(valueDes);
          break;
        case r'policy_version':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.policyVersion = valueDes;
          break;
        case r'source_dependencies':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(BracketSourceDependency)]),
          ) as BuiltList<BracketSourceDependency>;
          result.sourceDependencies.replace(valueDes);
          break;
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(PolicySelectionSourceTypeEnum),
          ) as PolicySelectionSourceTypeEnum;
          result.type = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PolicySelectionSource deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PolicySelectionSourceBuilder();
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






class PolicySelectionSourceTypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'POLICY_SELECTION')
  static const PolicySelectionSourceTypeEnum POLICY_SELECTION = _$policySelectionSourceTypeEnum_POLICY_SELECTION;

  static Serializer<PolicySelectionSourceTypeEnum> get serializer => _$policySelectionSourceTypeEnumSerializer;

  const PolicySelectionSourceTypeEnum._(String name): super(name);

  static BuiltSet<PolicySelectionSourceTypeEnum> get values => _$policySelectionSourceTypeEnumValues;
  static PolicySelectionSourceTypeEnum valueOf(String name) => _$policySelectionSourceTypeEnumValueOf(name);
}

