// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'schedule_entry_view.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const ScheduleEntryViewCheckStatusEnum
_$scheduleEntryViewCheckStatusEnum_CHECKED_CLEAR =
    const ScheduleEntryViewCheckStatusEnum._('CHECKED_CLEAR');
const ScheduleEntryViewCheckStatusEnum
_$scheduleEntryViewCheckStatusEnum_CONFIRMED_CONFLICT =
    const ScheduleEntryViewCheckStatusEnum._('CONFIRMED_CONFLICT');
const ScheduleEntryViewCheckStatusEnum
_$scheduleEntryViewCheckStatusEnum_POTENTIAL_CONFLICT =
    const ScheduleEntryViewCheckStatusEnum._('POTENTIAL_CONFLICT');
const ScheduleEntryViewCheckStatusEnum
_$scheduleEntryViewCheckStatusEnum_UNKNOWN =
    const ScheduleEntryViewCheckStatusEnum._('UNKNOWN');

ScheduleEntryViewCheckStatusEnum _$scheduleEntryViewCheckStatusEnumValueOf(
  String name,
) {
  switch (name) {
    case 'CHECKED_CLEAR':
      return _$scheduleEntryViewCheckStatusEnum_CHECKED_CLEAR;
    case 'CONFIRMED_CONFLICT':
      return _$scheduleEntryViewCheckStatusEnum_CONFIRMED_CONFLICT;
    case 'POTENTIAL_CONFLICT':
      return _$scheduleEntryViewCheckStatusEnum_POTENTIAL_CONFLICT;
    case 'UNKNOWN':
      return _$scheduleEntryViewCheckStatusEnum_UNKNOWN;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ScheduleEntryViewCheckStatusEnum>
_$scheduleEntryViewCheckStatusEnumValues =
    BuiltSet<ScheduleEntryViewCheckStatusEnum>(
      const <ScheduleEntryViewCheckStatusEnum>[
        _$scheduleEntryViewCheckStatusEnum_CHECKED_CLEAR,
        _$scheduleEntryViewCheckStatusEnum_CONFIRMED_CONFLICT,
        _$scheduleEntryViewCheckStatusEnum_POTENTIAL_CONFLICT,
        _$scheduleEntryViewCheckStatusEnum_UNKNOWN,
      ],
    );

const ScheduleEntryViewCompletenessEnum
_$scheduleEntryViewCompletenessEnum_TIME_WINDOW_KNOWN =
    const ScheduleEntryViewCompletenessEnum._('TIME_WINDOW_KNOWN');
const ScheduleEntryViewCompletenessEnum
_$scheduleEntryViewCompletenessEnum_TIME_WINDOW_UNKNOWN =
    const ScheduleEntryViewCompletenessEnum._('TIME_WINDOW_UNKNOWN');

ScheduleEntryViewCompletenessEnum _$scheduleEntryViewCompletenessEnumValueOf(
  String name,
) {
  switch (name) {
    case 'TIME_WINDOW_KNOWN':
      return _$scheduleEntryViewCompletenessEnum_TIME_WINDOW_KNOWN;
    case 'TIME_WINDOW_UNKNOWN':
      return _$scheduleEntryViewCompletenessEnum_TIME_WINDOW_UNKNOWN;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ScheduleEntryViewCompletenessEnum>
_$scheduleEntryViewCompletenessEnumValues =
    BuiltSet<ScheduleEntryViewCompletenessEnum>(
      const <ScheduleEntryViewCompletenessEnum>[
        _$scheduleEntryViewCompletenessEnum_TIME_WINDOW_KNOWN,
        _$scheduleEntryViewCompletenessEnum_TIME_WINDOW_UNKNOWN,
      ],
    );

const ScheduleEntryViewLifecycleEnum
_$scheduleEntryViewLifecycleEnum_NOT_STARTED =
    const ScheduleEntryViewLifecycleEnum._('NOT_STARTED');
const ScheduleEntryViewLifecycleEnum
_$scheduleEntryViewLifecycleEnum_IN_PROGRESS =
    const ScheduleEntryViewLifecycleEnum._('IN_PROGRESS');
const ScheduleEntryViewLifecycleEnum _$scheduleEntryViewLifecycleEnum_FINISHED =
    const ScheduleEntryViewLifecycleEnum._('FINISHED');

ScheduleEntryViewLifecycleEnum _$scheduleEntryViewLifecycleEnumValueOf(
  String name,
) {
  switch (name) {
    case 'NOT_STARTED':
      return _$scheduleEntryViewLifecycleEnum_NOT_STARTED;
    case 'IN_PROGRESS':
      return _$scheduleEntryViewLifecycleEnum_IN_PROGRESS;
    case 'FINISHED':
      return _$scheduleEntryViewLifecycleEnum_FINISHED;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ScheduleEntryViewLifecycleEnum>
_$scheduleEntryViewLifecycleEnumValues =
    BuiltSet<ScheduleEntryViewLifecycleEnum>(
      const <ScheduleEntryViewLifecycleEnum>[
        _$scheduleEntryViewLifecycleEnum_NOT_STARTED,
        _$scheduleEntryViewLifecycleEnum_IN_PROGRESS,
        _$scheduleEntryViewLifecycleEnum_FINISHED,
      ],
    );

Serializer<ScheduleEntryViewCheckStatusEnum>
_$scheduleEntryViewCheckStatusEnumSerializer =
    _$ScheduleEntryViewCheckStatusEnumSerializer();
Serializer<ScheduleEntryViewCompletenessEnum>
_$scheduleEntryViewCompletenessEnumSerializer =
    _$ScheduleEntryViewCompletenessEnumSerializer();
Serializer<ScheduleEntryViewLifecycleEnum>
_$scheduleEntryViewLifecycleEnumSerializer =
    _$ScheduleEntryViewLifecycleEnumSerializer();

class _$ScheduleEntryViewCheckStatusEnumSerializer
    implements PrimitiveSerializer<ScheduleEntryViewCheckStatusEnum> {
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
  final Iterable<Type> types = const <Type>[ScheduleEntryViewCheckStatusEnum];
  @override
  final String wireName = 'ScheduleEntryViewCheckStatusEnum';

  @override
  Object serialize(
    Serializers serializers,
    ScheduleEntryViewCheckStatusEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  ScheduleEntryViewCheckStatusEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => ScheduleEntryViewCheckStatusEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$ScheduleEntryViewCompletenessEnumSerializer
    implements PrimitiveSerializer<ScheduleEntryViewCompletenessEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'TIME_WINDOW_KNOWN': 'TIME_WINDOW_KNOWN',
    'TIME_WINDOW_UNKNOWN': 'TIME_WINDOW_UNKNOWN',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'TIME_WINDOW_KNOWN': 'TIME_WINDOW_KNOWN',
    'TIME_WINDOW_UNKNOWN': 'TIME_WINDOW_UNKNOWN',
  };

  @override
  final Iterable<Type> types = const <Type>[ScheduleEntryViewCompletenessEnum];
  @override
  final String wireName = 'ScheduleEntryViewCompletenessEnum';

  @override
  Object serialize(
    Serializers serializers,
    ScheduleEntryViewCompletenessEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  ScheduleEntryViewCompletenessEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => ScheduleEntryViewCompletenessEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$ScheduleEntryViewLifecycleEnumSerializer
    implements PrimitiveSerializer<ScheduleEntryViewLifecycleEnum> {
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
  final Iterable<Type> types = const <Type>[ScheduleEntryViewLifecycleEnum];
  @override
  final String wireName = 'ScheduleEntryViewLifecycleEnum';

  @override
  Object serialize(
    Serializers serializers,
    ScheduleEntryViewLifecycleEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  ScheduleEntryViewLifecycleEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => ScheduleEntryViewLifecycleEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$ScheduleEntryView extends ScheduleEntryView {
  @override
  final int? assignmentRevision;
  @override
  final ScheduleEntryViewCheckStatusEnum checkStatus;
  @override
  final ScheduleEntryViewCompletenessEnum completeness;
  @override
  final BuiltList<ScheduleConflict> conflicts;
  @override
  final String? courtId;
  @override
  final String divisionId;
  @override
  final bool executionProtected;
  @override
  final ScheduleEntryViewLifecycleEnum lifecycle;
  @override
  final String matchId;
  @override
  final int matchRevision;
  @override
  final ScheduleParticipants participants;
  @override
  final DateTime? plannedEnd;
  @override
  final DateTime? plannedStart;
  @override
  final int playingOrder;
  @override
  final String? refereeId;
  @override
  final int scheduleRevision;
  @override
  final String tournamentId;

  factory _$ScheduleEntryView([
    void Function(ScheduleEntryViewBuilder)? updates,
  ]) => (ScheduleEntryViewBuilder()..update(updates))._build();

  _$ScheduleEntryView._({
    this.assignmentRevision,
    required this.checkStatus,
    required this.completeness,
    required this.conflicts,
    this.courtId,
    required this.divisionId,
    required this.executionProtected,
    required this.lifecycle,
    required this.matchId,
    required this.matchRevision,
    required this.participants,
    this.plannedEnd,
    this.plannedStart,
    required this.playingOrder,
    this.refereeId,
    required this.scheduleRevision,
    required this.tournamentId,
  }) : super._();
  @override
  ScheduleEntryView rebuild(void Function(ScheduleEntryViewBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ScheduleEntryViewBuilder toBuilder() =>
      ScheduleEntryViewBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ScheduleEntryView &&
        assignmentRevision == other.assignmentRevision &&
        checkStatus == other.checkStatus &&
        completeness == other.completeness &&
        conflicts == other.conflicts &&
        courtId == other.courtId &&
        divisionId == other.divisionId &&
        executionProtected == other.executionProtected &&
        lifecycle == other.lifecycle &&
        matchId == other.matchId &&
        matchRevision == other.matchRevision &&
        participants == other.participants &&
        plannedEnd == other.plannedEnd &&
        plannedStart == other.plannedStart &&
        playingOrder == other.playingOrder &&
        refereeId == other.refereeId &&
        scheduleRevision == other.scheduleRevision &&
        tournamentId == other.tournamentId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, assignmentRevision.hashCode);
    _$hash = $jc(_$hash, checkStatus.hashCode);
    _$hash = $jc(_$hash, completeness.hashCode);
    _$hash = $jc(_$hash, conflicts.hashCode);
    _$hash = $jc(_$hash, courtId.hashCode);
    _$hash = $jc(_$hash, divisionId.hashCode);
    _$hash = $jc(_$hash, executionProtected.hashCode);
    _$hash = $jc(_$hash, lifecycle.hashCode);
    _$hash = $jc(_$hash, matchId.hashCode);
    _$hash = $jc(_$hash, matchRevision.hashCode);
    _$hash = $jc(_$hash, participants.hashCode);
    _$hash = $jc(_$hash, plannedEnd.hashCode);
    _$hash = $jc(_$hash, plannedStart.hashCode);
    _$hash = $jc(_$hash, playingOrder.hashCode);
    _$hash = $jc(_$hash, refereeId.hashCode);
    _$hash = $jc(_$hash, scheduleRevision.hashCode);
    _$hash = $jc(_$hash, tournamentId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ScheduleEntryView')
          ..add('assignmentRevision', assignmentRevision)
          ..add('checkStatus', checkStatus)
          ..add('completeness', completeness)
          ..add('conflicts', conflicts)
          ..add('courtId', courtId)
          ..add('divisionId', divisionId)
          ..add('executionProtected', executionProtected)
          ..add('lifecycle', lifecycle)
          ..add('matchId', matchId)
          ..add('matchRevision', matchRevision)
          ..add('participants', participants)
          ..add('plannedEnd', plannedEnd)
          ..add('plannedStart', plannedStart)
          ..add('playingOrder', playingOrder)
          ..add('refereeId', refereeId)
          ..add('scheduleRevision', scheduleRevision)
          ..add('tournamentId', tournamentId))
        .toString();
  }
}

class ScheduleEntryViewBuilder
    implements Builder<ScheduleEntryView, ScheduleEntryViewBuilder> {
  _$ScheduleEntryView? _$v;

  int? _assignmentRevision;
  int? get assignmentRevision => _$this._assignmentRevision;
  set assignmentRevision(int? assignmentRevision) =>
      _$this._assignmentRevision = assignmentRevision;

  ScheduleEntryViewCheckStatusEnum? _checkStatus;
  ScheduleEntryViewCheckStatusEnum? get checkStatus => _$this._checkStatus;
  set checkStatus(ScheduleEntryViewCheckStatusEnum? checkStatus) =>
      _$this._checkStatus = checkStatus;

  ScheduleEntryViewCompletenessEnum? _completeness;
  ScheduleEntryViewCompletenessEnum? get completeness => _$this._completeness;
  set completeness(ScheduleEntryViewCompletenessEnum? completeness) =>
      _$this._completeness = completeness;

  ListBuilder<ScheduleConflict>? _conflicts;
  ListBuilder<ScheduleConflict> get conflicts =>
      _$this._conflicts ??= ListBuilder<ScheduleConflict>();
  set conflicts(ListBuilder<ScheduleConflict>? conflicts) =>
      _$this._conflicts = conflicts;

  String? _courtId;
  String? get courtId => _$this._courtId;
  set courtId(String? courtId) => _$this._courtId = courtId;

  String? _divisionId;
  String? get divisionId => _$this._divisionId;
  set divisionId(String? divisionId) => _$this._divisionId = divisionId;

  bool? _executionProtected;
  bool? get executionProtected => _$this._executionProtected;
  set executionProtected(bool? executionProtected) =>
      _$this._executionProtected = executionProtected;

  ScheduleEntryViewLifecycleEnum? _lifecycle;
  ScheduleEntryViewLifecycleEnum? get lifecycle => _$this._lifecycle;
  set lifecycle(ScheduleEntryViewLifecycleEnum? lifecycle) =>
      _$this._lifecycle = lifecycle;

  String? _matchId;
  String? get matchId => _$this._matchId;
  set matchId(String? matchId) => _$this._matchId = matchId;

  int? _matchRevision;
  int? get matchRevision => _$this._matchRevision;
  set matchRevision(int? matchRevision) =>
      _$this._matchRevision = matchRevision;

  ScheduleParticipantsBuilder? _participants;
  ScheduleParticipantsBuilder get participants =>
      _$this._participants ??= ScheduleParticipantsBuilder();
  set participants(ScheduleParticipantsBuilder? participants) =>
      _$this._participants = participants;

  DateTime? _plannedEnd;
  DateTime? get plannedEnd => _$this._plannedEnd;
  set plannedEnd(DateTime? plannedEnd) => _$this._plannedEnd = plannedEnd;

  DateTime? _plannedStart;
  DateTime? get plannedStart => _$this._plannedStart;
  set plannedStart(DateTime? plannedStart) =>
      _$this._plannedStart = plannedStart;

  int? _playingOrder;
  int? get playingOrder => _$this._playingOrder;
  set playingOrder(int? playingOrder) => _$this._playingOrder = playingOrder;

  String? _refereeId;
  String? get refereeId => _$this._refereeId;
  set refereeId(String? refereeId) => _$this._refereeId = refereeId;

  int? _scheduleRevision;
  int? get scheduleRevision => _$this._scheduleRevision;
  set scheduleRevision(int? scheduleRevision) =>
      _$this._scheduleRevision = scheduleRevision;

  String? _tournamentId;
  String? get tournamentId => _$this._tournamentId;
  set tournamentId(String? tournamentId) => _$this._tournamentId = tournamentId;

  ScheduleEntryViewBuilder() {
    ScheduleEntryView._defaults(this);
  }

  ScheduleEntryViewBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _assignmentRevision = $v.assignmentRevision;
      _checkStatus = $v.checkStatus;
      _completeness = $v.completeness;
      _conflicts = $v.conflicts.toBuilder();
      _courtId = $v.courtId;
      _divisionId = $v.divisionId;
      _executionProtected = $v.executionProtected;
      _lifecycle = $v.lifecycle;
      _matchId = $v.matchId;
      _matchRevision = $v.matchRevision;
      _participants = $v.participants.toBuilder();
      _plannedEnd = $v.plannedEnd;
      _plannedStart = $v.plannedStart;
      _playingOrder = $v.playingOrder;
      _refereeId = $v.refereeId;
      _scheduleRevision = $v.scheduleRevision;
      _tournamentId = $v.tournamentId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ScheduleEntryView other) {
    _$v = other as _$ScheduleEntryView;
  }

  @override
  void update(void Function(ScheduleEntryViewBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ScheduleEntryView build() => _build();

  _$ScheduleEntryView _build() {
    _$ScheduleEntryView _$result;
    try {
      _$result =
          _$v ??
          _$ScheduleEntryView._(
            assignmentRevision: assignmentRevision,
            checkStatus: BuiltValueNullFieldError.checkNotNull(
              checkStatus,
              r'ScheduleEntryView',
              'checkStatus',
            ),
            completeness: BuiltValueNullFieldError.checkNotNull(
              completeness,
              r'ScheduleEntryView',
              'completeness',
            ),
            conflicts: conflicts.build(),
            courtId: courtId,
            divisionId: BuiltValueNullFieldError.checkNotNull(
              divisionId,
              r'ScheduleEntryView',
              'divisionId',
            ),
            executionProtected: BuiltValueNullFieldError.checkNotNull(
              executionProtected,
              r'ScheduleEntryView',
              'executionProtected',
            ),
            lifecycle: BuiltValueNullFieldError.checkNotNull(
              lifecycle,
              r'ScheduleEntryView',
              'lifecycle',
            ),
            matchId: BuiltValueNullFieldError.checkNotNull(
              matchId,
              r'ScheduleEntryView',
              'matchId',
            ),
            matchRevision: BuiltValueNullFieldError.checkNotNull(
              matchRevision,
              r'ScheduleEntryView',
              'matchRevision',
            ),
            participants: participants.build(),
            plannedEnd: plannedEnd,
            plannedStart: plannedStart,
            playingOrder: BuiltValueNullFieldError.checkNotNull(
              playingOrder,
              r'ScheduleEntryView',
              'playingOrder',
            ),
            refereeId: refereeId,
            scheduleRevision: BuiltValueNullFieldError.checkNotNull(
              scheduleRevision,
              r'ScheduleEntryView',
              'scheduleRevision',
            ),
            tournamentId: BuiltValueNullFieldError.checkNotNull(
              tournamentId,
              r'ScheduleEntryView',
              'tournamentId',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'conflicts';
        conflicts.build();

        _$failedField = 'participants';
        participants.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ScheduleEntryView',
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
