// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'assignment_warning.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const AssignmentWarningCodeEnum
_$assignmentWarningCodeEnum_SCHEDULE_WINDOW_UNKNOWN =
    const AssignmentWarningCodeEnum._('SCHEDULE_WINDOW_UNKNOWN');
const AssignmentWarningCodeEnum
_$assignmentWarningCodeEnum_CONTACT_STATUS_UNKNOWN =
    const AssignmentWarningCodeEnum._('CONTACT_STATUS_UNKNOWN');
const AssignmentWarningCodeEnum
_$assignmentWarningCodeEnum_AWAITING_ACCEPTANCE =
    const AssignmentWarningCodeEnum._('AWAITING_ACCEPTANCE');
const AssignmentWarningCodeEnum
_$assignmentWarningCodeEnum_OTHER_OUTSTANDING_ASSIGNMENTS =
    const AssignmentWarningCodeEnum._('OTHER_OUTSTANDING_ASSIGNMENTS');
const AssignmentWarningCodeEnum _$assignmentWarningCodeEnum_ACTIVE_OTHER_MATCH =
    const AssignmentWarningCodeEnum._('ACTIVE_OTHER_MATCH');

AssignmentWarningCodeEnum _$assignmentWarningCodeEnumValueOf(String name) {
  switch (name) {
    case 'SCHEDULE_WINDOW_UNKNOWN':
      return _$assignmentWarningCodeEnum_SCHEDULE_WINDOW_UNKNOWN;
    case 'CONTACT_STATUS_UNKNOWN':
      return _$assignmentWarningCodeEnum_CONTACT_STATUS_UNKNOWN;
    case 'AWAITING_ACCEPTANCE':
      return _$assignmentWarningCodeEnum_AWAITING_ACCEPTANCE;
    case 'OTHER_OUTSTANDING_ASSIGNMENTS':
      return _$assignmentWarningCodeEnum_OTHER_OUTSTANDING_ASSIGNMENTS;
    case 'ACTIVE_OTHER_MATCH':
      return _$assignmentWarningCodeEnum_ACTIVE_OTHER_MATCH;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<AssignmentWarningCodeEnum> _$assignmentWarningCodeEnumValues =
    BuiltSet<AssignmentWarningCodeEnum>(const <AssignmentWarningCodeEnum>[
      _$assignmentWarningCodeEnum_SCHEDULE_WINDOW_UNKNOWN,
      _$assignmentWarningCodeEnum_CONTACT_STATUS_UNKNOWN,
      _$assignmentWarningCodeEnum_AWAITING_ACCEPTANCE,
      _$assignmentWarningCodeEnum_OTHER_OUTSTANDING_ASSIGNMENTS,
      _$assignmentWarningCodeEnum_ACTIVE_OTHER_MATCH,
    ]);

Serializer<AssignmentWarningCodeEnum> _$assignmentWarningCodeEnumSerializer =
    _$AssignmentWarningCodeEnumSerializer();

class _$AssignmentWarningCodeEnumSerializer
    implements PrimitiveSerializer<AssignmentWarningCodeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'SCHEDULE_WINDOW_UNKNOWN': 'SCHEDULE_WINDOW_UNKNOWN',
    'CONTACT_STATUS_UNKNOWN': 'CONTACT_STATUS_UNKNOWN',
    'AWAITING_ACCEPTANCE': 'AWAITING_ACCEPTANCE',
    'OTHER_OUTSTANDING_ASSIGNMENTS': 'OTHER_OUTSTANDING_ASSIGNMENTS',
    'ACTIVE_OTHER_MATCH': 'ACTIVE_OTHER_MATCH',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'SCHEDULE_WINDOW_UNKNOWN': 'SCHEDULE_WINDOW_UNKNOWN',
    'CONTACT_STATUS_UNKNOWN': 'CONTACT_STATUS_UNKNOWN',
    'AWAITING_ACCEPTANCE': 'AWAITING_ACCEPTANCE',
    'OTHER_OUTSTANDING_ASSIGNMENTS': 'OTHER_OUTSTANDING_ASSIGNMENTS',
    'ACTIVE_OTHER_MATCH': 'ACTIVE_OTHER_MATCH',
  };

  @override
  final Iterable<Type> types = const <Type>[AssignmentWarningCodeEnum];
  @override
  final String wireName = 'AssignmentWarningCodeEnum';

  @override
  Object serialize(
    Serializers serializers,
    AssignmentWarningCodeEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  AssignmentWarningCodeEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => AssignmentWarningCodeEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$AssignmentWarning extends AssignmentWarning {
  @override
  final AssignmentWarningCodeEnum code;
  @override
  final BuiltList<String> relatedMatchIds;

  factory _$AssignmentWarning([
    void Function(AssignmentWarningBuilder)? updates,
  ]) => (AssignmentWarningBuilder()..update(updates))._build();

  _$AssignmentWarning._({required this.code, required this.relatedMatchIds})
    : super._();
  @override
  AssignmentWarning rebuild(void Function(AssignmentWarningBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AssignmentWarningBuilder toBuilder() =>
      AssignmentWarningBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AssignmentWarning &&
        code == other.code &&
        relatedMatchIds == other.relatedMatchIds;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, relatedMatchIds.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AssignmentWarning')
          ..add('code', code)
          ..add('relatedMatchIds', relatedMatchIds))
        .toString();
  }
}

class AssignmentWarningBuilder
    implements Builder<AssignmentWarning, AssignmentWarningBuilder> {
  _$AssignmentWarning? _$v;

  AssignmentWarningCodeEnum? _code;
  AssignmentWarningCodeEnum? get code => _$this._code;
  set code(AssignmentWarningCodeEnum? code) => _$this._code = code;

  ListBuilder<String>? _relatedMatchIds;
  ListBuilder<String> get relatedMatchIds =>
      _$this._relatedMatchIds ??= ListBuilder<String>();
  set relatedMatchIds(ListBuilder<String>? relatedMatchIds) =>
      _$this._relatedMatchIds = relatedMatchIds;

  AssignmentWarningBuilder() {
    AssignmentWarning._defaults(this);
  }

  AssignmentWarningBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _code = $v.code;
      _relatedMatchIds = $v.relatedMatchIds.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AssignmentWarning other) {
    _$v = other as _$AssignmentWarning;
  }

  @override
  void update(void Function(AssignmentWarningBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AssignmentWarning build() => _build();

  _$AssignmentWarning _build() {
    _$AssignmentWarning _$result;
    try {
      _$result =
          _$v ??
          _$AssignmentWarning._(
            code: BuiltValueNullFieldError.checkNotNull(
              code,
              r'AssignmentWarning',
              'code',
            ),
            relatedMatchIds: relatedMatchIds.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'relatedMatchIds';
        relatedMatchIds.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'AssignmentWarning',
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
