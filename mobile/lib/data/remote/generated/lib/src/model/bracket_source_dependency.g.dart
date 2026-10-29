// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bracket_source_dependency.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const BracketSourceDependencyEntityTypeEnum
_$bracketSourceDependencyEntityTypeEnum_TEAM_REGISTRATION =
    const BracketSourceDependencyEntityTypeEnum._('TEAM_REGISTRATION');
const BracketSourceDependencyEntityTypeEnum
_$bracketSourceDependencyEntityTypeEnum_GROUP_STANDING =
    const BracketSourceDependencyEntityTypeEnum._('GROUP_STANDING');
const BracketSourceDependencyEntityTypeEnum
_$bracketSourceDependencyEntityTypeEnum_MATCH_RESULT =
    const BracketSourceDependencyEntityTypeEnum._('MATCH_RESULT');
const BracketSourceDependencyEntityTypeEnum
_$bracketSourceDependencyEntityTypeEnum_STANDING_DECISION =
    const BracketSourceDependencyEntityTypeEnum._('STANDING_DECISION');
const BracketSourceDependencyEntityTypeEnum
_$bracketSourceDependencyEntityTypeEnum_BRACKET_DECISION =
    const BracketSourceDependencyEntityTypeEnum._('BRACKET_DECISION');

BracketSourceDependencyEntityTypeEnum
_$bracketSourceDependencyEntityTypeEnumValueOf(String name) {
  switch (name) {
    case 'TEAM_REGISTRATION':
      return _$bracketSourceDependencyEntityTypeEnum_TEAM_REGISTRATION;
    case 'GROUP_STANDING':
      return _$bracketSourceDependencyEntityTypeEnum_GROUP_STANDING;
    case 'MATCH_RESULT':
      return _$bracketSourceDependencyEntityTypeEnum_MATCH_RESULT;
    case 'STANDING_DECISION':
      return _$bracketSourceDependencyEntityTypeEnum_STANDING_DECISION;
    case 'BRACKET_DECISION':
      return _$bracketSourceDependencyEntityTypeEnum_BRACKET_DECISION;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<BracketSourceDependencyEntityTypeEnum>
_$bracketSourceDependencyEntityTypeEnumValues =
    BuiltSet<BracketSourceDependencyEntityTypeEnum>(
      const <BracketSourceDependencyEntityTypeEnum>[
        _$bracketSourceDependencyEntityTypeEnum_TEAM_REGISTRATION,
        _$bracketSourceDependencyEntityTypeEnum_GROUP_STANDING,
        _$bracketSourceDependencyEntityTypeEnum_MATCH_RESULT,
        _$bracketSourceDependencyEntityTypeEnum_STANDING_DECISION,
        _$bracketSourceDependencyEntityTypeEnum_BRACKET_DECISION,
      ],
    );

Serializer<BracketSourceDependencyEntityTypeEnum>
_$bracketSourceDependencyEntityTypeEnumSerializer =
    _$BracketSourceDependencyEntityTypeEnumSerializer();

class _$BracketSourceDependencyEntityTypeEnumSerializer
    implements PrimitiveSerializer<BracketSourceDependencyEntityTypeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'TEAM_REGISTRATION': 'TEAM_REGISTRATION',
    'GROUP_STANDING': 'GROUP_STANDING',
    'MATCH_RESULT': 'MATCH_RESULT',
    'STANDING_DECISION': 'STANDING_DECISION',
    'BRACKET_DECISION': 'BRACKET_DECISION',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'TEAM_REGISTRATION': 'TEAM_REGISTRATION',
    'GROUP_STANDING': 'GROUP_STANDING',
    'MATCH_RESULT': 'MATCH_RESULT',
    'STANDING_DECISION': 'STANDING_DECISION',
    'BRACKET_DECISION': 'BRACKET_DECISION',
  };

  @override
  final Iterable<Type> types = const <Type>[
    BracketSourceDependencyEntityTypeEnum,
  ];
  @override
  final String wireName = 'BracketSourceDependencyEntityTypeEnum';

  @override
  Object serialize(
    Serializers serializers,
    BracketSourceDependencyEntityTypeEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  BracketSourceDependencyEntityTypeEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => BracketSourceDependencyEntityTypeEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$BracketSourceDependency extends BracketSourceDependency {
  @override
  final String entityId;
  @override
  final BracketSourceDependencyEntityTypeEnum entityType;
  @override
  final int revision;

  factory _$BracketSourceDependency([
    void Function(BracketSourceDependencyBuilder)? updates,
  ]) => (BracketSourceDependencyBuilder()..update(updates))._build();

  _$BracketSourceDependency._({
    required this.entityId,
    required this.entityType,
    required this.revision,
  }) : super._();
  @override
  BracketSourceDependency rebuild(
    void Function(BracketSourceDependencyBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  BracketSourceDependencyBuilder toBuilder() =>
      BracketSourceDependencyBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BracketSourceDependency &&
        entityId == other.entityId &&
        entityType == other.entityType &&
        revision == other.revision;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, entityId.hashCode);
    _$hash = $jc(_$hash, entityType.hashCode);
    _$hash = $jc(_$hash, revision.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BracketSourceDependency')
          ..add('entityId', entityId)
          ..add('entityType', entityType)
          ..add('revision', revision))
        .toString();
  }
}

class BracketSourceDependencyBuilder
    implements
        Builder<BracketSourceDependency, BracketSourceDependencyBuilder> {
  _$BracketSourceDependency? _$v;

  String? _entityId;
  String? get entityId => _$this._entityId;
  set entityId(String? entityId) => _$this._entityId = entityId;

  BracketSourceDependencyEntityTypeEnum? _entityType;
  BracketSourceDependencyEntityTypeEnum? get entityType => _$this._entityType;
  set entityType(BracketSourceDependencyEntityTypeEnum? entityType) =>
      _$this._entityType = entityType;

  int? _revision;
  int? get revision => _$this._revision;
  set revision(int? revision) => _$this._revision = revision;

  BracketSourceDependencyBuilder() {
    BracketSourceDependency._defaults(this);
  }

  BracketSourceDependencyBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _entityId = $v.entityId;
      _entityType = $v.entityType;
      _revision = $v.revision;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BracketSourceDependency other) {
    _$v = other as _$BracketSourceDependency;
  }

  @override
  void update(void Function(BracketSourceDependencyBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BracketSourceDependency build() => _build();

  _$BracketSourceDependency _build() {
    final _$result =
        _$v ??
        _$BracketSourceDependency._(
          entityId: BuiltValueNullFieldError.checkNotNull(
            entityId,
            r'BracketSourceDependency',
            'entityId',
          ),
          entityType: BuiltValueNullFieldError.checkNotNull(
            entityType,
            r'BracketSourceDependency',
            'entityType',
          ),
          revision: BuiltValueNullFieldError.checkNotNull(
            revision,
            r'BracketSourceDependency',
            'revision',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
