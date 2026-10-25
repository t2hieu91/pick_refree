// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'assignment_view.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const AssignmentViewStatusEnum _$assignmentViewStatusEnum_WAITING =
    const AssignmentViewStatusEnum._('WAITING');
const AssignmentViewStatusEnum _$assignmentViewStatusEnum_ACCEPTED =
    const AssignmentViewStatusEnum._('ACCEPTED');
const AssignmentViewStatusEnum _$assignmentViewStatusEnum_IN_PROGRESS =
    const AssignmentViewStatusEnum._('IN_PROGRESS');
const AssignmentViewStatusEnum _$assignmentViewStatusEnum_COMPLETED =
    const AssignmentViewStatusEnum._('COMPLETED');
const AssignmentViewStatusEnum _$assignmentViewStatusEnum_CANCELLED =
    const AssignmentViewStatusEnum._('CANCELLED');

AssignmentViewStatusEnum _$assignmentViewStatusEnumValueOf(String name) {
  switch (name) {
    case 'WAITING':
      return _$assignmentViewStatusEnum_WAITING;
    case 'ACCEPTED':
      return _$assignmentViewStatusEnum_ACCEPTED;
    case 'IN_PROGRESS':
      return _$assignmentViewStatusEnum_IN_PROGRESS;
    case 'COMPLETED':
      return _$assignmentViewStatusEnum_COMPLETED;
    case 'CANCELLED':
      return _$assignmentViewStatusEnum_CANCELLED;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<AssignmentViewStatusEnum> _$assignmentViewStatusEnumValues =
    BuiltSet<AssignmentViewStatusEnum>(const <AssignmentViewStatusEnum>[
      _$assignmentViewStatusEnum_WAITING,
      _$assignmentViewStatusEnum_ACCEPTED,
      _$assignmentViewStatusEnum_IN_PROGRESS,
      _$assignmentViewStatusEnum_COMPLETED,
      _$assignmentViewStatusEnum_CANCELLED,
    ]);

Serializer<AssignmentViewStatusEnum> _$assignmentViewStatusEnumSerializer =
    _$AssignmentViewStatusEnumSerializer();

class _$AssignmentViewStatusEnumSerializer
    implements PrimitiveSerializer<AssignmentViewStatusEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'WAITING': 'WAITING',
    'ACCEPTED': 'ACCEPTED',
    'IN_PROGRESS': 'IN_PROGRESS',
    'COMPLETED': 'COMPLETED',
    'CANCELLED': 'CANCELLED',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'WAITING': 'WAITING',
    'ACCEPTED': 'ACCEPTED',
    'IN_PROGRESS': 'IN_PROGRESS',
    'COMPLETED': 'COMPLETED',
    'CANCELLED': 'CANCELLED',
  };

  @override
  final Iterable<Type> types = const <Type>[AssignmentViewStatusEnum];
  @override
  final String wireName = 'AssignmentViewStatusEnum';

  @override
  Object serialize(
    Serializers serializers,
    AssignmentViewStatusEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  AssignmentViewStatusEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => AssignmentViewStatusEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$AssignmentView extends AssignmentView {
  @override
  final DateTime createdAt;
  @override
  final String divisionId;
  @override
  final String id;
  @override
  final String matchId;
  @override
  final String? plannedCourtId;
  @override
  final String refereeId;
  @override
  final int rowRevision;
  @override
  final AssignmentViewStatusEnum status;
  @override
  final String tournamentId;
  @override
  final DateTime updatedAt;
  @override
  final BuiltList<AssignmentWarning> warnings;

  factory _$AssignmentView([void Function(AssignmentViewBuilder)? updates]) =>
      (AssignmentViewBuilder()..update(updates))._build();

  _$AssignmentView._({
    required this.createdAt,
    required this.divisionId,
    required this.id,
    required this.matchId,
    this.plannedCourtId,
    required this.refereeId,
    required this.rowRevision,
    required this.status,
    required this.tournamentId,
    required this.updatedAt,
    required this.warnings,
  }) : super._();
  @override
  AssignmentView rebuild(void Function(AssignmentViewBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AssignmentViewBuilder toBuilder() => AssignmentViewBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AssignmentView &&
        createdAt == other.createdAt &&
        divisionId == other.divisionId &&
        id == other.id &&
        matchId == other.matchId &&
        plannedCourtId == other.plannedCourtId &&
        refereeId == other.refereeId &&
        rowRevision == other.rowRevision &&
        status == other.status &&
        tournamentId == other.tournamentId &&
        updatedAt == other.updatedAt &&
        warnings == other.warnings;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, divisionId.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, matchId.hashCode);
    _$hash = $jc(_$hash, plannedCourtId.hashCode);
    _$hash = $jc(_$hash, refereeId.hashCode);
    _$hash = $jc(_$hash, rowRevision.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, tournamentId.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jc(_$hash, warnings.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AssignmentView')
          ..add('createdAt', createdAt)
          ..add('divisionId', divisionId)
          ..add('id', id)
          ..add('matchId', matchId)
          ..add('plannedCourtId', plannedCourtId)
          ..add('refereeId', refereeId)
          ..add('rowRevision', rowRevision)
          ..add('status', status)
          ..add('tournamentId', tournamentId)
          ..add('updatedAt', updatedAt)
          ..add('warnings', warnings))
        .toString();
  }
}

class AssignmentViewBuilder
    implements Builder<AssignmentView, AssignmentViewBuilder> {
  _$AssignmentView? _$v;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  String? _divisionId;
  String? get divisionId => _$this._divisionId;
  set divisionId(String? divisionId) => _$this._divisionId = divisionId;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _matchId;
  String? get matchId => _$this._matchId;
  set matchId(String? matchId) => _$this._matchId = matchId;

  String? _plannedCourtId;
  String? get plannedCourtId => _$this._plannedCourtId;
  set plannedCourtId(String? plannedCourtId) =>
      _$this._plannedCourtId = plannedCourtId;

  String? _refereeId;
  String? get refereeId => _$this._refereeId;
  set refereeId(String? refereeId) => _$this._refereeId = refereeId;

  int? _rowRevision;
  int? get rowRevision => _$this._rowRevision;
  set rowRevision(int? rowRevision) => _$this._rowRevision = rowRevision;

  AssignmentViewStatusEnum? _status;
  AssignmentViewStatusEnum? get status => _$this._status;
  set status(AssignmentViewStatusEnum? status) => _$this._status = status;

  String? _tournamentId;
  String? get tournamentId => _$this._tournamentId;
  set tournamentId(String? tournamentId) => _$this._tournamentId = tournamentId;

  DateTime? _updatedAt;
  DateTime? get updatedAt => _$this._updatedAt;
  set updatedAt(DateTime? updatedAt) => _$this._updatedAt = updatedAt;

  ListBuilder<AssignmentWarning>? _warnings;
  ListBuilder<AssignmentWarning> get warnings =>
      _$this._warnings ??= ListBuilder<AssignmentWarning>();
  set warnings(ListBuilder<AssignmentWarning>? warnings) =>
      _$this._warnings = warnings;

  AssignmentViewBuilder() {
    AssignmentView._defaults(this);
  }

  AssignmentViewBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _createdAt = $v.createdAt;
      _divisionId = $v.divisionId;
      _id = $v.id;
      _matchId = $v.matchId;
      _plannedCourtId = $v.plannedCourtId;
      _refereeId = $v.refereeId;
      _rowRevision = $v.rowRevision;
      _status = $v.status;
      _tournamentId = $v.tournamentId;
      _updatedAt = $v.updatedAt;
      _warnings = $v.warnings.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AssignmentView other) {
    _$v = other as _$AssignmentView;
  }

  @override
  void update(void Function(AssignmentViewBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AssignmentView build() => _build();

  _$AssignmentView _build() {
    _$AssignmentView _$result;
    try {
      _$result =
          _$v ??
          _$AssignmentView._(
            createdAt: BuiltValueNullFieldError.checkNotNull(
              createdAt,
              r'AssignmentView',
              'createdAt',
            ),
            divisionId: BuiltValueNullFieldError.checkNotNull(
              divisionId,
              r'AssignmentView',
              'divisionId',
            ),
            id: BuiltValueNullFieldError.checkNotNull(
              id,
              r'AssignmentView',
              'id',
            ),
            matchId: BuiltValueNullFieldError.checkNotNull(
              matchId,
              r'AssignmentView',
              'matchId',
            ),
            plannedCourtId: plannedCourtId,
            refereeId: BuiltValueNullFieldError.checkNotNull(
              refereeId,
              r'AssignmentView',
              'refereeId',
            ),
            rowRevision: BuiltValueNullFieldError.checkNotNull(
              rowRevision,
              r'AssignmentView',
              'rowRevision',
            ),
            status: BuiltValueNullFieldError.checkNotNull(
              status,
              r'AssignmentView',
              'status',
            ),
            tournamentId: BuiltValueNullFieldError.checkNotNull(
              tournamentId,
              r'AssignmentView',
              'tournamentId',
            ),
            updatedAt: BuiltValueNullFieldError.checkNotNull(
              updatedAt,
              r'AssignmentView',
              'updatedAt',
            ),
            warnings: warnings.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'warnings';
        warnings.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'AssignmentView',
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
