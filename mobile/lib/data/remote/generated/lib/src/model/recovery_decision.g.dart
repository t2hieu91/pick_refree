// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recovery_decision.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const RecoveryDecisionDecisionEnum
_$recoveryDecisionDecisionEnum_RETAIN_RESTORED_STATE =
    const RecoveryDecisionDecisionEnum._('RETAIN_RESTORED_STATE');

RecoveryDecisionDecisionEnum _$recoveryDecisionDecisionEnumValueOf(
  String name,
) {
  switch (name) {
    case 'RETAIN_RESTORED_STATE':
      return _$recoveryDecisionDecisionEnum_RETAIN_RESTORED_STATE;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<RecoveryDecisionDecisionEnum>
_$recoveryDecisionDecisionEnumValues = BuiltSet<RecoveryDecisionDecisionEnum>(
  const <RecoveryDecisionDecisionEnum>[
    _$recoveryDecisionDecisionEnum_RETAIN_RESTORED_STATE,
  ],
);

Serializer<RecoveryDecisionDecisionEnum>
_$recoveryDecisionDecisionEnumSerializer =
    _$RecoveryDecisionDecisionEnumSerializer();

class _$RecoveryDecisionDecisionEnumSerializer
    implements PrimitiveSerializer<RecoveryDecisionDecisionEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'RETAIN_RESTORED_STATE': 'RETAIN_RESTORED_STATE',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'RETAIN_RESTORED_STATE': 'RETAIN_RESTORED_STATE',
  };

  @override
  final Iterable<Type> types = const <Type>[RecoveryDecisionDecisionEnum];
  @override
  final String wireName = 'RecoveryDecisionDecisionEnum';

  @override
  Object serialize(
    Serializers serializers,
    RecoveryDecisionDecisionEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  RecoveryDecisionDecisionEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => RecoveryDecisionDecisionEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$RecoveryDecision extends RecoveryDecision {
  @override
  final bool allAffectedDevicesAccountedFor;
  @override
  final String commandId;
  @override
  final RecoveryDecisionDecisionEnum decision;
  @override
  final String evidenceSource;
  @override
  final bool missingHistoryAcknowledged;
  @override
  final String previewFingerprint;
  @override
  final String reason;

  factory _$RecoveryDecision([
    void Function(RecoveryDecisionBuilder)? updates,
  ]) => (RecoveryDecisionBuilder()..update(updates))._build();

  _$RecoveryDecision._({
    required this.allAffectedDevicesAccountedFor,
    required this.commandId,
    required this.decision,
    required this.evidenceSource,
    required this.missingHistoryAcknowledged,
    required this.previewFingerprint,
    required this.reason,
  }) : super._();
  @override
  RecoveryDecision rebuild(void Function(RecoveryDecisionBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RecoveryDecisionBuilder toBuilder() =>
      RecoveryDecisionBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RecoveryDecision &&
        allAffectedDevicesAccountedFor ==
            other.allAffectedDevicesAccountedFor &&
        commandId == other.commandId &&
        decision == other.decision &&
        evidenceSource == other.evidenceSource &&
        missingHistoryAcknowledged == other.missingHistoryAcknowledged &&
        previewFingerprint == other.previewFingerprint &&
        reason == other.reason;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, allAffectedDevicesAccountedFor.hashCode);
    _$hash = $jc(_$hash, commandId.hashCode);
    _$hash = $jc(_$hash, decision.hashCode);
    _$hash = $jc(_$hash, evidenceSource.hashCode);
    _$hash = $jc(_$hash, missingHistoryAcknowledged.hashCode);
    _$hash = $jc(_$hash, previewFingerprint.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RecoveryDecision')
          ..add(
            'allAffectedDevicesAccountedFor',
            allAffectedDevicesAccountedFor,
          )
          ..add('commandId', commandId)
          ..add('decision', decision)
          ..add('evidenceSource', evidenceSource)
          ..add('missingHistoryAcknowledged', missingHistoryAcknowledged)
          ..add('previewFingerprint', previewFingerprint)
          ..add('reason', reason))
        .toString();
  }
}

class RecoveryDecisionBuilder
    implements Builder<RecoveryDecision, RecoveryDecisionBuilder> {
  _$RecoveryDecision? _$v;

  bool? _allAffectedDevicesAccountedFor;
  bool? get allAffectedDevicesAccountedFor =>
      _$this._allAffectedDevicesAccountedFor;
  set allAffectedDevicesAccountedFor(bool? allAffectedDevicesAccountedFor) =>
      _$this._allAffectedDevicesAccountedFor = allAffectedDevicesAccountedFor;

  String? _commandId;
  String? get commandId => _$this._commandId;
  set commandId(String? commandId) => _$this._commandId = commandId;

  RecoveryDecisionDecisionEnum? _decision;
  RecoveryDecisionDecisionEnum? get decision => _$this._decision;
  set decision(RecoveryDecisionDecisionEnum? decision) =>
      _$this._decision = decision;

  String? _evidenceSource;
  String? get evidenceSource => _$this._evidenceSource;
  set evidenceSource(String? evidenceSource) =>
      _$this._evidenceSource = evidenceSource;

  bool? _missingHistoryAcknowledged;
  bool? get missingHistoryAcknowledged => _$this._missingHistoryAcknowledged;
  set missingHistoryAcknowledged(bool? missingHistoryAcknowledged) =>
      _$this._missingHistoryAcknowledged = missingHistoryAcknowledged;

  String? _previewFingerprint;
  String? get previewFingerprint => _$this._previewFingerprint;
  set previewFingerprint(String? previewFingerprint) =>
      _$this._previewFingerprint = previewFingerprint;

  String? _reason;
  String? get reason => _$this._reason;
  set reason(String? reason) => _$this._reason = reason;

  RecoveryDecisionBuilder() {
    RecoveryDecision._defaults(this);
  }

  RecoveryDecisionBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _allAffectedDevicesAccountedFor = $v.allAffectedDevicesAccountedFor;
      _commandId = $v.commandId;
      _decision = $v.decision;
      _evidenceSource = $v.evidenceSource;
      _missingHistoryAcknowledged = $v.missingHistoryAcknowledged;
      _previewFingerprint = $v.previewFingerprint;
      _reason = $v.reason;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RecoveryDecision other) {
    _$v = other as _$RecoveryDecision;
  }

  @override
  void update(void Function(RecoveryDecisionBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RecoveryDecision build() => _build();

  _$RecoveryDecision _build() {
    final _$result =
        _$v ??
        _$RecoveryDecision._(
          allAffectedDevicesAccountedFor: BuiltValueNullFieldError.checkNotNull(
            allAffectedDevicesAccountedFor,
            r'RecoveryDecision',
            'allAffectedDevicesAccountedFor',
          ),
          commandId: BuiltValueNullFieldError.checkNotNull(
            commandId,
            r'RecoveryDecision',
            'commandId',
          ),
          decision: BuiltValueNullFieldError.checkNotNull(
            decision,
            r'RecoveryDecision',
            'decision',
          ),
          evidenceSource: BuiltValueNullFieldError.checkNotNull(
            evidenceSource,
            r'RecoveryDecision',
            'evidenceSource',
          ),
          missingHistoryAcknowledged: BuiltValueNullFieldError.checkNotNull(
            missingHistoryAcknowledged,
            r'RecoveryDecision',
            'missingHistoryAcknowledged',
          ),
          previewFingerprint: BuiltValueNullFieldError.checkNotNull(
            previewFingerprint,
            r'RecoveryDecision',
            'previewFingerprint',
          ),
          reason: BuiltValueNullFieldError.checkNotNull(
            reason,
            r'RecoveryDecision',
            'reason',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
