//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'division_view.g.dart';

/// DivisionView
///
/// Properties:
/// * [archivedAt] 
/// * [configVersion] 
/// * [id] 
/// * [name] 
/// * [rowRevision] 
/// * [ruleProfileId] 
/// * [rulesetVersion] 
/// * [tournamentId] 
@BuiltValue()
abstract class DivisionView implements Built<DivisionView, DivisionViewBuilder> {
  @BuiltValueField(wireName: r'archived_at')
  DateTime? get archivedAt;

  @BuiltValueField(wireName: r'config_version')
  int get configVersion;

  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'row_revision')
  int get rowRevision;

  @BuiltValueField(wireName: r'rule_profile_id')
  DivisionViewRuleProfileIdEnum? get ruleProfileId;
  // enum ruleProfileIdEnum {  SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP,  SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP,  SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP,  };

  @BuiltValueField(wireName: r'ruleset_version')
  String? get rulesetVersion;

  @BuiltValueField(wireName: r'tournament_id')
  String get tournamentId;

  DivisionView._();

  factory DivisionView([void updates(DivisionViewBuilder b)]) = _$DivisionView;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DivisionViewBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<DivisionView> get serializer => _$DivisionViewSerializer();
}

class _$DivisionViewSerializer implements PrimitiveSerializer<DivisionView> {
  @override
  final Iterable<Type> types = const [DivisionView, _$DivisionView];

  @override
  final String wireName = r'DivisionView';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    DivisionView object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'archived_at';
    yield object.archivedAt == null ? null : serializers.serialize(
      object.archivedAt,
      specifiedType: const FullType.nullable(DateTime),
    );
    yield r'config_version';
    yield serializers.serialize(
      object.configVersion,
      specifiedType: const FullType(int),
    );
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    yield r'row_revision';
    yield serializers.serialize(
      object.rowRevision,
      specifiedType: const FullType(int),
    );
    yield r'rule_profile_id';
    yield object.ruleProfileId == null ? null : serializers.serialize(
      object.ruleProfileId,
      specifiedType: const FullType.nullable(DivisionViewRuleProfileIdEnum),
    );
    yield r'ruleset_version';
    yield object.rulesetVersion == null ? null : serializers.serialize(
      object.rulesetVersion,
      specifiedType: const FullType.nullable(String),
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
    DivisionView object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required DivisionViewBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'archived_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.archivedAt = valueDes;
          break;
        case r'config_version':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.configVersion = valueDes;
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'row_revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.rowRevision = valueDes;
          break;
        case r'rule_profile_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DivisionViewRuleProfileIdEnum),
          ) as DivisionViewRuleProfileIdEnum?;
          if (valueDes == null) continue;
          result.ruleProfileId = valueDes;
          break;
        case r'ruleset_version':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.rulesetVersion = valueDes;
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
  DivisionView deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DivisionViewBuilder();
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








class DivisionViewRuleProfileIdEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP')
  static const DivisionViewRuleProfileIdEnum SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP = _$divisionViewRuleProfileIdEnum_SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP;
  @BuiltValueEnumConst(wireName: r'SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP')
  static const DivisionViewRuleProfileIdEnum SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP = _$divisionViewRuleProfileIdEnum_SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP;
  @BuiltValueEnumConst(wireName: r'SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP')
  static const DivisionViewRuleProfileIdEnum SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP = _$divisionViewRuleProfileIdEnum_SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP;

  static Serializer<DivisionViewRuleProfileIdEnum> get serializer => _$divisionViewRuleProfileIdEnumSerializer;

  const DivisionViewRuleProfileIdEnum._(String name): super(name);

  static BuiltSet<DivisionViewRuleProfileIdEnum> get values => _$divisionViewRuleProfileIdEnumValues;
  static DivisionViewRuleProfileIdEnum valueOf(String name) => _$divisionViewRuleProfileIdEnumValueOf(name);
}



