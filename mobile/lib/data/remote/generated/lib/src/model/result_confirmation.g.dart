// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'result_confirmation.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ResultConfirmation extends ResultConfirmation {
  @override
  final String commandId;
  @override
  final int expectedResultVersion;
  @override
  final int expectedRevision;
  @override
  final String reason;
  @override
  final bool reviewConfirmed;
  @override
  final String submissionEventId;

  factory _$ResultConfirmation([
    void Function(ResultConfirmationBuilder)? updates,
  ]) => (ResultConfirmationBuilder()..update(updates))._build();

  _$ResultConfirmation._({
    required this.commandId,
    required this.expectedResultVersion,
    required this.expectedRevision,
    required this.reason,
    required this.reviewConfirmed,
    required this.submissionEventId,
  }) : super._();
  @override
  ResultConfirmation rebuild(
    void Function(ResultConfirmationBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ResultConfirmationBuilder toBuilder() =>
      ResultConfirmationBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ResultConfirmation &&
        commandId == other.commandId &&
        expectedResultVersion == other.expectedResultVersion &&
        expectedRevision == other.expectedRevision &&
        reason == other.reason &&
        reviewConfirmed == other.reviewConfirmed &&
        submissionEventId == other.submissionEventId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, commandId.hashCode);
    _$hash = $jc(_$hash, expectedResultVersion.hashCode);
    _$hash = $jc(_$hash, expectedRevision.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jc(_$hash, reviewConfirmed.hashCode);
    _$hash = $jc(_$hash, submissionEventId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ResultConfirmation')
          ..add('commandId', commandId)
          ..add('expectedResultVersion', expectedResultVersion)
          ..add('expectedRevision', expectedRevision)
          ..add('reason', reason)
          ..add('reviewConfirmed', reviewConfirmed)
          ..add('submissionEventId', submissionEventId))
        .toString();
  }
}

class ResultConfirmationBuilder
    implements Builder<ResultConfirmation, ResultConfirmationBuilder> {
  _$ResultConfirmation? _$v;

  String? _commandId;
  String? get commandId => _$this._commandId;
  set commandId(String? commandId) => _$this._commandId = commandId;

  int? _expectedResultVersion;
  int? get expectedResultVersion => _$this._expectedResultVersion;
  set expectedResultVersion(int? expectedResultVersion) =>
      _$this._expectedResultVersion = expectedResultVersion;

  int? _expectedRevision;
  int? get expectedRevision => _$this._expectedRevision;
  set expectedRevision(int? expectedRevision) =>
      _$this._expectedRevision = expectedRevision;

  String? _reason;
  String? get reason => _$this._reason;
  set reason(String? reason) => _$this._reason = reason;

  bool? _reviewConfirmed;
  bool? get reviewConfirmed => _$this._reviewConfirmed;
  set reviewConfirmed(bool? reviewConfirmed) =>
      _$this._reviewConfirmed = reviewConfirmed;

  String? _submissionEventId;
  String? get submissionEventId => _$this._submissionEventId;
  set submissionEventId(String? submissionEventId) =>
      _$this._submissionEventId = submissionEventId;

  ResultConfirmationBuilder() {
    ResultConfirmation._defaults(this);
  }

  ResultConfirmationBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _commandId = $v.commandId;
      _expectedResultVersion = $v.expectedResultVersion;
      _expectedRevision = $v.expectedRevision;
      _reason = $v.reason;
      _reviewConfirmed = $v.reviewConfirmed;
      _submissionEventId = $v.submissionEventId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ResultConfirmation other) {
    _$v = other as _$ResultConfirmation;
  }

  @override
  void update(void Function(ResultConfirmationBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ResultConfirmation build() => _build();

  _$ResultConfirmation _build() {
    final _$result =
        _$v ??
        _$ResultConfirmation._(
          commandId: BuiltValueNullFieldError.checkNotNull(
            commandId,
            r'ResultConfirmation',
            'commandId',
          ),
          expectedResultVersion: BuiltValueNullFieldError.checkNotNull(
            expectedResultVersion,
            r'ResultConfirmation',
            'expectedResultVersion',
          ),
          expectedRevision: BuiltValueNullFieldError.checkNotNull(
            expectedRevision,
            r'ResultConfirmation',
            'expectedRevision',
          ),
          reason: BuiltValueNullFieldError.checkNotNull(
            reason,
            r'ResultConfirmation',
            'reason',
          ),
          reviewConfirmed: BuiltValueNullFieldError.checkNotNull(
            reviewConfirmed,
            r'ResultConfirmation',
            'reviewConfirmed',
          ),
          submissionEventId: BuiltValueNullFieldError.checkNotNull(
            submissionEventId,
            r'ResultConfirmation',
            'submissionEventId',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
