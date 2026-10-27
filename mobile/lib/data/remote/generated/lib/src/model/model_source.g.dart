// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'model_source.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const ModelSourceTypeEnum _$modelSourceTypeEnum_DIRECT_TEAM =
    const ModelSourceTypeEnum._('DIRECT_TEAM');
const ModelSourceTypeEnum _$modelSourceTypeEnum_GROUP_RANK =
    const ModelSourceTypeEnum._('GROUP_RANK');
const ModelSourceTypeEnum _$modelSourceTypeEnum_WINNER_OF_MATCH =
    const ModelSourceTypeEnum._('WINNER_OF_MATCH');
const ModelSourceTypeEnum _$modelSourceTypeEnum_LOSER_OF_MATCH =
    const ModelSourceTypeEnum._('LOSER_OF_MATCH');
const ModelSourceTypeEnum _$modelSourceTypeEnum_BYE =
    const ModelSourceTypeEnum._('BYE');
const ModelSourceTypeEnum _$modelSourceTypeEnum_POLICY_SELECTION =
    const ModelSourceTypeEnum._('POLICY_SELECTION');

ModelSourceTypeEnum _$modelSourceTypeEnumValueOf(String name) {
  switch (name) {
    case 'DIRECT_TEAM':
      return _$modelSourceTypeEnum_DIRECT_TEAM;
    case 'GROUP_RANK':
      return _$modelSourceTypeEnum_GROUP_RANK;
    case 'WINNER_OF_MATCH':
      return _$modelSourceTypeEnum_WINNER_OF_MATCH;
    case 'LOSER_OF_MATCH':
      return _$modelSourceTypeEnum_LOSER_OF_MATCH;
    case 'BYE':
      return _$modelSourceTypeEnum_BYE;
    case 'POLICY_SELECTION':
      return _$modelSourceTypeEnum_POLICY_SELECTION;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ModelSourceTypeEnum> _$modelSourceTypeEnumValues =
    BuiltSet<ModelSourceTypeEnum>(const <ModelSourceTypeEnum>[
      _$modelSourceTypeEnum_DIRECT_TEAM,
      _$modelSourceTypeEnum_GROUP_RANK,
      _$modelSourceTypeEnum_WINNER_OF_MATCH,
      _$modelSourceTypeEnum_LOSER_OF_MATCH,
      _$modelSourceTypeEnum_BYE,
      _$modelSourceTypeEnum_POLICY_SELECTION,
    ]);

Serializer<ModelSourceTypeEnum> _$modelSourceTypeEnumSerializer =
    _$ModelSourceTypeEnumSerializer();

class _$ModelSourceTypeEnumSerializer
    implements PrimitiveSerializer<ModelSourceTypeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'DIRECT_TEAM': 'DIRECT_TEAM',
    'GROUP_RANK': 'GROUP_RANK',
    'WINNER_OF_MATCH': 'WINNER_OF_MATCH',
    'LOSER_OF_MATCH': 'LOSER_OF_MATCH',
    'BYE': 'BYE',
    'POLICY_SELECTION': 'POLICY_SELECTION',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'DIRECT_TEAM': 'DIRECT_TEAM',
    'GROUP_RANK': 'GROUP_RANK',
    'WINNER_OF_MATCH': 'WINNER_OF_MATCH',
    'LOSER_OF_MATCH': 'LOSER_OF_MATCH',
    'BYE': 'BYE',
    'POLICY_SELECTION': 'POLICY_SELECTION',
  };

  @override
  final Iterable<Type> types = const <Type>[ModelSourceTypeEnum];
  @override
  final String wireName = 'ModelSourceTypeEnum';

  @override
  Object serialize(
    Serializers serializers,
    ModelSourceTypeEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  ModelSourceTypeEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => ModelSourceTypeEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$ModelSource extends ModelSource {
  @override
  final OneOf oneOf;

  factory _$ModelSource([void Function(ModelSourceBuilder)? updates]) =>
      (ModelSourceBuilder()..update(updates))._build();

  _$ModelSource._({required this.oneOf}) : super._();
  @override
  ModelSource rebuild(void Function(ModelSourceBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ModelSourceBuilder toBuilder() => ModelSourceBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ModelSource && oneOf == other.oneOf;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, oneOf.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'ModelSource',
    )..add('oneOf', oneOf)).toString();
  }
}

class ModelSourceBuilder implements Builder<ModelSource, ModelSourceBuilder> {
  _$ModelSource? _$v;

  OneOf? _oneOf;
  OneOf? get oneOf => _$this._oneOf;
  set oneOf(OneOf? oneOf) => _$this._oneOf = oneOf;

  ModelSourceBuilder() {
    ModelSource._defaults(this);
  }

  ModelSourceBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _oneOf = $v.oneOf;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ModelSource other) {
    _$v = other as _$ModelSource;
  }

  @override
  void update(void Function(ModelSourceBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ModelSource build() => _build();

  _$ModelSource _build() {
    final _$result =
        _$v ??
        _$ModelSource._(
          oneOf: BuiltValueNullFieldError.checkNotNull(
            oneOf,
            r'ModelSource',
            'oneOf',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
