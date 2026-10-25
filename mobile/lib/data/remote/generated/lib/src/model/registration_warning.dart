//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'registration_warning.g.dart';

/// RegistrationWarning
///
/// Properties:
/// * [code] 
/// * [entityIds] 
@BuiltValue()
abstract class RegistrationWarning implements Built<RegistrationWarning, RegistrationWarningBuilder> {
  @BuiltValueField(wireName: r'code')
  RegistrationWarningCodeEnum get code;
  // enum codeEnum {  DUPLICATE_PLAYER_NAME,  DUPLICATE_TEAM_PAIR,  PLAYER_IN_OTHER_TEAM,  };

  @BuiltValueField(wireName: r'entity_ids')
  BuiltList<String> get entityIds;

  RegistrationWarning._();

  factory RegistrationWarning([void updates(RegistrationWarningBuilder b)]) = _$RegistrationWarning;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RegistrationWarningBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RegistrationWarning> get serializer => _$RegistrationWarningSerializer();
}

class _$RegistrationWarningSerializer implements PrimitiveSerializer<RegistrationWarning> {
  @override
  final Iterable<Type> types = const [RegistrationWarning, _$RegistrationWarning];

  @override
  final String wireName = r'RegistrationWarning';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RegistrationWarning object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'code';
    yield serializers.serialize(
      object.code,
      specifiedType: const FullType(RegistrationWarningCodeEnum),
    );
    yield r'entity_ids';
    yield serializers.serialize(
      object.entityIds,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    RegistrationWarning object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RegistrationWarningBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(RegistrationWarningCodeEnum),
          ) as RegistrationWarningCodeEnum;
          result.code = valueDes;
          break;
        case r'entity_ids':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.entityIds.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RegistrationWarning deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RegistrationWarningBuilder();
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



class RegistrationWarningCodeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'DUPLICATE_PLAYER_NAME')
  static const RegistrationWarningCodeEnum DUPLICATE_PLAYER_NAME = _$registrationWarningCodeEnum_DUPLICATE_PLAYER_NAME;
  @BuiltValueEnumConst(wireName: r'DUPLICATE_TEAM_PAIR')
  static const RegistrationWarningCodeEnum DUPLICATE_TEAM_PAIR = _$registrationWarningCodeEnum_DUPLICATE_TEAM_PAIR;
  @BuiltValueEnumConst(wireName: r'PLAYER_IN_OTHER_TEAM')
  static const RegistrationWarningCodeEnum PLAYER_IN_OTHER_TEAM = _$registrationWarningCodeEnum_PLAYER_IN_OTHER_TEAM;

  static Serializer<RegistrationWarningCodeEnum> get serializer => _$registrationWarningCodeEnumSerializer;

  const RegistrationWarningCodeEnum._(String name): super(name);

  static BuiltSet<RegistrationWarningCodeEnum> get values => _$registrationWarningCodeEnumValues;
  static RegistrationWarningCodeEnum valueOf(String name) => _$registrationWarningCodeEnumValueOf(name);
}


