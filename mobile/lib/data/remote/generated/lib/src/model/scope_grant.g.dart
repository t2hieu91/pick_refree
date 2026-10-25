// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'scope_grant.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const ScopeGrantRoleEnum _$scopeGrantRoleEnum_ADMIN =
    const ScopeGrantRoleEnum._('ADMIN');
const ScopeGrantRoleEnum _$scopeGrantRoleEnum_REFEREE =
    const ScopeGrantRoleEnum._('REFEREE');

ScopeGrantRoleEnum _$scopeGrantRoleEnumValueOf(String name) {
  switch (name) {
    case 'ADMIN':
      return _$scopeGrantRoleEnum_ADMIN;
    case 'REFEREE':
      return _$scopeGrantRoleEnum_REFEREE;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ScopeGrantRoleEnum> _$scopeGrantRoleEnumValues =
    BuiltSet<ScopeGrantRoleEnum>(const <ScopeGrantRoleEnum>[
      _$scopeGrantRoleEnum_ADMIN,
      _$scopeGrantRoleEnum_REFEREE,
    ]);

Serializer<ScopeGrantRoleEnum> _$scopeGrantRoleEnumSerializer =
    _$ScopeGrantRoleEnumSerializer();

class _$ScopeGrantRoleEnumSerializer
    implements PrimitiveSerializer<ScopeGrantRoleEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'ADMIN': 'ADMIN',
    'REFEREE': 'REFEREE',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'ADMIN': 'ADMIN',
    'REFEREE': 'REFEREE',
  };

  @override
  final Iterable<Type> types = const <Type>[ScopeGrantRoleEnum];
  @override
  final String wireName = 'ScopeGrantRoleEnum';

  @override
  Object serialize(
    Serializers serializers,
    ScopeGrantRoleEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  ScopeGrantRoleEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => ScopeGrantRoleEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$ScopeGrant extends ScopeGrant {
  @override
  final String? divisionId;
  @override
  final String? matchId;
  @override
  final ScopeGrantRoleEnum role;
  @override
  final String tournamentId;

  factory _$ScopeGrant([void Function(ScopeGrantBuilder)? updates]) =>
      (ScopeGrantBuilder()..update(updates))._build();

  _$ScopeGrant._({
    this.divisionId,
    this.matchId,
    required this.role,
    required this.tournamentId,
  }) : super._();
  @override
  ScopeGrant rebuild(void Function(ScopeGrantBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ScopeGrantBuilder toBuilder() => ScopeGrantBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ScopeGrant &&
        divisionId == other.divisionId &&
        matchId == other.matchId &&
        role == other.role &&
        tournamentId == other.tournamentId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, divisionId.hashCode);
    _$hash = $jc(_$hash, matchId.hashCode);
    _$hash = $jc(_$hash, role.hashCode);
    _$hash = $jc(_$hash, tournamentId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ScopeGrant')
          ..add('divisionId', divisionId)
          ..add('matchId', matchId)
          ..add('role', role)
          ..add('tournamentId', tournamentId))
        .toString();
  }
}

class ScopeGrantBuilder implements Builder<ScopeGrant, ScopeGrantBuilder> {
  _$ScopeGrant? _$v;

  String? _divisionId;
  String? get divisionId => _$this._divisionId;
  set divisionId(String? divisionId) => _$this._divisionId = divisionId;

  String? _matchId;
  String? get matchId => _$this._matchId;
  set matchId(String? matchId) => _$this._matchId = matchId;

  ScopeGrantRoleEnum? _role;
  ScopeGrantRoleEnum? get role => _$this._role;
  set role(ScopeGrantRoleEnum? role) => _$this._role = role;

  String? _tournamentId;
  String? get tournamentId => _$this._tournamentId;
  set tournamentId(String? tournamentId) => _$this._tournamentId = tournamentId;

  ScopeGrantBuilder() {
    ScopeGrant._defaults(this);
  }

  ScopeGrantBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _divisionId = $v.divisionId;
      _matchId = $v.matchId;
      _role = $v.role;
      _tournamentId = $v.tournamentId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ScopeGrant other) {
    _$v = other as _$ScopeGrant;
  }

  @override
  void update(void Function(ScopeGrantBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ScopeGrant build() => _build();

  _$ScopeGrant _build() {
    final _$result =
        _$v ??
        _$ScopeGrant._(
          divisionId: divisionId,
          matchId: matchId,
          role: BuiltValueNullFieldError.checkNotNull(
            role,
            r'ScopeGrant',
            'role',
          ),
          tournamentId: BuiltValueNullFieldError.checkNotNull(
            tournamentId,
            r'ScopeGrant',
            'tournamentId',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
