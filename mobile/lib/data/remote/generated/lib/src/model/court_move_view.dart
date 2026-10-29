//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'court_move_view.g.dart';

/// CourtMoveView
///
/// Properties:
/// * [fromCourtId] 
/// * [fromCourtName] 
/// * [id] 
/// * [matchId] 
/// * [matchRevisionAtRequest] 
/// * [reason] 
/// * [requestRevision] 
/// * [requestedAt] 
/// * [requestedBy] 
/// * [stale] 
/// * [status] 
/// * [targetCourtId] 
/// * [targetCourtName] 
/// * [writerEpoch] 
@BuiltValue()
abstract class CourtMoveView implements Built<CourtMoveView, CourtMoveViewBuilder> {
  @BuiltValueField(wireName: r'from_court_id')
  String get fromCourtId;

  @BuiltValueField(wireName: r'from_court_name')
  String get fromCourtName;

  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'match_id')
  String get matchId;

  @BuiltValueField(wireName: r'match_revision_at_request')
  int get matchRevisionAtRequest;

  @BuiltValueField(wireName: r'reason')
  String get reason;

  @BuiltValueField(wireName: r'request_revision')
  int get requestRevision;

  @BuiltValueField(wireName: r'requested_at')
  DateTime get requestedAt;

  @BuiltValueField(wireName: r'requested_by')
  String get requestedBy;

  @BuiltValueField(wireName: r'stale')
  bool get stale;

  @BuiltValueField(wireName: r'status')
  CourtMoveViewStatusEnum get status;
  // enum statusEnum {  WAITING,  CANCELLED,  CONFIRMED,  };

  @BuiltValueField(wireName: r'target_court_id')
  String get targetCourtId;

  @BuiltValueField(wireName: r'target_court_name')
  String get targetCourtName;

  @BuiltValueField(wireName: r'writer_epoch')
  int get writerEpoch;

  CourtMoveView._();

  factory CourtMoveView([void updates(CourtMoveViewBuilder b)]) = _$CourtMoveView;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CourtMoveViewBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CourtMoveView> get serializer => _$CourtMoveViewSerializer();
}

class _$CourtMoveViewSerializer implements PrimitiveSerializer<CourtMoveView> {
  @override
  final Iterable<Type> types = const [CourtMoveView, _$CourtMoveView];

  @override
  final String wireName = r'CourtMoveView';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CourtMoveView object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'from_court_id';
    yield serializers.serialize(
      object.fromCourtId,
      specifiedType: const FullType(String),
    );
    yield r'from_court_name';
    yield serializers.serialize(
      object.fromCourtName,
      specifiedType: const FullType(String),
    );
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'match_id';
    yield serializers.serialize(
      object.matchId,
      specifiedType: const FullType(String),
    );
    yield r'match_revision_at_request';
    yield serializers.serialize(
      object.matchRevisionAtRequest,
      specifiedType: const FullType(int),
    );
    yield r'reason';
    yield serializers.serialize(
      object.reason,
      specifiedType: const FullType(String),
    );
    yield r'request_revision';
    yield serializers.serialize(
      object.requestRevision,
      specifiedType: const FullType(int),
    );
    yield r'requested_at';
    yield serializers.serialize(
      object.requestedAt,
      specifiedType: const FullType(DateTime),
    );
    yield r'requested_by';
    yield serializers.serialize(
      object.requestedBy,
      specifiedType: const FullType(String),
    );
    yield r'stale';
    yield serializers.serialize(
      object.stale,
      specifiedType: const FullType(bool),
    );
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(CourtMoveViewStatusEnum),
    );
    yield r'target_court_id';
    yield serializers.serialize(
      object.targetCourtId,
      specifiedType: const FullType(String),
    );
    yield r'target_court_name';
    yield serializers.serialize(
      object.targetCourtName,
      specifiedType: const FullType(String),
    );
    yield r'writer_epoch';
    yield serializers.serialize(
      object.writerEpoch,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    CourtMoveView object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CourtMoveViewBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'from_court_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.fromCourtId = valueDes;
          break;
        case r'from_court_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.fromCourtName = valueDes;
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'match_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.matchId = valueDes;
          break;
        case r'match_revision_at_request':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.matchRevisionAtRequest = valueDes;
          break;
        case r'reason':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.reason = valueDes;
          break;
        case r'request_revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.requestRevision = valueDes;
          break;
        case r'requested_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.requestedAt = valueDes;
          break;
        case r'requested_by':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.requestedBy = valueDes;
          break;
        case r'stale':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.stale = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(CourtMoveViewStatusEnum),
          ) as CourtMoveViewStatusEnum;
          result.status = valueDes;
          break;
        case r'target_court_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.targetCourtId = valueDes;
          break;
        case r'target_court_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.targetCourtName = valueDes;
          break;
        case r'writer_epoch':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.writerEpoch = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CourtMoveView deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CourtMoveViewBuilder();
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












class CourtMoveViewStatusEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'WAITING')
  static const CourtMoveViewStatusEnum WAITING = _$courtMoveViewStatusEnum_WAITING;
  @BuiltValueEnumConst(wireName: r'CANCELLED')
  static const CourtMoveViewStatusEnum CANCELLED = _$courtMoveViewStatusEnum_CANCELLED;
  @BuiltValueEnumConst(wireName: r'CONFIRMED')
  static const CourtMoveViewStatusEnum CONFIRMED = _$courtMoveViewStatusEnum_CONFIRMED;

  static Serializer<CourtMoveViewStatusEnum> get serializer => _$courtMoveViewStatusEnumSerializer;

  const CourtMoveViewStatusEnum._(String name): super(name);

  static BuiltSet<CourtMoveViewStatusEnum> get values => _$courtMoveViewStatusEnumValues;
  static CourtMoveViewStatusEnum valueOf(String name) => _$courtMoveViewStatusEnumValueOf(name);
}




