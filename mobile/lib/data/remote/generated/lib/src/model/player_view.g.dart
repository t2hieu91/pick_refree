// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'player_view.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PlayerView extends PlayerView {
  @override
  final DateTime? archivedAt;
  @override
  final String displayName;
  @override
  final String id;
  @override
  final int rowRevision;
  @override
  final String? shortName;
  @override
  final String tournamentId;
  @override
  final BuiltList<RegistrationWarning> warnings;

  factory _$PlayerView([void Function(PlayerViewBuilder)? updates]) =>
      (PlayerViewBuilder()..update(updates))._build();

  _$PlayerView._({
    this.archivedAt,
    required this.displayName,
    required this.id,
    required this.rowRevision,
    this.shortName,
    required this.tournamentId,
    required this.warnings,
  }) : super._();
  @override
  PlayerView rebuild(void Function(PlayerViewBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PlayerViewBuilder toBuilder() => PlayerViewBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PlayerView &&
        archivedAt == other.archivedAt &&
        displayName == other.displayName &&
        id == other.id &&
        rowRevision == other.rowRevision &&
        shortName == other.shortName &&
        tournamentId == other.tournamentId &&
        warnings == other.warnings;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, archivedAt.hashCode);
    _$hash = $jc(_$hash, displayName.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, rowRevision.hashCode);
    _$hash = $jc(_$hash, shortName.hashCode);
    _$hash = $jc(_$hash, tournamentId.hashCode);
    _$hash = $jc(_$hash, warnings.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PlayerView')
          ..add('archivedAt', archivedAt)
          ..add('displayName', displayName)
          ..add('id', id)
          ..add('rowRevision', rowRevision)
          ..add('shortName', shortName)
          ..add('tournamentId', tournamentId)
          ..add('warnings', warnings))
        .toString();
  }
}

class PlayerViewBuilder implements Builder<PlayerView, PlayerViewBuilder> {
  _$PlayerView? _$v;

  DateTime? _archivedAt;
  DateTime? get archivedAt => _$this._archivedAt;
  set archivedAt(DateTime? archivedAt) => _$this._archivedAt = archivedAt;

  String? _displayName;
  String? get displayName => _$this._displayName;
  set displayName(String? displayName) => _$this._displayName = displayName;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  int? _rowRevision;
  int? get rowRevision => _$this._rowRevision;
  set rowRevision(int? rowRevision) => _$this._rowRevision = rowRevision;

  String? _shortName;
  String? get shortName => _$this._shortName;
  set shortName(String? shortName) => _$this._shortName = shortName;

  String? _tournamentId;
  String? get tournamentId => _$this._tournamentId;
  set tournamentId(String? tournamentId) => _$this._tournamentId = tournamentId;

  ListBuilder<RegistrationWarning>? _warnings;
  ListBuilder<RegistrationWarning> get warnings =>
      _$this._warnings ??= ListBuilder<RegistrationWarning>();
  set warnings(ListBuilder<RegistrationWarning>? warnings) =>
      _$this._warnings = warnings;

  PlayerViewBuilder() {
    PlayerView._defaults(this);
  }

  PlayerViewBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _archivedAt = $v.archivedAt;
      _displayName = $v.displayName;
      _id = $v.id;
      _rowRevision = $v.rowRevision;
      _shortName = $v.shortName;
      _tournamentId = $v.tournamentId;
      _warnings = $v.warnings.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PlayerView other) {
    _$v = other as _$PlayerView;
  }

  @override
  void update(void Function(PlayerViewBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PlayerView build() => _build();

  _$PlayerView _build() {
    _$PlayerView _$result;
    try {
      _$result =
          _$v ??
          _$PlayerView._(
            archivedAt: archivedAt,
            displayName: BuiltValueNullFieldError.checkNotNull(
              displayName,
              r'PlayerView',
              'displayName',
            ),
            id: BuiltValueNullFieldError.checkNotNull(id, r'PlayerView', 'id'),
            rowRevision: BuiltValueNullFieldError.checkNotNull(
              rowRevision,
              r'PlayerView',
              'rowRevision',
            ),
            shortName: shortName,
            tournamentId: BuiltValueNullFieldError.checkNotNull(
              tournamentId,
              r'PlayerView',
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
          r'PlayerView',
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
