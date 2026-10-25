// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'court_view.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const CourtViewAvailabilityEnum _$courtViewAvailabilityEnum_FREE =
    const CourtViewAvailabilityEnum._('FREE');
const CourtViewAvailabilityEnum _$courtViewAvailabilityEnum_RESERVED =
    const CourtViewAvailabilityEnum._('RESERVED');
const CourtViewAvailabilityEnum _$courtViewAvailabilityEnum_IN_USE =
    const CourtViewAvailabilityEnum._('IN_USE');
const CourtViewAvailabilityEnum _$courtViewAvailabilityEnum_AWAITING_RELEASE =
    const CourtViewAvailabilityEnum._('AWAITING_RELEASE');
const CourtViewAvailabilityEnum _$courtViewAvailabilityEnum_ARCHIVED =
    const CourtViewAvailabilityEnum._('ARCHIVED');

CourtViewAvailabilityEnum _$courtViewAvailabilityEnumValueOf(String name) {
  switch (name) {
    case 'FREE':
      return _$courtViewAvailabilityEnum_FREE;
    case 'RESERVED':
      return _$courtViewAvailabilityEnum_RESERVED;
    case 'IN_USE':
      return _$courtViewAvailabilityEnum_IN_USE;
    case 'AWAITING_RELEASE':
      return _$courtViewAvailabilityEnum_AWAITING_RELEASE;
    case 'ARCHIVED':
      return _$courtViewAvailabilityEnum_ARCHIVED;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<CourtViewAvailabilityEnum> _$courtViewAvailabilityEnumValues =
    BuiltSet<CourtViewAvailabilityEnum>(const <CourtViewAvailabilityEnum>[
      _$courtViewAvailabilityEnum_FREE,
      _$courtViewAvailabilityEnum_RESERVED,
      _$courtViewAvailabilityEnum_IN_USE,
      _$courtViewAvailabilityEnum_AWAITING_RELEASE,
      _$courtViewAvailabilityEnum_ARCHIVED,
    ]);

Serializer<CourtViewAvailabilityEnum> _$courtViewAvailabilityEnumSerializer =
    _$CourtViewAvailabilityEnumSerializer();

class _$CourtViewAvailabilityEnumSerializer
    implements PrimitiveSerializer<CourtViewAvailabilityEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'FREE': 'FREE',
    'RESERVED': 'RESERVED',
    'IN_USE': 'IN_USE',
    'AWAITING_RELEASE': 'AWAITING_RELEASE',
    'ARCHIVED': 'ARCHIVED',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'FREE': 'FREE',
    'RESERVED': 'RESERVED',
    'IN_USE': 'IN_USE',
    'AWAITING_RELEASE': 'AWAITING_RELEASE',
    'ARCHIVED': 'ARCHIVED',
  };

  @override
  final Iterable<Type> types = const <Type>[CourtViewAvailabilityEnum];
  @override
  final String wireName = 'CourtViewAvailabilityEnum';

  @override
  Object serialize(
    Serializers serializers,
    CourtViewAvailabilityEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  CourtViewAvailabilityEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => CourtViewAvailabilityEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$CourtView extends CourtView {
  @override
  final DateTime? archivedAt;
  @override
  final CourtViewAvailabilityEnum availability;
  @override
  final int availabilityCursor;
  @override
  final String availabilityStreamId;
  @override
  final String? holdingMatchId;
  @override
  final String id;
  @override
  final String name;
  @override
  final int rowRevision;
  @override
  final String tournamentId;

  factory _$CourtView([void Function(CourtViewBuilder)? updates]) =>
      (CourtViewBuilder()..update(updates))._build();

  _$CourtView._({
    this.archivedAt,
    required this.availability,
    required this.availabilityCursor,
    required this.availabilityStreamId,
    this.holdingMatchId,
    required this.id,
    required this.name,
    required this.rowRevision,
    required this.tournamentId,
  }) : super._();
  @override
  CourtView rebuild(void Function(CourtViewBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CourtViewBuilder toBuilder() => CourtViewBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CourtView &&
        archivedAt == other.archivedAt &&
        availability == other.availability &&
        availabilityCursor == other.availabilityCursor &&
        availabilityStreamId == other.availabilityStreamId &&
        holdingMatchId == other.holdingMatchId &&
        id == other.id &&
        name == other.name &&
        rowRevision == other.rowRevision &&
        tournamentId == other.tournamentId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, archivedAt.hashCode);
    _$hash = $jc(_$hash, availability.hashCode);
    _$hash = $jc(_$hash, availabilityCursor.hashCode);
    _$hash = $jc(_$hash, availabilityStreamId.hashCode);
    _$hash = $jc(_$hash, holdingMatchId.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, rowRevision.hashCode);
    _$hash = $jc(_$hash, tournamentId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CourtView')
          ..add('archivedAt', archivedAt)
          ..add('availability', availability)
          ..add('availabilityCursor', availabilityCursor)
          ..add('availabilityStreamId', availabilityStreamId)
          ..add('holdingMatchId', holdingMatchId)
          ..add('id', id)
          ..add('name', name)
          ..add('rowRevision', rowRevision)
          ..add('tournamentId', tournamentId))
        .toString();
  }
}

class CourtViewBuilder implements Builder<CourtView, CourtViewBuilder> {
  _$CourtView? _$v;

  DateTime? _archivedAt;
  DateTime? get archivedAt => _$this._archivedAt;
  set archivedAt(DateTime? archivedAt) => _$this._archivedAt = archivedAt;

  CourtViewAvailabilityEnum? _availability;
  CourtViewAvailabilityEnum? get availability => _$this._availability;
  set availability(CourtViewAvailabilityEnum? availability) =>
      _$this._availability = availability;

  int? _availabilityCursor;
  int? get availabilityCursor => _$this._availabilityCursor;
  set availabilityCursor(int? availabilityCursor) =>
      _$this._availabilityCursor = availabilityCursor;

  String? _availabilityStreamId;
  String? get availabilityStreamId => _$this._availabilityStreamId;
  set availabilityStreamId(String? availabilityStreamId) =>
      _$this._availabilityStreamId = availabilityStreamId;

  String? _holdingMatchId;
  String? get holdingMatchId => _$this._holdingMatchId;
  set holdingMatchId(String? holdingMatchId) =>
      _$this._holdingMatchId = holdingMatchId;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  int? _rowRevision;
  int? get rowRevision => _$this._rowRevision;
  set rowRevision(int? rowRevision) => _$this._rowRevision = rowRevision;

  String? _tournamentId;
  String? get tournamentId => _$this._tournamentId;
  set tournamentId(String? tournamentId) => _$this._tournamentId = tournamentId;

  CourtViewBuilder() {
    CourtView._defaults(this);
  }

  CourtViewBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _archivedAt = $v.archivedAt;
      _availability = $v.availability;
      _availabilityCursor = $v.availabilityCursor;
      _availabilityStreamId = $v.availabilityStreamId;
      _holdingMatchId = $v.holdingMatchId;
      _id = $v.id;
      _name = $v.name;
      _rowRevision = $v.rowRevision;
      _tournamentId = $v.tournamentId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CourtView other) {
    _$v = other as _$CourtView;
  }

  @override
  void update(void Function(CourtViewBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CourtView build() => _build();

  _$CourtView _build() {
    final _$result =
        _$v ??
        _$CourtView._(
          archivedAt: archivedAt,
          availability: BuiltValueNullFieldError.checkNotNull(
            availability,
            r'CourtView',
            'availability',
          ),
          availabilityCursor: BuiltValueNullFieldError.checkNotNull(
            availabilityCursor,
            r'CourtView',
            'availabilityCursor',
          ),
          availabilityStreamId: BuiltValueNullFieldError.checkNotNull(
            availabilityStreamId,
            r'CourtView',
            'availabilityStreamId',
          ),
          holdingMatchId: holdingMatchId,
          id: BuiltValueNullFieldError.checkNotNull(id, r'CourtView', 'id'),
          name: BuiltValueNullFieldError.checkNotNull(
            name,
            r'CourtView',
            'name',
          ),
          rowRevision: BuiltValueNullFieldError.checkNotNull(
            rowRevision,
            r'CourtView',
            'rowRevision',
          ),
          tournamentId: BuiltValueNullFieldError.checkNotNull(
            tournamentId,
            r'CourtView',
            'tournamentId',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
