// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recovery_intake.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RecoveryIntake extends RecoveryIntake {
  @override
  final BuiltList<CandidatesInner> candidates;
  @override
  final String commandId;
  @override
  final BuiltList<AcceptedReceipt> receipts;
  @override
  final ExecutionHead reportedHead;
  @override
  final String sourceActorId;
  @override
  final String sourceDeviceId;

  factory _$RecoveryIntake([void Function(RecoveryIntakeBuilder)? updates]) =>
      (RecoveryIntakeBuilder()..update(updates))._build();

  _$RecoveryIntake._({
    required this.candidates,
    required this.commandId,
    required this.receipts,
    required this.reportedHead,
    required this.sourceActorId,
    required this.sourceDeviceId,
  }) : super._();
  @override
  RecoveryIntake rebuild(void Function(RecoveryIntakeBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RecoveryIntakeBuilder toBuilder() => RecoveryIntakeBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RecoveryIntake &&
        candidates == other.candidates &&
        commandId == other.commandId &&
        receipts == other.receipts &&
        reportedHead == other.reportedHead &&
        sourceActorId == other.sourceActorId &&
        sourceDeviceId == other.sourceDeviceId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, candidates.hashCode);
    _$hash = $jc(_$hash, commandId.hashCode);
    _$hash = $jc(_$hash, receipts.hashCode);
    _$hash = $jc(_$hash, reportedHead.hashCode);
    _$hash = $jc(_$hash, sourceActorId.hashCode);
    _$hash = $jc(_$hash, sourceDeviceId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RecoveryIntake')
          ..add('candidates', candidates)
          ..add('commandId', commandId)
          ..add('receipts', receipts)
          ..add('reportedHead', reportedHead)
          ..add('sourceActorId', sourceActorId)
          ..add('sourceDeviceId', sourceDeviceId))
        .toString();
  }
}

class RecoveryIntakeBuilder
    implements Builder<RecoveryIntake, RecoveryIntakeBuilder> {
  _$RecoveryIntake? _$v;

  ListBuilder<CandidatesInner>? _candidates;
  ListBuilder<CandidatesInner> get candidates =>
      _$this._candidates ??= ListBuilder<CandidatesInner>();
  set candidates(ListBuilder<CandidatesInner>? candidates) =>
      _$this._candidates = candidates;

  String? _commandId;
  String? get commandId => _$this._commandId;
  set commandId(String? commandId) => _$this._commandId = commandId;

  ListBuilder<AcceptedReceipt>? _receipts;
  ListBuilder<AcceptedReceipt> get receipts =>
      _$this._receipts ??= ListBuilder<AcceptedReceipt>();
  set receipts(ListBuilder<AcceptedReceipt>? receipts) =>
      _$this._receipts = receipts;

  ExecutionHeadBuilder? _reportedHead;
  ExecutionHeadBuilder get reportedHead =>
      _$this._reportedHead ??= ExecutionHeadBuilder();
  set reportedHead(ExecutionHeadBuilder? reportedHead) =>
      _$this._reportedHead = reportedHead;

  String? _sourceActorId;
  String? get sourceActorId => _$this._sourceActorId;
  set sourceActorId(String? sourceActorId) =>
      _$this._sourceActorId = sourceActorId;

  String? _sourceDeviceId;
  String? get sourceDeviceId => _$this._sourceDeviceId;
  set sourceDeviceId(String? sourceDeviceId) =>
      _$this._sourceDeviceId = sourceDeviceId;

  RecoveryIntakeBuilder() {
    RecoveryIntake._defaults(this);
  }

  RecoveryIntakeBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _candidates = $v.candidates.toBuilder();
      _commandId = $v.commandId;
      _receipts = $v.receipts.toBuilder();
      _reportedHead = $v.reportedHead.toBuilder();
      _sourceActorId = $v.sourceActorId;
      _sourceDeviceId = $v.sourceDeviceId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RecoveryIntake other) {
    _$v = other as _$RecoveryIntake;
  }

  @override
  void update(void Function(RecoveryIntakeBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RecoveryIntake build() => _build();

  _$RecoveryIntake _build() {
    _$RecoveryIntake _$result;
    try {
      _$result =
          _$v ??
          _$RecoveryIntake._(
            candidates: candidates.build(),
            commandId: BuiltValueNullFieldError.checkNotNull(
              commandId,
              r'RecoveryIntake',
              'commandId',
            ),
            receipts: receipts.build(),
            reportedHead: reportedHead.build(),
            sourceActorId: BuiltValueNullFieldError.checkNotNull(
              sourceActorId,
              r'RecoveryIntake',
              'sourceActorId',
            ),
            sourceDeviceId: BuiltValueNullFieldError.checkNotNull(
              sourceDeviceId,
              r'RecoveryIntake',
              'sourceDeviceId',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'candidates';
        candidates.build();

        _$failedField = 'receipts';
        receipts.build();
        _$failedField = 'reportedHead';
        reportedHead.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'RecoveryIntake',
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
