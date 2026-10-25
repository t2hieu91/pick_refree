// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'team_view.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TeamView extends TeamView {
  @override
  final DateTime? archivedAt;
  @override
  final String divisionId;
  @override
  final String id;
  @override
  final String player1Id;
  @override
  final String player2Id;
  @override
  final int rowRevision;
  @override
  final String tournamentId;
  @override
  final BuiltList<RegistrationWarning> warnings;

  factory _$TeamView([void Function(TeamViewBuilder)? updates]) =>
      (TeamViewBuilder()..update(updates))._build();

  _$TeamView._({
    this.archivedAt,
    required this.divisionId,
    required this.id,
    required this.player1Id,
    required this.player2Id,
    required this.rowRevision,
    required this.tournamentId,
    required this.warnings,
  }) : super._();
  @override
  TeamView rebuild(void Function(TeamViewBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TeamViewBuilder toBuilder() => TeamViewBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TeamView &&
        archivedAt == other.archivedAt &&
        divisionId == other.divisionId &&
        id == other.id &&
        player1Id == other.player1Id &&
        player2Id == other.player2Id &&
        rowRevision == other.rowRevision &&
        tournamentId == other.tournamentId &&
        warnings == other.warnings;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, archivedAt.hashCode);
    _$hash = $jc(_$hash, divisionId.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, player1Id.hashCode);
    _$hash = $jc(_$hash, player2Id.hashCode);
    _$hash = $jc(_$hash, rowRevision.hashCode);
    _$hash = $jc(_$hash, tournamentId.hashCode);
    _$hash = $jc(_$hash, warnings.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'TeamView')
          ..add('archivedAt', archivedAt)
          ..add('divisionId', divisionId)
          ..add('id', id)
          ..add('player1Id', player1Id)
          ..add('player2Id', player2Id)
          ..add('rowRevision', rowRevision)
          ..add('tournamentId', tournamentId)
          ..add('warnings', warnings))
        .toString();
  }
}

class TeamViewBuilder implements Builder<TeamView, TeamViewBuilder> {
  _$TeamView? _$v;

  DateTime? _archivedAt;
  DateTime? get archivedAt => _$this._archivedAt;
  set archivedAt(DateTime? archivedAt) => _$this._archivedAt = archivedAt;

  String? _divisionId;
  String? get divisionId => _$this._divisionId;
  set divisionId(String? divisionId) => _$this._divisionId = divisionId;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _player1Id;
  String? get player1Id => _$this._player1Id;
  set player1Id(String? player1Id) => _$this._player1Id = player1Id;

  String? _player2Id;
  String? get player2Id => _$this._player2Id;
  set player2Id(String? player2Id) => _$this._player2Id = player2Id;

  int? _rowRevision;
  int? get rowRevision => _$this._rowRevision;
  set rowRevision(int? rowRevision) => _$this._rowRevision = rowRevision;

  String? _tournamentId;
  String? get tournamentId => _$this._tournamentId;
  set tournamentId(String? tournamentId) => _$this._tournamentId = tournamentId;

  ListBuilder<RegistrationWarning>? _warnings;
  ListBuilder<RegistrationWarning> get warnings =>
      _$this._warnings ??= ListBuilder<RegistrationWarning>();
  set warnings(ListBuilder<RegistrationWarning>? warnings) =>
      _$this._warnings = warnings;

  TeamViewBuilder() {
    TeamView._defaults(this);
  }

  TeamViewBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _archivedAt = $v.archivedAt;
      _divisionId = $v.divisionId;
      _id = $v.id;
      _player1Id = $v.player1Id;
      _player2Id = $v.player2Id;
      _rowRevision = $v.rowRevision;
      _tournamentId = $v.tournamentId;
      _warnings = $v.warnings.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TeamView other) {
    _$v = other as _$TeamView;
  }

  @override
  void update(void Function(TeamViewBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TeamView build() => _build();

  _$TeamView _build() {
    _$TeamView _$result;
    try {
      _$result =
          _$v ??
          _$TeamView._(
            archivedAt: archivedAt,
            divisionId: BuiltValueNullFieldError.checkNotNull(
              divisionId,
              r'TeamView',
              'divisionId',
            ),
            id: BuiltValueNullFieldError.checkNotNull(id, r'TeamView', 'id'),
            player1Id: BuiltValueNullFieldError.checkNotNull(
              player1Id,
              r'TeamView',
              'player1Id',
            ),
            player2Id: BuiltValueNullFieldError.checkNotNull(
              player2Id,
              r'TeamView',
              'player2Id',
            ),
            rowRevision: BuiltValueNullFieldError.checkNotNull(
              rowRevision,
              r'TeamView',
              'rowRevision',
            ),
            tournamentId: BuiltValueNullFieldError.checkNotNull(
              tournamentId,
              r'TeamView',
              'tournamentId',
            ),
            warnings: warnings.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'warnings';
        warnings.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'TeamView',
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
