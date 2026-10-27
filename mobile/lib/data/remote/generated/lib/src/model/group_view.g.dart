// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'group_view.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$GroupView extends GroupView {
  @override
  final String? currentGenerationId;
  @override
  final String divisionId;
  @override
  final int generationRevision;
  @override
  final String id;
  @override
  final String name;
  @override
  final BuiltList<String>? orderedMatchIds;
  @override
  final int? orderingRevision;
  @override
  final BuiltList<GroupPairView> pairs;
  @override
  final int rowRevision;
  @override
  final BuiltList<String> teamIds;
  @override
  final String tournamentId;

  factory _$GroupView([void Function(GroupViewBuilder)? updates]) =>
      (GroupViewBuilder()..update(updates))._build();

  _$GroupView._({
    this.currentGenerationId,
    required this.divisionId,
    required this.generationRevision,
    required this.id,
    required this.name,
    this.orderedMatchIds,
    this.orderingRevision,
    required this.pairs,
    required this.rowRevision,
    required this.teamIds,
    required this.tournamentId,
  }) : super._();
  @override
  GroupView rebuild(void Function(GroupViewBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GroupViewBuilder toBuilder() => GroupViewBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GroupView &&
        currentGenerationId == other.currentGenerationId &&
        divisionId == other.divisionId &&
        generationRevision == other.generationRevision &&
        id == other.id &&
        name == other.name &&
        orderedMatchIds == other.orderedMatchIds &&
        orderingRevision == other.orderingRevision &&
        pairs == other.pairs &&
        rowRevision == other.rowRevision &&
        teamIds == other.teamIds &&
        tournamentId == other.tournamentId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, currentGenerationId.hashCode);
    _$hash = $jc(_$hash, divisionId.hashCode);
    _$hash = $jc(_$hash, generationRevision.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, orderedMatchIds.hashCode);
    _$hash = $jc(_$hash, orderingRevision.hashCode);
    _$hash = $jc(_$hash, pairs.hashCode);
    _$hash = $jc(_$hash, rowRevision.hashCode);
    _$hash = $jc(_$hash, teamIds.hashCode);
    _$hash = $jc(_$hash, tournamentId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GroupView')
          ..add('currentGenerationId', currentGenerationId)
          ..add('divisionId', divisionId)
          ..add('generationRevision', generationRevision)
          ..add('id', id)
          ..add('name', name)
          ..add('orderedMatchIds', orderedMatchIds)
          ..add('orderingRevision', orderingRevision)
          ..add('pairs', pairs)
          ..add('rowRevision', rowRevision)
          ..add('teamIds', teamIds)
          ..add('tournamentId', tournamentId))
        .toString();
  }
}

class GroupViewBuilder implements Builder<GroupView, GroupViewBuilder> {
  _$GroupView? _$v;

  String? _currentGenerationId;
  String? get currentGenerationId => _$this._currentGenerationId;
  set currentGenerationId(String? currentGenerationId) =>
      _$this._currentGenerationId = currentGenerationId;

  String? _divisionId;
  String? get divisionId => _$this._divisionId;
  set divisionId(String? divisionId) => _$this._divisionId = divisionId;

  int? _generationRevision;
  int? get generationRevision => _$this._generationRevision;
  set generationRevision(int? generationRevision) =>
      _$this._generationRevision = generationRevision;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  ListBuilder<String>? _orderedMatchIds;
  ListBuilder<String> get orderedMatchIds =>
      _$this._orderedMatchIds ??= ListBuilder<String>();
  set orderedMatchIds(ListBuilder<String>? orderedMatchIds) =>
      _$this._orderedMatchIds = orderedMatchIds;

  int? _orderingRevision;
  int? get orderingRevision => _$this._orderingRevision;
  set orderingRevision(int? orderingRevision) =>
      _$this._orderingRevision = orderingRevision;

  ListBuilder<GroupPairView>? _pairs;
  ListBuilder<GroupPairView> get pairs =>
      _$this._pairs ??= ListBuilder<GroupPairView>();
  set pairs(ListBuilder<GroupPairView>? pairs) => _$this._pairs = pairs;

  int? _rowRevision;
  int? get rowRevision => _$this._rowRevision;
  set rowRevision(int? rowRevision) => _$this._rowRevision = rowRevision;

  ListBuilder<String>? _teamIds;
  ListBuilder<String> get teamIds => _$this._teamIds ??= ListBuilder<String>();
  set teamIds(ListBuilder<String>? teamIds) => _$this._teamIds = teamIds;

  String? _tournamentId;
  String? get tournamentId => _$this._tournamentId;
  set tournamentId(String? tournamentId) => _$this._tournamentId = tournamentId;

  GroupViewBuilder() {
    GroupView._defaults(this);
  }

  GroupViewBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _currentGenerationId = $v.currentGenerationId;
      _divisionId = $v.divisionId;
      _generationRevision = $v.generationRevision;
      _id = $v.id;
      _name = $v.name;
      _orderedMatchIds = $v.orderedMatchIds?.toBuilder();
      _orderingRevision = $v.orderingRevision;
      _pairs = $v.pairs.toBuilder();
      _rowRevision = $v.rowRevision;
      _teamIds = $v.teamIds.toBuilder();
      _tournamentId = $v.tournamentId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GroupView other) {
    _$v = other as _$GroupView;
  }

  @override
  void update(void Function(GroupViewBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GroupView build() => _build();

  _$GroupView _build() {
    _$GroupView _$result;
    try {
      _$result =
          _$v ??
          _$GroupView._(
            currentGenerationId: currentGenerationId,
            divisionId: BuiltValueNullFieldError.checkNotNull(
              divisionId,
              r'GroupView',
              'divisionId',
            ),
            generationRevision: BuiltValueNullFieldError.checkNotNull(
              generationRevision,
              r'GroupView',
              'generationRevision',
            ),
            id: BuiltValueNullFieldError.checkNotNull(id, r'GroupView', 'id'),
            name: BuiltValueNullFieldError.checkNotNull(
              name,
              r'GroupView',
              'name',
            ),
            orderedMatchIds: _orderedMatchIds?.build(),
            orderingRevision: orderingRevision,
            pairs: pairs.build(),
            rowRevision: BuiltValueNullFieldError.checkNotNull(
              rowRevision,
              r'GroupView',
              'rowRevision',
            ),
            teamIds: teamIds.build(),
            tournamentId: BuiltValueNullFieldError.checkNotNull(
              tournamentId,
              r'GroupView',
              'tournamentId',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'orderedMatchIds';
        _orderedMatchIds?.build();

        _$failedField = 'pairs';
        pairs.build();

        _$failedField = 'teamIds';
        teamIds.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'GroupView',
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
