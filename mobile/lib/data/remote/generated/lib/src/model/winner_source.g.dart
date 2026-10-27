// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'winner_source.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const WinnerSourceTypeEnum _$winnerSourceTypeEnum_WINNER_OF_MATCH =
    const WinnerSourceTypeEnum._('WINNER_OF_MATCH');

WinnerSourceTypeEnum _$winnerSourceTypeEnumValueOf(String name) {
  switch (name) {
    case 'WINNER_OF_MATCH':
      return _$winnerSourceTypeEnum_WINNER_OF_MATCH;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<WinnerSourceTypeEnum> _$winnerSourceTypeEnumValues =
    BuiltSet<WinnerSourceTypeEnum>(const <WinnerSourceTypeEnum>[
      _$winnerSourceTypeEnum_WINNER_OF_MATCH,
    ]);

Serializer<WinnerSourceTypeEnum> _$winnerSourceTypeEnumSerializer =
    _$WinnerSourceTypeEnumSerializer();

class _$WinnerSourceTypeEnumSerializer
    implements PrimitiveSerializer<WinnerSourceTypeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'WINNER_OF_MATCH': 'WINNER_OF_MATCH',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'WINNER_OF_MATCH': 'WINNER_OF_MATCH',
  };

  @override
  final Iterable<Type> types = const <Type>[WinnerSourceTypeEnum];
  @override
  final String wireName = 'WinnerSourceTypeEnum';

  @override
  Object serialize(
    Serializers serializers,
    WinnerSourceTypeEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  WinnerSourceTypeEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => WinnerSourceTypeEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$WinnerSource extends WinnerSource {
  @override
  final MatchSourcePayload payload;
  @override
  final String? policyVersion;
  @override
  final BuiltList<BracketSourceDependency> sourceDependencies;
  @override
  final WinnerSourceTypeEnum type;

  factory _$WinnerSource([void Function(WinnerSourceBuilder)? updates]) =>
      (WinnerSourceBuilder()..update(updates))._build();

  _$WinnerSource._({
    required this.payload,
    this.policyVersion,
    required this.sourceDependencies,
    required this.type,
  }) : super._();
  @override
  WinnerSource rebuild(void Function(WinnerSourceBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  WinnerSourceBuilder toBuilder() => WinnerSourceBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is WinnerSource &&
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
    return (newBuiltValueToStringHelper(r'WinnerSource')
          ..add('payload', payload)
          ..add('policyVersion', policyVersion)
          ..add('sourceDependencies', sourceDependencies)
          ..add('type', type))
        .toString();
  }
}

class WinnerSourceBuilder
    implements Builder<WinnerSource, WinnerSourceBuilder> {
  _$WinnerSource? _$v;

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

  WinnerSourceTypeEnum? _type;
  WinnerSourceTypeEnum? get type => _$this._type;
  set type(WinnerSourceTypeEnum? type) => _$this._type = type;

  WinnerSourceBuilder() {
    WinnerSource._defaults(this);
  }

  WinnerSourceBuilder get _$this {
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
  void replace(WinnerSource other) {
    _$v = other as _$WinnerSource;
  }

  @override
  void update(void Function(WinnerSourceBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  WinnerSource build() => _build();

  _$WinnerSource _build() {
    _$WinnerSource _$result;
    try {
      _$result =
          _$v ??
          _$WinnerSource._(
            payload: payload.build(),
            policyVersion: policyVersion,
            sourceDependencies: sourceDependencies.build(),
            type: BuiltValueNullFieldError.checkNotNull(
              type,
              r'WinnerSource',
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
          r'WinnerSource',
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
