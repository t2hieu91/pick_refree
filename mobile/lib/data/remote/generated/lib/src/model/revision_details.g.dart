// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'revision_details.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const RevisionDetailsKindEnum _$revisionDetailsKindEnum_REVISION =
    const RevisionDetailsKindEnum._('REVISION');

RevisionDetailsKindEnum _$revisionDetailsKindEnumValueOf(String name) {
  switch (name) {
    case 'REVISION':
      return _$revisionDetailsKindEnum_REVISION;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<RevisionDetailsKindEnum> _$revisionDetailsKindEnumValues =
    BuiltSet<RevisionDetailsKindEnum>(const <RevisionDetailsKindEnum>[
      _$revisionDetailsKindEnum_REVISION,
    ]);

Serializer<RevisionDetailsKindEnum> _$revisionDetailsKindEnumSerializer =
    _$RevisionDetailsKindEnumSerializer();

class _$RevisionDetailsKindEnumSerializer
    implements PrimitiveSerializer<RevisionDetailsKindEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'REVISION': 'REVISION',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'REVISION': 'REVISION',
  };

  @override
  final Iterable<Type> types = const <Type>[RevisionDetailsKindEnum];
  @override
  final String wireName = 'RevisionDetailsKindEnum';

  @override
  Object serialize(
    Serializers serializers,
    RevisionDetailsKindEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  RevisionDetailsKindEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => RevisionDetailsKindEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$RevisionDetails extends RevisionDetails {
  @override
  final ExecutionHead currentHead;
  @override
  final RevisionDetailsKindEnum kind;

  factory _$RevisionDetails([void Function(RevisionDetailsBuilder)? updates]) =>
      (RevisionDetailsBuilder()..update(updates))._build();

  _$RevisionDetails._({required this.currentHead, required this.kind})
    : super._();
  @override
  RevisionDetails rebuild(void Function(RevisionDetailsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RevisionDetailsBuilder toBuilder() => RevisionDetailsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RevisionDetails &&
        currentHead == other.currentHead &&
        kind == other.kind;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, currentHead.hashCode);
    _$hash = $jc(_$hash, kind.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RevisionDetails')
          ..add('currentHead', currentHead)
          ..add('kind', kind))
        .toString();
  }
}

class RevisionDetailsBuilder
    implements Builder<RevisionDetails, RevisionDetailsBuilder> {
  _$RevisionDetails? _$v;

  ExecutionHeadBuilder? _currentHead;
  ExecutionHeadBuilder get currentHead =>
      _$this._currentHead ??= ExecutionHeadBuilder();
  set currentHead(ExecutionHeadBuilder? currentHead) =>
      _$this._currentHead = currentHead;

  RevisionDetailsKindEnum? _kind;
  RevisionDetailsKindEnum? get kind => _$this._kind;
  set kind(RevisionDetailsKindEnum? kind) => _$this._kind = kind;

  RevisionDetailsBuilder() {
    RevisionDetails._defaults(this);
  }

  RevisionDetailsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _currentHead = $v.currentHead.toBuilder();
      _kind = $v.kind;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RevisionDetails other) {
    _$v = other as _$RevisionDetails;
  }

  @override
  void update(void Function(RevisionDetailsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RevisionDetails build() => _build();

  _$RevisionDetails _build() {
    _$RevisionDetails _$result;
    try {
      _$result =
          _$v ??
          _$RevisionDetails._(
            currentHead: currentHead.build(),
            kind: BuiltValueNullFieldError.checkNotNull(
              kind,
              r'RevisionDetails',
              'kind',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'currentHead';
        currentHead.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'RevisionDetails',
          _$failedField,
          e.toString(),
        );
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
