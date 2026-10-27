//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:pickle_referee_api/src/model/bracket_match_view.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'bracket_view.g.dart';

/// BracketView
///
/// Properties:
/// * [divisionId] 
/// * [groupAId] 
/// * [groupBId] 
/// * [id] 
/// * [matches] 
/// * [name] 
/// * [resolutionRevision] 
/// * [rowRevision] 
/// * [sourceFingerprint] 
/// * [templateVersion] 
/// * [tournamentId] 
@BuiltValue()
abstract class BracketView implements Built<BracketView, BracketViewBuilder> {
  @BuiltValueField(wireName: r'division_id')
  String get divisionId;

  @BuiltValueField(wireName: r'group_a_id')
  String get groupAId;

  @BuiltValueField(wireName: r'group_b_id')
  String get groupBId;

  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'matches')
  BuiltList<BracketMatchView> get matches;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'resolution_revision')
  int? get resolutionRevision;

  @BuiltValueField(wireName: r'row_revision')
  int get rowRevision;

  @BuiltValueField(wireName: r'source_fingerprint')
  String? get sourceFingerprint;

  @BuiltValueField(wireName: r'template_version')
  String get templateVersion;

  @BuiltValueField(wireName: r'tournament_id')
  String get tournamentId;

  BracketView._();

  factory BracketView([void updates(BracketViewBuilder b)]) = _$BracketView;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BracketViewBuilder b) => b
      ..resolutionRevision = 0;

  @BuiltValueSerializer(custom: true)
  static Serializer<BracketView> get serializer => _$BracketViewSerializer();
}

class _$BracketViewSerializer implements PrimitiveSerializer<BracketView> {
  @override
  final Iterable<Type> types = const [BracketView, _$BracketView];

  @override
  final String wireName = r'BracketView';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BracketView object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'division_id';
    yield serializers.serialize(
      object.divisionId,
      specifiedType: const FullType(String),
    );
    yield r'group_a_id';
    yield serializers.serialize(
      object.groupAId,
      specifiedType: const FullType(String),
    );
    yield r'group_b_id';
    yield serializers.serialize(
      object.groupBId,
      specifiedType: const FullType(String),
    );
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'matches';
    yield serializers.serialize(
      object.matches,
      specifiedType: const FullType(BuiltList, [FullType(BracketMatchView)]),
    );
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    if (object.resolutionRevision != null) {
      yield r'resolution_revision';
      yield serializers.serialize(
        object.resolutionRevision,
        specifiedType: const FullType(int),
      );
    }
    yield r'row_revision';
    yield serializers.serialize(
      object.rowRevision,
      specifiedType: const FullType(int),
    );
    if (object.sourceFingerprint != null) {
      yield r'source_fingerprint';
      yield serializers.serialize(
        object.sourceFingerprint,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'template_version';
    yield serializers.serialize(
      object.templateVersion,
      specifiedType: const FullType(String),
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
    BracketView object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BracketViewBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'division_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.divisionId = valueDes;
          break;
        case r'group_a_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.groupAId = valueDes;
          break;
        case r'group_b_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.groupBId = valueDes;
          break;
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'matches':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(BracketMatchView)]),
          ) as BuiltList<BracketMatchView>;
          result.matches.replace(valueDes);
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'resolution_revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.resolutionRevision = valueDes;
          break;
        case r'row_revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.rowRevision = valueDes;
          break;
        case r'source_fingerprint':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.sourceFingerprint = valueDes;
          break;
        case r'template_version':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.templateVersion = valueDes;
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
  BracketView deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BracketViewBuilder();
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













