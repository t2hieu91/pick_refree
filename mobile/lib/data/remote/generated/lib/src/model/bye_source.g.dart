// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bye_source.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const ByeSourceTypeEnum _$byeSourceTypeEnum_BYE = const ByeSourceTypeEnum._(
  'BYE',
);

ByeSourceTypeEnum _$byeSourceTypeEnumValueOf(String name) {
  switch (name) {
    case 'BYE':
      return _$byeSourceTypeEnum_BYE;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ByeSourceTypeEnum> _$byeSourceTypeEnumValues =
    BuiltSet<ByeSourceTypeEnum>(const <ByeSourceTypeEnum>[
      _$byeSourceTypeEnum_BYE,
    ]);

Serializer<ByeSourceTypeEnum> _$byeSourceTypeEnumSerializer =
    _$ByeSourceTypeEnumSerializer();

class _$ByeSourceTypeEnumSerializer
    implements PrimitiveSerializer<ByeSourceTypeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'BYE': 'BYE',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'BYE': 'BYE',
  };

  @override
  final Iterable<Type> types = const <Type>[ByeSourceTypeEnum];
  @override
  final String wireName = 'ByeSourceTypeEnum';

  @override
  Object serialize(
    Serializers serializers,
    ByeSourceTypeEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  ByeSourceTypeEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => ByeSourceTypeEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$ByeSource extends ByeSource {
  @override
  final ByePayload payload;
  @override
  final String? policyVersion;
  @override
  final BuiltList<BracketSourceDependency> sourceDependencies;
  @override
  final ByeSourceTypeEnum type;

  factory _$ByeSource([void Function(ByeSourceBuilder)? updates]) =>
      (ByeSourceBuilder()..update(updates))._build();

  _$ByeSource._({
    required this.payload,
    this.policyVersion,
    required this.sourceDependencies,
    required this.type,
  }) : super._();
  @override
  ByeSource rebuild(void Function(ByeSourceBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ByeSourceBuilder toBuilder() => ByeSourceBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ByeSource &&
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
    return (newBuiltValueToStringHelper(r'ByeSource')
          ..add('payload', payload)
          ..add('policyVersion', policyVersion)
          ..add('sourceDependencies', sourceDependencies)
          ..add('type', type))
        .toString();
  }
}

class ByeSourceBuilder implements Builder<ByeSource, ByeSourceBuilder> {
  _$ByeSource? _$v;

  ByePayloadBuilder? _payload;
  ByePayloadBuilder get payload => _$this._payload ??= ByePayloadBuilder();
  set payload(ByePayloadBuilder? payload) => _$this._payload = payload;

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

  ByeSourceTypeEnum? _type;
  ByeSourceTypeEnum? get type => _$this._type;
  set type(ByeSourceTypeEnum? type) => _$this._type = type;

  ByeSourceBuilder() {
    ByeSource._defaults(this);
  }

  ByeSourceBuilder get _$this {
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
  void replace(ByeSource other) {
    _$v = other as _$ByeSource;
  }

  @override
  void update(void Function(ByeSourceBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ByeSource build() => _build();

  _$ByeSource _build() {
    _$ByeSource _$result;
    try {
      _$result =
          _$v ??
          _$ByeSource._(
            payload: payload.build(),
            policyVersion: policyVersion,
            sourceDependencies: sourceDependencies.build(),
            type: BuiltValueNullFieldError.checkNotNull(
              type,
              r'ByeSource',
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
          r'ByeSource',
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
