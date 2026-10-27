// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'loser_source.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const LoserSourceTypeEnum _$loserSourceTypeEnum_LOSER_OF_MATCH =
    const LoserSourceTypeEnum._('LOSER_OF_MATCH');

LoserSourceTypeEnum _$loserSourceTypeEnumValueOf(String name) {
  switch (name) {
    case 'LOSER_OF_MATCH':
      return _$loserSourceTypeEnum_LOSER_OF_MATCH;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<LoserSourceTypeEnum> _$loserSourceTypeEnumValues =
    BuiltSet<LoserSourceTypeEnum>(const <LoserSourceTypeEnum>[
      _$loserSourceTypeEnum_LOSER_OF_MATCH,
    ]);

Serializer<LoserSourceTypeEnum> _$loserSourceTypeEnumSerializer =
    _$LoserSourceTypeEnumSerializer();

class _$LoserSourceTypeEnumSerializer
    implements PrimitiveSerializer<LoserSourceTypeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'LOSER_OF_MATCH': 'LOSER_OF_MATCH',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'LOSER_OF_MATCH': 'LOSER_OF_MATCH',
  };

  @override
  final Iterable<Type> types = const <Type>[LoserSourceTypeEnum];
  @override
  final String wireName = 'LoserSourceTypeEnum';

  @override
  Object serialize(
    Serializers serializers,
    LoserSourceTypeEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  LoserSourceTypeEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => LoserSourceTypeEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$LoserSource extends LoserSource {
  @override
  final MatchSourcePayload payload;
  @override
  final String? policyVersion;
  @override
  final BuiltList<BracketSourceDependency> sourceDependencies;
  @override
  final LoserSourceTypeEnum type;

  factory _$LoserSource([void Function(LoserSourceBuilder)? updates]) =>
      (LoserSourceBuilder()..update(updates))._build();

  _$LoserSource._({
    required this.payload,
    this.policyVersion,
    required this.sourceDependencies,
    required this.type,
  }) : super._();
  @override
  LoserSource rebuild(void Function(LoserSourceBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  LoserSourceBuilder toBuilder() => LoserSourceBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is LoserSource &&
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
    return (newBuiltValueToStringHelper(r'LoserSource')
          ..add('payload', payload)
          ..add('policyVersion', policyVersion)
          ..add('sourceDependencies', sourceDependencies)
          ..add('type', type))
        .toString();
  }
}

class LoserSourceBuilder implements Builder<LoserSource, LoserSourceBuilder> {
  _$LoserSource? _$v;

  MatchSourcePayloadBuilder? _payload;
  MatchSourcePayloadBuilder get payload =>
      _$this._payload ??= MatchSourcePayloadBuilder();
  set payload(MatchSourcePayloadBuilder? payload) => _$this._payload = payload;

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

  LoserSourceTypeEnum? _type;
  LoserSourceTypeEnum? get type => _$this._type;
  set type(LoserSourceTypeEnum? type) => _$this._type = type;

  LoserSourceBuilder() {
    LoserSource._defaults(this);
  }

  LoserSourceBuilder get _$this {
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
  void replace(LoserSource other) {
    _$v = other as _$LoserSource;
  }

  @override
  void update(void Function(LoserSourceBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  LoserSource build() => _build();

  _$LoserSource _build() {
    _$LoserSource _$result;
    try {
      _$result =
          _$v ??
          _$LoserSource._(
            payload: payload.build(),
            policyVersion: policyVersion,
            sourceDependencies: sourceDependencies.build(),
            type: BuiltValueNullFieldError.checkNotNull(
              type,
              r'LoserSource',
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
          r'LoserSource',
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
