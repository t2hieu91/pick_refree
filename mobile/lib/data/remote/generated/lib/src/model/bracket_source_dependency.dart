//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'bracket_source_dependency.g.dart';

/// BracketSourceDependency
///
/// Properties:
/// * [entityId] 
/// * [entityType] 
/// * [revision] 
@BuiltValue()
abstract class BracketSourceDependency implements Built<BracketSourceDependency, BracketSourceDependencyBuilder> {
  @BuiltValueField(wireName: r'entity_id')
  String get entityId;

  @BuiltValueField(wireName: r'entity_type')
  BracketSourceDependencyEntityTypeEnum get entityType;
  // enum entityTypeEnum {  TEAM_REGISTRATION,  GROUP_STANDING,  MATCH_RESULT,  STANDING_DECISION,  BRACKET_DECISION,  };

  @BuiltValueField(wireName: r'revision')
  int get revision;

  BracketSourceDependency._();

  factory BracketSourceDependency([void updates(BracketSourceDependencyBuilder b)]) = _$BracketSourceDependency;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BracketSourceDependencyBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BracketSourceDependency> get serializer => _$BracketSourceDependencySerializer();
}

class _$BracketSourceDependencySerializer implements PrimitiveSerializer<BracketSourceDependency> {
  @override
  final Iterable<Type> types = const [BracketSourceDependency, _$BracketSourceDependency];

  @override
  final String wireName = r'BracketSourceDependency';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BracketSourceDependency object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'entity_id';
    yield serializers.serialize(
      object.entityId,
      specifiedType: const FullType(String),
    );
    yield r'entity_type';
    yield serializers.serialize(
      object.entityType,
      specifiedType: const FullType(BracketSourceDependencyEntityTypeEnum),
    );
    yield r'revision';
    yield serializers.serialize(
      object.revision,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    BracketSourceDependency object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BracketSourceDependencyBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'entity_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.entityId = valueDes;
          break;
        case r'entity_type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BracketSourceDependencyEntityTypeEnum),
          ) as BracketSourceDependencyEntityTypeEnum;
          result.entityType = valueDes;
          break;
        case r'revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.revision = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BracketSourceDependency deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BracketSourceDependencyBuilder();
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




class BracketSourceDependencyEntityTypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'TEAM_REGISTRATION')
  static const BracketSourceDependencyEntityTypeEnum TEAM_REGISTRATION = _$bracketSourceDependencyEntityTypeEnum_TEAM_REGISTRATION;
  @BuiltValueEnumConst(wireName: r'GROUP_STANDING')
  static const BracketSourceDependencyEntityTypeEnum GROUP_STANDING = _$bracketSourceDependencyEntityTypeEnum_GROUP_STANDING;
  @BuiltValueEnumConst(wireName: r'MATCH_RESULT')
  static const BracketSourceDependencyEntityTypeEnum MATCH_RESULT = _$bracketSourceDependencyEntityTypeEnum_MATCH_RESULT;
  @BuiltValueEnumConst(wireName: r'STANDING_DECISION')
  static const BracketSourceDependencyEntityTypeEnum STANDING_DECISION = _$bracketSourceDependencyEntityTypeEnum_STANDING_DECISION;
  @BuiltValueEnumConst(wireName: r'BRACKET_DECISION')
  static const BracketSourceDependencyEntityTypeEnum BRACKET_DECISION = _$bracketSourceDependencyEntityTypeEnum_BRACKET_DECISION;

  static Serializer<BracketSourceDependencyEntityTypeEnum> get serializer => _$bracketSourceDependencyEntityTypeEnumSerializer;

  const BracketSourceDependencyEntityTypeEnum._(String name): super(name);

  static BuiltSet<BracketSourceDependencyEntityTypeEnum> get values => _$bracketSourceDependencyEntityTypeEnumValues;
  static BracketSourceDependencyEntityTypeEnum valueOf(String name) => _$bracketSourceDependencyEntityTypeEnumValueOf(name);
}


