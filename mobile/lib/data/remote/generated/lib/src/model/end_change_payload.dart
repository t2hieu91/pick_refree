//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'end_change_payload.g.dart';

/// EndChangePayload
///
/// Properties:
/// * [gameNumber] 
/// * [reason] 
/// * [teamAEndAfter] 
/// * [teamAEndBefore] 
@BuiltValue()
abstract class EndChangePayload implements Built<EndChangePayload, EndChangePayloadBuilder> {
  @BuiltValueField(wireName: r'game_number')
  int get gameNumber;

  @BuiltValueField(wireName: r'reason')
  String get reason;

  @BuiltValueField(wireName: r'team_a_end_after')
  EndChangePayloadTeamAEndAfterEnum get teamAEndAfter;
  // enum teamAEndAfterEnum {  END_A,  END_B,  };

  @BuiltValueField(wireName: r'team_a_end_before')
  EndChangePayloadTeamAEndBeforeEnum get teamAEndBefore;
  // enum teamAEndBeforeEnum {  END_A,  END_B,  };

  EndChangePayload._();

  factory EndChangePayload([void updates(EndChangePayloadBuilder b)]) = _$EndChangePayload;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(EndChangePayloadBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<EndChangePayload> get serializer => _$EndChangePayloadSerializer();
}

class _$EndChangePayloadSerializer implements PrimitiveSerializer<EndChangePayload> {
  @override
  final Iterable<Type> types = const [EndChangePayload, _$EndChangePayload];

  @override
  final String wireName = r'EndChangePayload';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    EndChangePayload object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'game_number';
    yield serializers.serialize(
      object.gameNumber,
      specifiedType: const FullType(int),
    );
    yield r'reason';
    yield serializers.serialize(
      object.reason,
      specifiedType: const FullType(String),
    );
    yield r'team_a_end_after';
    yield serializers.serialize(
      object.teamAEndAfter,
      specifiedType: const FullType(EndChangePayloadTeamAEndAfterEnum),
    );
    yield r'team_a_end_before';
    yield serializers.serialize(
      object.teamAEndBefore,
      specifiedType: const FullType(EndChangePayloadTeamAEndBeforeEnum),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    EndChangePayload object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required EndChangePayloadBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'game_number':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.gameNumber = valueDes;
          break;
        case r'reason':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.reason = valueDes;
          break;
        case r'team_a_end_after':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(EndChangePayloadTeamAEndAfterEnum),
          ) as EndChangePayloadTeamAEndAfterEnum;
          result.teamAEndAfter = valueDes;
          break;
        case r'team_a_end_before':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(EndChangePayloadTeamAEndBeforeEnum),
          ) as EndChangePayloadTeamAEndBeforeEnum;
          result.teamAEndBefore = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  EndChangePayload deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = EndChangePayloadBuilder();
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





class EndChangePayloadTeamAEndAfterEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'END_A')
  static const EndChangePayloadTeamAEndAfterEnum END_A = _$endChangePayloadTeamAEndAfterEnum_END_A;
  @BuiltValueEnumConst(wireName: r'END_B')
  static const EndChangePayloadTeamAEndAfterEnum END_B = _$endChangePayloadTeamAEndAfterEnum_END_B;

  static Serializer<EndChangePayloadTeamAEndAfterEnum> get serializer => _$endChangePayloadTeamAEndAfterEnumSerializer;

  const EndChangePayloadTeamAEndAfterEnum._(String name): super(name);

  static BuiltSet<EndChangePayloadTeamAEndAfterEnum> get values => _$endChangePayloadTeamAEndAfterEnumValues;
  static EndChangePayloadTeamAEndAfterEnum valueOf(String name) => _$endChangePayloadTeamAEndAfterEnumValueOf(name);
}


class EndChangePayloadTeamAEndBeforeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'END_A')
  static const EndChangePayloadTeamAEndBeforeEnum END_A = _$endChangePayloadTeamAEndBeforeEnum_END_A;
  @BuiltValueEnumConst(wireName: r'END_B')
  static const EndChangePayloadTeamAEndBeforeEnum END_B = _$endChangePayloadTeamAEndBeforeEnum_END_B;

  static Serializer<EndChangePayloadTeamAEndBeforeEnum> get serializer => _$endChangePayloadTeamAEndBeforeEnumSerializer;

  const EndChangePayloadTeamAEndBeforeEnum._(String name): super(name);

  static BuiltSet<EndChangePayloadTeamAEndBeforeEnum> get values => _$endChangePayloadTeamAEndBeforeEnumValues;
  static EndChangePayloadTeamAEndBeforeEnum valueOf(String name) => _$endChangePayloadTeamAEndBeforeEnumValueOf(name);
}

