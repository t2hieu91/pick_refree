//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:pickle_referee_api/src/model/schedule_entry_view.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'schedule_preview.g.dart';

/// SchedulePreview
///
/// Properties:
/// * [canApply] 
/// * [proposed] 
/// * [sourceFingerprint] 
@BuiltValue()
abstract class SchedulePreview implements Built<SchedulePreview, SchedulePreviewBuilder> {
  @BuiltValueField(wireName: r'can_apply')
  bool get canApply;

  @BuiltValueField(wireName: r'proposed')
  ScheduleEntryView get proposed;

  @BuiltValueField(wireName: r'source_fingerprint')
  String get sourceFingerprint;

  SchedulePreview._();

  factory SchedulePreview([void updates(SchedulePreviewBuilder b)]) = _$SchedulePreview;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SchedulePreviewBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SchedulePreview> get serializer => _$SchedulePreviewSerializer();
}

class _$SchedulePreviewSerializer implements PrimitiveSerializer<SchedulePreview> {
  @override
  final Iterable<Type> types = const [SchedulePreview, _$SchedulePreview];

  @override
  final String wireName = r'SchedulePreview';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SchedulePreview object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'can_apply';
    yield serializers.serialize(
      object.canApply,
      specifiedType: const FullType(bool),
    );
    yield r'proposed';
    yield serializers.serialize(
      object.proposed,
      specifiedType: const FullType(ScheduleEntryView),
    );
    yield r'source_fingerprint';
    yield serializers.serialize(
      object.sourceFingerprint,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    SchedulePreview object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required SchedulePreviewBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'can_apply':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.canApply = valueDes;
          break;
        case r'proposed':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ScheduleEntryView),
          ) as ScheduleEntryView;
          result.proposed.replace(valueDes);
          break;
        case r'source_fingerprint':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.sourceFingerprint = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SchedulePreview deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SchedulePreviewBuilder();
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




