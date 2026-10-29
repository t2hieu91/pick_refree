//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'bracket_change_preview.g.dart';

/// BracketChangePreview
///
/// Properties:
/// * [affectedMatchIds] 
/// * [affectedSlotIds] 
/// * [bracketId] 
/// * [expectedRevision] 
/// * [impactFingerprint] 
/// * [proposedTeamIds] 
/// * [warnings] 
@BuiltValue()
abstract class BracketChangePreview implements Built<BracketChangePreview, BracketChangePreviewBuilder> {
  @BuiltValueField(wireName: r'affected_match_ids')
  BuiltList<String> get affectedMatchIds;

  @BuiltValueField(wireName: r'affected_slot_ids')
  BuiltList<String> get affectedSlotIds;

  @BuiltValueField(wireName: r'bracket_id')
  String get bracketId;

  @BuiltValueField(wireName: r'expected_revision')
  int get expectedRevision;

  @BuiltValueField(wireName: r'impact_fingerprint')
  String get impactFingerprint;

  @BuiltValueField(wireName: r'proposed_team_ids')
  BuiltMap<String, String?> get proposedTeamIds;

  @BuiltValueField(wireName: r'warnings')
  BuiltList<String> get warnings;

  BracketChangePreview._();

  factory BracketChangePreview([void updates(BracketChangePreviewBuilder b)]) = _$BracketChangePreview;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BracketChangePreviewBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BracketChangePreview> get serializer => _$BracketChangePreviewSerializer();
}

class _$BracketChangePreviewSerializer implements PrimitiveSerializer<BracketChangePreview> {
  @override
  final Iterable<Type> types = const [BracketChangePreview, _$BracketChangePreview];

  @override
  final String wireName = r'BracketChangePreview';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BracketChangePreview object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'affected_match_ids';
    yield serializers.serialize(
      object.affectedMatchIds,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
    yield r'affected_slot_ids';
    yield serializers.serialize(
      object.affectedSlotIds,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
    yield r'bracket_id';
    yield serializers.serialize(
      object.bracketId,
      specifiedType: const FullType(String),
    );
    yield r'expected_revision';
    yield serializers.serialize(
      object.expectedRevision,
      specifiedType: const FullType(int),
    );
    yield r'impact_fingerprint';
    yield serializers.serialize(
      object.impactFingerprint,
      specifiedType: const FullType(String),
    );
    yield r'proposed_team_ids';
    yield serializers.serialize(
      object.proposedTeamIds,
      specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(String)]),
    );
    yield r'warnings';
    yield serializers.serialize(
      object.warnings,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    BracketChangePreview object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BracketChangePreviewBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'affected_match_ids':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.affectedMatchIds.replace(valueDes);
          break;
        case r'affected_slot_ids':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.affectedSlotIds.replace(valueDes);
          break;
        case r'bracket_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.bracketId = valueDes;
          break;
        case r'expected_revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.expectedRevision = valueDes;
          break;
        case r'impact_fingerprint':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.impactFingerprint = valueDes;
          break;
        case r'proposed_team_ids':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltMap, [FullType(String), FullType.nullable(String)]),
          ) as BuiltMap<String, String?>;
          result.proposedTeamIds.replace(valueDes);
          break;
        case r'warnings':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.warnings.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BracketChangePreview deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BracketChangePreviewBuilder();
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









