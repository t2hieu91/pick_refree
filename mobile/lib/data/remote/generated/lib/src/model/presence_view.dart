//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'presence_view.g.dart';

/// PresenceView
///
/// Properties:
/// * [lastSeenAt] 
/// * [matchId] 
/// * [presenceRevision] 
@BuiltValue()
abstract class PresenceView implements Built<PresenceView, PresenceViewBuilder> {
  @BuiltValueField(wireName: r'last_seen_at')
  DateTime get lastSeenAt;

  @BuiltValueField(wireName: r'match_id')
  String get matchId;

  @BuiltValueField(wireName: r'presence_revision')
  int get presenceRevision;

  PresenceView._();

  factory PresenceView([void updates(PresenceViewBuilder b)]) = _$PresenceView;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PresenceViewBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PresenceView> get serializer => _$PresenceViewSerializer();
}

class _$PresenceViewSerializer implements PrimitiveSerializer<PresenceView> {
  @override
  final Iterable<Type> types = const [PresenceView, _$PresenceView];

  @override
  final String wireName = r'PresenceView';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PresenceView object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'last_seen_at';
    yield serializers.serialize(
      object.lastSeenAt,
      specifiedType: const FullType(DateTime),
    );
    yield r'match_id';
    yield serializers.serialize(
      object.matchId,
      specifiedType: const FullType(String),
    );
    yield r'presence_revision';
    yield serializers.serialize(
      object.presenceRevision,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    PresenceView object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PresenceViewBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'last_seen_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.lastSeenAt = valueDes;
          break;
        case r'match_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.matchId = valueDes;
          break;
        case r'presence_revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.presenceRevision = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PresenceView deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PresenceViewBuilder();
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





