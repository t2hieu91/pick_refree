//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'result_impact_command.g.dart';

/// ResultImpactCommand
///
/// Properties:
/// * [commandId]
/// * [evidenceSource]
/// * [expectedResultVersion]
/// * [expectedRevision]
/// * [fullState]
/// * [reason]
@BuiltValue()
abstract class ResultImpactCommand implements Built<ResultImpactCommand, ResultImpactCommandBuilder> {
  @BuiltValueField(wireName: r'command_id')
  String get commandId;

  @BuiltValueField(wireName: r'evidence_source')
  String get evidenceSource;

  @BuiltValueField(wireName: r'expected_result_version')
  int get expectedResultVersion;

  @BuiltValueField(wireName: r'expected_revision')
  int get expectedRevision;

  @BuiltValueField(wireName: r'full_state')
  BuiltMap<String, JsonObject?> get fullState;

  @BuiltValueField(wireName: r'reason')
  String get reason;

  ResultImpactCommand._();

  factory ResultImpactCommand([void updates(ResultImpactCommandBuilder b)]) = _$ResultImpactCommand;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ResultImpactCommandBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ResultImpactCommand> get serializer => _$ResultImpactCommandSerializer();
}

class _$ResultImpactCommandSerializer implements PrimitiveSerializer<ResultImpactCommand> {
  @override
  final Iterable<Type> types = const [ResultImpactCommand, _$ResultImpactCommand];

  @override
  final String wireName = r'ResultImpactCommand';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ResultImpactCommand object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'command_id';
    yield serializers.serialize(
      object.commandId,
      specifiedType: const FullType(String),
    );
    yield r'evidence_source';
    yield serializers.serialize(
      object.evidenceSource,
      specifiedType: const FullType(String),
    );
    yield r'expected_result_version';
    yield serializers.serialize(
      object.expectedResultVersion,
      specifiedType: const FullType(int),
    );
    yield r'expected_revision';
    yield serializers.serialize(
      object.expectedRevision,
      specifiedType: const FullType(int),
    );
    yield r'full_state';
    yield serializers.serialize(
      object.fullState,
      specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
    );
    yield r'reason';
    yield serializers.serialize(
      object.reason,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ResultImpactCommand object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ResultImpactCommandBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'command_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.commandId = valueDes;
          break;
        case r'evidence_source':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.evidenceSource = valueDes;
          break;
        case r'expected_result_version':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.expectedResultVersion = valueDes;
          break;
        case r'expected_revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.expectedRevision = valueDes;
          break;
        case r'full_state':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(JsonObject)]),
          ) as BuiltMap<String, JsonObject?>;
          result.fullState.replace(valueDes);
          break;
        case r'reason':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.reason = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ResultImpactCommand deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ResultImpactCommandBuilder();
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
