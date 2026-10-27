//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'bracket_diagnostic.g.dart';

/// BracketDiagnostic
///
/// Properties:
/// * [code] 
/// * [matchId] 
/// * [severity] 
/// * [slotId] 
@BuiltValue()
abstract class BracketDiagnostic implements Built<BracketDiagnostic, BracketDiagnosticBuilder> {
  @BuiltValueField(wireName: r'code')
  String get code;

  @BuiltValueField(wireName: r'match_id')
  String? get matchId;

  @BuiltValueField(wireName: r'severity')
  BracketDiagnosticSeverityEnum get severity;
  // enum severityEnum {  ERROR,  WARNING,  UNRESOLVED,  };

  @BuiltValueField(wireName: r'slot_id')
  String? get slotId;

  BracketDiagnostic._();

  factory BracketDiagnostic([void updates(BracketDiagnosticBuilder b)]) = _$BracketDiagnostic;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BracketDiagnosticBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BracketDiagnostic> get serializer => _$BracketDiagnosticSerializer();
}

class _$BracketDiagnosticSerializer implements PrimitiveSerializer<BracketDiagnostic> {
  @override
  final Iterable<Type> types = const [BracketDiagnostic, _$BracketDiagnostic];

  @override
  final String wireName = r'BracketDiagnostic';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BracketDiagnostic object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'code';
    yield serializers.serialize(
      object.code,
      specifiedType: const FullType(String),
    );
    yield r'match_id';
    yield object.matchId == null ? null : serializers.serialize(
      object.matchId,
      specifiedType: const FullType.nullable(String),
    );
    yield r'severity';
    yield serializers.serialize(
      object.severity,
      specifiedType: const FullType(BracketDiagnosticSeverityEnum),
    );
    yield r'slot_id';
    yield object.slotId == null ? null : serializers.serialize(
      object.slotId,
      specifiedType: const FullType.nullable(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    BracketDiagnostic object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BracketDiagnosticBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'code':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.code = valueDes;
          break;
        case r'match_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.matchId = valueDes;
          break;
        case r'severity':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BracketDiagnosticSeverityEnum),
          ) as BracketDiagnosticSeverityEnum;
          result.severity = valueDes;
          break;
        case r'slot_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.slotId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BracketDiagnostic deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BracketDiagnosticBuilder();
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





class BracketDiagnosticSeverityEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'ERROR')
  static const BracketDiagnosticSeverityEnum ERROR = _$bracketDiagnosticSeverityEnum_ERROR;
  @BuiltValueEnumConst(wireName: r'WARNING')
  static const BracketDiagnosticSeverityEnum WARNING = _$bracketDiagnosticSeverityEnum_WARNING;
  @BuiltValueEnumConst(wireName: r'UNRESOLVED')
  static const BracketDiagnosticSeverityEnum UNRESOLVED = _$bracketDiagnosticSeverityEnum_UNRESOLVED;

  static Serializer<BracketDiagnosticSeverityEnum> get serializer => _$bracketDiagnosticSeverityEnumSerializer;

  const BracketDiagnosticSeverityEnum._(String name): super(name);

  static BuiltSet<BracketDiagnosticSeverityEnum> get values => _$bracketDiagnosticSeverityEnumValues;
  static BracketDiagnosticSeverityEnum valueOf(String name) => _$bracketDiagnosticSeverityEnumValueOf(name);
}


