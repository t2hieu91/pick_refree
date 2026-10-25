// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'assignment_history_view.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const AssignmentHistoryViewStatusEnum
_$assignmentHistoryViewStatusEnum_WAITING =
    const AssignmentHistoryViewStatusEnum._('WAITING');
const AssignmentHistoryViewStatusEnum
_$assignmentHistoryViewStatusEnum_ACCEPTED =
    const AssignmentHistoryViewStatusEnum._('ACCEPTED');
const AssignmentHistoryViewStatusEnum
_$assignmentHistoryViewStatusEnum_IN_PROGRESS =
    const AssignmentHistoryViewStatusEnum._('IN_PROGRESS');
const AssignmentHistoryViewStatusEnum
_$assignmentHistoryViewStatusEnum_COMPLETED =
    const AssignmentHistoryViewStatusEnum._('COMPLETED');
const AssignmentHistoryViewStatusEnum
_$assignmentHistoryViewStatusEnum_CANCELLED =
    const AssignmentHistoryViewStatusEnum._('CANCELLED');

AssignmentHistoryViewStatusEnum _$assignmentHistoryViewStatusEnumValueOf(
  String name,
) {
  switch (name) {
    case 'WAITING':
      return _$assignmentHistoryViewStatusEnum_WAITING;
    case 'ACCEPTED':
      return _$assignmentHistoryViewStatusEnum_ACCEPTED;
    case 'IN_PROGRESS':
      return _$assignmentHistoryViewStatusEnum_IN_PROGRESS;
    case 'COMPLETED':
      return _$assignmentHistoryViewStatusEnum_COMPLETED;
    case 'CANCELLED':
      return _$assignmentHistoryViewStatusEnum_CANCELLED;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<AssignmentHistoryViewStatusEnum>
_$assignmentHistoryViewStatusEnumValues =
    BuiltSet<AssignmentHistoryViewStatusEnum>(
      const <AssignmentHistoryViewStatusEnum>[
        _$assignmentHistoryViewStatusEnum_WAITING,
        _$assignmentHistoryViewStatusEnum_ACCEPTED,
        _$assignmentHistoryViewStatusEnum_IN_PROGRESS,
        _$assignmentHistoryViewStatusEnum_COMPLETED,
        _$assignmentHistoryViewStatusEnum_CANCELLED,
      ],
    );

Serializer<AssignmentHistoryViewStatusEnum>
_$assignmentHistoryViewStatusEnumSerializer =
    _$AssignmentHistoryViewStatusEnumSerializer();

class _$AssignmentHistoryViewStatusEnumSerializer
    implements PrimitiveSerializer<AssignmentHistoryViewStatusEnum> {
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
  final Iterable<Type> types = const <Type>[AssignmentHistoryViewStatusEnum];
  @override
  final String wireName = 'AssignmentHistoryViewStatusEnum';

  @override
  Object serialize(
    Serializers serializers,
    AssignmentHistoryViewStatusEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  AssignmentHistoryViewStatusEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => AssignmentHistoryViewStatusEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$AssignmentHistoryView extends AssignmentHistoryView {
  @override
  final String actorId;
  @override
  final String assignmentId;
  @override
  final String id;
  @override
  final String reason;
  @override
  final DateTime recordedAt;
  @override
  final int rowRevision;
  @override
  final AssignmentHistoryViewStatusEnum status;

  factory _$AssignmentHistoryView([
    void Function(AssignmentHistoryViewBuilder)? updates,
  ]) => (AssignmentHistoryViewBuilder()..update(updates))._build();

  _$AssignmentHistoryView._({
    required this.actorId,
    required this.assignmentId,
    required this.id,
    required this.reason,
    required this.recordedAt,
    required this.rowRevision,
    required this.status,
  }) : super._();
  @override
  AssignmentHistoryView rebuild(
    void Function(AssignmentHistoryViewBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  AssignmentHistoryViewBuilder toBuilder() =>
      AssignmentHistoryViewBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AssignmentHistoryView &&
        actorId == other.actorId &&
        assignmentId == other.assignmentId &&
        id == other.id &&
        reason == other.reason &&
        recordedAt == other.recordedAt &&
        rowRevision == other.rowRevision &&
        status == other.status;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, actorId.hashCode);
    _$hash = $jc(_$hash, assignmentId.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jc(_$hash, recordedAt.hashCode);
    _$hash = $jc(_$hash, rowRevision.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AssignmentHistoryView')
          ..add('actorId', actorId)
          ..add('assignmentId', assignmentId)
          ..add('id', id)
          ..add('reason', reason)
          ..add('recordedAt', recordedAt)
          ..add('rowRevision', rowRevision)
          ..add('status', status))
        .toString();
  }
}

class AssignmentHistoryViewBuilder
    implements Builder<AssignmentHistoryView, AssignmentHistoryViewBuilder> {
  _$AssignmentHistoryView? _$v;

  String? _actorId;
  String? get actorId => _$this._actorId;
  set actorId(String? actorId) => _$this._actorId = actorId;

  String? _assignmentId;
  String? get assignmentId => _$this._assignmentId;
  set assignmentId(String? assignmentId) => _$this._assignmentId = assignmentId;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _reason;
  String? get reason => _$this._reason;
  set reason(String? reason) => _$this._reason = reason;

  DateTime? _recordedAt;
  DateTime? get recordedAt => _$this._recordedAt;
  set recordedAt(DateTime? recordedAt) => _$this._recordedAt = recordedAt;

  int? _rowRevision;
  int? get rowRevision => _$this._rowRevision;
  set rowRevision(int? rowRevision) => _$this._rowRevision = rowRevision;

  AssignmentHistoryViewStatusEnum? _status;
  AssignmentHistoryViewStatusEnum? get status => _$this._status;
  set status(AssignmentHistoryViewStatusEnum? status) =>
      _$this._status = status;

  AssignmentHistoryViewBuilder() {
    AssignmentHistoryView._defaults(this);
  }

  AssignmentHistoryViewBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _actorId = $v.actorId;
      _assignmentId = $v.assignmentId;
      _id = $v.id;
      _reason = $v.reason;
      _recordedAt = $v.recordedAt;
      _rowRevision = $v.rowRevision;
      _status = $v.status;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AssignmentHistoryView other) {
    _$v = other as _$AssignmentHistoryView;
  }

  @override
  void update(void Function(AssignmentHistoryViewBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AssignmentHistoryView build() => _build();

  _$AssignmentHistoryView _build() {
    final _$result =
        _$v ??
        _$AssignmentHistoryView._(
          actorId: BuiltValueNullFieldError.checkNotNull(
            actorId,
            r'AssignmentHistoryView',
            'actorId',
          ),
          assignmentId: BuiltValueNullFieldError.checkNotNull(
            assignmentId,
            r'AssignmentHistoryView',
            'assignmentId',
          ),
          id: BuiltValueNullFieldError.checkNotNull(
            id,
            r'AssignmentHistoryView',
            'id',
          ),
          reason: BuiltValueNullFieldError.checkNotNull(
            reason,
            r'AssignmentHistoryView',
            'reason',
          ),
          recordedAt: BuiltValueNullFieldError.checkNotNull(
            recordedAt,
            r'AssignmentHistoryView',
            'recordedAt',
          ),
          rowRevision: BuiltValueNullFieldError.checkNotNull(
            rowRevision,
            r'AssignmentHistoryView',
            'rowRevision',
          ),
          status: BuiltValueNullFieldError.checkNotNull(
            status,
            r'AssignmentHistoryView',
            'status',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
