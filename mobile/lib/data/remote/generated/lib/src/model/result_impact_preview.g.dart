// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'result_impact_preview.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ResultImpactPreview extends ResultImpactPreview {
  @override
  final BuiltMap<String, JsonObject?> afterState;
  @override
  final BuiltMap<String, JsonObject?> beforeState;
  @override
  final String evidenceSource;
  @override
  final String fingerprint;
  @override
  final BuiltList<BuiltMap<String, JsonObject?>?> groups;
  @override
  final String id;
  @override
  final String matchId;
  @override
  final bool readyToApply;
  @override
  final String reason;
  @override
  final BuiltList<BuiltMap<String, JsonObject?>?> targets;
  @override
  final BuiltList<String> warnings;

  factory _$ResultImpactPreview([
    void Function(ResultImpactPreviewBuilder)? updates,
  ]) => (ResultImpactPreviewBuilder()..update(updates))._build();

  _$ResultImpactPreview._({
    required this.afterState,
    required this.beforeState,
    required this.evidenceSource,
    required this.fingerprint,
    required this.groups,
    required this.id,
    required this.matchId,
    required this.readyToApply,
    required this.reason,
    required this.targets,
    required this.warnings,
  }) : super._();
  @override
  ResultImpactPreview rebuild(
    void Function(ResultImpactPreviewBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ResultImpactPreviewBuilder toBuilder() =>
      ResultImpactPreviewBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ResultImpactPreview &&
        afterState == other.afterState &&
        beforeState == other.beforeState &&
        evidenceSource == other.evidenceSource &&
        fingerprint == other.fingerprint &&
        groups == other.groups &&
        id == other.id &&
        matchId == other.matchId &&
        readyToApply == other.readyToApply &&
        reason == other.reason &&
        targets == other.targets &&
        warnings == other.warnings;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, afterState.hashCode);
    _$hash = $jc(_$hash, beforeState.hashCode);
    _$hash = $jc(_$hash, evidenceSource.hashCode);
    _$hash = $jc(_$hash, fingerprint.hashCode);
    _$hash = $jc(_$hash, groups.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, matchId.hashCode);
    _$hash = $jc(_$hash, readyToApply.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jc(_$hash, targets.hashCode);
    _$hash = $jc(_$hash, warnings.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ResultImpactPreview')
          ..add('afterState', afterState)
          ..add('beforeState', beforeState)
          ..add('evidenceSource', evidenceSource)
          ..add('fingerprint', fingerprint)
          ..add('groups', groups)
          ..add('id', id)
          ..add('matchId', matchId)
          ..add('readyToApply', readyToApply)
          ..add('reason', reason)
          ..add('targets', targets)
          ..add('warnings', warnings))
        .toString();
  }
}

class ResultImpactPreviewBuilder
    implements Builder<ResultImpactPreview, ResultImpactPreviewBuilder> {
  _$ResultImpactPreview? _$v;

  MapBuilder<String, JsonObject?>? _afterState;
  MapBuilder<String, JsonObject?> get afterState =>
      _$this._afterState ??= MapBuilder<String, JsonObject?>();
  set afterState(MapBuilder<String, JsonObject?>? afterState) =>
      _$this._afterState = afterState;

  MapBuilder<String, JsonObject?>? _beforeState;
  MapBuilder<String, JsonObject?> get beforeState =>
      _$this._beforeState ??= MapBuilder<String, JsonObject?>();
  set beforeState(MapBuilder<String, JsonObject?>? beforeState) =>
      _$this._beforeState = beforeState;

  String? _evidenceSource;
  String? get evidenceSource => _$this._evidenceSource;
  set evidenceSource(String? evidenceSource) =>
      _$this._evidenceSource = evidenceSource;

  String? _fingerprint;
  String? get fingerprint => _$this._fingerprint;
  set fingerprint(String? fingerprint) => _$this._fingerprint = fingerprint;

  ListBuilder<BuiltMap<String, JsonObject?>?>? _groups;
  ListBuilder<BuiltMap<String, JsonObject?>?> get groups =>
      _$this._groups ??= ListBuilder<BuiltMap<String, JsonObject?>?>();
  set groups(ListBuilder<BuiltMap<String, JsonObject?>?>? groups) =>
      _$this._groups = groups;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _matchId;
  String? get matchId => _$this._matchId;
  set matchId(String? matchId) => _$this._matchId = matchId;

  bool? _readyToApply;
  bool? get readyToApply => _$this._readyToApply;
  set readyToApply(bool? readyToApply) => _$this._readyToApply = readyToApply;

  String? _reason;
  String? get reason => _$this._reason;
  set reason(String? reason) => _$this._reason = reason;

  ListBuilder<BuiltMap<String, JsonObject?>?>? _targets;
  ListBuilder<BuiltMap<String, JsonObject?>?> get targets =>
      _$this._targets ??= ListBuilder<BuiltMap<String, JsonObject?>?>();
  set targets(ListBuilder<BuiltMap<String, JsonObject?>?>? targets) =>
      _$this._targets = targets;

  ListBuilder<String>? _warnings;
  ListBuilder<String> get warnings =>
      _$this._warnings ??= ListBuilder<String>();
  set warnings(ListBuilder<String>? warnings) => _$this._warnings = warnings;

  ResultImpactPreviewBuilder() {
    ResultImpactPreview._defaults(this);
  }

  ResultImpactPreviewBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _afterState = $v.afterState.toBuilder();
      _beforeState = $v.beforeState.toBuilder();
      _evidenceSource = $v.evidenceSource;
      _fingerprint = $v.fingerprint;
      _groups = $v.groups.toBuilder();
      _id = $v.id;
      _matchId = $v.matchId;
      _readyToApply = $v.readyToApply;
      _reason = $v.reason;
      _targets = $v.targets.toBuilder();
      _warnings = $v.warnings.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ResultImpactPreview other) {
    _$v = other as _$ResultImpactPreview;
  }

  @override
  void update(void Function(ResultImpactPreviewBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ResultImpactPreview build() => _build();

  _$ResultImpactPreview _build() {
    _$ResultImpactPreview _$result;
    try {
      _$result =
          _$v ??
          _$ResultImpactPreview._(
            afterState: afterState.build(),
            beforeState: beforeState.build(),
            evidenceSource: BuiltValueNullFieldError.checkNotNull(
              evidenceSource,
              r'ResultImpactPreview',
              'evidenceSource',
            ),
            fingerprint: BuiltValueNullFieldError.checkNotNull(
              fingerprint,
              r'ResultImpactPreview',
              'fingerprint',
            ),
            groups: groups.build(),
            id: BuiltValueNullFieldError.checkNotNull(
              id,
              r'ResultImpactPreview',
              'id',
            ),
            matchId: BuiltValueNullFieldError.checkNotNull(
              matchId,
              r'ResultImpactPreview',
              'matchId',
            ),
            readyToApply: BuiltValueNullFieldError.checkNotNull(
              readyToApply,
              r'ResultImpactPreview',
              'readyToApply',
            ),
            reason: BuiltValueNullFieldError.checkNotNull(
              reason,
              r'ResultImpactPreview',
              'reason',
            ),
            targets: targets.build(),
            warnings: warnings.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'afterState';
        afterState.build();
        _$failedField = 'beforeState';
        beforeState.build();

        _$failedField = 'groups';
        groups.build();

        _$failedField = 'targets';
        targets.build();
        _$failedField = 'warnings';
        warnings.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ResultImpactPreview',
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
