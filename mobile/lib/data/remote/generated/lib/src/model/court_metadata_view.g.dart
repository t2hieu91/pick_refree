// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'court_metadata_view.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CourtMetadataView extends CourtMetadataView {
  @override
  final DateTime? archivedAt;
  @override
  final String id;
  @override
  final String name;
  @override
  final int rowRevision;
  @override
  final String tournamentId;

  factory _$CourtMetadataView([
    void Function(CourtMetadataViewBuilder)? updates,
  ]) => (CourtMetadataViewBuilder()..update(updates))._build();

  _$CourtMetadataView._({
    this.archivedAt,
    required this.id,
    required this.name,
    required this.rowRevision,
    required this.tournamentId,
  }) : super._();
  @override
  CourtMetadataView rebuild(void Function(CourtMetadataViewBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CourtMetadataViewBuilder toBuilder() =>
      CourtMetadataViewBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CourtMetadataView &&
        archivedAt == other.archivedAt &&
        id == other.id &&
        name == other.name &&
        rowRevision == other.rowRevision &&
        tournamentId == other.tournamentId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, archivedAt.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, rowRevision.hashCode);
    _$hash = $jc(_$hash, tournamentId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CourtMetadataView')
          ..add('archivedAt', archivedAt)
          ..add('id', id)
          ..add('name', name)
          ..add('rowRevision', rowRevision)
          ..add('tournamentId', tournamentId))
        .toString();
  }
}

class CourtMetadataViewBuilder
    implements Builder<CourtMetadataView, CourtMetadataViewBuilder> {
  _$CourtMetadataView? _$v;

  DateTime? _archivedAt;
  DateTime? get archivedAt => _$this._archivedAt;
  set archivedAt(DateTime? archivedAt) => _$this._archivedAt = archivedAt;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  int? _rowRevision;
  int? get rowRevision => _$this._rowRevision;
  set rowRevision(int? rowRevision) => _$this._rowRevision = rowRevision;

  String? _tournamentId;
  String? get tournamentId => _$this._tournamentId;
  set tournamentId(String? tournamentId) => _$this._tournamentId = tournamentId;

  CourtMetadataViewBuilder() {
    CourtMetadataView._defaults(this);
  }

  CourtMetadataViewBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _archivedAt = $v.archivedAt;
      _id = $v.id;
      _name = $v.name;
      _rowRevision = $v.rowRevision;
      _tournamentId = $v.tournamentId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CourtMetadataView other) {
    _$v = other as _$CourtMetadataView;
  }

  @override
  void update(void Function(CourtMetadataViewBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CourtMetadataView build() => _build();

  _$CourtMetadataView _build() {
    final _$result =
        _$v ??
        _$CourtMetadataView._(
          archivedAt: archivedAt,
          id: BuiltValueNullFieldError.checkNotNull(
            id,
            r'CourtMetadataView',
            'id',
          ),
          name: BuiltValueNullFieldError.checkNotNull(
            name,
            r'CourtMetadataView',
            'name',
          ),
          rowRevision: BuiltValueNullFieldError.checkNotNull(
            rowRevision,
            r'CourtMetadataView',
            'rowRevision',
          ),
          tournamentId: BuiltValueNullFieldError.checkNotNull(
            tournamentId,
            r'CourtMetadataView',
            'tournamentId',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
