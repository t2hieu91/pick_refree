//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:pickle_referee_api/src/model/bracket_diagnostic.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'bracket_structure_preview.g.dart';

/// BracketStructurePreview
///
/// Properties:
/// * [bracketId] 
/// * [diagnostics] 
/// * [persisted] 
/// * [publicationStatus] 
/// * [structuralStatus] 
/// * [topologicalOrder] 
@BuiltValue()
abstract class BracketStructurePreview implements Built<BracketStructurePreview, BracketStructurePreviewBuilder> {
  @BuiltValueField(wireName: r'bracket_id')
  String get bracketId;

  @BuiltValueField(wireName: r'diagnostics')
  BuiltList<BracketDiagnostic> get diagnostics;

  @BuiltValueField(wireName: r'persisted')
  bool? get persisted;
  // enum persistedEnum {  false,  };

  @BuiltValueField(wireName: r'publication_status')
  BracketStructurePreviewPublicationStatusEnum? get publicationStatus;
  // enum publicationStatusEnum {  POLICY_NOT_CONFIGURED,  };

  @BuiltValueField(wireName: r'structural_status')
  BracketStructurePreviewStructuralStatusEnum get structuralStatus;
  // enum structuralStatusEnum {  VALID,  INVALID,  };

  @BuiltValueField(wireName: r'topological_order')
  BuiltList<String> get topologicalOrder;

  BracketStructurePreview._();

  factory BracketStructurePreview([void updates(BracketStructurePreviewBuilder b)]) = _$BracketStructurePreview;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BracketStructurePreviewBuilder b) => b
      ..persisted = false
      ..publicationStatus = BracketStructurePreviewPublicationStatusEnum.valueOf('POLICY_NOT_CONFIGURED');

  @BuiltValueSerializer(custom: true)
  static Serializer<BracketStructurePreview> get serializer => _$BracketStructurePreviewSerializer();
}

class _$BracketStructurePreviewSerializer implements PrimitiveSerializer<BracketStructurePreview> {
  @override
  final Iterable<Type> types = const [BracketStructurePreview, _$BracketStructurePreview];

  @override
  final String wireName = r'BracketStructurePreview';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BracketStructurePreview object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'bracket_id';
    yield serializers.serialize(
      object.bracketId,
      specifiedType: const FullType(String),
    );
    yield r'diagnostics';
    yield serializers.serialize(
      object.diagnostics,
      specifiedType: const FullType(BuiltList, [FullType(BracketDiagnostic)]),
    );
    if (object.persisted != null) {
      yield r'persisted';
      yield serializers.serialize(
        object.persisted,
        specifiedType: const FullType(bool),
      );
    }
    if (object.publicationStatus != null) {
      yield r'publication_status';
      yield serializers.serialize(
        object.publicationStatus,
        specifiedType: const FullType(BracketStructurePreviewPublicationStatusEnum),
      );
    }
    yield r'structural_status';
    yield serializers.serialize(
      object.structuralStatus,
      specifiedType: const FullType(BracketStructurePreviewStructuralStatusEnum),
    );
    yield r'topological_order';
    yield serializers.serialize(
      object.topologicalOrder,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    BracketStructurePreview object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BracketStructurePreviewBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'bracket_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.bracketId = valueDes;
          break;
        case r'diagnostics':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(BracketDiagnostic)]),
          ) as BuiltList<BracketDiagnostic>;
          result.diagnostics.replace(valueDes);
          break;
        case r'persisted':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(bool),
          ) as bool?;
          if (valueDes == null) continue;
          result.persisted = valueDes;
          break;
        case r'publication_status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(BracketStructurePreviewPublicationStatusEnum),
          ) as BracketStructurePreviewPublicationStatusEnum?;
          if (valueDes == null) continue;
          result.publicationStatus = valueDes;
          break;
        case r'structural_status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BracketStructurePreviewStructuralStatusEnum),
          ) as BracketStructurePreviewStructuralStatusEnum;
          result.structuralStatus = valueDes;
          break;
        case r'topological_order':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.topologicalOrder.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BracketStructurePreview deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BracketStructurePreviewBuilder();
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





class BracketStructurePreviewPublicationStatusEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'POLICY_NOT_CONFIGURED')
  static const BracketStructurePreviewPublicationStatusEnum POLICY_NOT_CONFIGURED = _$bracketStructurePreviewPublicationStatusEnum_POLICY_NOT_CONFIGURED;

  static Serializer<BracketStructurePreviewPublicationStatusEnum> get serializer => _$bracketStructurePreviewPublicationStatusEnumSerializer;

  const BracketStructurePreviewPublicationStatusEnum._(String name): super(name);

  static BuiltSet<BracketStructurePreviewPublicationStatusEnum> get values => _$bracketStructurePreviewPublicationStatusEnumValues;
  static BracketStructurePreviewPublicationStatusEnum valueOf(String name) => _$bracketStructurePreviewPublicationStatusEnumValueOf(name);
}


class BracketStructurePreviewStructuralStatusEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'VALID')
  static const BracketStructurePreviewStructuralStatusEnum VALID = _$bracketStructurePreviewStructuralStatusEnum_VALID;
  @BuiltValueEnumConst(wireName: r'INVALID')
  static const BracketStructurePreviewStructuralStatusEnum INVALID = _$bracketStructurePreviewStructuralStatusEnum_INVALID;

  static Serializer<BracketStructurePreviewStructuralStatusEnum> get serializer => _$bracketStructurePreviewStructuralStatusEnumSerializer;

  const BracketStructurePreviewStructuralStatusEnum._(String name): super(name);

  static BuiltSet<BracketStructurePreviewStructuralStatusEnum> get values => _$bracketStructurePreviewStructuralStatusEnumValues;
  static BracketStructurePreviewStructuralStatusEnum valueOf(String name) => _$bracketStructurePreviewStructuralStatusEnumValueOf(name);
}


