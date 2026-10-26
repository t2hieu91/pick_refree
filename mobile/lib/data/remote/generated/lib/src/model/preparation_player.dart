//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'preparation_player.g.dart';

/// PreparationPlayer
///
/// Properties:
/// * [displayName] 
/// * [id] 
/// * [shortName] 
@BuiltValue()
abstract class PreparationPlayer implements Built<PreparationPlayer, PreparationPlayerBuilder> {
  @BuiltValueField(wireName: r'display_name')
  String get displayName;

  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'short_name')
  String? get shortName;

  PreparationPlayer._();

  factory PreparationPlayer([void updates(PreparationPlayerBuilder b)]) = _$PreparationPlayer;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PreparationPlayerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PreparationPlayer> get serializer => _$PreparationPlayerSerializer();
}

class _$PreparationPlayerSerializer implements PrimitiveSerializer<PreparationPlayer> {
  @override
  final Iterable<Type> types = const [PreparationPlayer, _$PreparationPlayer];

  @override
  final String wireName = r'PreparationPlayer';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PreparationPlayer object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'display_name';
    yield serializers.serialize(
      object.displayName,
      specifiedType: const FullType(String),
    );
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'short_name';
    yield object.shortName == null ? null : serializers.serialize(
      object.shortName,
      specifiedType: const FullType.nullable(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    PreparationPlayer object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PreparationPlayerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'display_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.displayName = valueDes;
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'short_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.shortName = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PreparationPlayer deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PreparationPlayerBuilder();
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





