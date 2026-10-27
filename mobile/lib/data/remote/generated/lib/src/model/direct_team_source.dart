//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:pickle_referee_api/src/model/bracket_source_dependency.dart';
import 'package:pickle_referee_api/src/model/direct_team_payload.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'direct_team_source.g.dart';

/// DirectTeamSource
///
/// Properties:
/// * [payload] 
/// * [policyVersion] 
/// * [sourceDependencies] 
/// * [type] 
@BuiltValue()
abstract class DirectTeamSource implements Built<DirectTeamSource, DirectTeamSourceBuilder> {
  @BuiltValueField(wireName: r'payload')
  DirectTeamPayload get payload;

  @BuiltValueField(wireName: r'policy_version')
  String? get policyVersion;

  @BuiltValueField(wireName: r'source_dependencies')
  BuiltList<BracketSourceDependency> get sourceDependencies;

  @BuiltValueField(wireName: r'type')
  DirectTeamSourceTypeEnum get type;
  // enum typeEnum {  DIRECT_TEAM,  };

  DirectTeamSource._();

  factory DirectTeamSource([void updates(DirectTeamSourceBuilder b)]) = _$DirectTeamSource;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DirectTeamSourceBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<DirectTeamSource> get serializer => _$DirectTeamSourceSerializer();
}

class _$DirectTeamSourceSerializer implements PrimitiveSerializer<DirectTeamSource> {
  @override
  final Iterable<Type> types = const [DirectTeamSource, _$DirectTeamSource];

  @override
  final String wireName = r'DirectTeamSource';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    DirectTeamSource object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'payload';
    yield serializers.serialize(
      object.payload,
      specifiedType: const FullType(DirectTeamPayload),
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
      specifiedType: const FullType(DirectTeamSourceTypeEnum),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    DirectTeamSource object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required DirectTeamSourceBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'payload':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DirectTeamPayload),
          ) as DirectTeamPayload;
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
            specifiedType: const FullType(DirectTeamSourceTypeEnum),
          ) as DirectTeamSourceTypeEnum;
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
  DirectTeamSource deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DirectTeamSourceBuilder();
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






class DirectTeamSourceTypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'DIRECT_TEAM')
  static const DirectTeamSourceTypeEnum DIRECT_TEAM = _$directTeamSourceTypeEnum_DIRECT_TEAM;

  static Serializer<DirectTeamSourceTypeEnum> get serializer => _$directTeamSourceTypeEnumSerializer;

  const DirectTeamSourceTypeEnum._(String name): super(name);

  static BuiltSet<DirectTeamSourceTypeEnum> get values => _$directTeamSourceTypeEnumValues;
  static DirectTeamSourceTypeEnum valueOf(String name) => _$directTeamSourceTypeEnumValueOf(name);
}

