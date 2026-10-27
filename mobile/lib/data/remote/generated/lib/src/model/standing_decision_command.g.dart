// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'standing_decision_command.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$StandingDecisionCommand extends StandingDecisionCommand {
  @override
  final String commandId;
  @override
  final int expectedDecisionRevision;
  @override
  final int expectedRevision;
  @override
  final int expectedStandingRevision;
  @override
  final BuiltList<String> orderedTeamIds;
  @override
  final String reason;
  @override
  final String sourceFingerprint;

  factory _$StandingDecisionCommand([
    void Function(StandingDecisionCommandBuilder)? updates,
  ]) => (StandingDecisionCommandBuilder()..update(updates))._build();

  _$StandingDecisionCommand._({
    required this.commandId,
    required this.expectedDecisionRevision,
    required this.expectedRevision,
    required this.expectedStandingRevision,
    required this.orderedTeamIds,
    required this.reason,
    required this.sourceFingerprint,
  }) : super._();
  @override
  StandingDecisionCommand rebuild(
    void Function(StandingDecisionCommandBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  StandingDecisionCommandBuilder toBuilder() =>
      StandingDecisionCommandBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is StandingDecisionCommand &&
        commandId == other.commandId &&
        expectedDecisionRevision == other.expectedDecisionRevision &&
        expectedRevision == other.expectedRevision &&
        expectedStandingRevision == other.expectedStandingRevision &&
        orderedTeamIds == other.orderedTeamIds &&
        reason == other.reason &&
        sourceFingerprint == other.sourceFingerprint;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, commandId.hashCode);
    _$hash = $jc(_$hash, expectedDecisionRevision.hashCode);
    _$hash = $jc(_$hash, expectedRevision.hashCode);
    _$hash = $jc(_$hash, expectedStandingRevision.hashCode);
    _$hash = $jc(_$hash, orderedTeamIds.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jc(_$hash, sourceFingerprint.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'StandingDecisionCommand')
          ..add('commandId', commandId)
          ..add('expectedDecisionRevision', expectedDecisionRevision)
          ..add('expectedRevision', expectedRevision)
          ..add('expectedStandingRevision', expectedStandingRevision)
          ..add('orderedTeamIds', orderedTeamIds)
          ..add('reason', reason)
          ..add('sourceFingerprint', sourceFingerprint))
        .toString();
  }
}

class StandingDecisionCommandBuilder
    implements
        Builder<StandingDecisionCommand, StandingDecisionCommandBuilder> {
  _$StandingDecisionCommand? _$v;

  String? _commandId;
  String? get commandId => _$this._commandId;
  set commandId(String? commandId) => _$this._commandId = commandId;

  int? _expectedDecisionRevision;
  int? get expectedDecisionRevision => _$this._expectedDecisionRevision;
  set expectedDecisionRevision(int? expectedDecisionRevision) =>
      _$this._expectedDecisionRevision = expectedDecisionRevision;

  int? _expectedRevision;
  int? get expectedRevision => _$this._expectedRevision;
  set expectedRevision(int? expectedRevision) =>
      _$this._expectedRevision = expectedRevision;

  int? _expectedStandingRevision;
  int? get expectedStandingRevision => _$this._expectedStandingRevision;
  set expectedStandingRevision(int? expectedStandingRevision) =>
      _$this._expectedStandingRevision = expectedStandingRevision;

  ListBuilder<String>? _orderedTeamIds;
  ListBuilder<String> get orderedTeamIds =>
      _$this._orderedTeamIds ??= ListBuilder<String>();
  set orderedTeamIds(ListBuilder<String>? orderedTeamIds) =>
      _$this._orderedTeamIds = orderedTeamIds;

  String? _reason;
  String? get reason => _$this._reason;
  set reason(String? reason) => _$this._reason = reason;

  String? _sourceFingerprint;
  String? get sourceFingerprint => _$this._sourceFingerprint;
  set sourceFingerprint(String? sourceFingerprint) =>
      _$this._sourceFingerprint = sourceFingerprint;

  StandingDecisionCommandBuilder() {
    StandingDecisionCommand._defaults(this);
  }

  StandingDecisionCommandBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _commandId = $v.commandId;
      _expectedDecisionRevision = $v.expectedDecisionRevision;
      _expectedRevision = $v.expectedRevision;
      _expectedStandingRevision = $v.expectedStandingRevision;
      _orderedTeamIds = $v.orderedTeamIds.toBuilder();
      _reason = $v.reason;
      _sourceFingerprint = $v.sourceFingerprint;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(StandingDecisionCommand other) {
    _$v = other as _$StandingDecisionCommand;
  }

  @override
  void update(void Function(StandingDecisionCommandBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  StandingDecisionCommand build() => _build();

  _$StandingDecisionCommand _build() {
    _$StandingDecisionCommand _$result;
    try {
      _$result =
          _$v ??
          _$StandingDecisionCommand._(
            commandId: BuiltValueNullFieldError.checkNotNull(
              commandId,
              r'StandingDecisionCommand',
              'commandId',
            ),
            expectedDecisionRevision: BuiltValueNullFieldError.checkNotNull(
              expectedDecisionRevision,
              r'StandingDecisionCommand',
              'expectedDecisionRevision',
            ),
            expectedRevision: BuiltValueNullFieldError.checkNotNull(
              expectedRevision,
              r'StandingDecisionCommand',
              'expectedRevision',
            ),
            expectedStandingRevision: BuiltValueNullFieldError.checkNotNull(
              expectedStandingRevision,
              r'StandingDecisionCommand',
              'expectedStandingRevision',
            ),
            orderedTeamIds: orderedTeamIds.build(),
            reason: BuiltValueNullFieldError.checkNotNull(
              reason,
              r'StandingDecisionCommand',
              'reason',
            ),
            sourceFingerprint: BuiltValueNullFieldError.checkNotNull(
              sourceFingerprint,
              r'StandingDecisionCommand',
              'sourceFingerprint',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'orderedTeamIds';
        orderedTeamIds.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'StandingDecisionCommand',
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
