// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'correction_proposal.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CorrectionProposal extends CorrectionProposal {
  @override
  final String commandId;
  @override
  final String evidenceSource;
  @override
  final int expectedRequestRevision;
  @override
  final int expectedRevision;
  @override
  final BuiltMap<String, JsonObject?> fullState;
  @override
  final String reason;

  factory _$CorrectionProposal([
    void Function(CorrectionProposalBuilder)? updates,
  ]) => (CorrectionProposalBuilder()..update(updates))._build();

  _$CorrectionProposal._({
    required this.commandId,
    required this.evidenceSource,
    required this.expectedRequestRevision,
    required this.expectedRevision,
    required this.fullState,
    required this.reason,
  }) : super._();
  @override
  CorrectionProposal rebuild(
    void Function(CorrectionProposalBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  CorrectionProposalBuilder toBuilder() =>
      CorrectionProposalBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CorrectionProposal &&
        commandId == other.commandId &&
        evidenceSource == other.evidenceSource &&
        expectedRequestRevision == other.expectedRequestRevision &&
        expectedRevision == other.expectedRevision &&
        fullState == other.fullState &&
        reason == other.reason;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, commandId.hashCode);
    _$hash = $jc(_$hash, evidenceSource.hashCode);
    _$hash = $jc(_$hash, expectedRequestRevision.hashCode);
    _$hash = $jc(_$hash, expectedRevision.hashCode);
    _$hash = $jc(_$hash, fullState.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CorrectionProposal')
          ..add('commandId', commandId)
          ..add('evidenceSource', evidenceSource)
          ..add('expectedRequestRevision', expectedRequestRevision)
          ..add('expectedRevision', expectedRevision)
          ..add('fullState', fullState)
          ..add('reason', reason))
        .toString();
  }
}

class CorrectionProposalBuilder
    implements Builder<CorrectionProposal, CorrectionProposalBuilder> {
  _$CorrectionProposal? _$v;

  String? _commandId;
  String? get commandId => _$this._commandId;
  set commandId(String? commandId) => _$this._commandId = commandId;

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

  String? _reason;
  String? get reason => _$this._reason;
  set reason(String? reason) => _$this._reason = reason;

  CorrectionProposalBuilder() {
    CorrectionProposal._defaults(this);
  }

  CorrectionProposalBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _commandId = $v.commandId;
      _evidenceSource = $v.evidenceSource;
      _expectedRequestRevision = $v.expectedRequestRevision;
      _expectedRevision = $v.expectedRevision;
      _fullState = $v.fullState.toBuilder();
      _reason = $v.reason;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CorrectionProposal other) {
    _$v = other as _$CorrectionProposal;
  }

  @override
  void update(void Function(CorrectionProposalBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CorrectionProposal build() => _build();

  _$CorrectionProposal _build() {
    _$CorrectionProposal _$result;
    try {
      _$result =
          _$v ??
          _$CorrectionProposal._(
            commandId: BuiltValueNullFieldError.checkNotNull(
              commandId,
              r'CorrectionProposal',
              'commandId',
            ),
            evidenceSource: BuiltValueNullFieldError.checkNotNull(
              evidenceSource,
              r'CorrectionProposal',
              'evidenceSource',
            ),
            expectedRequestRevision: BuiltValueNullFieldError.checkNotNull(
              expectedRequestRevision,
              r'CorrectionProposal',
              'expectedRequestRevision',
            ),
            expectedRevision: BuiltValueNullFieldError.checkNotNull(
              expectedRevision,
              r'CorrectionProposal',
              'expectedRevision',
            ),
            fullState: fullState.build(),
            reason: BuiltValueNullFieldError.checkNotNull(
              reason,
              r'CorrectionProposal',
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
          r'CorrectionProposal',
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
