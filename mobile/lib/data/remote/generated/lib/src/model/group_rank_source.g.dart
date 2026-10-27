// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'group_rank_source.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const GroupRankSourceTypeEnum _$groupRankSourceTypeEnum_GROUP_RANK =
    const GroupRankSourceTypeEnum._('GROUP_RANK');

GroupRankSourceTypeEnum _$groupRankSourceTypeEnumValueOf(String name) {
  switch (name) {
    case 'GROUP_RANK':
      return _$groupRankSourceTypeEnum_GROUP_RANK;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<GroupRankSourceTypeEnum> _$groupRankSourceTypeEnumValues =
    BuiltSet<GroupRankSourceTypeEnum>(const <GroupRankSourceTypeEnum>[
      _$groupRankSourceTypeEnum_GROUP_RANK,
    ]);

Serializer<GroupRankSourceTypeEnum> _$groupRankSourceTypeEnumSerializer =
    _$GroupRankSourceTypeEnumSerializer();

class _$GroupRankSourceTypeEnumSerializer
    implements PrimitiveSerializer<GroupRankSourceTypeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'GROUP_RANK': 'GROUP_RANK',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'GROUP_RANK': 'GROUP_RANK',
  };

  @override
  final Iterable<Type> types = const <Type>[GroupRankSourceTypeEnum];
  @override
  final String wireName = 'GroupRankSourceTypeEnum';

  @override
  Object serialize(
    Serializers serializers,
    GroupRankSourceTypeEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  GroupRankSourceTypeEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => GroupRankSourceTypeEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$GroupRankSource extends GroupRankSource {
  @override
  final GroupRankPayload payload;
  @override
  final String? policyVersion;
  @override
  final BuiltList<BracketSourceDependency> sourceDependencies;
  @override
  final GroupRankSourceTypeEnum type;

  factory _$GroupRankSource([void Function(GroupRankSourceBuilder)? updates]) =>
      (GroupRankSourceBuilder()..update(updates))._build();

  _$GroupRankSource._({
    required this.payload,
    this.policyVersion,
    required this.sourceDependencies,
    required this.type,
  }) : super._();
  @override
  GroupRankSource rebuild(void Function(GroupRankSourceBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GroupRankSourceBuilder toBuilder() => GroupRankSourceBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GroupRankSource &&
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
    return (newBuiltValueToStringHelper(r'GroupRankSource')
          ..add('payload', payload)
          ..add('policyVersion', policyVersion)
          ..add('sourceDependencies', sourceDependencies)
          ..add('type', type))
        .toString();
  }
}

class GroupRankSourceBuilder
    implements Builder<GroupRankSource, GroupRankSourceBuilder> {
  _$GroupRankSource? _$v;

  GroupRankPayloadBuilder? _payload;
  GroupRankPayloadBuilder get payload =>
      _$this._payload ??= GroupRankPayloadBuilder();
  set payload(GroupRankPayloadBuilder? payload) => _$this._payload = payload;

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

  GroupRankSourceTypeEnum? _type;
  GroupRankSourceTypeEnum? get type => _$this._type;
  set type(GroupRankSourceTypeEnum? type) => _$this._type = type;

  GroupRankSourceBuilder() {
    GroupRankSource._defaults(this);
  }

  GroupRankSourceBuilder get _$this {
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
  void replace(GroupRankSource other) {
    _$v = other as _$GroupRankSource;
  }

  @override
  void update(void Function(GroupRankSourceBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GroupRankSource build() => _build();

  _$GroupRankSource _build() {
    _$GroupRankSource _$result;
    try {
      _$result =
          _$v ??
          _$GroupRankSource._(
            payload: payload.build(),
            policyVersion: policyVersion,
            sourceDependencies: sourceDependencies.build(),
            type: BuiltValueNullFieldError.checkNotNull(
              type,
              r'GroupRankSource',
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
          r'GroupRankSource',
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
