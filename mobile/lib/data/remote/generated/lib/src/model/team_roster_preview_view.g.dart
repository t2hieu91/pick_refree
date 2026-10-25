// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'team_roster_preview_view.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TeamRosterPreviewView extends TeamRosterPreviewView {
  @override
  final BuiltList<String> affectedMatchIds;
  @override
  final BuiltList<String> lockedMatchIds;
  @override
  final String previewId;
  @override
  final int rowRevision;
  @override
  final String teamId;
  @override
  final BuiltList<RegistrationWarning> warnings;

  factory _$TeamRosterPreviewView([
    void Function(TeamRosterPreviewViewBuilder)? updates,
  ]) => (TeamRosterPreviewViewBuilder()..update(updates))._build();

  _$TeamRosterPreviewView._({
    required this.affectedMatchIds,
    required this.lockedMatchIds,
    required this.previewId,
    required this.rowRevision,
    required this.teamId,
    required this.warnings,
  }) : super._();
  @override
  TeamRosterPreviewView rebuild(
    void Function(TeamRosterPreviewViewBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  TeamRosterPreviewViewBuilder toBuilder() =>
      TeamRosterPreviewViewBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TeamRosterPreviewView &&
        affectedMatchIds == other.affectedMatchIds &&
        lockedMatchIds == other.lockedMatchIds &&
        previewId == other.previewId &&
        rowRevision == other.rowRevision &&
        teamId == other.teamId &&
        warnings == other.warnings;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, affectedMatchIds.hashCode);
    _$hash = $jc(_$hash, lockedMatchIds.hashCode);
    _$hash = $jc(_$hash, previewId.hashCode);
    _$hash = $jc(_$hash, rowRevision.hashCode);
    _$hash = $jc(_$hash, teamId.hashCode);
    _$hash = $jc(_$hash, warnings.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'TeamRosterPreviewView')
          ..add('affectedMatchIds', affectedMatchIds)
          ..add('lockedMatchIds', lockedMatchIds)
          ..add('previewId', previewId)
          ..add('rowRevision', rowRevision)
          ..add('teamId', teamId)
          ..add('warnings', warnings))
        .toString();
  }
}

class TeamRosterPreviewViewBuilder
    implements Builder<TeamRosterPreviewView, TeamRosterPreviewViewBuilder> {
  _$TeamRosterPreviewView? _$v;

  ListBuilder<String>? _affectedMatchIds;
  ListBuilder<String> get affectedMatchIds =>
      _$this._affectedMatchIds ??= ListBuilder<String>();
  set affectedMatchIds(ListBuilder<String>? affectedMatchIds) =>
      _$this._affectedMatchIds = affectedMatchIds;

  ListBuilder<String>? _lockedMatchIds;
  ListBuilder<String> get lockedMatchIds =>
      _$this._lockedMatchIds ??= ListBuilder<String>();
  set lockedMatchIds(ListBuilder<String>? lockedMatchIds) =>
      _$this._lockedMatchIds = lockedMatchIds;

  String? _previewId;
  String? get previewId => _$this._previewId;
  set previewId(String? previewId) => _$this._previewId = previewId;

  int? _rowRevision;
  int? get rowRevision => _$this._rowRevision;
  set rowRevision(int? rowRevision) => _$this._rowRevision = rowRevision;

  String? _teamId;
  String? get teamId => _$this._teamId;
  set teamId(String? teamId) => _$this._teamId = teamId;

  ListBuilder<RegistrationWarning>? _warnings;
  ListBuilder<RegistrationWarning> get warnings =>
      _$this._warnings ??= ListBuilder<RegistrationWarning>();
  set warnings(ListBuilder<RegistrationWarning>? warnings) =>
      _$this._warnings = warnings;

  TeamRosterPreviewViewBuilder() {
    TeamRosterPreviewView._defaults(this);
  }

  TeamRosterPreviewViewBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _affectedMatchIds = $v.affectedMatchIds.toBuilder();
      _lockedMatchIds = $v.lockedMatchIds.toBuilder();
      _previewId = $v.previewId;
      _rowRevision = $v.rowRevision;
      _teamId = $v.teamId;
      _warnings = $v.warnings.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TeamRosterPreviewView other) {
    _$v = other as _$TeamRosterPreviewView;
  }

  @override
  void update(void Function(TeamRosterPreviewViewBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TeamRosterPreviewView build() => _build();

  _$TeamRosterPreviewView _build() {
    _$TeamRosterPreviewView _$result;
    try {
      _$result =
          _$v ??
          _$TeamRosterPreviewView._(
            affectedMatchIds: affectedMatchIds.build(),
            lockedMatchIds: lockedMatchIds.build(),
            previewId: BuiltValueNullFieldError.checkNotNull(
              previewId,
              r'TeamRosterPreviewView',
              'previewId',
            ),
            rowRevision: BuiltValueNullFieldError.checkNotNull(
              rowRevision,
              r'TeamRosterPreviewView',
              'rowRevision',
            ),
            teamId: BuiltValueNullFieldError.checkNotNull(
              teamId,
              r'TeamRosterPreviewView',
              'teamId',
            ),
            warnings: warnings.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'affectedMatchIds';
        affectedMatchIds.build();
        _$failedField = 'lockedMatchIds';
        lockedMatchIds.build();

        _$failedField = 'warnings';
        warnings.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'TeamRosterPreviewView',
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
