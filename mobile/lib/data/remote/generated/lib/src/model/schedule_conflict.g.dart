// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'schedule_conflict.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const ScheduleConflictKindEnum _$scheduleConflictKindEnum_COURT =
    const ScheduleConflictKindEnum._('COURT');
const ScheduleConflictKindEnum _$scheduleConflictKindEnum_TEAM =
    const ScheduleConflictKindEnum._('TEAM');
const ScheduleConflictKindEnum _$scheduleConflictKindEnum_PLAYER =
    const ScheduleConflictKindEnum._('PLAYER');
const ScheduleConflictKindEnum _$scheduleConflictKindEnum_REFEREE =
    const ScheduleConflictKindEnum._('REFEREE');

ScheduleConflictKindEnum _$scheduleConflictKindEnumValueOf(String name) {
  switch (name) {
    case 'COURT':
      return _$scheduleConflictKindEnum_COURT;
    case 'TEAM':
      return _$scheduleConflictKindEnum_TEAM;
    case 'PLAYER':
      return _$scheduleConflictKindEnum_PLAYER;
    case 'REFEREE':
      return _$scheduleConflictKindEnum_REFEREE;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ScheduleConflictKindEnum> _$scheduleConflictKindEnumValues =
    BuiltSet<ScheduleConflictKindEnum>(const <ScheduleConflictKindEnum>[
      _$scheduleConflictKindEnum_COURT,
      _$scheduleConflictKindEnum_TEAM,
      _$scheduleConflictKindEnum_PLAYER,
      _$scheduleConflictKindEnum_REFEREE,
    ]);

const ScheduleConflictStatusEnum _$scheduleConflictStatusEnum_CHECKED_CLEAR =
    const ScheduleConflictStatusEnum._('CHECKED_CLEAR');
const ScheduleConflictStatusEnum
_$scheduleConflictStatusEnum_CONFIRMED_CONFLICT =
    const ScheduleConflictStatusEnum._('CONFIRMED_CONFLICT');
const ScheduleConflictStatusEnum
_$scheduleConflictStatusEnum_POTENTIAL_CONFLICT =
    const ScheduleConflictStatusEnum._('POTENTIAL_CONFLICT');
const ScheduleConflictStatusEnum _$scheduleConflictStatusEnum_UNKNOWN =
    const ScheduleConflictStatusEnum._('UNKNOWN');

ScheduleConflictStatusEnum _$scheduleConflictStatusEnumValueOf(String name) {
  switch (name) {
    case 'CHECKED_CLEAR':
      return _$scheduleConflictStatusEnum_CHECKED_CLEAR;
    case 'CONFIRMED_CONFLICT':
      return _$scheduleConflictStatusEnum_CONFIRMED_CONFLICT;
    case 'POTENTIAL_CONFLICT':
      return _$scheduleConflictStatusEnum_POTENTIAL_CONFLICT;
    case 'UNKNOWN':
      return _$scheduleConflictStatusEnum_UNKNOWN;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ScheduleConflictStatusEnum> _$scheduleConflictStatusEnumValues =
    BuiltSet<ScheduleConflictStatusEnum>(const <ScheduleConflictStatusEnum>[
      _$scheduleConflictStatusEnum_CHECKED_CLEAR,
      _$scheduleConflictStatusEnum_CONFIRMED_CONFLICT,
      _$scheduleConflictStatusEnum_POTENTIAL_CONFLICT,
      _$scheduleConflictStatusEnum_UNKNOWN,
    ]);

Serializer<ScheduleConflictKindEnum> _$scheduleConflictKindEnumSerializer =
    _$ScheduleConflictKindEnumSerializer();
Serializer<ScheduleConflictStatusEnum> _$scheduleConflictStatusEnumSerializer =
    _$ScheduleConflictStatusEnumSerializer();

class _$ScheduleConflictKindEnumSerializer
    implements PrimitiveSerializer<ScheduleConflictKindEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'COURT': 'COURT',
    'TEAM': 'TEAM',
    'PLAYER': 'PLAYER',
    'REFEREE': 'REFEREE',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'COURT': 'COURT',
    'TEAM': 'TEAM',
    'PLAYER': 'PLAYER',
    'REFEREE': 'REFEREE',
  };

  @override
  final Iterable<Type> types = const <Type>[ScheduleConflictKindEnum];
  @override
  final String wireName = 'ScheduleConflictKindEnum';

  @override
  Object serialize(
    Serializers serializers,
    ScheduleConflictKindEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  ScheduleConflictKindEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => ScheduleConflictKindEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$ScheduleConflictStatusEnumSerializer
    implements PrimitiveSerializer<ScheduleConflictStatusEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'CHECKED_CLEAR': 'CHECKED_CLEAR',
    'CONFIRMED_CONFLICT': 'CONFIRMED_CONFLICT',
    'POTENTIAL_CONFLICT': 'POTENTIAL_CONFLICT',
    'UNKNOWN': 'UNKNOWN',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'CHECKED_CLEAR': 'CHECKED_CLEAR',
    'CONFIRMED_CONFLICT': 'CONFIRMED_CONFLICT',
    'POTENTIAL_CONFLICT': 'POTENTIAL_CONFLICT',
    'UNKNOWN': 'UNKNOWN',
  };

  @override
  final Iterable<Type> types = const <Type>[ScheduleConflictStatusEnum];
  @override
  final String wireName = 'ScheduleConflictStatusEnum';

  @override
  Object serialize(
    Serializers serializers,
    ScheduleConflictStatusEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  ScheduleConflictStatusEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => ScheduleConflictStatusEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$ScheduleConflict extends ScheduleConflict {
  @override
  final ScheduleConflictKindEnum kind;
  @override
  final String? relatedMatchId;
  @override
  final ScheduleConflictStatusEnum status;

  factory _$ScheduleConflict([
    void Function(ScheduleConflictBuilder)? updates,
  ]) => (ScheduleConflictBuilder()..update(updates))._build();

  _$ScheduleConflict._({
    required this.kind,
    this.relatedMatchId,
    required this.status,
  }) : super._();
  @override
  ScheduleConflict rebuild(void Function(ScheduleConflictBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ScheduleConflictBuilder toBuilder() =>
      ScheduleConflictBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ScheduleConflict &&
        kind == other.kind &&
        relatedMatchId == other.relatedMatchId &&
        status == other.status;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, kind.hashCode);
    _$hash = $jc(_$hash, relatedMatchId.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ScheduleConflict')
          ..add('kind', kind)
          ..add('relatedMatchId', relatedMatchId)
          ..add('status', status))
        .toString();
  }
}

class ScheduleConflictBuilder
    implements Builder<ScheduleConflict, ScheduleConflictBuilder> {
  _$ScheduleConflict? _$v;

  ScheduleConflictKindEnum? _kind;
  ScheduleConflictKindEnum? get kind => _$this._kind;
  set kind(ScheduleConflictKindEnum? kind) => _$this._kind = kind;

  String? _relatedMatchId;
  String? get relatedMatchId => _$this._relatedMatchId;
  set relatedMatchId(String? relatedMatchId) =>
      _$this._relatedMatchId = relatedMatchId;

  ScheduleConflictStatusEnum? _status;
  ScheduleConflictStatusEnum? get status => _$this._status;
  set status(ScheduleConflictStatusEnum? status) => _$this._status = status;

  ScheduleConflictBuilder() {
    ScheduleConflict._defaults(this);
  }

  ScheduleConflictBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _kind = $v.kind;
      _relatedMatchId = $v.relatedMatchId;
      _status = $v.status;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ScheduleConflict other) {
    _$v = other as _$ScheduleConflict;
  }

  @override
  void update(void Function(ScheduleConflictBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ScheduleConflict build() => _build();

  _$ScheduleConflict _build() {
    final _$result =
        _$v ??
        _$ScheduleConflict._(
          kind: BuiltValueNullFieldError.checkNotNull(
            kind,
            r'ScheduleConflict',
            'kind',
          ),
          relatedMatchId: relatedMatchId,
          status: BuiltValueNullFieldError.checkNotNull(
            status,
            r'ScheduleConflict',
            'status',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
