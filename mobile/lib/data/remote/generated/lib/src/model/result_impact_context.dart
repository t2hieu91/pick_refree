//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:pickle_referee_api/src/model/execution_head.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'result_impact_context.g.dart';

/// ResultImpactContext
///
/// Properties:
/// * [frozenInput]
/// * [fullState]
/// * [preparedHead]
@BuiltValue()
abstract class ResultImpactContext implements Built<ResultImpactContext, ResultImpactContextBuilder> {
  @BuiltValueField(wireName: r'frozen_input')
  BuiltMap<String, JsonObject?> get frozenInput;

  @BuiltValueField(wireName: r'full_state')
  BuiltMap<String, JsonObject?> get fullState;

  @BuiltValueField(wireName: r'prepared_head')
  ExecutionHead get preparedHead;

  ResultImpactContext._();

  factory ResultImpactContext([void updates(ResultImpactContextBuilder b)]) = _$ResultImpactContext;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ResultImpactContextBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ResultImpactContext> get serializer => _$ResultImpactContextSerializer();
}

class _$ResultImpactContextSerializer implements PrimitiveSerializer<ResultImpactContext> {
  @override
  final Iterable<Type> types = const [ResultImpactContext, _$ResultImpactContext];

  @override
  final String wireName = r'ResultImpactContext';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ResultImpactContext object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'frozen_input';
    yield serializers.serialize(
      object.frozenInput,
      specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
    );
    yield r'full_state';
    yield serializers.serialize(
      object.fullState,
      specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
    );
    yield r'prepared_head';
    yield serializers.serialize(
      object.preparedHead,
      specifiedType: const FullType(ExecutionHead),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ResultImpactContext object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ResultImpactContextBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'frozen_input':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>;
          result.frozenInput.replace(valueDes);
          break;
        case r'full_state':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>;
          result.fullState.replace(valueDes);
          break;
        case r'prepared_head':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ExecutionHead),
          ) as ExecutionHead;
          result.preparedHead.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ResultImpactContext deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ResultImpactContextBuilder();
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
