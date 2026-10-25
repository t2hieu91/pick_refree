//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'scope_grant.g.dart';

/// ScopeGrant
///
/// Properties:
/// * [divisionId] 
/// * [matchId] 
/// * [role] 
/// * [tournamentId] 
@BuiltValue()
abstract class ScopeGrant implements Built<ScopeGrant, ScopeGrantBuilder> {
  @BuiltValueField(wireName: r'division_id')
  String? get divisionId;

  @BuiltValueField(wireName: r'match_id')
  String? get matchId;

  @BuiltValueField(wireName: r'role')
  ScopeGrantRoleEnum get role;
  // enum roleEnum {  ADMIN,  REFEREE,  };

  @BuiltValueField(wireName: r'tournament_id')
  String get tournamentId;

  ScopeGrant._();

  factory ScopeGrant([void updates(ScopeGrantBuilder b)]) = _$ScopeGrant;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ScopeGrantBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ScopeGrant> get serializer => _$ScopeGrantSerializer();
}

class _$ScopeGrantSerializer implements PrimitiveSerializer<ScopeGrant> {
  @override
  final Iterable<Type> types = const [ScopeGrant, _$ScopeGrant];

  @override
  final String wireName = r'ScopeGrant';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ScopeGrant object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'division_id';
    yield object.divisionId == null ? null : serializers.serialize(
      object.divisionId,
      specifiedType: const FullType.nullable(String),
    );
    yield r'match_id';
    yield object.matchId == null ? null : serializers.serialize(
      object.matchId,
      specifiedType: const FullType.nullable(String),
    );
    yield r'role';
    yield serializers.serialize(
      object.role,
      specifiedType: const FullType(ScopeGrantRoleEnum),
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
    ScopeGrant object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ScopeGrantBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'division_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.divisionId = valueDes;
          break;
        case r'match_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.matchId = valueDes;
          break;
        case r'role':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ScopeGrantRoleEnum),
          ) as ScopeGrantRoleEnum;
          result.role = valueDes;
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
  ScopeGrant deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ScopeGrantBuilder();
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





class ScopeGrantRoleEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'ADMIN')
  static const ScopeGrantRoleEnum ADMIN = _$scopeGrantRoleEnum_ADMIN;
  @BuiltValueEnumConst(wireName: r'REFEREE')
  static const ScopeGrantRoleEnum REFEREE = _$scopeGrantRoleEnum_REFEREE;

  static Serializer<ScopeGrantRoleEnum> get serializer => _$scopeGrantRoleEnumSerializer;

  const ScopeGrantRoleEnum._(String name): super(name);

  static BuiltSet<ScopeGrantRoleEnum> get values => _$scopeGrantRoleEnumValues;
  static ScopeGrantRoleEnum valueOf(String name) => _$scopeGrantRoleEnumValueOf(name);
}


