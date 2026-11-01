// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'result_impact_command.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ResultImpactCommand extends ResultImpactCommand {
  @override
  final String commandId;
  @override
  final String evidenceSource;
  @override
  final int expectedResultVersion;
  @override
  final int expectedRevision;
  @override
  final BuiltMap<String, JsonObject?> fullState;
  @override
  final String reason;

  factory _$ResultImpactCommand([
    void Function(ResultImpactCommandBuilder)? updates,
  ]) => (ResultImpactCommandBuilder()..update(updates))._build();

  _$ResultImpactCommand._({
    required this.commandId,
    required this.evidenceSource,
    required this.expectedResultVersion,
    required this.expectedRevision,
    required this.fullState,
    required this.reason,
  }) : super._();
  @override
  ResultImpactCommand rebuild(
    void Function(ResultImpactCommandBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ResultImpactCommandBuilder toBuilder() =>
      ResultImpactCommandBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ResultImpactCommand &&
        commandId == other.commandId &&
        evidenceSource == other.evidenceSource &&
        expectedResultVersion == other.expectedResultVersion &&
        expectedRevision == other.expectedRevision &&
        fullState == other.fullState &&
        reason == other.reason;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, commandId.hashCode);
    _$hash = $jc(_$hash, evidenceSource.hashCode);
    _$hash = $jc(_$hash, expectedResultVersion.hashCode);
    _$hash = $jc(_$hash, expectedRevision.hashCode);
    _$hash = $jc(_$hash, fullState.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ResultImpactCommand')
          ..add('commandId', commandId)
          ..add('evidenceSource', evidenceSource)
          ..add('expectedResultVersion', expectedResultVersion)
          ..add('expectedRevision', expectedRevision)
          ..add('fullState', fullState)
          ..add('reason', reason))
        .toString();
  }
}

class ResultImpactCommandBuilder
    implements Builder<ResultImpactCommand, ResultImpactCommandBuilder> {
  _$ResultImpactCommand? _$v;

  String? _commandId;
  String? get commandId => _$this._commandId;
  set commandId(String? commandId) => _$this._commandId = commandId;

  String? _evidenceSource;
  String? get evidenceSource => _$this._evidenceSource;
  set evidenceSource(String? evidenceSource) =>
      _$this._evidenceSource = evidenceSource;

  int? _expectedResultVersion;
  int? get expectedResultVersion => _$this._expectedResultVersion;
  set expectedResultVersion(int? expectedResultVersion) =>
      _$this._expectedResultVersion = expectedResultVersion;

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

  ResultImpactCommandBuilder() {
    ResultImpactCommand._defaults(this);
  }

  ResultImpactCommandBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _commandId = $v.commandId;
      _evidenceSource = $v.evidenceSource;
      _expectedResultVersion = $v.expectedResultVersion;
      _expectedRevision = $v.expectedRevision;
      _fullState = $v.fullState.toBuilder();
      _reason = $v.reason;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ResultImpactCommand other) {
    _$v = other as _$ResultImpactCommand;
  }

  @override
  void update(void Function(ResultImpactCommandBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ResultImpactCommand build() => _build();

  _$ResultImpactCommand _build() {
    _$ResultImpactCommand _$result;
    try {
      _$result =
          _$v ??
          _$ResultImpactCommand._(
            commandId: BuiltValueNullFieldError.checkNotNull(
              commandId,
              r'ResultImpactCommand',
              'commandId',
            ),
            evidenceSource: BuiltValueNullFieldError.checkNotNull(
              evidenceSource,
              r'ResultImpactCommand',
              'evidenceSource',
            ),
            expectedResultVersion: BuiltValueNullFieldError.checkNotNull(
              expectedResultVersion,
              r'ResultImpactCommand',
              'expectedResultVersion',
            ),
            expectedRevision: BuiltValueNullFieldError.checkNotNull(
              expectedRevision,
              r'ResultImpactCommand',
              'expectedRevision',
            ),
            fullState: fullState.build(),
            reason: BuiltValueNullFieldError.checkNotNull(
              reason,
              r'ResultImpactCommand',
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
          r'ResultImpactCommand',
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
