// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bracket_view.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BracketView extends BracketView {
  @override
  final String divisionId;
  @override
  final String groupAId;
  @override
  final String groupBId;
  @override
  final String id;
  @override
  final BuiltList<BracketMatchView> matches;
  @override
  final String name;
  @override
  final int? resolutionRevision;
  @override
  final int rowRevision;
  @override
  final String? sourceFingerprint;
  @override
  final String templateVersion;
  @override
  final String tournamentId;

  factory _$BracketView([void Function(BracketViewBuilder)? updates]) =>
      (BracketViewBuilder()..update(updates))._build();

  _$BracketView._({
    required this.divisionId,
    required this.groupAId,
    required this.groupBId,
    required this.id,
    required this.matches,
    required this.name,
    this.resolutionRevision,
    required this.rowRevision,
    this.sourceFingerprint,
    required this.templateVersion,
    required this.tournamentId,
  }) : super._();
  @override
  BracketView rebuild(void Function(BracketViewBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BracketViewBuilder toBuilder() => BracketViewBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BracketView &&
        divisionId == other.divisionId &&
        groupAId == other.groupAId &&
        groupBId == other.groupBId &&
        id == other.id &&
        matches == other.matches &&
        name == other.name &&
        resolutionRevision == other.resolutionRevision &&
        rowRevision == other.rowRevision &&
        sourceFingerprint == other.sourceFingerprint &&
        templateVersion == other.templateVersion &&
        tournamentId == other.tournamentId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, divisionId.hashCode);
    _$hash = $jc(_$hash, groupAId.hashCode);
    _$hash = $jc(_$hash, groupBId.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, matches.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, resolutionRevision.hashCode);
    _$hash = $jc(_$hash, rowRevision.hashCode);
    _$hash = $jc(_$hash, sourceFingerprint.hashCode);
    _$hash = $jc(_$hash, templateVersion.hashCode);
    _$hash = $jc(_$hash, tournamentId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BracketView')
          ..add('divisionId', divisionId)
          ..add('groupAId', groupAId)
          ..add('groupBId', groupBId)
          ..add('id', id)
          ..add('matches', matches)
          ..add('name', name)
          ..add('resolutionRevision', resolutionRevision)
          ..add('rowRevision', rowRevision)
          ..add('sourceFingerprint', sourceFingerprint)
          ..add('templateVersion', templateVersion)
          ..add('tournamentId', tournamentId))
        .toString();
  }
}

class BracketViewBuilder implements Builder<BracketView, BracketViewBuilder> {
  _$BracketView? _$v;

  String? _divisionId;
  String? get divisionId => _$this._divisionId;
  set divisionId(String? divisionId) => _$this._divisionId = divisionId;

  String? _groupAId;
  String? get groupAId => _$this._groupAId;
  set groupAId(String? groupAId) => _$this._groupAId = groupAId;

  String? _groupBId;
  String? get groupBId => _$this._groupBId;
  set groupBId(String? groupBId) => _$this._groupBId = groupBId;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  ListBuilder<BracketMatchView>? _matches;
  ListBuilder<BracketMatchView> get matches =>
      _$this._matches ??= ListBuilder<BracketMatchView>();
  set matches(ListBuilder<BracketMatchView>? matches) =>
      _$this._matches = matches;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  int? _resolutionRevision;
  int? get resolutionRevision => _$this._resolutionRevision;
  set resolutionRevision(int? resolutionRevision) =>
      _$this._resolutionRevision = resolutionRevision;

  int? _rowRevision;
  int? get rowRevision => _$this._rowRevision;
  set rowRevision(int? rowRevision) => _$this._rowRevision = rowRevision;

  String? _sourceFingerprint;
  String? get sourceFingerprint => _$this._sourceFingerprint;
  set sourceFingerprint(String? sourceFingerprint) =>
      _$this._sourceFingerprint = sourceFingerprint;

  String? _templateVersion;
  String? get templateVersion => _$this._templateVersion;
  set templateVersion(String? templateVersion) =>
      _$this._templateVersion = templateVersion;

  String? _tournamentId;
  String? get tournamentId => _$this._tournamentId;
  set tournamentId(String? tournamentId) => _$this._tournamentId = tournamentId;

  BracketViewBuilder() {
    BracketView._defaults(this);
  }

  BracketViewBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _divisionId = $v.divisionId;
      _groupAId = $v.groupAId;
      _groupBId = $v.groupBId;
      _id = $v.id;
      _matches = $v.matches.toBuilder();
      _name = $v.name;
      _resolutionRevision = $v.resolutionRevision;
      _rowRevision = $v.rowRevision;
      _sourceFingerprint = $v.sourceFingerprint;
      _templateVersion = $v.templateVersion;
      _tournamentId = $v.tournamentId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BracketView other) {
    _$v = other as _$BracketView;
  }

  @override
  void update(void Function(BracketViewBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BracketView build() => _build();

  _$BracketView _build() {
    _$BracketView _$result;
    try {
      _$result =
          _$v ??
          _$BracketView._(
            divisionId: BuiltValueNullFieldError.checkNotNull(
              divisionId,
              r'BracketView',
              'divisionId',
            ),
            groupAId: BuiltValueNullFieldError.checkNotNull(
              groupAId,
              r'BracketView',
              'groupAId',
            ),
            groupBId: BuiltValueNullFieldError.checkNotNull(
              groupBId,
              r'BracketView',
              'groupBId',
            ),
            id: BuiltValueNullFieldError.checkNotNull(id, r'BracketView', 'id'),
            matches: matches.build(),
            name: BuiltValueNullFieldError.checkNotNull(
              name,
              r'BracketView',
              'name',
            ),
            resolutionRevision: resolutionRevision,
            rowRevision: BuiltValueNullFieldError.checkNotNull(
              rowRevision,
              r'BracketView',
              'rowRevision',
            ),
            sourceFingerprint: sourceFingerprint,
            templateVersion: BuiltValueNullFieldError.checkNotNull(
              templateVersion,
              r'BracketView',
              'templateVersion',
            ),
            tournamentId: BuiltValueNullFieldError.checkNotNull(
              tournamentId,
              r'BracketView',
              'tournamentId',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'matches';
        matches.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'BracketView',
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
