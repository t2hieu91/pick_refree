// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recovery_details.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const RecoveryDetailsKindEnum _$recoveryDetailsKindEnum_RECOVERY =
    const RecoveryDetailsKindEnum._('RECOVERY');

RecoveryDetailsKindEnum _$recoveryDetailsKindEnumValueOf(String name) {
  switch (name) {
    case 'RECOVERY':
      return _$recoveryDetailsKindEnum_RECOVERY;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<RecoveryDetailsKindEnum> _$recoveryDetailsKindEnumValues =
    BuiltSet<RecoveryDetailsKindEnum>(const <RecoveryDetailsKindEnum>[
      _$recoveryDetailsKindEnum_RECOVERY,
    ]);

Serializer<RecoveryDetailsKindEnum> _$recoveryDetailsKindEnumSerializer =
    _$RecoveryDetailsKindEnumSerializer();

class _$RecoveryDetailsKindEnumSerializer
    implements PrimitiveSerializer<RecoveryDetailsKindEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'RECOVERY': 'RECOVERY',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'RECOVERY': 'RECOVERY',
  };

  @override
  final Iterable<Type> types = const <Type>[RecoveryDetailsKindEnum];
  @override
  final String wireName = 'RecoveryDetailsKindEnum';

  @override
  Object serialize(
    Serializers serializers,
    RecoveryDetailsKindEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  RecoveryDetailsKindEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => RecoveryDetailsKindEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$RecoveryDetails extends RecoveryDetails {
  @override
  final String currentGeneration;
  @override
  final RecoveryDetailsKindEnum kind;

  factory _$RecoveryDetails([void Function(RecoveryDetailsBuilder)? updates]) =>
      (RecoveryDetailsBuilder()..update(updates))._build();

  _$RecoveryDetails._({required this.currentGeneration, required this.kind})
    : super._();
  @override
  RecoveryDetails rebuild(void Function(RecoveryDetailsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RecoveryDetailsBuilder toBuilder() => RecoveryDetailsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RecoveryDetails &&
        currentGeneration == other.currentGeneration &&
        kind == other.kind;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, currentGeneration.hashCode);
    _$hash = $jc(_$hash, kind.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RecoveryDetails')
          ..add('currentGeneration', currentGeneration)
          ..add('kind', kind))
        .toString();
  }
}

class RecoveryDetailsBuilder
    implements Builder<RecoveryDetails, RecoveryDetailsBuilder> {
  _$RecoveryDetails? _$v;

  String? _currentGeneration;
  String? get currentGeneration => _$this._currentGeneration;
  set currentGeneration(String? currentGeneration) =>
      _$this._currentGeneration = currentGeneration;

  RecoveryDetailsKindEnum? _kind;
  RecoveryDetailsKindEnum? get kind => _$this._kind;
  set kind(RecoveryDetailsKindEnum? kind) => _$this._kind = kind;

  RecoveryDetailsBuilder() {
    RecoveryDetails._defaults(this);
  }

  RecoveryDetailsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _currentGeneration = $v.currentGeneration;
      _kind = $v.kind;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RecoveryDetails other) {
    _$v = other as _$RecoveryDetails;
  }

  @override
  void update(void Function(RecoveryDetailsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RecoveryDetails build() => _build();

  _$RecoveryDetails _build() {
    final _$result =
        _$v ??
        _$RecoveryDetails._(
          currentGeneration: BuiltValueNullFieldError.checkNotNull(
            currentGeneration,
            r'RecoveryDetails',
            'currentGeneration',
          ),
          kind: BuiltValueNullFieldError.checkNotNull(
            kind,
            r'RecoveryDetails',
            'kind',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
