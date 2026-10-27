//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:pickle_referee_api/src/model/bracket_match_draft.dart';
import 'package:built_collection/built_collection.dart';
import 'package:pickle_referee_api/src/model/bracket_diagnostic.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'bracket_template_preview.g.dart';

/// BracketTemplatePreview
///
/// Properties:
/// * [bracketId] 
/// * [diagnostics] 
/// * [matches] 
/// * [sourceFingerprint] 
/// * [templateVersion] 
@BuiltValue()
abstract class BracketTemplatePreview implements Built<BracketTemplatePreview, BracketTemplatePreviewBuilder> {
  @BuiltValueField(wireName: r'bracket_id')
  String get bracketId;

  @BuiltValueField(wireName: r'diagnostics')
  BuiltList<BracketDiagnostic> get diagnostics;

  @BuiltValueField(wireName: r'matches')
  BuiltList<BracketMatchDraft> get matches;

  @BuiltValueField(wireName: r'source_fingerprint')
  String get sourceFingerprint;

  @BuiltValueField(wireName: r'template_version')
  String get templateVersion;

  BracketTemplatePreview._();

  factory BracketTemplatePreview([void updates(BracketTemplatePreviewBuilder b)]) = _$BracketTemplatePreview;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BracketTemplatePreviewBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BracketTemplatePreview> get serializer => _$BracketTemplatePreviewSerializer();
}

class _$BracketTemplatePreviewSerializer implements PrimitiveSerializer<BracketTemplatePreview> {
  @override
  final Iterable<Type> types = const [BracketTemplatePreview, _$BracketTemplatePreview];

  @override
  final String wireName = r'BracketTemplatePreview';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BracketTemplatePreview object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'bracket_id';
    yield serializers.serialize(
      object.bracketId,
      specifiedType: const FullType(String),
    );
    yield r'diagnostics';
    yield serializers.serialize(
      object.diagnostics,
      specifiedType: const FullType(BuiltList, [FullType(BracketDiagnostic)]),
    );
    yield r'matches';
    yield serializers.serialize(
      object.matches,
      specifiedType: const FullType(BuiltList, [FullType(BracketMatchDraft)]),
    );
    yield r'source_fingerprint';
    yield serializers.serialize(
      object.sourceFingerprint,
      specifiedType: const FullType(String),
    );
    yield r'template_version';
    yield serializers.serialize(
      object.templateVersion,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    BracketTemplatePreview object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BracketTemplatePreviewBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'bracket_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.bracketId = valueDes;
          break;
        case r'diagnostics':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(BracketDiagnostic)]),
          ) as BuiltList<BracketDiagnostic>;
          result.diagnostics.replace(valueDes);
          break;
        case r'matches':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(BracketMatchDraft)]),
          ) as BuiltList<BracketMatchDraft>;
          result.matches.replace(valueDes);
          break;
        case r'source_fingerprint':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.sourceFingerprint = valueDes;
          break;
        case r'template_version':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.templateVersion = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BracketTemplatePreview deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BracketTemplatePreviewBuilder();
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







