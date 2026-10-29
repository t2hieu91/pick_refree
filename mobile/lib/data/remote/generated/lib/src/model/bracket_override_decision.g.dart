// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bracket_override_decision.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BracketOverrideDecision extends BracketOverrideDecision {
  @override
  final String actorId;
  @override
  final String automaticSourceFingerprint;
  @override
  final DateTime decidedAt;
  @override
  final String decisionId;
  @override
  final int decisionRevision;
  @override
  final BuiltList<BracketSourceDependency> dependencies;
  @override
  final String reason;
  @override
  final String teamId;
  @override
  final int teamRevision;

  factory _$BracketOverrideDecision([
    void Function(BracketOverrideDecisionBuilder)? updates,
  ]) => (BracketOverrideDecisionBuilder()..update(updates))._build();

  _$BracketOverrideDecision._({
    required this.actorId,
    required this.automaticSourceFingerprint,
    required this.decidedAt,
    required this.decisionId,
    required this.decisionRevision,
    required this.dependencies,
    required this.reason,
    required this.teamId,
    required this.teamRevision,
  }) : super._();
  @override
  BracketOverrideDecision rebuild(
    void Function(BracketOverrideDecisionBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  BracketOverrideDecisionBuilder toBuilder() =>
      BracketOverrideDecisionBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BracketOverrideDecision &&
        actorId == other.actorId &&
        automaticSourceFingerprint == other.automaticSourceFingerprint &&
        decidedAt == other.decidedAt &&
        decisionId == other.decisionId &&
        decisionRevision == other.decisionRevision &&
        dependencies == other.dependencies &&
        reason == other.reason &&
        teamId == other.teamId &&
        teamRevision == other.teamRevision;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, actorId.hashCode);
    _$hash = $jc(_$hash, automaticSourceFingerprint.hashCode);
    _$hash = $jc(_$hash, decidedAt.hashCode);
    _$hash = $jc(_$hash, decisionId.hashCode);
    _$hash = $jc(_$hash, decisionRevision.hashCode);
    _$hash = $jc(_$hash, dependencies.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jc(_$hash, teamId.hashCode);
    _$hash = $jc(_$hash, teamRevision.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BracketOverrideDecision')
          ..add('actorId', actorId)
          ..add('automaticSourceFingerprint', automaticSourceFingerprint)
          ..add('decidedAt', decidedAt)
          ..add('decisionId', decisionId)
          ..add('decisionRevision', decisionRevision)
          ..add('dependencies', dependencies)
          ..add('reason', reason)
          ..add('teamId', teamId)
          ..add('teamRevision', teamRevision))
        .toString();
  }
}

class BracketOverrideDecisionBuilder
    implements
        Builder<BracketOverrideDecision, BracketOverrideDecisionBuilder> {
  _$BracketOverrideDecision? _$v;

  String? _actorId;
  String? get actorId => _$this._actorId;
  set actorId(String? actorId) => _$this._actorId = actorId;

  String? _automaticSourceFingerprint;
  String? get automaticSourceFingerprint => _$this._automaticSourceFingerprint;
  set automaticSourceFingerprint(String? automaticSourceFingerprint) =>
      _$this._automaticSourceFingerprint = automaticSourceFingerprint;

  DateTime? _decidedAt;
  DateTime? get decidedAt => _$this._decidedAt;
  set decidedAt(DateTime? decidedAt) => _$this._decidedAt = decidedAt;

  String? _decisionId;
  String? get decisionId => _$this._decisionId;
  set decisionId(String? decisionId) => _$this._decisionId = decisionId;

  int? _decisionRevision;
  int? get decisionRevision => _$this._decisionRevision;
  set decisionRevision(int? decisionRevision) =>
      _$this._decisionRevision = decisionRevision;

  ListBuilder<BracketSourceDependency>? _dependencies;
  ListBuilder<BracketSourceDependency> get dependencies =>
      _$this._dependencies ??= ListBuilder<BracketSourceDependency>();
  set dependencies(ListBuilder<BracketSourceDependency>? dependencies) =>
      _$this._dependencies = dependencies;

  String? _reason;
  String? get reason => _$this._reason;
  set reason(String? reason) => _$this._reason = reason;

  String? _teamId;
  String? get teamId => _$this._teamId;
  set teamId(String? teamId) => _$this._teamId = teamId;

  int? _teamRevision;
  int? get teamRevision => _$this._teamRevision;
  set teamRevision(int? teamRevision) => _$this._teamRevision = teamRevision;

  BracketOverrideDecisionBuilder() {
    BracketOverrideDecision._defaults(this);
  }

  BracketOverrideDecisionBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _actorId = $v.actorId;
      _automaticSourceFingerprint = $v.automaticSourceFingerprint;
      _decidedAt = $v.decidedAt;
      _decisionId = $v.decisionId;
      _decisionRevision = $v.decisionRevision;
      _dependencies = $v.dependencies.toBuilder();
      _reason = $v.reason;
      _teamId = $v.teamId;
      _teamRevision = $v.teamRevision;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BracketOverrideDecision other) {
    _$v = other as _$BracketOverrideDecision;
  }

  @override
  void update(void Function(BracketOverrideDecisionBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BracketOverrideDecision build() => _build();

  _$BracketOverrideDecision _build() {
    _$BracketOverrideDecision _$result;
    try {
      _$result =
          _$v ??
          _$BracketOverrideDecision._(
            actorId: BuiltValueNullFieldError.checkNotNull(
              actorId,
              r'BracketOverrideDecision',
              'actorId',
            ),
            automaticSourceFingerprint: BuiltValueNullFieldError.checkNotNull(
              automaticSourceFingerprint,
              r'BracketOverrideDecision',
              'automaticSourceFingerprint',
            ),
            decidedAt: BuiltValueNullFieldError.checkNotNull(
              decidedAt,
              r'BracketOverrideDecision',
              'decidedAt',
            ),
            decisionId: BuiltValueNullFieldError.checkNotNull(
              decisionId,
              r'BracketOverrideDecision',
              'decisionId',
            ),
            decisionRevision: BuiltValueNullFieldError.checkNotNull(
              decisionRevision,
              r'BracketOverrideDecision',
              'decisionRevision',
            ),
            dependencies: dependencies.build(),
            reason: BuiltValueNullFieldError.checkNotNull(
              reason,
              r'BracketOverrideDecision',
              'reason',
            ),
            teamId: BuiltValueNullFieldError.checkNotNull(
              teamId,
              r'BracketOverrideDecision',
              'teamId',
            ),
            teamRevision: BuiltValueNullFieldError.checkNotNull(
              teamRevision,
              r'BracketOverrideDecision',
              'teamRevision',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'dependencies';
        dependencies.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'BracketOverrideDecision',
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
