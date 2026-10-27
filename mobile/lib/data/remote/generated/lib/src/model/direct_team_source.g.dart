// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'direct_team_source.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const DirectTeamSourceTypeEnum _$directTeamSourceTypeEnum_DIRECT_TEAM =
    const DirectTeamSourceTypeEnum._('DIRECT_TEAM');

DirectTeamSourceTypeEnum _$directTeamSourceTypeEnumValueOf(String name) {
  switch (name) {
    case 'DIRECT_TEAM':
      return _$directTeamSourceTypeEnum_DIRECT_TEAM;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<DirectTeamSourceTypeEnum> _$directTeamSourceTypeEnumValues =
    BuiltSet<DirectTeamSourceTypeEnum>(const <DirectTeamSourceTypeEnum>[
      _$directTeamSourceTypeEnum_DIRECT_TEAM,
    ]);

Serializer<DirectTeamSourceTypeEnum> _$directTeamSourceTypeEnumSerializer =
    _$DirectTeamSourceTypeEnumSerializer();

class _$DirectTeamSourceTypeEnumSerializer
    implements PrimitiveSerializer<DirectTeamSourceTypeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'DIRECT_TEAM': 'DIRECT_TEAM',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'DIRECT_TEAM': 'DIRECT_TEAM',
  };

  @override
  final Iterable<Type> types = const <Type>[DirectTeamSourceTypeEnum];
  @override
  final String wireName = 'DirectTeamSourceTypeEnum';

  @override
  Object serialize(
    Serializers serializers,
    DirectTeamSourceTypeEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  DirectTeamSourceTypeEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => DirectTeamSourceTypeEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$DirectTeamSource extends DirectTeamSource {
  @override
  final DirectTeamPayload payload;
  @override
  final String? policyVersion;
  @override
  final BuiltList<BracketSourceDependency> sourceDependencies;
  @override
  final DirectTeamSourceTypeEnum type;

  factory _$DirectTeamSource([
    void Function(DirectTeamSourceBuilder)? updates,
  ]) => (DirectTeamSourceBuilder()..update(updates))._build();

  _$DirectTeamSource._({
    required this.payload,
    this.policyVersion,
    required this.sourceDependencies,
    required this.type,
  }) : super._();
  @override
  DirectTeamSource rebuild(void Function(DirectTeamSourceBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  DirectTeamSourceBuilder toBuilder() =>
      DirectTeamSourceBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is DirectTeamSource &&
        payload == other.payload &&
        policyVersion == other.policyVersion &&
        sourceDependencies == other.sourceDependencies &&
        type == other.type;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, payload.hashCode);
    _$hash = $jc(_$hash, policyVersion.hashCode);
    _$hash = $jc(_$hash, sourceDependencies.hashCode);
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'DirectTeamSource')
          ..add('payload', payload)
          ..add('policyVersion', policyVersion)
          ..add('sourceDependencies', sourceDependencies)
          ..add('type', type))
        .toString();
  }
}

class DirectTeamSourceBuilder
    implements Builder<DirectTeamSource, DirectTeamSourceBuilder> {
  _$DirectTeamSource? _$v;

  DirectTeamPayloadBuilder? _payload;
  DirectTeamPayloadBuilder get payload =>
      _$this._payload ??= DirectTeamPayloadBuilder();
  set payload(DirectTeamPayloadBuilder? payload) => _$this._payload = payload;

  String? _policyVersion;
  String? get policyVersion => _$this._policyVersion;
  set policyVersion(String? policyVersion) =>
      _$this._policyVersion = policyVersion;

  ListBuilder<BracketSourceDependency>? _sourceDependencies;
  ListBuilder<BracketSourceDependency> get sourceDependencies =>
      _$this._sourceDependencies ??= ListBuilder<BracketSourceDependency>();
  set sourceDependencies(
    ListBuilder<BracketSourceDependency>? sourceDependencies,
  ) => _$this._sourceDependencies = sourceDependencies;

  DirectTeamSourceTypeEnum? _type;
  DirectTeamSourceTypeEnum? get type => _$this._type;
  set type(DirectTeamSourceTypeEnum? type) => _$this._type = type;

  DirectTeamSourceBuilder() {
    DirectTeamSource._defaults(this);
  }

  DirectTeamSourceBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _payload = $v.payload.toBuilder();
      _policyVersion = $v.policyVersion;
      _sourceDependencies = $v.sourceDependencies.toBuilder();
      _type = $v.type;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(DirectTeamSource other) {
    _$v = other as _$DirectTeamSource;
  }

  @override
  void update(void Function(DirectTeamSourceBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  DirectTeamSource build() => _build();

  _$DirectTeamSource _build() {
    _$DirectTeamSource _$result;
    try {
      _$result =
          _$v ??
          _$DirectTeamSource._(
            payload: payload.build(),
            policyVersion: policyVersion,
            sourceDependencies: sourceDependencies.build(),
            type: BuiltValueNullFieldError.checkNotNull(
              type,
              r'DirectTeamSource',
              'type',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'payload';
        payload.build();

        _$failedField = 'sourceDependencies';
        sourceDependencies.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'DirectTeamSource',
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
