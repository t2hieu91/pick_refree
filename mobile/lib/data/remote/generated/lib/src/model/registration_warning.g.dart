// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'registration_warning.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const RegistrationWarningCodeEnum
_$registrationWarningCodeEnum_DUPLICATE_PLAYER_NAME =
    const RegistrationWarningCodeEnum._('DUPLICATE_PLAYER_NAME');
const RegistrationWarningCodeEnum
_$registrationWarningCodeEnum_DUPLICATE_TEAM_PAIR =
    const RegistrationWarningCodeEnum._('DUPLICATE_TEAM_PAIR');
const RegistrationWarningCodeEnum
_$registrationWarningCodeEnum_PLAYER_IN_OTHER_TEAM =
    const RegistrationWarningCodeEnum._('PLAYER_IN_OTHER_TEAM');

RegistrationWarningCodeEnum _$registrationWarningCodeEnumValueOf(String name) {
  switch (name) {
    case 'DUPLICATE_PLAYER_NAME':
      return _$registrationWarningCodeEnum_DUPLICATE_PLAYER_NAME;
    case 'DUPLICATE_TEAM_PAIR':
      return _$registrationWarningCodeEnum_DUPLICATE_TEAM_PAIR;
    case 'PLAYER_IN_OTHER_TEAM':
      return _$registrationWarningCodeEnum_PLAYER_IN_OTHER_TEAM;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<RegistrationWarningCodeEnum>
_$registrationWarningCodeEnumValues = BuiltSet<RegistrationWarningCodeEnum>(
  const <RegistrationWarningCodeEnum>[
    _$registrationWarningCodeEnum_DUPLICATE_PLAYER_NAME,
    _$registrationWarningCodeEnum_DUPLICATE_TEAM_PAIR,
    _$registrationWarningCodeEnum_PLAYER_IN_OTHER_TEAM,
  ],
);

Serializer<RegistrationWarningCodeEnum>
_$registrationWarningCodeEnumSerializer =
    _$RegistrationWarningCodeEnumSerializer();

class _$RegistrationWarningCodeEnumSerializer
    implements PrimitiveSerializer<RegistrationWarningCodeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'DUPLICATE_PLAYER_NAME': 'DUPLICATE_PLAYER_NAME',
    'DUPLICATE_TEAM_PAIR': 'DUPLICATE_TEAM_PAIR',
    'PLAYER_IN_OTHER_TEAM': 'PLAYER_IN_OTHER_TEAM',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'DUPLICATE_PLAYER_NAME': 'DUPLICATE_PLAYER_NAME',
    'DUPLICATE_TEAM_PAIR': 'DUPLICATE_TEAM_PAIR',
    'PLAYER_IN_OTHER_TEAM': 'PLAYER_IN_OTHER_TEAM',
  };

  @override
  final Iterable<Type> types = const <Type>[RegistrationWarningCodeEnum];
  @override
  final String wireName = 'RegistrationWarningCodeEnum';

  @override
  Object serialize(
    Serializers serializers,
    RegistrationWarningCodeEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  RegistrationWarningCodeEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => RegistrationWarningCodeEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$RegistrationWarning extends RegistrationWarning {
  @override
  final RegistrationWarningCodeEnum code;
  @override
  final BuiltList<String> entityIds;

  factory _$RegistrationWarning([
    void Function(RegistrationWarningBuilder)? updates,
  ]) => (RegistrationWarningBuilder()..update(updates))._build();

  _$RegistrationWarning._({required this.code, required this.entityIds})
    : super._();
  @override
  RegistrationWarning rebuild(
    void Function(RegistrationWarningBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  RegistrationWarningBuilder toBuilder() =>
      RegistrationWarningBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RegistrationWarning &&
        code == other.code &&
        entityIds == other.entityIds;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, entityIds.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RegistrationWarning')
          ..add('code', code)
          ..add('entityIds', entityIds))
        .toString();
  }
}

class RegistrationWarningBuilder
    implements Builder<RegistrationWarning, RegistrationWarningBuilder> {
  _$RegistrationWarning? _$v;

  RegistrationWarningCodeEnum? _code;
  RegistrationWarningCodeEnum? get code => _$this._code;
  set code(RegistrationWarningCodeEnum? code) => _$this._code = code;

  ListBuilder<String>? _entityIds;
  ListBuilder<String> get entityIds =>
      _$this._entityIds ??= ListBuilder<String>();
  set entityIds(ListBuilder<String>? entityIds) =>
      _$this._entityIds = entityIds;

  RegistrationWarningBuilder() {
    RegistrationWarning._defaults(this);
  }

  RegistrationWarningBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _code = $v.code;
      _entityIds = $v.entityIds.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RegistrationWarning other) {
    _$v = other as _$RegistrationWarning;
  }

  @override
  void update(void Function(RegistrationWarningBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RegistrationWarning build() => _build();

  _$RegistrationWarning _build() {
    _$RegistrationWarning _$result;
    try {
      _$result =
          _$v ??
          _$RegistrationWarning._(
            code: BuiltValueNullFieldError.checkNotNull(
              code,
              r'RegistrationWarning',
              'code',
            ),
            entityIds: entityIds.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'entityIds';
        entityIds.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'RegistrationWarning',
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
