// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'court_move_view.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const CourtMoveViewStatusEnum _$courtMoveViewStatusEnum_WAITING =
    const CourtMoveViewStatusEnum._('WAITING');
const CourtMoveViewStatusEnum _$courtMoveViewStatusEnum_CANCELLED =
    const CourtMoveViewStatusEnum._('CANCELLED');
const CourtMoveViewStatusEnum _$courtMoveViewStatusEnum_CONFIRMED =
    const CourtMoveViewStatusEnum._('CONFIRMED');

CourtMoveViewStatusEnum _$courtMoveViewStatusEnumValueOf(String name) {
  switch (name) {
    case 'WAITING':
      return _$courtMoveViewStatusEnum_WAITING;
    case 'CANCELLED':
      return _$courtMoveViewStatusEnum_CANCELLED;
    case 'CONFIRMED':
      return _$courtMoveViewStatusEnum_CONFIRMED;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<CourtMoveViewStatusEnum> _$courtMoveViewStatusEnumValues =
    BuiltSet<CourtMoveViewStatusEnum>(const <CourtMoveViewStatusEnum>[
      _$courtMoveViewStatusEnum_WAITING,
      _$courtMoveViewStatusEnum_CANCELLED,
      _$courtMoveViewStatusEnum_CONFIRMED,
    ]);

Serializer<CourtMoveViewStatusEnum> _$courtMoveViewStatusEnumSerializer =
    _$CourtMoveViewStatusEnumSerializer();

class _$CourtMoveViewStatusEnumSerializer
    implements PrimitiveSerializer<CourtMoveViewStatusEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'WAITING': 'WAITING',
    'CANCELLED': 'CANCELLED',
    'CONFIRMED': 'CONFIRMED',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'WAITING': 'WAITING',
    'CANCELLED': 'CANCELLED',
    'CONFIRMED': 'CONFIRMED',
  };

  @override
  final Iterable<Type> types = const <Type>[CourtMoveViewStatusEnum];
  @override
  final String wireName = 'CourtMoveViewStatusEnum';

  @override
  Object serialize(
    Serializers serializers,
    CourtMoveViewStatusEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  CourtMoveViewStatusEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => CourtMoveViewStatusEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$CourtMoveView extends CourtMoveView {
  @override
  final String fromCourtId;
  @override
  final String fromCourtName;
  @override
  final String id;
  @override
  final String matchId;
  @override
  final int matchRevisionAtRequest;
  @override
  final String reason;
  @override
  final int requestRevision;
  @override
  final DateTime requestedAt;
  @override
  final String requestedBy;
  @override
  final bool stale;
  @override
  final CourtMoveViewStatusEnum status;
  @override
  final String targetCourtId;
  @override
  final String targetCourtName;
  @override
  final int writerEpoch;

  factory _$CourtMoveView([void Function(CourtMoveViewBuilder)? updates]) =>
      (CourtMoveViewBuilder()..update(updates))._build();

  _$CourtMoveView._({
    required this.fromCourtId,
    required this.fromCourtName,
    required this.id,
    required this.matchId,
    required this.matchRevisionAtRequest,
    required this.reason,
    required this.requestRevision,
    required this.requestedAt,
    required this.requestedBy,
    required this.stale,
    required this.status,
    required this.targetCourtId,
    required this.targetCourtName,
    required this.writerEpoch,
  }) : super._();
  @override
  CourtMoveView rebuild(void Function(CourtMoveViewBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CourtMoveViewBuilder toBuilder() => CourtMoveViewBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CourtMoveView &&
        fromCourtId == other.fromCourtId &&
        fromCourtName == other.fromCourtName &&
        id == other.id &&
        matchId == other.matchId &&
        matchRevisionAtRequest == other.matchRevisionAtRequest &&
        reason == other.reason &&
        requestRevision == other.requestRevision &&
        requestedAt == other.requestedAt &&
        requestedBy == other.requestedBy &&
        stale == other.stale &&
        status == other.status &&
        targetCourtId == other.targetCourtId &&
        targetCourtName == other.targetCourtName &&
        writerEpoch == other.writerEpoch;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, fromCourtId.hashCode);
    _$hash = $jc(_$hash, fromCourtName.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, matchId.hashCode);
    _$hash = $jc(_$hash, matchRevisionAtRequest.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jc(_$hash, requestRevision.hashCode);
    _$hash = $jc(_$hash, requestedAt.hashCode);
    _$hash = $jc(_$hash, requestedBy.hashCode);
    _$hash = $jc(_$hash, stale.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, targetCourtId.hashCode);
    _$hash = $jc(_$hash, targetCourtName.hashCode);
    _$hash = $jc(_$hash, writerEpoch.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CourtMoveView')
          ..add('fromCourtId', fromCourtId)
          ..add('fromCourtName', fromCourtName)
          ..add('id', id)
          ..add('matchId', matchId)
          ..add('matchRevisionAtRequest', matchRevisionAtRequest)
          ..add('reason', reason)
          ..add('requestRevision', requestRevision)
          ..add('requestedAt', requestedAt)
          ..add('requestedBy', requestedBy)
          ..add('stale', stale)
          ..add('status', status)
          ..add('targetCourtId', targetCourtId)
          ..add('targetCourtName', targetCourtName)
          ..add('writerEpoch', writerEpoch))
        .toString();
  }
}

class CourtMoveViewBuilder
    implements Builder<CourtMoveView, CourtMoveViewBuilder> {
  _$CourtMoveView? _$v;

  String? _fromCourtId;
  String? get fromCourtId => _$this._fromCourtId;
  set fromCourtId(String? fromCourtId) => _$this._fromCourtId = fromCourtId;

  String? _fromCourtName;
  String? get fromCourtName => _$this._fromCourtName;
  set fromCourtName(String? fromCourtName) =>
      _$this._fromCourtName = fromCourtName;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _matchId;
  String? get matchId => _$this._matchId;
  set matchId(String? matchId) => _$this._matchId = matchId;

  int? _matchRevisionAtRequest;
  int? get matchRevisionAtRequest => _$this._matchRevisionAtRequest;
  set matchRevisionAtRequest(int? matchRevisionAtRequest) =>
      _$this._matchRevisionAtRequest = matchRevisionAtRequest;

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

  bool? _stale;
  bool? get stale => _$this._stale;
  set stale(bool? stale) => _$this._stale = stale;

  CourtMoveViewStatusEnum? _status;
  CourtMoveViewStatusEnum? get status => _$this._status;
  set status(CourtMoveViewStatusEnum? status) => _$this._status = status;

  String? _targetCourtId;
  String? get targetCourtId => _$this._targetCourtId;
  set targetCourtId(String? targetCourtId) =>
      _$this._targetCourtId = targetCourtId;

  String? _targetCourtName;
  String? get targetCourtName => _$this._targetCourtName;
  set targetCourtName(String? targetCourtName) =>
      _$this._targetCourtName = targetCourtName;

  int? _writerEpoch;
  int? get writerEpoch => _$this._writerEpoch;
  set writerEpoch(int? writerEpoch) => _$this._writerEpoch = writerEpoch;

  CourtMoveViewBuilder() {
    CourtMoveView._defaults(this);
  }

  CourtMoveViewBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _fromCourtId = $v.fromCourtId;
      _fromCourtName = $v.fromCourtName;
      _id = $v.id;
      _matchId = $v.matchId;
      _matchRevisionAtRequest = $v.matchRevisionAtRequest;
      _reason = $v.reason;
      _requestRevision = $v.requestRevision;
      _requestedAt = $v.requestedAt;
      _requestedBy = $v.requestedBy;
      _stale = $v.stale;
      _status = $v.status;
      _targetCourtId = $v.targetCourtId;
      _targetCourtName = $v.targetCourtName;
      _writerEpoch = $v.writerEpoch;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CourtMoveView other) {
    _$v = other as _$CourtMoveView;
  }

  @override
  void update(void Function(CourtMoveViewBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CourtMoveView build() => _build();

  _$CourtMoveView _build() {
    final _$result =
        _$v ??
        _$CourtMoveView._(
          fromCourtId: BuiltValueNullFieldError.checkNotNull(
            fromCourtId,
            r'CourtMoveView',
            'fromCourtId',
          ),
          fromCourtName: BuiltValueNullFieldError.checkNotNull(
            fromCourtName,
            r'CourtMoveView',
            'fromCourtName',
          ),
          id: BuiltValueNullFieldError.checkNotNull(id, r'CourtMoveView', 'id'),
          matchId: BuiltValueNullFieldError.checkNotNull(
            matchId,
            r'CourtMoveView',
            'matchId',
          ),
          matchRevisionAtRequest: BuiltValueNullFieldError.checkNotNull(
            matchRevisionAtRequest,
            r'CourtMoveView',
            'matchRevisionAtRequest',
          ),
          reason: BuiltValueNullFieldError.checkNotNull(
            reason,
            r'CourtMoveView',
            'reason',
          ),
          requestRevision: BuiltValueNullFieldError.checkNotNull(
            requestRevision,
            r'CourtMoveView',
            'requestRevision',
          ),
          requestedAt: BuiltValueNullFieldError.checkNotNull(
            requestedAt,
            r'CourtMoveView',
            'requestedAt',
          ),
          requestedBy: BuiltValueNullFieldError.checkNotNull(
            requestedBy,
            r'CourtMoveView',
            'requestedBy',
          ),
          stale: BuiltValueNullFieldError.checkNotNull(
            stale,
            r'CourtMoveView',
            'stale',
          ),
          status: BuiltValueNullFieldError.checkNotNull(
            status,
            r'CourtMoveView',
            'status',
          ),
          targetCourtId: BuiltValueNullFieldError.checkNotNull(
            targetCourtId,
            r'CourtMoveView',
            'targetCourtId',
          ),
          targetCourtName: BuiltValueNullFieldError.checkNotNull(
            targetCourtName,
            r'CourtMoveView',
            'targetCourtName',
          ),
          writerEpoch: BuiltValueNullFieldError.checkNotNull(
            writerEpoch,
            r'CourtMoveView',
            'writerEpoch',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
