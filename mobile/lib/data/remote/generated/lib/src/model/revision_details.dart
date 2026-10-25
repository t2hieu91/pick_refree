//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:pickle_referee_api/src/model/execution_head.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'revision_details.g.dart';

/// RevisionDetails
///
/// Properties:
/// * [currentHead] 
/// * [kind] 
@BuiltValue()
abstract class RevisionDetails implements Built<RevisionDetails, RevisionDetailsBuilder> {
  @BuiltValueField(wireName: r'current_head')
  ExecutionHead get currentHead;

  @BuiltValueField(wireName: r'kind')
  RevisionDetailsKindEnum get kind;
  // enum kindEnum {  REVISION,  };

  RevisionDetails._();

  factory RevisionDetails([void updates(RevisionDetailsBuilder b)]) = _$RevisionDetails;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RevisionDetailsBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RevisionDetails> get serializer => _$RevisionDetailsSerializer();
}

class _$RevisionDetailsSerializer implements PrimitiveSerializer<RevisionDetails> {
  @override
  final Iterable<Type> types = const [RevisionDetails, _$RevisionDetails];

  @override
  final String wireName = r'RevisionDetails';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RevisionDetails object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'current_head';
    yield serializers.serialize(
      object.currentHead,
      specifiedType: const FullType(ExecutionHead),
    );
    yield r'kind';
    yield serializers.serialize(
      object.kind,
      specifiedType: const FullType(RevisionDetailsKindEnum),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    RevisionDetails object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RevisionDetailsBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'current_head':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ExecutionHead),
          ) as ExecutionHead;
          result.currentHead.replace(valueDes);
          break;
        case r'kind':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(RevisionDetailsKindEnum),
          ) as RevisionDetailsKindEnum;
          result.kind = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RevisionDetails deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RevisionDetailsBuilder();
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




class RevisionDetailsKindEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'REVISION')
  static const RevisionDetailsKindEnum REVISION = _$revisionDetailsKindEnum_REVISION;

  static Serializer<RevisionDetailsKindEnum> get serializer => _$revisionDetailsKindEnumSerializer;

  const RevisionDetailsKindEnum._(String name): super(name);

  static BuiltSet<RevisionDetailsKindEnum> get values => _$revisionDetailsKindEnumValues;
  static RevisionDetailsKindEnum valueOf(String name) => _$revisionDetailsKindEnumValueOf(name);
}

