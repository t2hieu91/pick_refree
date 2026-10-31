// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'forced_reconciliation.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ForcedReconciliation extends ForcedReconciliation {
  @override
  final String commandId;
  @override
  final String evidenceFingerprint;
  @override
  final String evidenceSource;
  @override
  final int expectedRequestRevision;
  @override
  final int expectedRevision;
  @override
  final BuiltMap<String, JsonObject?> fullState;
  @override
  final bool physicalStateConfirmed;
  @override
  final String reason;

  factory _$ForcedReconciliation([
    void Function(ForcedReconciliationBuilder)? updates,
  ]) => (ForcedReconciliationBuilder()..update(updates))._build();

  _$ForcedReconciliation._({
    required this.commandId,
    required this.evidenceFingerprint,
    required this.evidenceSource,
    required this.expectedRequestRevision,
    required this.expectedRevision,
    required this.fullState,
    required this.physicalStateConfirmed,
    required this.reason,
  }) : super._();
  @override
  ForcedReconciliation rebuild(
    void Function(ForcedReconciliationBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ForcedReconciliationBuilder toBuilder() =>
      ForcedReconciliationBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ForcedReconciliation &&
        commandId == other.commandId &&
        evidenceFingerprint == other.evidenceFingerprint &&
        evidenceSource == other.evidenceSource &&
        expectedRequestRevision == other.expectedRequestRevision &&
        expectedRevision == other.expectedRevision &&
        fullState == other.fullState &&
        physicalStateConfirmed == other.physicalStateConfirmed &&
        reason == other.reason;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, commandId.hashCode);
    _$hash = $jc(_$hash, evidenceFingerprint.hashCode);
    _$hash = $jc(_$hash, evidenceSource.hashCode);
    _$hash = $jc(_$hash, expectedRequestRevision.hashCode);
    _$hash = $jc(_$hash, expectedRevision.hashCode);
    _$hash = $jc(_$hash, fullState.hashCode);
    _$hash = $jc(_$hash, physicalStateConfirmed.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ForcedReconciliation')
          ..add('commandId', commandId)
          ..add('evidenceFingerprint', evidenceFingerprint)
          ..add('evidenceSource', evidenceSource)
          ..add('expectedRequestRevision', expectedRequestRevision)
          ..add('expectedRevision', expectedRevision)
          ..add('fullState', fullState)
          ..add('physicalStateConfirmed', physicalStateConfirmed)
          ..add('reason', reason))
        .toString();
  }
}

class ForcedReconciliationBuilder
    implements Builder<ForcedReconciliation, ForcedReconciliationBuilder> {
  _$ForcedReconciliation? _$v;

  String? _commandId;
  String? get commandId => _$this._commandId;
  set commandId(String? commandId) => _$this._commandId = commandId;

  String? _evidenceFingerprint;
  String? get evidenceFingerprint => _$this._evidenceFingerprint;
  set evidenceFingerprint(String? evidenceFingerprint) =>
      _$this._evidenceFingerprint = evidenceFingerprint;

  String? _evidenceSource;
  String? get evidenceSource => _$this._evidenceSource;
  set evidenceSource(String? evidenceSource) =>
      _$this._evidenceSource = evidenceSource;

  int? _expectedRequestRevision;
  int? get expectedRequestRevision => _$this._expectedRequestRevision;
  set expectedRequestRevision(int? expectedRequestRevision) =>
      _$this._expectedRequestRevision = expectedRequestRevision;

  int? _expectedRevision;
  int? get expectedRevision => _$this._expectedRevision;
  set expectedRevision(int? expectedRevision) =>
      _$this._expectedRevision = expectedRevision;

  MapBuilder<String, JsonObject?>? _fullState;
  MapBuilder<String, JsonObject?> get fullState =>
      _$this._fullState ??= MapBuilder<String, JsonObject?>();
  set fullState(MapBuilder<String, JsonObject?>? fullState) =>
      _$this._fullState = fullState;

  bool? _physicalStateConfirmed;
  bool? get physicalStateConfirmed => _$this._physicalStateConfirmed;
  set physicalStateConfirmed(bool? physicalStateConfirmed) =>
      _$this._physicalStateConfirmed = physicalStateConfirmed;

  String? _reason;
  String? get reason => _$this._reason;
  set reason(String? reason) => _$this._reason = reason;

  ForcedReconciliationBuilder() {
    ForcedReconciliation._defaults(this);
  }

  ForcedReconciliationBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _commandId = $v.commandId;
      _evidenceFingerprint = $v.evidenceFingerprint;
      _evidenceSource = $v.evidenceSource;
      _expectedRequestRevision = $v.expectedRequestRevision;
      _expectedRevision = $v.expectedRevision;
      _fullState = $v.fullState.toBuilder();
      _physicalStateConfirmed = $v.physicalStateConfirmed;
      _reason = $v.reason;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ForcedReconciliation other) {
    _$v = other as _$ForcedReconciliation;
  }

  @override
  void update(void Function(ForcedReconciliationBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ForcedReconciliation build() => _build();

  _$ForcedReconciliation _build() {
    _$ForcedReconciliation _$result;
    try {
      _$result =
          _$v ??
          _$ForcedReconciliation._(
            commandId: BuiltValueNullFieldError.checkNotNull(
              commandId,
              r'ForcedReconciliation',
              'commandId',
            ),
            evidenceFingerprint: BuiltValueNullFieldError.checkNotNull(
              evidenceFingerprint,
              r'ForcedReconciliation',
              'evidenceFingerprint',
            ),
            evidenceSource: BuiltValueNullFieldError.checkNotNull(
              evidenceSource,
              r'ForcedReconciliation',
              'evidenceSource',
            ),
            expectedRequestRevision: BuiltValueNullFieldError.checkNotNull(
              expectedRequestRevision,
              r'ForcedReconciliation',
              'expectedRequestRevision',
            ),
            expectedRevision: BuiltValueNullFieldError.checkNotNull(
              expectedRevision,
              r'ForcedReconciliation',
              'expectedRevision',
            ),
            fullState: fullState.build(),
            physicalStateConfirmed: BuiltValueNullFieldError.checkNotNull(
              physicalStateConfirmed,
              r'ForcedReconciliation',
              'physicalStateConfirmed',
            ),
            reason: BuiltValueNullFieldError.checkNotNull(
              reason,
              r'ForcedReconciliation',
              'reason',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'fullState';
        fullState.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ForcedReconciliation',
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
