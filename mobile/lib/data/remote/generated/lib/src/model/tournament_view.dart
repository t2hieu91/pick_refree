//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'tournament_view.g.dart';

/// TournamentView
///
/// Properties:
/// * [archivedAt] 
/// * [endsAt] 
/// * [id] 
/// * [lifecycle] 
/// * [location] 
/// * [name] 
/// * [rowRevision] 
/// * [startsAt] 
/// * [timezone] 
@BuiltValue()
abstract class TournamentView implements Built<TournamentView, TournamentViewBuilder> {
  @BuiltValueField(wireName: r'archived_at')
  DateTime? get archivedAt;

  @BuiltValueField(wireName: r'ends_at')
  DateTime? get endsAt;

  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'lifecycle')
  TournamentViewLifecycleEnum get lifecycle;
  // enum lifecycleEnum {  DRAFT,  PREPARING,  RUNNING,  COMPLETED,  };

  @BuiltValueField(wireName: r'location')
  String? get location;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'row_revision')
  int get rowRevision;

  @BuiltValueField(wireName: r'starts_at')
  DateTime? get startsAt;

  @BuiltValueField(wireName: r'timezone')
  String get timezone;

  TournamentView._();

  factory TournamentView([void updates(TournamentViewBuilder b)]) = _$TournamentView;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TournamentViewBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TournamentView> get serializer => _$TournamentViewSerializer();
}

class _$TournamentViewSerializer implements PrimitiveSerializer<TournamentView> {
  @override
  final Iterable<Type> types = const [TournamentView, _$TournamentView];

  @override
  final String wireName = r'TournamentView';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TournamentView object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'archived_at';
    yield object.archivedAt == null ? null : serializers.serialize(
      object.archivedAt,
      specifiedType: const FullType.nullable(DateTime),
    );
    yield r'ends_at';
    yield object.endsAt == null ? null : serializers.serialize(
      object.endsAt,
      specifiedType: const FullType.nullable(DateTime),
    );
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'lifecycle';
    yield serializers.serialize(
      object.lifecycle,
      specifiedType: const FullType(TournamentViewLifecycleEnum),
    );
    yield r'location';
    yield object.location == null ? null : serializers.serialize(
      object.location,
      specifiedType: const FullType.nullable(String),
    );
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    yield r'row_revision';
    yield serializers.serialize(
      object.rowRevision,
      specifiedType: const FullType(int),
    );
    yield r'starts_at';
    yield object.startsAt == null ? null : serializers.serialize(
      object.startsAt,
      specifiedType: const FullType.nullable(DateTime),
    );
    yield r'timezone';
    yield serializers.serialize(
      object.timezone,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    TournamentView object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TournamentViewBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'archived_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.archivedAt = valueDes;
          break;
        case r'ends_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.endsAt = valueDes;
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'lifecycle':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(TournamentViewLifecycleEnum),
          ) as TournamentViewLifecycleEnum;
          result.lifecycle = valueDes;
          break;
        case r'location':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.location = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'row_revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.rowRevision = valueDes;
          break;
        case r'starts_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.startsAt = valueDes;
          break;
        case r'timezone':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.timezone = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TournamentView deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TournamentViewBuilder();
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






class TournamentViewLifecycleEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'DRAFT')
  static const TournamentViewLifecycleEnum DRAFT = _$tournamentViewLifecycleEnum_DRAFT;
  @BuiltValueEnumConst(wireName: r'PREPARING')
  static const TournamentViewLifecycleEnum PREPARING = _$tournamentViewLifecycleEnum_PREPARING;
  @BuiltValueEnumConst(wireName: r'RUNNING')
  static const TournamentViewLifecycleEnum RUNNING = _$tournamentViewLifecycleEnum_RUNNING;
  @BuiltValueEnumConst(wireName: r'COMPLETED')
  static const TournamentViewLifecycleEnum COMPLETED = _$tournamentViewLifecycleEnum_COMPLETED;

  static Serializer<TournamentViewLifecycleEnum> get serializer => _$tournamentViewLifecycleEnumSerializer;

  const TournamentViewLifecycleEnum._(String name): super(name);

  static BuiltSet<TournamentViewLifecycleEnum> get values => _$tournamentViewLifecycleEnumValues;
  static TournamentViewLifecycleEnum valueOf(String name) => _$tournamentViewLifecycleEnumValueOf(name);
}






