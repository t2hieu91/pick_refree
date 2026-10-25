//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'court_view.g.dart';

/// CourtView
///
/// Properties:
/// * [archivedAt] 
/// * [availability] 
/// * [availabilityCursor] 
/// * [availabilityStreamId] 
/// * [holdingMatchId] 
/// * [id] 
/// * [name] 
/// * [rowRevision] 
/// * [tournamentId] 
@BuiltValue()
abstract class CourtView implements Built<CourtView, CourtViewBuilder> {
  @BuiltValueField(wireName: r'archived_at')
  DateTime? get archivedAt;

  @BuiltValueField(wireName: r'availability')
  CourtViewAvailabilityEnum get availability;
  // enum availabilityEnum {  FREE,  RESERVED,  IN_USE,  AWAITING_RELEASE,  ARCHIVED,  };

  @BuiltValueField(wireName: r'availability_cursor')
  int get availabilityCursor;

  @BuiltValueField(wireName: r'availability_stream_id')
  String get availabilityStreamId;

  @BuiltValueField(wireName: r'holding_match_id')
  String? get holdingMatchId;

  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'row_revision')
  int get rowRevision;

  @BuiltValueField(wireName: r'tournament_id')
  String get tournamentId;

  CourtView._();

  factory CourtView([void updates(CourtViewBuilder b)]) = _$CourtView;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CourtViewBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CourtView> get serializer => _$CourtViewSerializer();
}

class _$CourtViewSerializer implements PrimitiveSerializer<CourtView> {
  @override
  final Iterable<Type> types = const [CourtView, _$CourtView];

  @override
  final String wireName = r'CourtView';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CourtView object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'archived_at';
    yield object.archivedAt == null ? null : serializers.serialize(
      object.archivedAt,
      specifiedType: const FullType.nullable(DateTime),
    );
    yield r'availability';
    yield serializers.serialize(
      object.availability,
      specifiedType: const FullType(CourtViewAvailabilityEnum),
    );
    yield r'availability_cursor';
    yield serializers.serialize(
      object.availabilityCursor,
      specifiedType: const FullType(int),
    );
    yield r'availability_stream_id';
    yield serializers.serialize(
      object.availabilityStreamId,
      specifiedType: const FullType(String),
    );
    yield r'holding_match_id';
    yield object.holdingMatchId == null ? null : serializers.serialize(
      object.holdingMatchId,
      specifiedType: const FullType.nullable(String),
    );
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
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
    yield r'tournament_id';
    yield serializers.serialize(
      object.tournamentId,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    CourtView object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CourtViewBuilder result,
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
        case r'availability':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(CourtViewAvailabilityEnum),
          ) as CourtViewAvailabilityEnum;
          result.availability = valueDes;
          break;
        case r'availability_cursor':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.availabilityCursor = valueDes;
          break;
        case r'availability_stream_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.availabilityStreamId = valueDes;
          break;
        case r'holding_match_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.holdingMatchId = valueDes;
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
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
        case r'tournament_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.tournamentId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CourtView deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CourtViewBuilder();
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




class CourtViewAvailabilityEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'FREE')
  static const CourtViewAvailabilityEnum FREE = _$courtViewAvailabilityEnum_FREE;
  @BuiltValueEnumConst(wireName: r'RESERVED')
  static const CourtViewAvailabilityEnum RESERVED = _$courtViewAvailabilityEnum_RESERVED;
  @BuiltValueEnumConst(wireName: r'IN_USE')
  static const CourtViewAvailabilityEnum IN_USE = _$courtViewAvailabilityEnum_IN_USE;
  @BuiltValueEnumConst(wireName: r'AWAITING_RELEASE')
  static const CourtViewAvailabilityEnum AWAITING_RELEASE = _$courtViewAvailabilityEnum_AWAITING_RELEASE;
  @BuiltValueEnumConst(wireName: r'ARCHIVED')
  static const CourtViewAvailabilityEnum ARCHIVED = _$courtViewAvailabilityEnum_ARCHIVED;

  static Serializer<CourtViewAvailabilityEnum> get serializer => _$courtViewAvailabilityEnumSerializer;

  const CourtViewAvailabilityEnum._(String name): super(name);

  static BuiltSet<CourtViewAvailabilityEnum> get values => _$courtViewAvailabilityEnumValues;
  static CourtViewAvailabilityEnum valueOf(String name) => _$courtViewAvailabilityEnumValueOf(name);
}








