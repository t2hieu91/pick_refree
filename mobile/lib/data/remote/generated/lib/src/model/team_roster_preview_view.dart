//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:pickle_referee_api/src/model/registration_warning.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'team_roster_preview_view.g.dart';

/// TeamRosterPreviewView
///
/// Properties:
/// * [affectedMatchIds] 
/// * [lockedMatchIds] 
/// * [previewId] 
/// * [rowRevision] 
/// * [teamId] 
/// * [warnings] 
@BuiltValue()
abstract class TeamRosterPreviewView implements Built<TeamRosterPreviewView, TeamRosterPreviewViewBuilder> {
  @BuiltValueField(wireName: r'affected_match_ids')
  BuiltList<String> get affectedMatchIds;

  @BuiltValueField(wireName: r'locked_match_ids')
  BuiltList<String> get lockedMatchIds;

  @BuiltValueField(wireName: r'preview_id')
  String get previewId;

  @BuiltValueField(wireName: r'row_revision')
  int get rowRevision;

  @BuiltValueField(wireName: r'team_id')
  String get teamId;

  @BuiltValueField(wireName: r'warnings')
  BuiltList<RegistrationWarning> get warnings;

  TeamRosterPreviewView._();

  factory TeamRosterPreviewView([void updates(TeamRosterPreviewViewBuilder b)]) = _$TeamRosterPreviewView;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TeamRosterPreviewViewBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TeamRosterPreviewView> get serializer => _$TeamRosterPreviewViewSerializer();
}

class _$TeamRosterPreviewViewSerializer implements PrimitiveSerializer<TeamRosterPreviewView> {
  @override
  final Iterable<Type> types = const [TeamRosterPreviewView, _$TeamRosterPreviewView];

  @override
  final String wireName = r'TeamRosterPreviewView';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TeamRosterPreviewView object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'affected_match_ids';
    yield serializers.serialize(
      object.affectedMatchIds,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
    yield r'locked_match_ids';
    yield serializers.serialize(
      object.lockedMatchIds,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
    yield r'preview_id';
    yield serializers.serialize(
      object.previewId,
      specifiedType: const FullType(String),
    );
    yield r'row_revision';
    yield serializers.serialize(
      object.rowRevision,
      specifiedType: const FullType(int),
    );
    yield r'team_id';
    yield serializers.serialize(
      object.teamId,
      specifiedType: const FullType(String),
    );
    yield r'warnings';
    yield serializers.serialize(
      object.warnings,
      specifiedType: const FullType(BuiltList, [FullType(RegistrationWarning)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    TeamRosterPreviewView object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TeamRosterPreviewViewBuilder result,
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
        case r'locked_match_ids':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.lockedMatchIds.replace(valueDes);
          break;
        case r'preview_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.previewId = valueDes;
          break;
        case r'row_revision':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.rowRevision = valueDes;
          break;
        case r'team_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.teamId = valueDes;
          break;
        case r'warnings':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(RegistrationWarning)]),
          ) as BuiltList<RegistrationWarning>;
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
  TeamRosterPreviewView deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TeamRosterPreviewViewBuilder();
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








