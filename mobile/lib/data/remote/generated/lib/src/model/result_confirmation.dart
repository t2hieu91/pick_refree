//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'result_confirmation.g.dart';

/// ResultConfirmation
///
/// Properties:
/// * [commandId]
/// * [expectedResultVersion]
/// * [expectedRevision]
/// * [reason]
/// * [reviewConfirmed]
/// * [submissionEventId]
@BuiltValue()
abstract class ResultConfirmation implements Built<ResultConfirmation, ResultConfirmationBuilder> {
  @BuiltValueField(wireName: r'command_id')
  String get commandId;

  @BuiltValueField(wireName: r'expected_result_version')
  int get expectedResultVersion;

  @BuiltValueField(wireName: r'expected_revision')
  int get expectedRevision;

  @BuiltValueField(wireName: r'reason')
  String get reason;

  @BuiltValueField(wireName: r'review_confirmed')
  bool get reviewConfirmed;

  @BuiltValueField(wireName: r'submission_event_id')
  String get submissionEventId;

  ResultConfirmation._();

  factory ResultConfirmation([void updates(ResultConfirmationBuilder b)]) = _$ResultConfirmation;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ResultConfirmationBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ResultConfirmation> get serializer => _$ResultConfirmationSerializer();
}

class _$ResultConfirmationSerializer implements PrimitiveSerializer<ResultConfirmation> {
  @override
  final Iterable<Type> types = const [ResultConfirmation, _$ResultConfirmation];

  @override
  final String wireName = r'ResultConfirmation';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ResultConfirmation object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'command_id';
    yield serializers.serialize(
      object.commandId,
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
    yield r'reason';
    yield serializers.serialize(
      object.reason,
      specifiedType: const FullType(String),
    );
    yield r'review_confirmed';
    yield serializers.serialize(
      object.reviewConfirmed,
      specifiedType: const FullType(bool),
    );
    yield r'submission_event_id';
    yield serializers.serialize(
      object.submissionEventId,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ResultConfirmation object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ResultConfirmationBuilder result,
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
        case r'reason':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.reason = valueDes;
          break;
        case r'review_confirmed':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.reviewConfirmed = valueDes;
          break;
        case r'submission_event_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.submissionEventId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ResultConfirmation deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ResultConfirmationBuilder();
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
