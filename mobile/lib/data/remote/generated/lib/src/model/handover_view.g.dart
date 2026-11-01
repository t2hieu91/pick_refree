// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'handover_view.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const HandoverViewHandoverKindEnum _$handoverViewHandoverKindEnum_NORMAL =
    const HandoverViewHandoverKindEnum._('NORMAL');
const HandoverViewHandoverKindEnum _$handoverViewHandoverKindEnum_CORRECTION =
    const HandoverViewHandoverKindEnum._('CORRECTION');

HandoverViewHandoverKindEnum _$handoverViewHandoverKindEnumValueOf(
  String name,
) {
  switch (name) {
    case 'NORMAL':
      return _$handoverViewHandoverKindEnum_NORMAL;
    case 'CORRECTION':
      return _$handoverViewHandoverKindEnum_CORRECTION;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<HandoverViewHandoverKindEnum>
_$handoverViewHandoverKindEnumValues = BuiltSet<HandoverViewHandoverKindEnum>(
  const <HandoverViewHandoverKindEnum>[
    _$handoverViewHandoverKindEnum_NORMAL,
    _$handoverViewHandoverKindEnum_CORRECTION,
  ],
);

const HandoverViewStatusEnum _$handoverViewStatusEnum_REQUESTED =
    const HandoverViewStatusEnum._('REQUESTED');
const HandoverViewStatusEnum _$handoverViewStatusEnum_PREPARED =
    const HandoverViewStatusEnum._('PREPARED');
const HandoverViewStatusEnum _$handoverViewStatusEnum_APPROVED =
    const HandoverViewStatusEnum._('APPROVED');
const HandoverViewStatusEnum _$handoverViewStatusEnum_CANCELLED =
    const HandoverViewStatusEnum._('CANCELLED');
const HandoverViewStatusEnum _$handoverViewStatusEnum_COMPLETED =
    const HandoverViewStatusEnum._('COMPLETED');

HandoverViewStatusEnum _$handoverViewStatusEnumValueOf(String name) {
  switch (name) {
    case 'REQUESTED':
      return _$handoverViewStatusEnum_REQUESTED;
    case 'PREPARED':
      return _$handoverViewStatusEnum_PREPARED;
    case 'APPROVED':
      return _$handoverViewStatusEnum_APPROVED;
    case 'CANCELLED':
      return _$handoverViewStatusEnum_CANCELLED;
    case 'COMPLETED':
      return _$handoverViewStatusEnum_COMPLETED;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<HandoverViewStatusEnum> _$handoverViewStatusEnumValues =
    BuiltSet<HandoverViewStatusEnum>(const <HandoverViewStatusEnum>[
      _$handoverViewStatusEnum_REQUESTED,
      _$handoverViewStatusEnum_PREPARED,
      _$handoverViewStatusEnum_APPROVED,
      _$handoverViewStatusEnum_CANCELLED,
      _$handoverViewStatusEnum_COMPLETED,
    ]);

Serializer<HandoverViewHandoverKindEnum>
_$handoverViewHandoverKindEnumSerializer =
    _$HandoverViewHandoverKindEnumSerializer();
Serializer<HandoverViewStatusEnum> _$handoverViewStatusEnumSerializer =
    _$HandoverViewStatusEnumSerializer();

class _$HandoverViewHandoverKindEnumSerializer
    implements PrimitiveSerializer<HandoverViewHandoverKindEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'NORMAL': 'NORMAL',
    'CORRECTION': 'CORRECTION',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'NORMAL': 'NORMAL',
    'CORRECTION': 'CORRECTION',
  };

  @override
  final Iterable<Type> types = const <Type>[HandoverViewHandoverKindEnum];
  @override
  final String wireName = 'HandoverViewHandoverKindEnum';

  @override
  Object serialize(
    Serializers serializers,
    HandoverViewHandoverKindEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  HandoverViewHandoverKindEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => HandoverViewHandoverKindEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$HandoverViewStatusEnumSerializer
    implements PrimitiveSerializer<HandoverViewStatusEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'REQUESTED': 'REQUESTED',
    'PREPARED': 'PREPARED',
    'APPROVED': 'APPROVED',
    'CANCELLED': 'CANCELLED',
    'COMPLETED': 'COMPLETED',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'REQUESTED': 'REQUESTED',
    'PREPARED': 'PREPARED',
    'APPROVED': 'APPROVED',
    'CANCELLED': 'CANCELLED',
    'COMPLETED': 'COMPLETED',
  };

  @override
  final Iterable<Type> types = const <Type>[HandoverViewStatusEnum];
  @override
  final String wireName = 'HandoverViewStatusEnum';

  @override
  Object serialize(
    Serializers serializers,
    HandoverViewStatusEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  HandoverViewStatusEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => HandoverViewStatusEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$HandoverView extends HandoverView {
  @override
  final String? courtName;
  @override
  final String divisionId;
  @override
  final String divisionName;
  @override
  final HandoverViewHandoverKindEnum? handoverKind;
  @override
  final String id;
  @override
  final String matchId;
  @override
  final String ownerActorId;
  @override
  final String ownerDeviceId;
  @override
  final String ownerRefereeName;
  @override
  final ExecutionHead? preparedHead;
  @override
  final String reason;
  @override
  final int requestRevision;
  @override
  final DateTime requestedAt;
  @override
  final String requestedBy;
  @override
  final String? scoreCall;
  @override
  final String? snapshotId;
  @override
  final bool stale;
  @override
  final HandoverViewStatusEnum status;
  @override
  final String targetActorId;
  @override
  final String? targetDeviceId;
  @override
  final String targetRefereeId;
  @override
  final String targetRefereeName;
  @override
  final String tournamentId;
  @override
  final int writerEpoch;

  factory _$HandoverView([void Function(HandoverViewBuilder)? updates]) =>
      (HandoverViewBuilder()..update(updates))._build();

  _$HandoverView._({
    this.courtName,
    required this.divisionId,
    required this.divisionName,
    this.handoverKind,
    required this.id,
    required this.matchId,
    required this.ownerActorId,
    required this.ownerDeviceId,
    required this.ownerRefereeName,
    this.preparedHead,
    required this.reason,
    required this.requestRevision,
    required this.requestedAt,
    required this.requestedBy,
    this.scoreCall,
    this.snapshotId,
    required this.stale,
    required this.status,
    required this.targetActorId,
    this.targetDeviceId,
    required this.targetRefereeId,
    required this.targetRefereeName,
    required this.tournamentId,
    required this.writerEpoch,
  }) : super._();
  @override
  HandoverView rebuild(void Function(HandoverViewBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  HandoverViewBuilder toBuilder() => HandoverViewBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is HandoverView &&
        courtName == other.courtName &&
        divisionId == other.divisionId &&
        divisionName == other.divisionName &&
        handoverKind == other.handoverKind &&
        id == other.id &&
        matchId == other.matchId &&
        ownerActorId == other.ownerActorId &&
        ownerDeviceId == other.ownerDeviceId &&
        ownerRefereeName == other.ownerRefereeName &&
        preparedHead == other.preparedHead &&
        reason == other.reason &&
        requestRevision == other.requestRevision &&
        requestedAt == other.requestedAt &&
        requestedBy == other.requestedBy &&
        scoreCall == other.scoreCall &&
        snapshotId == other.snapshotId &&
        stale == other.stale &&
        status == other.status &&
        targetActorId == other.targetActorId &&
        targetDeviceId == other.targetDeviceId &&
        targetRefereeId == other.targetRefereeId &&
        targetRefereeName == other.targetRefereeName &&
        tournamentId == other.tournamentId &&
        writerEpoch == other.writerEpoch;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, courtName.hashCode);
    _$hash = $jc(_$hash, divisionId.hashCode);
    _$hash = $jc(_$hash, divisionName.hashCode);
    _$hash = $jc(_$hash, handoverKind.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, matchId.hashCode);
    _$hash = $jc(_$hash, ownerActorId.hashCode);
    _$hash = $jc(_$hash, ownerDeviceId.hashCode);
    _$hash = $jc(_$hash, ownerRefereeName.hashCode);
    _$hash = $jc(_$hash, preparedHead.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jc(_$hash, requestRevision.hashCode);
    _$hash = $jc(_$hash, requestedAt.hashCode);
    _$hash = $jc(_$hash, requestedBy.hashCode);
    _$hash = $jc(_$hash, scoreCall.hashCode);
    _$hash = $jc(_$hash, snapshotId.hashCode);
    _$hash = $jc(_$hash, stale.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, targetActorId.hashCode);
    _$hash = $jc(_$hash, targetDeviceId.hashCode);
    _$hash = $jc(_$hash, targetRefereeId.hashCode);
    _$hash = $jc(_$hash, targetRefereeName.hashCode);
    _$hash = $jc(_$hash, tournamentId.hashCode);
    _$hash = $jc(_$hash, writerEpoch.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'HandoverView')
          ..add('courtName', courtName)
          ..add('divisionId', divisionId)
          ..add('divisionName', divisionName)
          ..add('handoverKind', handoverKind)
          ..add('id', id)
          ..add('matchId', matchId)
          ..add('ownerActorId', ownerActorId)
          ..add('ownerDeviceId', ownerDeviceId)
          ..add('ownerRefereeName', ownerRefereeName)
          ..add('preparedHead', preparedHead)
          ..add('reason', reason)
          ..add('requestRevision', requestRevision)
          ..add('requestedAt', requestedAt)
          ..add('requestedBy', requestedBy)
          ..add('scoreCall', scoreCall)
          ..add('snapshotId', snapshotId)
          ..add('stale', stale)
          ..add('status', status)
          ..add('targetActorId', targetActorId)
          ..add('targetDeviceId', targetDeviceId)
          ..add('targetRefereeId', targetRefereeId)
          ..add('targetRefereeName', targetRefereeName)
          ..add('tournamentId', tournamentId)
          ..add('writerEpoch', writerEpoch))
        .toString();
  }
}

class HandoverViewBuilder
    implements Builder<HandoverView, HandoverViewBuilder> {
  _$HandoverView? _$v;

  String? _courtName;
  String? get courtName => _$this._courtName;
  set courtName(String? courtName) => _$this._courtName = courtName;

  String? _divisionId;
  String? get divisionId => _$this._divisionId;
  set divisionId(String? divisionId) => _$this._divisionId = divisionId;

  String? _divisionName;
  String? get divisionName => _$this._divisionName;
  set divisionName(String? divisionName) => _$this._divisionName = divisionName;

  HandoverViewHandoverKindEnum? _handoverKind;
  HandoverViewHandoverKindEnum? get handoverKind => _$this._handoverKind;
  set handoverKind(HandoverViewHandoverKindEnum? handoverKind) =>
      _$this._handoverKind = handoverKind;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _matchId;
  String? get matchId => _$this._matchId;
  set matchId(String? matchId) => _$this._matchId = matchId;

  String? _ownerActorId;
  String? get ownerActorId => _$this._ownerActorId;
  set ownerActorId(String? ownerActorId) => _$this._ownerActorId = ownerActorId;

  String? _ownerDeviceId;
  String? get ownerDeviceId => _$this._ownerDeviceId;
  set ownerDeviceId(String? ownerDeviceId) =>
      _$this._ownerDeviceId = ownerDeviceId;

  String? _ownerRefereeName;
  String? get ownerRefereeName => _$this._ownerRefereeName;
  set ownerRefereeName(String? ownerRefereeName) =>
      _$this._ownerRefereeName = ownerRefereeName;

  ExecutionHeadBuilder? _preparedHead;
  ExecutionHeadBuilder get preparedHead =>
      _$this._preparedHead ??= ExecutionHeadBuilder();
  set preparedHead(ExecutionHeadBuilder? preparedHead) =>
      _$this._preparedHead = preparedHead;

  String? _reason;
  String? get reason => _$this._reason;
  set reason(String? reason) => _$this._reason = reason;

  int? _requestRevision;
  int? get requestRevision => _$this._requestRevision;
  set requestRevision(int? requestRevision) =>
      _$this._requestRevision = requestRevision;

  DateTime? _requestedAt;
  DateTime? get requestedAt => _$this._requestedAt;
  set requestedAt(DateTime? requestedAt) => _$this._requestedAt = requestedAt;

  String? _requestedBy;
  String? get requestedBy => _$this._requestedBy;
  set requestedBy(String? requestedBy) => _$this._requestedBy = requestedBy;

  String? _scoreCall;
  String? get scoreCall => _$this._scoreCall;
  set scoreCall(String? scoreCall) => _$this._scoreCall = scoreCall;

  String? _snapshotId;
  String? get snapshotId => _$this._snapshotId;
  set snapshotId(String? snapshotId) => _$this._snapshotId = snapshotId;

  bool? _stale;
  bool? get stale => _$this._stale;
  set stale(bool? stale) => _$this._stale = stale;

  HandoverViewStatusEnum? _status;
  HandoverViewStatusEnum? get status => _$this._status;
  set status(HandoverViewStatusEnum? status) => _$this._status = status;

  String? _targetActorId;
  String? get targetActorId => _$this._targetActorId;
  set targetActorId(String? targetActorId) =>
      _$this._targetActorId = targetActorId;

  String? _targetDeviceId;
  String? get targetDeviceId => _$this._targetDeviceId;
  set targetDeviceId(String? targetDeviceId) =>
      _$this._targetDeviceId = targetDeviceId;

  String? _targetRefereeId;
  String? get targetRefereeId => _$this._targetRefereeId;
  set targetRefereeId(String? targetRefereeId) =>
      _$this._targetRefereeId = targetRefereeId;

  String? _targetRefereeName;
  String? get targetRefereeName => _$this._targetRefereeName;
  set targetRefereeName(String? targetRefereeName) =>
      _$this._targetRefereeName = targetRefereeName;

  String? _tournamentId;
  String? get tournamentId => _$this._tournamentId;
  set tournamentId(String? tournamentId) => _$this._tournamentId = tournamentId;

  int? _writerEpoch;
  int? get writerEpoch => _$this._writerEpoch;
  set writerEpoch(int? writerEpoch) => _$this._writerEpoch = writerEpoch;

  HandoverViewBuilder() {
    HandoverView._defaults(this);
  }

  HandoverViewBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _courtName = $v.courtName;
      _divisionId = $v.divisionId;
      _divisionName = $v.divisionName;
      _handoverKind = $v.handoverKind;
      _id = $v.id;
      _matchId = $v.matchId;
      _ownerActorId = $v.ownerActorId;
      _ownerDeviceId = $v.ownerDeviceId;
      _ownerRefereeName = $v.ownerRefereeName;
      _preparedHead = $v.preparedHead?.toBuilder();
      _reason = $v.reason;
      _requestRevision = $v.requestRevision;
      _requestedAt = $v.requestedAt;
      _requestedBy = $v.requestedBy;
      _scoreCall = $v.scoreCall;
      _snapshotId = $v.snapshotId;
      _stale = $v.stale;
      _status = $v.status;
      _targetActorId = $v.targetActorId;
      _targetDeviceId = $v.targetDeviceId;
      _targetRefereeId = $v.targetRefereeId;
      _targetRefereeName = $v.targetRefereeName;
      _tournamentId = $v.tournamentId;
      _writerEpoch = $v.writerEpoch;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(HandoverView other) {
    _$v = other as _$HandoverView;
  }

  @override
  void update(void Function(HandoverViewBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  HandoverView build() => _build();

  _$HandoverView _build() {
    _$HandoverView _$result;
    try {
      _$result =
          _$v ??
          _$HandoverView._(
            courtName: courtName,
            divisionId: BuiltValueNullFieldError.checkNotNull(
              divisionId,
              r'HandoverView',
              'divisionId',
            ),
            divisionName: BuiltValueNullFieldError.checkNotNull(
              divisionName,
              r'HandoverView',
              'divisionName',
            ),
            handoverKind: handoverKind,
            id: BuiltValueNullFieldError.checkNotNull(
              id,
              r'HandoverView',
              'id',
            ),
            matchId: BuiltValueNullFieldError.checkNotNull(
              matchId,
              r'HandoverView',
              'matchId',
            ),
            ownerActorId: BuiltValueNullFieldError.checkNotNull(
              ownerActorId,
              r'HandoverView',
              'ownerActorId',
            ),
            ownerDeviceId: BuiltValueNullFieldError.checkNotNull(
              ownerDeviceId,
              r'HandoverView',
              'ownerDeviceId',
            ),
            ownerRefereeName: BuiltValueNullFieldError.checkNotNull(
              ownerRefereeName,
              r'HandoverView',
              'ownerRefereeName',
            ),
            preparedHead: _preparedHead?.build(),
            reason: BuiltValueNullFieldError.checkNotNull(
              reason,
              r'HandoverView',
              'reason',
            ),
            requestRevision: BuiltValueNullFieldError.checkNotNull(
              requestRevision,
              r'HandoverView',
              'requestRevision',
            ),
            requestedAt: BuiltValueNullFieldError.checkNotNull(
              requestedAt,
              r'HandoverView',
              'requestedAt',
            ),
            requestedBy: BuiltValueNullFieldError.checkNotNull(
              requestedBy,
              r'HandoverView',
              'requestedBy',
            ),
            scoreCall: scoreCall,
            snapshotId: snapshotId,
            stale: BuiltValueNullFieldError.checkNotNull(
              stale,
              r'HandoverView',
              'stale',
            ),
            status: BuiltValueNullFieldError.checkNotNull(
              status,
              r'HandoverView',
              'status',
            ),
            targetActorId: BuiltValueNullFieldError.checkNotNull(
              targetActorId,
              r'HandoverView',
              'targetActorId',
            ),
            targetDeviceId: targetDeviceId,
            targetRefereeId: BuiltValueNullFieldError.checkNotNull(
              targetRefereeId,
              r'HandoverView',
              'targetRefereeId',
            ),
            targetRefereeName: BuiltValueNullFieldError.checkNotNull(
              targetRefereeName,
              r'HandoverView',
              'targetRefereeName',
            ),
            tournamentId: BuiltValueNullFieldError.checkNotNull(
              tournamentId,
              r'HandoverView',
              'tournamentId',
            ),
            writerEpoch: BuiltValueNullFieldError.checkNotNull(
              writerEpoch,
              r'HandoverView',
              'writerEpoch',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'preparedHead';
        _preparedHead?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'HandoverView',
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
