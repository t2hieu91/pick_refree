// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tournament_view.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const TournamentViewLifecycleEnum _$tournamentViewLifecycleEnum_DRAFT =
    const TournamentViewLifecycleEnum._('DRAFT');
const TournamentViewLifecycleEnum _$tournamentViewLifecycleEnum_PREPARING =
    const TournamentViewLifecycleEnum._('PREPARING');
const TournamentViewLifecycleEnum _$tournamentViewLifecycleEnum_RUNNING =
    const TournamentViewLifecycleEnum._('RUNNING');
const TournamentViewLifecycleEnum _$tournamentViewLifecycleEnum_COMPLETED =
    const TournamentViewLifecycleEnum._('COMPLETED');

TournamentViewLifecycleEnum _$tournamentViewLifecycleEnumValueOf(String name) {
  switch (name) {
    case 'DRAFT':
      return _$tournamentViewLifecycleEnum_DRAFT;
    case 'PREPARING':
      return _$tournamentViewLifecycleEnum_PREPARING;
    case 'RUNNING':
      return _$tournamentViewLifecycleEnum_RUNNING;
    case 'COMPLETED':
      return _$tournamentViewLifecycleEnum_COMPLETED;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<TournamentViewLifecycleEnum>
_$tournamentViewLifecycleEnumValues = BuiltSet<TournamentViewLifecycleEnum>(
  const <TournamentViewLifecycleEnum>[
    _$tournamentViewLifecycleEnum_DRAFT,
    _$tournamentViewLifecycleEnum_PREPARING,
    _$tournamentViewLifecycleEnum_RUNNING,
    _$tournamentViewLifecycleEnum_COMPLETED,
  ],
);

Serializer<TournamentViewLifecycleEnum>
_$tournamentViewLifecycleEnumSerializer =
    _$TournamentViewLifecycleEnumSerializer();

class _$TournamentViewLifecycleEnumSerializer
    implements PrimitiveSerializer<TournamentViewLifecycleEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'DRAFT': 'DRAFT',
    'PREPARING': 'PREPARING',
    'RUNNING': 'RUNNING',
    'COMPLETED': 'COMPLETED',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'DRAFT': 'DRAFT',
    'PREPARING': 'PREPARING',
    'RUNNING': 'RUNNING',
    'COMPLETED': 'COMPLETED',
  };

  @override
  final Iterable<Type> types = const <Type>[TournamentViewLifecycleEnum];
  @override
  final String wireName = 'TournamentViewLifecycleEnum';

  @override
  Object serialize(
    Serializers serializers,
    TournamentViewLifecycleEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  TournamentViewLifecycleEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => TournamentViewLifecycleEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$TournamentView extends TournamentView {
  @override
  final DateTime? archivedAt;
  @override
  final DateTime? endsAt;
  @override
  final String id;
  @override
  final TournamentViewLifecycleEnum lifecycle;
  @override
  final String? location;
  @override
  final String name;
  @override
  final int rowRevision;
  @override
  final DateTime? startsAt;
  @override
  final String timezone;

  factory _$TournamentView([void Function(TournamentViewBuilder)? updates]) =>
      (TournamentViewBuilder()..update(updates))._build();

  _$TournamentView._({
    this.archivedAt,
    this.endsAt,
    required this.id,
    required this.lifecycle,
    this.location,
    required this.name,
    required this.rowRevision,
    this.startsAt,
    required this.timezone,
  }) : super._();
  @override
  TournamentView rebuild(void Function(TournamentViewBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TournamentViewBuilder toBuilder() => TournamentViewBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TournamentView &&
        archivedAt == other.archivedAt &&
        endsAt == other.endsAt &&
        id == other.id &&
        lifecycle == other.lifecycle &&
        location == other.location &&
        name == other.name &&
        rowRevision == other.rowRevision &&
        startsAt == other.startsAt &&
        timezone == other.timezone;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, archivedAt.hashCode);
    _$hash = $jc(_$hash, endsAt.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, lifecycle.hashCode);
    _$hash = $jc(_$hash, location.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, rowRevision.hashCode);
    _$hash = $jc(_$hash, startsAt.hashCode);
    _$hash = $jc(_$hash, timezone.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'TournamentView')
          ..add('archivedAt', archivedAt)
          ..add('endsAt', endsAt)
          ..add('id', id)
          ..add('lifecycle', lifecycle)
          ..add('location', location)
          ..add('name', name)
          ..add('rowRevision', rowRevision)
          ..add('startsAt', startsAt)
          ..add('timezone', timezone))
        .toString();
  }
}

class TournamentViewBuilder
    implements Builder<TournamentView, TournamentViewBuilder> {
  _$TournamentView? _$v;

  DateTime? _archivedAt;
  DateTime? get archivedAt => _$this._archivedAt;
  set archivedAt(DateTime? archivedAt) => _$this._archivedAt = archivedAt;

  DateTime? _endsAt;
  DateTime? get endsAt => _$this._endsAt;
  set endsAt(DateTime? endsAt) => _$this._endsAt = endsAt;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  TournamentViewLifecycleEnum? _lifecycle;
  TournamentViewLifecycleEnum? get lifecycle => _$this._lifecycle;
  set lifecycle(TournamentViewLifecycleEnum? lifecycle) =>
      _$this._lifecycle = lifecycle;

  String? _location;
  String? get location => _$this._location;
  set location(String? location) => _$this._location = location;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  int? _rowRevision;
  int? get rowRevision => _$this._rowRevision;
  set rowRevision(int? rowRevision) => _$this._rowRevision = rowRevision;

  DateTime? _startsAt;
  DateTime? get startsAt => _$this._startsAt;
  set startsAt(DateTime? startsAt) => _$this._startsAt = startsAt;

  String? _timezone;
  String? get timezone => _$this._timezone;
  set timezone(String? timezone) => _$this._timezone = timezone;

  TournamentViewBuilder() {
    TournamentView._defaults(this);
  }

  TournamentViewBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _archivedAt = $v.archivedAt;
      _endsAt = $v.endsAt;
      _id = $v.id;
      _lifecycle = $v.lifecycle;
      _location = $v.location;
      _name = $v.name;
      _rowRevision = $v.rowRevision;
      _startsAt = $v.startsAt;
      _timezone = $v.timezone;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TournamentView other) {
    _$v = other as _$TournamentView;
  }

  @override
  void update(void Function(TournamentViewBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TournamentView build() => _build();

  _$TournamentView _build() {
    final _$result =
        _$v ??
        _$TournamentView._(
          archivedAt: archivedAt,
          endsAt: endsAt,
          id: BuiltValueNullFieldError.checkNotNull(
            id,
            r'TournamentView',
            'id',
          ),
          lifecycle: BuiltValueNullFieldError.checkNotNull(
            lifecycle,
            r'TournamentView',
            'lifecycle',
          ),
          location: location,
          name: BuiltValueNullFieldError.checkNotNull(
            name,
            r'TournamentView',
            'name',
          ),
          rowRevision: BuiltValueNullFieldError.checkNotNull(
            rowRevision,
            r'TournamentView',
            'rowRevision',
          ),
          startsAt: startsAt,
          timezone: BuiltValueNullFieldError.checkNotNull(
            timezone,
            r'TournamentView',
            'timezone',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
