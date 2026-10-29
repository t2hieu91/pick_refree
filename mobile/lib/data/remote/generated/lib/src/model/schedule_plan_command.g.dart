// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'schedule_plan_command.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SchedulePlanCommand extends SchedulePlanCommand {
  @override
  final String commandId;
  @override
  final String? courtId;
  @override
  final int expectedMatchRevision;
  @override
  final int expectedRevision;
  @override
  final DateTime? plannedEnd;
  @override
  final DateTime? plannedStart;
  @override
  final int playingOrder;
  @override
  final String reason;

  factory _$SchedulePlanCommand([
    void Function(SchedulePlanCommandBuilder)? updates,
  ]) => (SchedulePlanCommandBuilder()..update(updates))._build();

  _$SchedulePlanCommand._({
    required this.commandId,
    this.courtId,
    required this.expectedMatchRevision,
    required this.expectedRevision,
    this.plannedEnd,
    this.plannedStart,
    required this.playingOrder,
    required this.reason,
  }) : super._();
  @override
  SchedulePlanCommand rebuild(
    void Function(SchedulePlanCommandBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  SchedulePlanCommandBuilder toBuilder() =>
      SchedulePlanCommandBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SchedulePlanCommand &&
        commandId == other.commandId &&
        courtId == other.courtId &&
        expectedMatchRevision == other.expectedMatchRevision &&
        expectedRevision == other.expectedRevision &&
        plannedEnd == other.plannedEnd &&
        plannedStart == other.plannedStart &&
        playingOrder == other.playingOrder &&
        reason == other.reason;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, commandId.hashCode);
    _$hash = $jc(_$hash, courtId.hashCode);
    _$hash = $jc(_$hash, expectedMatchRevision.hashCode);
    _$hash = $jc(_$hash, expectedRevision.hashCode);
    _$hash = $jc(_$hash, plannedEnd.hashCode);
    _$hash = $jc(_$hash, plannedStart.hashCode);
    _$hash = $jc(_$hash, playingOrder.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SchedulePlanCommand')
          ..add('commandId', commandId)
          ..add('courtId', courtId)
          ..add('expectedMatchRevision', expectedMatchRevision)
          ..add('expectedRevision', expectedRevision)
          ..add('plannedEnd', plannedEnd)
          ..add('plannedStart', plannedStart)
          ..add('playingOrder', playingOrder)
          ..add('reason', reason))
        .toString();
  }
}

class SchedulePlanCommandBuilder
    implements Builder<SchedulePlanCommand, SchedulePlanCommandBuilder> {
  _$SchedulePlanCommand? _$v;

  String? _commandId;
  String? get commandId => _$this._commandId;
  set commandId(String? commandId) => _$this._commandId = commandId;

  String? _courtId;
  String? get courtId => _$this._courtId;
  set courtId(String? courtId) => _$this._courtId = courtId;

  int? _expectedMatchRevision;
  int? get expectedMatchRevision => _$this._expectedMatchRevision;
  set expectedMatchRevision(int? expectedMatchRevision) =>
      _$this._expectedMatchRevision = expectedMatchRevision;

  int? _expectedRevision;
  int? get expectedRevision => _$this._expectedRevision;
  set expectedRevision(int? expectedRevision) =>
      _$this._expectedRevision = expectedRevision;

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

  String? _reason;
  String? get reason => _$this._reason;
  set reason(String? reason) => _$this._reason = reason;

  SchedulePlanCommandBuilder() {
    SchedulePlanCommand._defaults(this);
  }

  SchedulePlanCommandBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _commandId = $v.commandId;
      _courtId = $v.courtId;
      _expectedMatchRevision = $v.expectedMatchRevision;
      _expectedRevision = $v.expectedRevision;
      _plannedEnd = $v.plannedEnd;
      _plannedStart = $v.plannedStart;
      _playingOrder = $v.playingOrder;
      _reason = $v.reason;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SchedulePlanCommand other) {
    _$v = other as _$SchedulePlanCommand;
  }

  @override
  void update(void Function(SchedulePlanCommandBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SchedulePlanCommand build() => _build();

  _$SchedulePlanCommand _build() {
    final _$result =
        _$v ??
        _$SchedulePlanCommand._(
          commandId: BuiltValueNullFieldError.checkNotNull(
            commandId,
            r'SchedulePlanCommand',
            'commandId',
          ),
          courtId: courtId,
          expectedMatchRevision: BuiltValueNullFieldError.checkNotNull(
            expectedMatchRevision,
            r'SchedulePlanCommand',
            'expectedMatchRevision',
          ),
          expectedRevision: BuiltValueNullFieldError.checkNotNull(
            expectedRevision,
            r'SchedulePlanCommand',
            'expectedRevision',
          ),
          plannedEnd: plannedEnd,
          plannedStart: plannedStart,
          playingOrder: BuiltValueNullFieldError.checkNotNull(
            playingOrder,
            r'SchedulePlanCommand',
            'playingOrder',
          ),
          reason: BuiltValueNullFieldError.checkNotNull(
            reason,
            r'SchedulePlanCommand',
            'reason',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
