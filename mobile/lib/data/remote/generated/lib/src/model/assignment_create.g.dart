// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'assignment_create.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AssignmentCreate extends AssignmentCreate {
  @override
  final String assignmentId;
  @override
  final String commandId;
  @override
  final int expectedRevision;
  @override
  final String matchId;
  @override
  final String? plannedCourtId;
  @override
  final String reason;
  @override
  final String refereeId;

  factory _$AssignmentCreate([
    void Function(AssignmentCreateBuilder)? updates,
  ]) => (AssignmentCreateBuilder()..update(updates))._build();

  _$AssignmentCreate._({
    required this.assignmentId,
    required this.commandId,
    required this.expectedRevision,
    required this.matchId,
    this.plannedCourtId,
    required this.reason,
    required this.refereeId,
  }) : super._();
  @override
  AssignmentCreate rebuild(void Function(AssignmentCreateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AssignmentCreateBuilder toBuilder() =>
      AssignmentCreateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AssignmentCreate &&
        assignmentId == other.assignmentId &&
        commandId == other.commandId &&
        expectedRevision == other.expectedRevision &&
        matchId == other.matchId &&
        plannedCourtId == other.plannedCourtId &&
        reason == other.reason &&
        refereeId == other.refereeId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, assignmentId.hashCode);
    _$hash = $jc(_$hash, commandId.hashCode);
    _$hash = $jc(_$hash, expectedRevision.hashCode);
    _$hash = $jc(_$hash, matchId.hashCode);
    _$hash = $jc(_$hash, plannedCourtId.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jc(_$hash, refereeId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AssignmentCreate')
          ..add('assignmentId', assignmentId)
          ..add('commandId', commandId)
          ..add('expectedRevision', expectedRevision)
          ..add('matchId', matchId)
          ..add('plannedCourtId', plannedCourtId)
          ..add('reason', reason)
          ..add('refereeId', refereeId))
        .toString();
  }
}

class AssignmentCreateBuilder
    implements Builder<AssignmentCreate, AssignmentCreateBuilder> {
  _$AssignmentCreate? _$v;

  String? _assignmentId;
  String? get assignmentId => _$this._assignmentId;
  set assignmentId(String? assignmentId) => _$this._assignmentId = assignmentId;

  String? _commandId;
  String? get commandId => _$this._commandId;
  set commandId(String? commandId) => _$this._commandId = commandId;

  int? _expectedRevision;
  int? get expectedRevision => _$this._expectedRevision;
  set expectedRevision(int? expectedRevision) =>
      _$this._expectedRevision = expectedRevision;

  String? _matchId;
  String? get matchId => _$this._matchId;
  set matchId(String? matchId) => _$this._matchId = matchId;

  String? _plannedCourtId;
  String? get plannedCourtId => _$this._plannedCourtId;
  set plannedCourtId(String? plannedCourtId) =>
      _$this._plannedCourtId = plannedCourtId;

  String? _reason;
  String? get reason => _$this._reason;
  set reason(String? reason) => _$this._reason = reason;

  String? _refereeId;
  String? get refereeId => _$this._refereeId;
  set refereeId(String? refereeId) => _$this._refereeId = refereeId;

  AssignmentCreateBuilder() {
    AssignmentCreate._defaults(this);
  }

  AssignmentCreateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _assignmentId = $v.assignmentId;
      _commandId = $v.commandId;
      _expectedRevision = $v.expectedRevision;
      _matchId = $v.matchId;
      _plannedCourtId = $v.plannedCourtId;
      _reason = $v.reason;
      _refereeId = $v.refereeId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AssignmentCreate other) {
    _$v = other as _$AssignmentCreate;
  }

  @override
  void update(void Function(AssignmentCreateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AssignmentCreate build() => _build();

  _$AssignmentCreate _build() {
    final _$result =
        _$v ??
        _$AssignmentCreate._(
          assignmentId: BuiltValueNullFieldError.checkNotNull(
            assignmentId,
            r'AssignmentCreate',
            'assignmentId',
          ),
          commandId: BuiltValueNullFieldError.checkNotNull(
            commandId,
            r'AssignmentCreate',
            'commandId',
          ),
          expectedRevision: BuiltValueNullFieldError.checkNotNull(
            expectedRevision,
            r'AssignmentCreate',
            'expectedRevision',
          ),
          matchId: BuiltValueNullFieldError.checkNotNull(
            matchId,
            r'AssignmentCreate',
            'matchId',
          ),
          plannedCourtId: plannedCourtId,
          reason: BuiltValueNullFieldError.checkNotNull(
            reason,
            r'AssignmentCreate',
            'reason',
          ),
          refereeId: BuiltValueNullFieldError.checkNotNull(
            refereeId,
            r'AssignmentCreate',
            'refereeId',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
