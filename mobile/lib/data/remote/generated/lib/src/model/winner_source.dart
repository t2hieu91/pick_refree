//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:pickle_referee_api/src/model/match_source_payload.dart';
import 'package:built_collection/built_collection.dart';
import 'package:pickle_referee_api/src/model/bracket_source_dependency.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'winner_source.g.dart';

/// WinnerSource
///
/// Properties:
/// * [payload] 
/// * [policyVersion] 
/// * [sourceDependencies] 
/// * [type] 
@BuiltValue()
abstract class WinnerSource implements Built<WinnerSource, WinnerSourceBuilder> {
  @BuiltValueField(wireName: r'payload')
  MatchSourcePayload get payload;

  @BuiltValueField(wireName: r'policy_version')
  String? get policyVersion;

  @BuiltValueField(wireName: r'source_dependencies')
  BuiltList<BracketSourceDependency> get sourceDependencies;

  @BuiltValueField(wireName: r'type')
  WinnerSourceTypeEnum get type;
  // enum typeEnum {  WINNER_OF_MATCH,  };

  WinnerSource._();

  factory WinnerSource([void updates(WinnerSourceBuilder b)]) = _$WinnerSource;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(WinnerSourceBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<WinnerSource> get serializer => _$WinnerSourceSerializer();
}

class _$WinnerSourceSerializer implements PrimitiveSerializer<WinnerSource> {
  @override
  final Iterable<Type> types = const [WinnerSource, _$WinnerSource];

  @override
  final String wireName = r'WinnerSource';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    WinnerSource object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'payload';
    yield serializers.serialize(
      object.payload,
      specifiedType: const FullType(MatchSourcePayload),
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
      specifiedType: const FullType(WinnerSourceTypeEnum),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    WinnerSource object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required WinnerSourceBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'payload':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(MatchSourcePayload),
          ) as MatchSourcePayload;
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
            specifiedType: const FullType(WinnerSourceTypeEnum),
          ) as WinnerSourceTypeEnum;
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
  WinnerSource deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = WinnerSourceBuilder();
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






class WinnerSourceTypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'WINNER_OF_MATCH')
  static const WinnerSourceTypeEnum WINNER_OF_MATCH = _$winnerSourceTypeEnum_WINNER_OF_MATCH;

  static Serializer<WinnerSourceTypeEnum> get serializer => _$winnerSourceTypeEnumSerializer;

  const WinnerSourceTypeEnum._(String name): super(name);

  static BuiltSet<WinnerSourceTypeEnum> get values => _$winnerSourceTypeEnumValues;
  static WinnerSourceTypeEnum valueOf(String name) => _$winnerSourceTypeEnumValueOf(name);
}

