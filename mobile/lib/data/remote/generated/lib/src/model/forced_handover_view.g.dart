// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'forced_handover_view.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const ForcedHandoverViewHandoverKindEnum
_$forcedHandoverViewHandoverKindEnum_FORCED =
    const ForcedHandoverViewHandoverKindEnum._('FORCED');

ForcedHandoverViewHandoverKindEnum _$forcedHandoverViewHandoverKindEnumValueOf(
  String name,
) {
  switch (name) {
    case 'FORCED':
      return _$forcedHandoverViewHandoverKindEnum_FORCED;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ForcedHandoverViewHandoverKindEnum>
_$forcedHandoverViewHandoverKindEnumValues =
    BuiltSet<ForcedHandoverViewHandoverKindEnum>(
      const <ForcedHandoverViewHandoverKindEnum>[
        _$forcedHandoverViewHandoverKindEnum_FORCED,
      ],
    );

const ForcedHandoverViewStatusEnum _$forcedHandoverViewStatusEnum_REVIEW =
    const ForcedHandoverViewStatusEnum._('REVIEW');
const ForcedHandoverViewStatusEnum _$forcedHandoverViewStatusEnum_PREPARED =
    const ForcedHandoverViewStatusEnum._('PREPARED');
const ForcedHandoverViewStatusEnum _$forcedHandoverViewStatusEnum_COMPLETED =
    const ForcedHandoverViewStatusEnum._('COMPLETED');

ForcedHandoverViewStatusEnum _$forcedHandoverViewStatusEnumValueOf(
  String name,
) {
  switch (name) {
    case 'REVIEW':
      return _$forcedHandoverViewStatusEnum_REVIEW;
    case 'PREPARED':
      return _$forcedHandoverViewStatusEnum_PREPARED;
    case 'COMPLETED':
      return _$forcedHandoverViewStatusEnum_COMPLETED;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ForcedHandoverViewStatusEnum>
_$forcedHandoverViewStatusEnumValues = BuiltSet<ForcedHandoverViewStatusEnum>(
  const <ForcedHandoverViewStatusEnum>[
    _$forcedHandoverViewStatusEnum_REVIEW,
    _$forcedHandoverViewStatusEnum_PREPARED,
    _$forcedHandoverViewStatusEnum_COMPLETED,
  ],
);

Serializer<ForcedHandoverViewHandoverKindEnum>
_$forcedHandoverViewHandoverKindEnumSerializer =
    _$ForcedHandoverViewHandoverKindEnumSerializer();
Serializer<ForcedHandoverViewStatusEnum>
_$forcedHandoverViewStatusEnumSerializer =
    _$ForcedHandoverViewStatusEnumSerializer();

class _$ForcedHandoverViewHandoverKindEnumSerializer
    implements PrimitiveSerializer<ForcedHandoverViewHandoverKindEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'FORCED': 'FORCED',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'FORCED': 'FORCED',
  };

  @override
  final Iterable<Type> types = const <Type>[ForcedHandoverViewHandoverKindEnum];
  @override
  final String wireName = 'ForcedHandoverViewHandoverKindEnum';

  @override
  Object serialize(
    Serializers serializers,
    ForcedHandoverViewHandoverKindEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  ForcedHandoverViewHandoverKindEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => ForcedHandoverViewHandoverKindEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$ForcedHandoverViewStatusEnumSerializer
    implements PrimitiveSerializer<ForcedHandoverViewStatusEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'REVIEW': 'REVIEW',
    'PREPARED': 'PREPARED',
    'COMPLETED': 'COMPLETED',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'REVIEW': 'REVIEW',
    'PREPARED': 'PREPARED',
    'COMPLETED': 'COMPLETED',
  };

  @override
  final Iterable<Type> types = const <Type>[ForcedHandoverViewStatusEnum];
  @override
  final String wireName = 'ForcedHandoverViewStatusEnum';

  @override
  Object serialize(
    Serializers serializers,
    ForcedHandoverViewStatusEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  ForcedHandoverViewStatusEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => ForcedHandoverViewStatusEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$ForcedHandoverView extends ForcedHandoverView {
  @override
  final String? courtName;
  @override
  final String divisionId;
  @override
  final String divisionName;
  @override
  final int evidenceCount;
  @override
  final String evidenceFingerprint;
  @override
  final String? evidenceSource;
  @override
  final BuiltMap<String, JsonObject?> frozenInput;
  @override
  final BuiltMap<String, JsonObject?> fullState;
  @override
  final ForcedHandoverViewHandoverKindEnum? handoverKind;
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
  final ForcedHandoverViewStatusEnum status;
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

  factory _$ForcedHandoverView([
    void Function(ForcedHandoverViewBuilder)? updates,
  ]) => (ForcedHandoverViewBuilder()..update(updates))._build();

  _$ForcedHandoverView._({
    this.courtName,
    required this.divisionId,
    required this.divisionName,
    required this.evidenceCount,
    required this.evidenceFingerprint,
    this.evidenceSource,
    required this.frozenInput,
    required this.fullState,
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
  ForcedHandoverView rebuild(
    void Function(ForcedHandoverViewBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ForcedHandoverViewBuilder toBuilder() =>
      ForcedHandoverViewBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ForcedHandoverView &&
        courtName == other.courtName &&
        divisionId == other.divisionId &&
        divisionName == other.divisionName &&
        evidenceCount == other.evidenceCount &&
        evidenceFingerprint == other.evidenceFingerprint &&
        evidenceSource == other.evidenceSource &&
        frozenInput == other.frozenInput &&
        fullState == other.fullState &&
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
    _$hash = $jc(_$hash, evidenceCount.hashCode);
    _$hash = $jc(_$hash, evidenceFingerprint.hashCode);
    _$hash = $jc(_$hash, evidenceSource.hashCode);
    _$hash = $jc(_$hash, frozenInput.hashCode);
    _$hash = $jc(_$hash, fullState.hashCode);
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
    return (newBuiltValueToStringHelper(r'ForcedHandoverView')
          ..add('courtName', courtName)
          ..add('divisionId', divisionId)
          ..add('divisionName', divisionName)
          ..add('evidenceCount', evidenceCount)
          ..add('evidenceFingerprint', evidenceFingerprint)
          ..add('evidenceSource', evidenceSource)
          ..add('frozenInput', frozenInput)
          ..add('fullState', fullState)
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

class ForcedHandoverViewBuilder
    implements Builder<ForcedHandoverView, ForcedHandoverViewBuilder> {
  _$ForcedHandoverView? _$v;

  String? _courtName;
  String? get courtName => _$this._courtName;
  set courtName(String? courtName) => _$this._courtName = courtName;

  String? _divisionId;
  String? get divisionId => _$this._divisionId;
  set divisionId(String? divisionId) => _$this._divisionId = divisionId;

  String? _divisionName;
  String? get divisionName => _$this._divisionName;
  set divisionName(String? divisionName) => _$this._divisionName = divisionName;

  int? _evidenceCount;
  int? get evidenceCount => _$this._evidenceCount;
  set evidenceCount(int? evidenceCount) =>
      _$this._evidenceCount = evidenceCount;

  String? _evidenceFingerprint;
  String? get evidenceFingerprint => _$this._evidenceFingerprint;
  set evidenceFingerprint(String? evidenceFingerprint) =>
      _$this._evidenceFingerprint = evidenceFingerprint;

  String? _evidenceSource;
  String? get evidenceSource => _$this._evidenceSource;
  set evidenceSource(String? evidenceSource) =>
      _$this._evidenceSource = evidenceSource;

  MapBuilder<String, JsonObject?>? _frozenInput;
  MapBuilder<String, JsonObject?> get frozenInput =>
      _$this._frozenInput ??= MapBuilder<String, JsonObject?>();
  set frozenInput(MapBuilder<String, JsonObject?>? frozenInput) =>
      _$this._frozenInput = frozenInput;

  MapBuilder<String, JsonObject?>? _fullState;
  MapBuilder<String, JsonObject?> get fullState =>
      _$this._fullState ??= MapBuilder<String, JsonObject?>();
  set fullState(MapBuilder<String, JsonObject?>? fullState) =>
      _$this._fullState = fullState;

  ForcedHandoverViewHandoverKindEnum? _handoverKind;
  ForcedHandoverViewHandoverKindEnum? get handoverKind => _$this._handoverKind;
  set handoverKind(ForcedHandoverViewHandoverKindEnum? handoverKind) =>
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

  ForcedHandoverViewStatusEnum? _status;
  ForcedHandoverViewStatusEnum? get status => _$this._status;
  set status(ForcedHandoverViewStatusEnum? status) => _$this._status = status;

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

  ForcedHandoverViewBuilder() {
    ForcedHandoverView._defaults(this);
  }

  ForcedHandoverViewBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _courtName = $v.courtName;
      _divisionId = $v.divisionId;
      _divisionName = $v.divisionName;
      _evidenceCount = $v.evidenceCount;
      _evidenceFingerprint = $v.evidenceFingerprint;
      _evidenceSource = $v.evidenceSource;
      _frozenInput = $v.frozenInput.toBuilder();
      _fullState = $v.fullState.toBuilder();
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
  void replace(ForcedHandoverView other) {
    _$v = other as _$ForcedHandoverView;
  }

  @override
  void update(void Function(ForcedHandoverViewBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ForcedHandoverView build() => _build();

  _$ForcedHandoverView _build() {
    _$ForcedHandoverView _$result;
    try {
      _$result =
          _$v ??
          _$ForcedHandoverView._(
            courtName: courtName,
            divisionId: BuiltValueNullFieldError.checkNotNull(
              divisionId,
              r'ForcedHandoverView',
              'divisionId',
            ),
            divisionName: BuiltValueNullFieldError.checkNotNull(
              divisionName,
              r'ForcedHandoverView',
              'divisionName',
            ),
            evidenceCount: BuiltValueNullFieldError.checkNotNull(
              evidenceCount,
              r'ForcedHandoverView',
              'evidenceCount',
            ),
            evidenceFingerprint: BuiltValueNullFieldError.checkNotNull(
              evidenceFingerprint,
              r'ForcedHandoverView',
              'evidenceFingerprint',
            ),
            evidenceSource: evidenceSource,
            frozenInput: frozenInput.build(),
            fullState: fullState.build(),
            handoverKind: handoverKind,
            id: BuiltValueNullFieldError.checkNotNull(
              id,
              r'ForcedHandoverView',
              'id',
            ),
            matchId: BuiltValueNullFieldError.checkNotNull(
              matchId,
              r'ForcedHandoverView',
              'matchId',
            ),
            ownerActorId: BuiltValueNullFieldError.checkNotNull(
              ownerActorId,
              r'ForcedHandoverView',
              'ownerActorId',
            ),
            ownerDeviceId: BuiltValueNullFieldError.checkNotNull(
              ownerDeviceId,
              r'ForcedHandoverView',
              'ownerDeviceId',
            ),
            ownerRefereeName: BuiltValueNullFieldError.checkNotNull(
              ownerRefereeName,
              r'ForcedHandoverView',
              'ownerRefereeName',
            ),
            preparedHead: _preparedHead?.build(),
            reason: BuiltValueNullFieldError.checkNotNull(
              reason,
              r'ForcedHandoverView',
              'reason',
            ),
            requestRevision: BuiltValueNullFieldError.checkNotNull(
              requestRevision,
              r'ForcedHandoverView',
              'requestRevision',
            ),
            requestedAt: BuiltValueNullFieldError.checkNotNull(
              requestedAt,
              r'ForcedHandoverView',
              'requestedAt',
            ),
            requestedBy: BuiltValueNullFieldError.checkNotNull(
              requestedBy,
              r'ForcedHandoverView',
              'requestedBy',
            ),
            scoreCall: scoreCall,
            snapshotId: snapshotId,
            stale: BuiltValueNullFieldError.checkNotNull(
              stale,
              r'ForcedHandoverView',
              'stale',
            ),
            status: BuiltValueNullFieldError.checkNotNull(
              status,
              r'ForcedHandoverView',
              'status',
            ),
            targetActorId: BuiltValueNullFieldError.checkNotNull(
              targetActorId,
              r'ForcedHandoverView',
              'targetActorId',
            ),
            targetDeviceId: targetDeviceId,
            targetRefereeId: BuiltValueNullFieldError.checkNotNull(
              targetRefereeId,
              r'ForcedHandoverView',
              'targetRefereeId',
            ),
            targetRefereeName: BuiltValueNullFieldError.checkNotNull(
              targetRefereeName,
              r'ForcedHandoverView',
              'targetRefereeName',
            ),
            tournamentId: BuiltValueNullFieldError.checkNotNull(
              tournamentId,
              r'ForcedHandoverView',
              'tournamentId',
            ),
            writerEpoch: BuiltValueNullFieldError.checkNotNull(
              writerEpoch,
              r'ForcedHandoverView',
              'writerEpoch',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'frozenInput';
        frozenInput.build();
        _$failedField = 'fullState';
        fullState.build();

        _$failedField = 'preparedHead';
        _preparedHead?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ForcedHandoverView',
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
