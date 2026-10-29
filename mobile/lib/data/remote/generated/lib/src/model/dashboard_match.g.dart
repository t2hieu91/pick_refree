// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_match.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const DashboardMatchLifecycleEnum _$dashboardMatchLifecycleEnum_NOT_STARTED =
    const DashboardMatchLifecycleEnum._('NOT_STARTED');
const DashboardMatchLifecycleEnum _$dashboardMatchLifecycleEnum_IN_PROGRESS =
    const DashboardMatchLifecycleEnum._('IN_PROGRESS');
const DashboardMatchLifecycleEnum _$dashboardMatchLifecycleEnum_FINISHED =
    const DashboardMatchLifecycleEnum._('FINISHED');

DashboardMatchLifecycleEnum _$dashboardMatchLifecycleEnumValueOf(String name) {
  switch (name) {
    case 'NOT_STARTED':
      return _$dashboardMatchLifecycleEnum_NOT_STARTED;
    case 'IN_PROGRESS':
      return _$dashboardMatchLifecycleEnum_IN_PROGRESS;
    case 'FINISHED':
      return _$dashboardMatchLifecycleEnum_FINISHED;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<DashboardMatchLifecycleEnum>
_$dashboardMatchLifecycleEnumValues = BuiltSet<DashboardMatchLifecycleEnum>(
  const <DashboardMatchLifecycleEnum>[
    _$dashboardMatchLifecycleEnum_NOT_STARTED,
    _$dashboardMatchLifecycleEnum_IN_PROGRESS,
    _$dashboardMatchLifecycleEnum_FINISHED,
  ],
);

const DashboardMatchOfficialStatusEnum
_$dashboardMatchOfficialStatusEnum_NOT_SUBMITTED =
    const DashboardMatchOfficialStatusEnum._('NOT_SUBMITTED');
const DashboardMatchOfficialStatusEnum
_$dashboardMatchOfficialStatusEnum_PENDING =
    const DashboardMatchOfficialStatusEnum._('PENDING');
const DashboardMatchOfficialStatusEnum
_$dashboardMatchOfficialStatusEnum_CONFIRMED =
    const DashboardMatchOfficialStatusEnum._('CONFIRMED');

DashboardMatchOfficialStatusEnum _$dashboardMatchOfficialStatusEnumValueOf(
  String name,
) {
  switch (name) {
    case 'NOT_SUBMITTED':
      return _$dashboardMatchOfficialStatusEnum_NOT_SUBMITTED;
    case 'PENDING':
      return _$dashboardMatchOfficialStatusEnum_PENDING;
    case 'CONFIRMED':
      return _$dashboardMatchOfficialStatusEnum_CONFIRMED;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<DashboardMatchOfficialStatusEnum>
_$dashboardMatchOfficialStatusEnumValues =
    BuiltSet<DashboardMatchOfficialStatusEnum>(
      const <DashboardMatchOfficialStatusEnum>[
        _$dashboardMatchOfficialStatusEnum_NOT_SUBMITTED,
        _$dashboardMatchOfficialStatusEnum_PENDING,
        _$dashboardMatchOfficialStatusEnum_CONFIRMED,
      ],
    );

const DashboardMatchSourceStatusEnum _$dashboardMatchSourceStatusEnum_UNKNOWN =
    const DashboardMatchSourceStatusEnum._('UNKNOWN');
const DashboardMatchSourceStatusEnum _$dashboardMatchSourceStatusEnum_RECENT =
    const DashboardMatchSourceStatusEnum._('RECENT');
const DashboardMatchSourceStatusEnum _$dashboardMatchSourceStatusEnum_STALE =
    const DashboardMatchSourceStatusEnum._('STALE');

DashboardMatchSourceStatusEnum _$dashboardMatchSourceStatusEnumValueOf(
  String name,
) {
  switch (name) {
    case 'UNKNOWN':
      return _$dashboardMatchSourceStatusEnum_UNKNOWN;
    case 'RECENT':
      return _$dashboardMatchSourceStatusEnum_RECENT;
    case 'STALE':
      return _$dashboardMatchSourceStatusEnum_STALE;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<DashboardMatchSourceStatusEnum>
_$dashboardMatchSourceStatusEnumValues =
    BuiltSet<DashboardMatchSourceStatusEnum>(
      const <DashboardMatchSourceStatusEnum>[
        _$dashboardMatchSourceStatusEnum_UNKNOWN,
        _$dashboardMatchSourceStatusEnum_RECENT,
        _$dashboardMatchSourceStatusEnum_STALE,
      ],
    );

Serializer<DashboardMatchLifecycleEnum>
_$dashboardMatchLifecycleEnumSerializer =
    _$DashboardMatchLifecycleEnumSerializer();
Serializer<DashboardMatchOfficialStatusEnum>
_$dashboardMatchOfficialStatusEnumSerializer =
    _$DashboardMatchOfficialStatusEnumSerializer();
Serializer<DashboardMatchSourceStatusEnum>
_$dashboardMatchSourceStatusEnumSerializer =
    _$DashboardMatchSourceStatusEnumSerializer();

class _$DashboardMatchLifecycleEnumSerializer
    implements PrimitiveSerializer<DashboardMatchLifecycleEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'NOT_STARTED': 'NOT_STARTED',
    'IN_PROGRESS': 'IN_PROGRESS',
    'FINISHED': 'FINISHED',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'NOT_STARTED': 'NOT_STARTED',
    'IN_PROGRESS': 'IN_PROGRESS',
    'FINISHED': 'FINISHED',
  };

  @override
  final Iterable<Type> types = const <Type>[DashboardMatchLifecycleEnum];
  @override
  final String wireName = 'DashboardMatchLifecycleEnum';

  @override
  Object serialize(
    Serializers serializers,
    DashboardMatchLifecycleEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  DashboardMatchLifecycleEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => DashboardMatchLifecycleEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$DashboardMatchOfficialStatusEnumSerializer
    implements PrimitiveSerializer<DashboardMatchOfficialStatusEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'NOT_SUBMITTED': 'NOT_SUBMITTED',
    'PENDING': 'PENDING',
    'CONFIRMED': 'CONFIRMED',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'NOT_SUBMITTED': 'NOT_SUBMITTED',
    'PENDING': 'PENDING',
    'CONFIRMED': 'CONFIRMED',
  };

  @override
  final Iterable<Type> types = const <Type>[DashboardMatchOfficialStatusEnum];
  @override
  final String wireName = 'DashboardMatchOfficialStatusEnum';

  @override
  Object serialize(
    Serializers serializers,
    DashboardMatchOfficialStatusEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  DashboardMatchOfficialStatusEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => DashboardMatchOfficialStatusEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$DashboardMatchSourceStatusEnumSerializer
    implements PrimitiveSerializer<DashboardMatchSourceStatusEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'UNKNOWN': 'UNKNOWN',
    'RECENT': 'RECENT',
    'STALE': 'STALE',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'UNKNOWN': 'UNKNOWN',
    'RECENT': 'RECENT',
    'STALE': 'STALE',
  };

  @override
  final Iterable<Type> types = const <Type>[DashboardMatchSourceStatusEnum];
  @override
  final String wireName = 'DashboardMatchSourceStatusEnum';

  @override
  Object serialize(
    Serializers serializers,
    DashboardMatchSourceStatusEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  DashboardMatchSourceStatusEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => DashboardMatchSourceStatusEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$DashboardMatch extends DashboardMatch {
  @override
  final String? actualCourtId;
  @override
  final String? actualCourtName;
  @override
  final bool? courtHeld;
  @override
  final String? courtId;
  @override
  final String? courtName;
  @override
  final String divisionId;
  @override
  final String divisionName;
  @override
  final BuiltList<BuiltMap<String, int>> gameScores;
  @override
  final int headEventSeq;
  @override
  final String id;
  @override
  final String interruption;
  @override
  final DateTime? lastAcceptedAt;
  @override
  final DateTime? lastDeviceSeenAt;
  @override
  final DashboardMatchLifecycleEnum lifecycle;
  @override
  final int matchRevision;
  @override
  final DashboardMatchOfficialStatusEnum officialStatus;
  @override
  final String? plannedCourtId;
  @override
  final String? plannedCourtName;
  @override
  final DateTime? plannedEnd;
  @override
  final DateTime? plannedStart;
  @override
  final String? refereeId;
  @override
  final String? refereeName;
  @override
  final bool reviewWarning;
  @override
  final int? scheduleRevision;
  @override
  final String? scoreCall;
  @override
  final DashboardMatchSourceStatusEnum sourceStatus;
  @override
  final BuiltList<String> teamA;
  @override
  final BuiltList<String> teamB;
  @override
  final int writerEpoch;

  factory _$DashboardMatch([void Function(DashboardMatchBuilder)? updates]) =>
      (DashboardMatchBuilder()..update(updates))._build();

  _$DashboardMatch._({
    this.actualCourtId,
    this.actualCourtName,
    this.courtHeld,
    this.courtId,
    this.courtName,
    required this.divisionId,
    required this.divisionName,
    required this.gameScores,
    required this.headEventSeq,
    required this.id,
    required this.interruption,
    this.lastAcceptedAt,
    this.lastDeviceSeenAt,
    required this.lifecycle,
    required this.matchRevision,
    required this.officialStatus,
    this.plannedCourtId,
    this.plannedCourtName,
    this.plannedEnd,
    this.plannedStart,
    this.refereeId,
    this.refereeName,
    required this.reviewWarning,
    this.scheduleRevision,
    this.scoreCall,
    required this.sourceStatus,
    required this.teamA,
    required this.teamB,
    required this.writerEpoch,
  }) : super._();
  @override
  DashboardMatch rebuild(void Function(DashboardMatchBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  DashboardMatchBuilder toBuilder() => DashboardMatchBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is DashboardMatch &&
        actualCourtId == other.actualCourtId &&
        actualCourtName == other.actualCourtName &&
        courtHeld == other.courtHeld &&
        courtId == other.courtId &&
        courtName == other.courtName &&
        divisionId == other.divisionId &&
        divisionName == other.divisionName &&
        gameScores == other.gameScores &&
        headEventSeq == other.headEventSeq &&
        id == other.id &&
        interruption == other.interruption &&
        lastAcceptedAt == other.lastAcceptedAt &&
        lastDeviceSeenAt == other.lastDeviceSeenAt &&
        lifecycle == other.lifecycle &&
        matchRevision == other.matchRevision &&
        officialStatus == other.officialStatus &&
        plannedCourtId == other.plannedCourtId &&
        plannedCourtName == other.plannedCourtName &&
        plannedEnd == other.plannedEnd &&
        plannedStart == other.plannedStart &&
        refereeId == other.refereeId &&
        refereeName == other.refereeName &&
        reviewWarning == other.reviewWarning &&
        scheduleRevision == other.scheduleRevision &&
        scoreCall == other.scoreCall &&
        sourceStatus == other.sourceStatus &&
        teamA == other.teamA &&
        teamB == other.teamB &&
        writerEpoch == other.writerEpoch;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, actualCourtId.hashCode);
    _$hash = $jc(_$hash, actualCourtName.hashCode);
    _$hash = $jc(_$hash, courtHeld.hashCode);
    _$hash = $jc(_$hash, courtId.hashCode);
    _$hash = $jc(_$hash, courtName.hashCode);
    _$hash = $jc(_$hash, divisionId.hashCode);
    _$hash = $jc(_$hash, divisionName.hashCode);
    _$hash = $jc(_$hash, gameScores.hashCode);
    _$hash = $jc(_$hash, headEventSeq.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, interruption.hashCode);
    _$hash = $jc(_$hash, lastAcceptedAt.hashCode);
    _$hash = $jc(_$hash, lastDeviceSeenAt.hashCode);
    _$hash = $jc(_$hash, lifecycle.hashCode);
    _$hash = $jc(_$hash, matchRevision.hashCode);
    _$hash = $jc(_$hash, officialStatus.hashCode);
    _$hash = $jc(_$hash, plannedCourtId.hashCode);
    _$hash = $jc(_$hash, plannedCourtName.hashCode);
    _$hash = $jc(_$hash, plannedEnd.hashCode);
    _$hash = $jc(_$hash, plannedStart.hashCode);
    _$hash = $jc(_$hash, refereeId.hashCode);
    _$hash = $jc(_$hash, refereeName.hashCode);
    _$hash = $jc(_$hash, reviewWarning.hashCode);
    _$hash = $jc(_$hash, scheduleRevision.hashCode);
    _$hash = $jc(_$hash, scoreCall.hashCode);
    _$hash = $jc(_$hash, sourceStatus.hashCode);
    _$hash = $jc(_$hash, teamA.hashCode);
    _$hash = $jc(_$hash, teamB.hashCode);
    _$hash = $jc(_$hash, writerEpoch.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'DashboardMatch')
          ..add('actualCourtId', actualCourtId)
          ..add('actualCourtName', actualCourtName)
          ..add('courtHeld', courtHeld)
          ..add('courtId', courtId)
          ..add('courtName', courtName)
          ..add('divisionId', divisionId)
          ..add('divisionName', divisionName)
          ..add('gameScores', gameScores)
          ..add('headEventSeq', headEventSeq)
          ..add('id', id)
          ..add('interruption', interruption)
          ..add('lastAcceptedAt', lastAcceptedAt)
          ..add('lastDeviceSeenAt', lastDeviceSeenAt)
          ..add('lifecycle', lifecycle)
          ..add('matchRevision', matchRevision)
          ..add('officialStatus', officialStatus)
          ..add('plannedCourtId', plannedCourtId)
          ..add('plannedCourtName', plannedCourtName)
          ..add('plannedEnd', plannedEnd)
          ..add('plannedStart', plannedStart)
          ..add('refereeId', refereeId)
          ..add('refereeName', refereeName)
          ..add('reviewWarning', reviewWarning)
          ..add('scheduleRevision', scheduleRevision)
          ..add('scoreCall', scoreCall)
          ..add('sourceStatus', sourceStatus)
          ..add('teamA', teamA)
          ..add('teamB', teamB)
          ..add('writerEpoch', writerEpoch))
        .toString();
  }
}

class DashboardMatchBuilder
    implements Builder<DashboardMatch, DashboardMatchBuilder> {
  _$DashboardMatch? _$v;

  String? _actualCourtId;
  String? get actualCourtId => _$this._actualCourtId;
  set actualCourtId(String? actualCourtId) =>
      _$this._actualCourtId = actualCourtId;

  String? _actualCourtName;
  String? get actualCourtName => _$this._actualCourtName;
  set actualCourtName(String? actualCourtName) =>
      _$this._actualCourtName = actualCourtName;

  bool? _courtHeld;
  bool? get courtHeld => _$this._courtHeld;
  set courtHeld(bool? courtHeld) => _$this._courtHeld = courtHeld;

  String? _courtId;
  String? get courtId => _$this._courtId;
  set courtId(String? courtId) => _$this._courtId = courtId;

  String? _courtName;
  String? get courtName => _$this._courtName;
  set courtName(String? courtName) => _$this._courtName = courtName;

  String? _divisionId;
  String? get divisionId => _$this._divisionId;
  set divisionId(String? divisionId) => _$this._divisionId = divisionId;

  String? _divisionName;
  String? get divisionName => _$this._divisionName;
  set divisionName(String? divisionName) => _$this._divisionName = divisionName;

  ListBuilder<BuiltMap<String, int>>? _gameScores;
  ListBuilder<BuiltMap<String, int>> get gameScores =>
      _$this._gameScores ??= ListBuilder<BuiltMap<String, int>>();
  set gameScores(ListBuilder<BuiltMap<String, int>>? gameScores) =>
      _$this._gameScores = gameScores;

  int? _headEventSeq;
  int? get headEventSeq => _$this._headEventSeq;
  set headEventSeq(int? headEventSeq) => _$this._headEventSeq = headEventSeq;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _interruption;
  String? get interruption => _$this._interruption;
  set interruption(String? interruption) => _$this._interruption = interruption;

  DateTime? _lastAcceptedAt;
  DateTime? get lastAcceptedAt => _$this._lastAcceptedAt;
  set lastAcceptedAt(DateTime? lastAcceptedAt) =>
      _$this._lastAcceptedAt = lastAcceptedAt;

  DateTime? _lastDeviceSeenAt;
  DateTime? get lastDeviceSeenAt => _$this._lastDeviceSeenAt;
  set lastDeviceSeenAt(DateTime? lastDeviceSeenAt) =>
      _$this._lastDeviceSeenAt = lastDeviceSeenAt;

  DashboardMatchLifecycleEnum? _lifecycle;
  DashboardMatchLifecycleEnum? get lifecycle => _$this._lifecycle;
  set lifecycle(DashboardMatchLifecycleEnum? lifecycle) =>
      _$this._lifecycle = lifecycle;

  int? _matchRevision;
  int? get matchRevision => _$this._matchRevision;
  set matchRevision(int? matchRevision) =>
      _$this._matchRevision = matchRevision;

  DashboardMatchOfficialStatusEnum? _officialStatus;
  DashboardMatchOfficialStatusEnum? get officialStatus =>
      _$this._officialStatus;
  set officialStatus(DashboardMatchOfficialStatusEnum? officialStatus) =>
      _$this._officialStatus = officialStatus;

  String? _plannedCourtId;
  String? get plannedCourtId => _$this._plannedCourtId;
  set plannedCourtId(String? plannedCourtId) =>
      _$this._plannedCourtId = plannedCourtId;

  String? _plannedCourtName;
  String? get plannedCourtName => _$this._plannedCourtName;
  set plannedCourtName(String? plannedCourtName) =>
      _$this._plannedCourtName = plannedCourtName;

  DateTime? _plannedEnd;
  DateTime? get plannedEnd => _$this._plannedEnd;
  set plannedEnd(DateTime? plannedEnd) => _$this._plannedEnd = plannedEnd;

  DateTime? _plannedStart;
  DateTime? get plannedStart => _$this._plannedStart;
  set plannedStart(DateTime? plannedStart) =>
      _$this._plannedStart = plannedStart;

  String? _refereeId;
  String? get refereeId => _$this._refereeId;
  set refereeId(String? refereeId) => _$this._refereeId = refereeId;

  String? _refereeName;
  String? get refereeName => _$this._refereeName;
  set refereeName(String? refereeName) => _$this._refereeName = refereeName;

  bool? _reviewWarning;
  bool? get reviewWarning => _$this._reviewWarning;
  set reviewWarning(bool? reviewWarning) =>
      _$this._reviewWarning = reviewWarning;

  int? _scheduleRevision;
  int? get scheduleRevision => _$this._scheduleRevision;
  set scheduleRevision(int? scheduleRevision) =>
      _$this._scheduleRevision = scheduleRevision;

  String? _scoreCall;
  String? get scoreCall => _$this._scoreCall;
  set scoreCall(String? scoreCall) => _$this._scoreCall = scoreCall;

  DashboardMatchSourceStatusEnum? _sourceStatus;
  DashboardMatchSourceStatusEnum? get sourceStatus => _$this._sourceStatus;
  set sourceStatus(DashboardMatchSourceStatusEnum? sourceStatus) =>
      _$this._sourceStatus = sourceStatus;

  ListBuilder<String>? _teamA;
  ListBuilder<String> get teamA => _$this._teamA ??= ListBuilder<String>();
  set teamA(ListBuilder<String>? teamA) => _$this._teamA = teamA;

  ListBuilder<String>? _teamB;
  ListBuilder<String> get teamB => _$this._teamB ??= ListBuilder<String>();
  set teamB(ListBuilder<String>? teamB) => _$this._teamB = teamB;

  int? _writerEpoch;
  int? get writerEpoch => _$this._writerEpoch;
  set writerEpoch(int? writerEpoch) => _$this._writerEpoch = writerEpoch;

  DashboardMatchBuilder() {
    DashboardMatch._defaults(this);
  }

  DashboardMatchBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _actualCourtId = $v.actualCourtId;
      _actualCourtName = $v.actualCourtName;
      _courtHeld = $v.courtHeld;
      _courtId = $v.courtId;
      _courtName = $v.courtName;
      _divisionId = $v.divisionId;
      _divisionName = $v.divisionName;
      _gameScores = $v.gameScores.toBuilder();
      _headEventSeq = $v.headEventSeq;
      _id = $v.id;
      _interruption = $v.interruption;
      _lastAcceptedAt = $v.lastAcceptedAt;
      _lastDeviceSeenAt = $v.lastDeviceSeenAt;
      _lifecycle = $v.lifecycle;
      _matchRevision = $v.matchRevision;
      _officialStatus = $v.officialStatus;
      _plannedCourtId = $v.plannedCourtId;
      _plannedCourtName = $v.plannedCourtName;
      _plannedEnd = $v.plannedEnd;
      _plannedStart = $v.plannedStart;
      _refereeId = $v.refereeId;
      _refereeName = $v.refereeName;
      _reviewWarning = $v.reviewWarning;
      _scheduleRevision = $v.scheduleRevision;
      _scoreCall = $v.scoreCall;
      _sourceStatus = $v.sourceStatus;
      _teamA = $v.teamA.toBuilder();
      _teamB = $v.teamB.toBuilder();
      _writerEpoch = $v.writerEpoch;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(DashboardMatch other) {
    _$v = other as _$DashboardMatch;
  }

  @override
  void update(void Function(DashboardMatchBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  DashboardMatch build() => _build();

  _$DashboardMatch _build() {
    _$DashboardMatch _$result;
    try {
      _$result =
          _$v ??
          _$DashboardMatch._(
            actualCourtId: actualCourtId,
            actualCourtName: actualCourtName,
            courtHeld: courtHeld,
            courtId: courtId,
            courtName: courtName,
            divisionId: BuiltValueNullFieldError.checkNotNull(
              divisionId,
              r'DashboardMatch',
              'divisionId',
            ),
            divisionName: BuiltValueNullFieldError.checkNotNull(
              divisionName,
              r'DashboardMatch',
              'divisionName',
            ),
            gameScores: gameScores.build(),
            headEventSeq: BuiltValueNullFieldError.checkNotNull(
              headEventSeq,
              r'DashboardMatch',
              'headEventSeq',
            ),
            id: BuiltValueNullFieldError.checkNotNull(
              id,
              r'DashboardMatch',
              'id',
            ),
            interruption: BuiltValueNullFieldError.checkNotNull(
              interruption,
              r'DashboardMatch',
              'interruption',
            ),
            lastAcceptedAt: lastAcceptedAt,
            lastDeviceSeenAt: lastDeviceSeenAt,
            lifecycle: BuiltValueNullFieldError.checkNotNull(
              lifecycle,
              r'DashboardMatch',
              'lifecycle',
            ),
            matchRevision: BuiltValueNullFieldError.checkNotNull(
              matchRevision,
              r'DashboardMatch',
              'matchRevision',
            ),
            officialStatus: BuiltValueNullFieldError.checkNotNull(
              officialStatus,
              r'DashboardMatch',
              'officialStatus',
            ),
            plannedCourtId: plannedCourtId,
            plannedCourtName: plannedCourtName,
            plannedEnd: plannedEnd,
            plannedStart: plannedStart,
            refereeId: refereeId,
            refereeName: refereeName,
            reviewWarning: BuiltValueNullFieldError.checkNotNull(
              reviewWarning,
              r'DashboardMatch',
              'reviewWarning',
            ),
            scheduleRevision: scheduleRevision,
            scoreCall: scoreCall,
            sourceStatus: BuiltValueNullFieldError.checkNotNull(
              sourceStatus,
              r'DashboardMatch',
              'sourceStatus',
            ),
            teamA: teamA.build(),
            teamB: teamB.build(),
            writerEpoch: BuiltValueNullFieldError.checkNotNull(
              writerEpoch,
              r'DashboardMatch',
              'writerEpoch',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'gameScores';
        gameScores.build();

        _$failedField = 'teamA';
        teamA.build();
        _$failedField = 'teamB';
        teamB.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'DashboardMatch',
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
