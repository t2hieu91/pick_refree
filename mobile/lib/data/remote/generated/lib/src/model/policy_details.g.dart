// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'policy_details.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const PolicyDetailsKindEnum _$policyDetailsKindEnum_POLICY =
    const PolicyDetailsKindEnum._('POLICY');

PolicyDetailsKindEnum _$policyDetailsKindEnumValueOf(String name) {
  switch (name) {
    case 'POLICY':
      return _$policyDetailsKindEnum_POLICY;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<PolicyDetailsKindEnum> _$policyDetailsKindEnumValues =
    BuiltSet<PolicyDetailsKindEnum>(const <PolicyDetailsKindEnum>[
      _$policyDetailsKindEnum_POLICY,
    ]);

Serializer<PolicyDetailsKindEnum> _$policyDetailsKindEnumSerializer =
    _$PolicyDetailsKindEnumSerializer();

class _$PolicyDetailsKindEnumSerializer
    implements PrimitiveSerializer<PolicyDetailsKindEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'POLICY': 'POLICY',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'POLICY': 'POLICY',
  };

  @override
  final Iterable<Type> types = const <Type>[PolicyDetailsKindEnum];
  @override
  final String wireName = 'PolicyDetailsKindEnum';

  @override
  Object serialize(
    Serializers serializers,
    PolicyDetailsKindEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  PolicyDetailsKindEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => PolicyDetailsKindEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$PolicyDetails extends PolicyDetails {
  @override
  final BuiltList<String> decisionIds;
  @override
  final PolicyDetailsKindEnum kind;

  factory _$PolicyDetails([void Function(PolicyDetailsBuilder)? updates]) =>
      (PolicyDetailsBuilder()..update(updates))._build();

  _$PolicyDetails._({required this.decisionIds, required this.kind})
    : super._();
  @override
  PolicyDetails rebuild(void Function(PolicyDetailsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PolicyDetailsBuilder toBuilder() => PolicyDetailsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PolicyDetails &&
        decisionIds == other.decisionIds &&
        kind == other.kind;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, decisionIds.hashCode);
    _$hash = $jc(_$hash, kind.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PolicyDetails')
          ..add('decisionIds', decisionIds)
          ..add('kind', kind))
        .toString();
  }
}

class PolicyDetailsBuilder
    implements Builder<PolicyDetails, PolicyDetailsBuilder> {
  _$PolicyDetails? _$v;

  ListBuilder<String>? _decisionIds;
  ListBuilder<String> get decisionIds =>
      _$this._decisionIds ??= ListBuilder<String>();
  set decisionIds(ListBuilder<String>? decisionIds) =>
      _$this._decisionIds = decisionIds;

  PolicyDetailsKindEnum? _kind;
  PolicyDetailsKindEnum? get kind => _$this._kind;
  set kind(PolicyDetailsKindEnum? kind) => _$this._kind = kind;

  PolicyDetailsBuilder() {
    PolicyDetails._defaults(this);
  }

  PolicyDetailsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _decisionIds = $v.decisionIds.toBuilder();
      _kind = $v.kind;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PolicyDetails other) {
    _$v = other as _$PolicyDetails;
  }

  @override
  void update(void Function(PolicyDetailsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PolicyDetails build() => _build();

  _$PolicyDetails _build() {
    _$PolicyDetails _$result;
    try {
      _$result =
          _$v ??
          _$PolicyDetails._(
            decisionIds: decisionIds.build(),
            kind: BuiltValueNullFieldError.checkNotNull(
              kind,
              r'PolicyDetails',
              'kind',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'decisionIds';
        decisionIds.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'PolicyDetails',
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
