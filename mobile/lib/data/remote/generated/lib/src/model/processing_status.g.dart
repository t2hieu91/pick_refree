// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'processing_status.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const ProcessingStatus _$ACCEPTED = const ProcessingStatus._('ACCEPTED');
const ProcessingStatus _$DUPLICATE = const ProcessingStatus._('DUPLICATE');
const ProcessingStatus _$REANCHOR_REQUIRED = const ProcessingStatus._(
  'REANCHOR_REQUIRED',
);
const ProcessingStatus _$REJECTED = const ProcessingStatus._('REJECTED');
const ProcessingStatus _$REVIEW_REQUIRED = const ProcessingStatus._(
  'REVIEW_REQUIRED',
);

ProcessingStatus _$valueOf(String name) {
  switch (name) {
    case 'ACCEPTED':
      return _$ACCEPTED;
    case 'DUPLICATE':
      return _$DUPLICATE;
    case 'REANCHOR_REQUIRED':
      return _$REANCHOR_REQUIRED;
    case 'REJECTED':
      return _$REJECTED;
    case 'REVIEW_REQUIRED':
      return _$REVIEW_REQUIRED;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ProcessingStatus> _$values = BuiltSet<ProcessingStatus>(
  const <ProcessingStatus>[
    _$ACCEPTED,
    _$DUPLICATE,
    _$REANCHOR_REQUIRED,
    _$REJECTED,
    _$REVIEW_REQUIRED,
  ],
);

class _$ProcessingStatusMeta {
  const _$ProcessingStatusMeta();
  ProcessingStatus get ACCEPTED => _$ACCEPTED;
  ProcessingStatus get DUPLICATE => _$DUPLICATE;
  ProcessingStatus get REANCHOR_REQUIRED => _$REANCHOR_REQUIRED;
  ProcessingStatus get REJECTED => _$REJECTED;
  ProcessingStatus get REVIEW_REQUIRED => _$REVIEW_REQUIRED;
  ProcessingStatus valueOf(String name) => _$valueOf(name);
  BuiltSet<ProcessingStatus> get values => _$values;
}

mixin _$ProcessingStatusMixin {
  // ignore: non_constant_identifier_names
  _$ProcessingStatusMeta get ProcessingStatus => const _$ProcessingStatusMeta();
}

Serializer<ProcessingStatus> _$processingStatusSerializer =
    _$ProcessingStatusSerializer();

class _$ProcessingStatusSerializer
    implements PrimitiveSerializer<ProcessingStatus> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'ACCEPTED': 'ACCEPTED',
    'DUPLICATE': 'DUPLICATE',
    'REANCHOR_REQUIRED': 'REANCHOR_REQUIRED',
    'REJECTED': 'REJECTED',
    'REVIEW_REQUIRED': 'REVIEW_REQUIRED',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'ACCEPTED': 'ACCEPTED',
    'DUPLICATE': 'DUPLICATE',
    'REANCHOR_REQUIRED': 'REANCHOR_REQUIRED',
    'REJECTED': 'REJECTED',
    'REVIEW_REQUIRED': 'REVIEW_REQUIRED',
  };

  @override
  final Iterable<Type> types = const <Type>[ProcessingStatus];
  @override
  final String wireName = 'ProcessingStatus';

  @override
  Object serialize(
    Serializers serializers,
    ProcessingStatus object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  ProcessingStatus deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => ProcessingStatus.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
