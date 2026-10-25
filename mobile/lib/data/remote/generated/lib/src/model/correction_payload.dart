//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:pickle_referee_api/src/model/match_state.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'correction_payload.g.dart';

/// CorrectionPayload
///
/// Properties:
/// * [evidenceRefs] 
/// * [reason] 
/// * [state] 
@BuiltValue()
abstract class CorrectionPayload implements Built<CorrectionPayload, CorrectionPayloadBuilder> {
  @BuiltValueField(wireName: r'evidence_refs')
  BuiltList<String> get evidenceRefs;

  @BuiltValueField(wireName: r'reason')
  String get reason;

  @BuiltValueField(wireName: r'state')
  MatchState get state;

  CorrectionPayload._();

  factory CorrectionPayload([void updates(CorrectionPayloadBuilder b)]) = _$CorrectionPayload;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CorrectionPayloadBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CorrectionPayload> get serializer => _$CorrectionPayloadSerializer();
}

class _$CorrectionPayloadSerializer implements PrimitiveSerializer<CorrectionPayload> {
  @override
  final Iterable<Type> types = const [CorrectionPayload, _$CorrectionPayload];

  @override
  final String wireName = r'CorrectionPayload';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CorrectionPayload object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'evidence_refs';
    yield serializers.serialize(
      object.evidenceRefs,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
    yield r'reason';
    yield serializers.serialize(
      object.reason,
      specifiedType: const FullType(String),
    );
    yield r'state';
    yield serializers.serialize(
      object.state,
      specifiedType: const FullType(MatchState),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    CorrectionPayload object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CorrectionPayloadBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'evidence_refs':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.evidenceRefs.replace(valueDes);
          break;
        case r'reason':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.reason = valueDes;
          break;
        case r'state':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(MatchState),
          ) as MatchState;
          result.state.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CorrectionPayload deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CorrectionPayloadBuilder();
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





