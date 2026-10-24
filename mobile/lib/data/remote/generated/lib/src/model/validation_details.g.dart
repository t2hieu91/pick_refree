// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'validation_details.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const ValidationDetailsKindEnum _$validationDetailsKindEnum_VALIDATION =
    const ValidationDetailsKindEnum._('VALIDATION');

ValidationDetailsKindEnum _$validationDetailsKindEnumValueOf(String name) {
  switch (name) {
    case 'VALIDATION':
      return _$validationDetailsKindEnum_VALIDATION;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ValidationDetailsKindEnum> _$validationDetailsKindEnumValues =
    BuiltSet<ValidationDetailsKindEnum>(const <ValidationDetailsKindEnum>[
      _$validationDetailsKindEnum_VALIDATION,
    ]);

Serializer<ValidationDetailsKindEnum> _$validationDetailsKindEnumSerializer =
    _$ValidationDetailsKindEnumSerializer();

class _$ValidationDetailsKindEnumSerializer
    implements PrimitiveSerializer<ValidationDetailsKindEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'VALIDATION': 'VALIDATION',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'VALIDATION': 'VALIDATION',
  };

  @override
  final Iterable<Type> types = const <Type>[ValidationDetailsKindEnum];
  @override
  final String wireName = 'ValidationDetailsKindEnum';

  @override
  Object serialize(
    Serializers serializers,
    ValidationDetailsKindEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  ValidationDetailsKindEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => ValidationDetailsKindEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$ValidationDetails extends ValidationDetails {
  @override
  final BuiltList<ValidationIssue> issues;
  @override
  final ValidationDetailsKindEnum kind;

  factory _$ValidationDetails([
    void Function(ValidationDetailsBuilder)? updates,
  ]) => (ValidationDetailsBuilder()..update(updates))._build();

  _$ValidationDetails._({required this.issues, required this.kind}) : super._();
  @override
  ValidationDetails rebuild(void Function(ValidationDetailsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ValidationDetailsBuilder toBuilder() =>
      ValidationDetailsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ValidationDetails &&
        issues == other.issues &&
        kind == other.kind;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, issues.hashCode);
    _$hash = $jc(_$hash, kind.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ValidationDetails')
          ..add('issues', issues)
          ..add('kind', kind))
        .toString();
  }
}

class ValidationDetailsBuilder
    implements Builder<ValidationDetails, ValidationDetailsBuilder> {
  _$ValidationDetails? _$v;

  ListBuilder<ValidationIssue>? _issues;
  ListBuilder<ValidationIssue> get issues =>
      _$this._issues ??= ListBuilder<ValidationIssue>();
  set issues(ListBuilder<ValidationIssue>? issues) => _$this._issues = issues;

  ValidationDetailsKindEnum? _kind;
  ValidationDetailsKindEnum? get kind => _$this._kind;
  set kind(ValidationDetailsKindEnum? kind) => _$this._kind = kind;

  ValidationDetailsBuilder() {
    ValidationDetails._defaults(this);
  }

  ValidationDetailsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _issues = $v.issues.toBuilder();
      _kind = $v.kind;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ValidationDetails other) {
    _$v = other as _$ValidationDetails;
  }

  @override
  void update(void Function(ValidationDetailsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ValidationDetails build() => _build();

  _$ValidationDetails _build() {
    _$ValidationDetails _$result;
    try {
      _$result =
          _$v ??
          _$ValidationDetails._(
            issues: issues.build(),
            kind: BuiltValueNullFieldError.checkNotNull(
              kind,
              r'ValidationDetails',
              'kind',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'issues';
        issues.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ValidationDetails',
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
