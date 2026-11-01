// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'correction_view.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const CorrectionViewHandoverKindEnum _$correctionViewHandoverKindEnum_NORMAL =
    const CorrectionViewHandoverKindEnum._('NORMAL');
const CorrectionViewHandoverKindEnum
_$correctionViewHandoverKindEnum_CORRECTION =
    const CorrectionViewHandoverKindEnum._('CORRECTION');

CorrectionViewHandoverKindEnum _$correctionViewHandoverKindEnumValueOf(
  String name,
) {
  switch (name) {
    case 'NORMAL':
      return _$correctionViewHandoverKindEnum_NORMAL;
    case 'CORRECTION':
      return _$correctionViewHandoverKindEnum_CORRECTION;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<CorrectionViewHandoverKindEnum>
_$correctionViewHandoverKindEnumValues =
    BuiltSet<CorrectionViewHandoverKindEnum>(
      const <CorrectionViewHandoverKindEnum>[
        _$correctionViewHandoverKindEnum_NORMAL,
        _$correctionViewHandoverKindEnum_CORRECTION,
      ],
    );

const CorrectionViewStatusEnum _$correctionViewStatusEnum_REQUESTED =
    const CorrectionViewStatusEnum._('REQUESTED');
const CorrectionViewStatusEnum _$correctionViewStatusEnum_PREPARED =
    const CorrectionViewStatusEnum._('PREPARED');
const CorrectionViewStatusEnum _$correctionViewStatusEnum_APPROVED =
    const CorrectionViewStatusEnum._('APPROVED');
const CorrectionViewStatusEnum _$correctionViewStatusEnum_CANCELLED =
    const CorrectionViewStatusEnum._('CANCELLED');
const CorrectionViewStatusEnum _$correctionViewStatusEnum_COMPLETED =
    const CorrectionViewStatusEnum._('COMPLETED');

CorrectionViewStatusEnum _$correctionViewStatusEnumValueOf(String name) {
  switch (name) {
    case 'REQUESTED':
      return _$correctionViewStatusEnum_REQUESTED;
    case 'PREPARED':
      return _$correctionViewStatusEnum_PREPARED;
    case 'APPROVED':
      return _$correctionViewStatusEnum_APPROVED;
    case 'CANCELLED':
      return _$correctionViewStatusEnum_CANCELLED;
    case 'COMPLETED':
      return _$correctionViewStatusEnum_COMPLETED;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<CorrectionViewStatusEnum> _$correctionViewStatusEnumValues =
    BuiltSet<CorrectionViewStatusEnum>(const <CorrectionViewStatusEnum>[
      _$correctionViewStatusEnum_REQUESTED,
      _$correctionViewStatusEnum_PREPARED,
      _$correctionViewStatusEnum_APPROVED,
      _$correctionViewStatusEnum_CANCELLED,
      _$correctionViewStatusEnum_COMPLETED,
    ]);

Serializer<CorrectionViewHandoverKindEnum>
_$correctionViewHandoverKindEnumSerializer =
    _$CorrectionViewHandoverKindEnumSerializer();
Serializer<CorrectionViewStatusEnum> _$correctionViewStatusEnumSerializer =
    _$CorrectionViewStatusEnumSerializer();

class _$CorrectionViewHandoverKindEnumSerializer
    implements PrimitiveSerializer<CorrectionViewHandoverKindEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'NORMAL': 'NORMAL',
    'CORRECTION': 'CORRECTION',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'NORMAL': 'NORMAL',
    'CORRECTION': 'CORRECTION',
  };

  @override
  final Iterable<Type> types = const <Type>[CorrectionViewHandoverKindEnum];
  @override
  final String wireName = 'CorrectionViewHandoverKindEnum';

  @override
  Object serialize(
    Serializers serializers,
    CorrectionViewHandoverKindEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  CorrectionViewHandoverKindEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => CorrectionViewHandoverKindEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$CorrectionViewStatusEnumSerializer
    implements PrimitiveSerializer<CorrectionViewStatusEnum> {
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
  final Iterable<Type> types = const <Type>[CorrectionViewStatusEnum];
  @override
  final String wireName = 'CorrectionViewStatusEnum';

  @override
  Object serialize(
    Serializers serializers,
    CorrectionViewStatusEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  CorrectionViewStatusEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => CorrectionViewStatusEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$CorrectionView extends CorrectionView {
  @override
  final BuiltMap<String, JsonObject?> beforeState;
  @override
  final String? courtName;
  @override
  final String divisionId;
  @override
  final String divisionName;
  @override
  final String? evidenceSource;
  @override
  final BuiltMap<String, JsonObject?> frozenInput;
  @override
  final BuiltMap<String, JsonObject?> fullState;
  @override
  final CorrectionViewHandoverKindEnum? handoverKind;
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
  final String? previewId;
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
  final CorrectionViewStatusEnum status;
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

  factory _$CorrectionView([void Function(CorrectionViewBuilder)? updates]) =>
      (CorrectionViewBuilder()..update(updates))._build();

  _$CorrectionView._({
    required this.beforeState,
    this.courtName,
    required this.divisionId,
    required this.divisionName,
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
    this.previewId,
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
  CorrectionView rebuild(void Function(CorrectionViewBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CorrectionViewBuilder toBuilder() => CorrectionViewBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CorrectionView &&
        beforeState == other.beforeState &&
        courtName == other.courtName &&
        divisionId == other.divisionId &&
        divisionName == other.divisionName &&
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
        previewId == other.previewId &&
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
    _$hash = $jc(_$hash, beforeState.hashCode);
    _$hash = $jc(_$hash, courtName.hashCode);
    _$hash = $jc(_$hash, divisionId.hashCode);
    _$hash = $jc(_$hash, divisionName.hashCode);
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
    _$hash = $jc(_$hash, previewId.hashCode);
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
    return (newBuiltValueToStringHelper(r'CorrectionView')
          ..add('beforeState', beforeState)
          ..add('courtName', courtName)
          ..add('divisionId', divisionId)
          ..add('divisionName', divisionName)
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
          ..add('previewId', previewId)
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

class CorrectionViewBuilder
    implements Builder<CorrectionView, CorrectionViewBuilder> {
  _$CorrectionView? _$v;

  MapBuilder<String, JsonObject?>? _beforeState;
  MapBuilder<String, JsonObject?> get beforeState =>
      _$this._beforeState ??= MapBuilder<String, JsonObject?>();
  set beforeState(MapBuilder<String, JsonObject?>? beforeState) =>
      _$this._beforeState = beforeState;

  String? _courtName;
  String? get courtName => _$this._courtName;
  set courtName(String? courtName) => _$this._courtName = courtName;

  String? _divisionId;
  String? get divisionId => _$this._divisionId;
  set divisionId(String? divisionId) => _$this._divisionId = divisionId;

  String? _divisionName;
  String? get divisionName => _$this._divisionName;
  set divisionName(String? divisionName) => _$this._divisionName = divisionName;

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

  CorrectionViewHandoverKindEnum? _handoverKind;
  CorrectionViewHandoverKindEnum? get handoverKind => _$this._handoverKind;
  set handoverKind(CorrectionViewHandoverKindEnum? handoverKind) =>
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

  String? _previewId;
  String? get previewId => _$this._previewId;
  set previewId(String? previewId) => _$this._previewId = previewId;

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

  CorrectionViewStatusEnum? _status;
  CorrectionViewStatusEnum? get status => _$this._status;
  set status(CorrectionViewStatusEnum? status) => _$this._status = status;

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

  CorrectionViewBuilder() {
    CorrectionView._defaults(this);
  }

  CorrectionViewBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _beforeState = $v.beforeState.toBuilder();
      _courtName = $v.courtName;
      _divisionId = $v.divisionId;
      _divisionName = $v.divisionName;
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
      _previewId = $v.previewId;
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
  void replace(CorrectionView other) {
    _$v = other as _$CorrectionView;
  }

  @override
  void update(void Function(CorrectionViewBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CorrectionView build() => _build();

  _$CorrectionView _build() {
    _$CorrectionView _$result;
    try {
      _$result =
          _$v ??
          _$CorrectionView._(
            beforeState: beforeState.build(),
            courtName: courtName,
            divisionId: BuiltValueNullFieldError.checkNotNull(
              divisionId,
              r'CorrectionView',
              'divisionId',
            ),
            divisionName: BuiltValueNullFieldError.checkNotNull(
              divisionName,
              r'CorrectionView',
              'divisionName',
            ),
            evidenceSource: evidenceSource,
            frozenInput: frozenInput.build(),
            fullState: fullState.build(),
            handoverKind: handoverKind,
            id: BuiltValueNullFieldError.checkNotNull(
              id,
              r'CorrectionView',
              'id',
            ),
            matchId: BuiltValueNullFieldError.checkNotNull(
              matchId,
              r'CorrectionView',
              'matchId',
            ),
            ownerActorId: BuiltValueNullFieldError.checkNotNull(
              ownerActorId,
              r'CorrectionView',
              'ownerActorId',
            ),
            ownerDeviceId: BuiltValueNullFieldError.checkNotNull(
              ownerDeviceId,
              r'CorrectionView',
              'ownerDeviceId',
            ),
            ownerRefereeName: BuiltValueNullFieldError.checkNotNull(
              ownerRefereeName,
              r'CorrectionView',
              'ownerRefereeName',
            ),
            preparedHead: _preparedHead?.build(),
            previewId: previewId,
            reason: BuiltValueNullFieldError.checkNotNull(
              reason,
              r'CorrectionView',
              'reason',
            ),
            requestRevision: BuiltValueNullFieldError.checkNotNull(
              requestRevision,
              r'CorrectionView',
              'requestRevision',
            ),
            requestedAt: BuiltValueNullFieldError.checkNotNull(
              requestedAt,
              r'CorrectionView',
              'requestedAt',
            ),
            requestedBy: BuiltValueNullFieldError.checkNotNull(
              requestedBy,
              r'CorrectionView',
              'requestedBy',
            ),
            scoreCall: scoreCall,
            snapshotId: snapshotId,
            stale: BuiltValueNullFieldError.checkNotNull(
              stale,
              r'CorrectionView',
              'stale',
            ),
            status: BuiltValueNullFieldError.checkNotNull(
              status,
              r'CorrectionView',
              'status',
            ),
            targetActorId: BuiltValueNullFieldError.checkNotNull(
              targetActorId,
              r'CorrectionView',
              'targetActorId',
            ),
            targetDeviceId: targetDeviceId,
            targetRefereeId: BuiltValueNullFieldError.checkNotNull(
              targetRefereeId,
              r'CorrectionView',
              'targetRefereeId',
            ),
            targetRefereeName: BuiltValueNullFieldError.checkNotNull(
              targetRefereeName,
              r'CorrectionView',
              'targetRefereeName',
            ),
            tournamentId: BuiltValueNullFieldError.checkNotNull(
              tournamentId,
              r'CorrectionView',
              'tournamentId',
            ),
            writerEpoch: BuiltValueNullFieldError.checkNotNull(
              writerEpoch,
              r'CorrectionView',
              'writerEpoch',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'beforeState';
        beforeState.build();

        _$failedField = 'frozenInput';
        frozenInput.build();
        _$failedField = 'fullState';
        fullState.build();

        _$failedField = 'preparedHead';
        _preparedHead?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'CorrectionView',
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
