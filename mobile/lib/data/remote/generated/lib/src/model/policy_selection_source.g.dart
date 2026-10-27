// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'policy_selection_source.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const PolicySelectionSourceTypeEnum
_$policySelectionSourceTypeEnum_POLICY_SELECTION =
    const PolicySelectionSourceTypeEnum._('POLICY_SELECTION');

PolicySelectionSourceTypeEnum _$policySelectionSourceTypeEnumValueOf(
  String name,
) {
  switch (name) {
    case 'POLICY_SELECTION':
      return _$policySelectionSourceTypeEnum_POLICY_SELECTION;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<PolicySelectionSourceTypeEnum>
_$policySelectionSourceTypeEnumValues = BuiltSet<PolicySelectionSourceTypeEnum>(
  const <PolicySelectionSourceTypeEnum>[
    _$policySelectionSourceTypeEnum_POLICY_SELECTION,
  ],
);

Serializer<PolicySelectionSourceTypeEnum>
_$policySelectionSourceTypeEnumSerializer =
    _$PolicySelectionSourceTypeEnumSerializer();

class _$PolicySelectionSourceTypeEnumSerializer
    implements PrimitiveSerializer<PolicySelectionSourceTypeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'POLICY_SELECTION': 'POLICY_SELECTION',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'POLICY_SELECTION': 'POLICY_SELECTION',
  };

  @override
  final Iterable<Type> types = const <Type>[PolicySelectionSourceTypeEnum];
  @override
  final String wireName = 'PolicySelectionSourceTypeEnum';

  @override
  Object serialize(
    Serializers serializers,
    PolicySelectionSourceTypeEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  PolicySelectionSourceTypeEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => PolicySelectionSourceTypeEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$PolicySelectionSource extends PolicySelectionSource {
  @override
  final PolicySelectionPayload payload;
  @override
  final String? policyVersion;
  @override
  final BuiltList<BracketSourceDependency> sourceDependencies;
  @override
  final PolicySelectionSourceTypeEnum type;

  factory _$PolicySelectionSource([
    void Function(PolicySelectionSourceBuilder)? updates,
  ]) => (PolicySelectionSourceBuilder()..update(updates))._build();

  _$PolicySelectionSource._({
    required this.payload,
    this.policyVersion,
    required this.sourceDependencies,
    required this.type,
  }) : super._();
  @override
  PolicySelectionSource rebuild(
    void Function(PolicySelectionSourceBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  PolicySelectionSourceBuilder toBuilder() =>
      PolicySelectionSourceBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PolicySelectionSource &&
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
    return (newBuiltValueToStringHelper(r'PolicySelectionSource')
          ..add('payload', payload)
          ..add('policyVersion', policyVersion)
          ..add('sourceDependencies', sourceDependencies)
          ..add('type', type))
        .toString();
  }
}

class PolicySelectionSourceBuilder
    implements Builder<PolicySelectionSource, PolicySelectionSourceBuilder> {
  _$PolicySelectionSource? _$v;

  PolicySelectionPayloadBuilder? _payload;
  PolicySelectionPayloadBuilder get payload =>
      _$this._payload ??= PolicySelectionPayloadBuilder();
  set payload(PolicySelectionPayloadBuilder? payload) =>
      _$this._payload = payload;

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

  PolicySelectionSourceTypeEnum? _type;
  PolicySelectionSourceTypeEnum? get type => _$this._type;
  set type(PolicySelectionSourceTypeEnum? type) => _$this._type = type;

  PolicySelectionSourceBuilder() {
    PolicySelectionSource._defaults(this);
  }

  PolicySelectionSourceBuilder get _$this {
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
  void replace(PolicySelectionSource other) {
    _$v = other as _$PolicySelectionSource;
  }

  @override
  void update(void Function(PolicySelectionSourceBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PolicySelectionSource build() => _build();

  _$PolicySelectionSource _build() {
    _$PolicySelectionSource _$result;
    try {
      _$result =
          _$v ??
          _$PolicySelectionSource._(
            payload: payload.build(),
            policyVersion: policyVersion,
            sourceDependencies: sourceDependencies.build(),
            type: BuiltValueNullFieldError.checkNotNull(
              type,
              r'PolicySelectionSource',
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
          r'PolicySelectionSource',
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
