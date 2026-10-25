// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'referee_view.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RefereeView extends RefereeView {
  @override
  final bool active;
  @override
  final String displayName;
  @override
  final String id;
  @override
  final int rowRevision;
  @override
  final String tournamentId;
  @override
  final String? userId;

  factory _$RefereeView([void Function(RefereeViewBuilder)? updates]) =>
      (RefereeViewBuilder()..update(updates))._build();

  _$RefereeView._({
    required this.active,
    required this.displayName,
    required this.id,
    required this.rowRevision,
    required this.tournamentId,
    this.userId,
  }) : super._();
  @override
  RefereeView rebuild(void Function(RefereeViewBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RefereeViewBuilder toBuilder() => RefereeViewBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RefereeView &&
        active == other.active &&
        displayName == other.displayName &&
        id == other.id &&
        rowRevision == other.rowRevision &&
        tournamentId == other.tournamentId &&
        userId == other.userId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, active.hashCode);
    _$hash = $jc(_$hash, displayName.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, rowRevision.hashCode);
    _$hash = $jc(_$hash, tournamentId.hashCode);
    _$hash = $jc(_$hash, userId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RefereeView')
          ..add('active', active)
          ..add('displayName', displayName)
          ..add('id', id)
          ..add('rowRevision', rowRevision)
          ..add('tournamentId', tournamentId)
          ..add('userId', userId))
        .toString();
  }
}

class RefereeViewBuilder implements Builder<RefereeView, RefereeViewBuilder> {
  _$RefereeView? _$v;

  bool? _active;
  bool? get active => _$this._active;
  set active(bool? active) => _$this._active = active;

  String? _displayName;
  String? get displayName => _$this._displayName;
  set displayName(String? displayName) => _$this._displayName = displayName;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  int? _rowRevision;
  int? get rowRevision => _$this._rowRevision;
  set rowRevision(int? rowRevision) => _$this._rowRevision = rowRevision;

  String? _tournamentId;
  String? get tournamentId => _$this._tournamentId;
  set tournamentId(String? tournamentId) => _$this._tournamentId = tournamentId;

  String? _userId;
  String? get userId => _$this._userId;
  set userId(String? userId) => _$this._userId = userId;

  RefereeViewBuilder() {
    RefereeView._defaults(this);
  }

  RefereeViewBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _active = $v.active;
      _displayName = $v.displayName;
      _id = $v.id;
      _rowRevision = $v.rowRevision;
      _tournamentId = $v.tournamentId;
      _userId = $v.userId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RefereeView other) {
    _$v = other as _$RefereeView;
  }

  @override
  void update(void Function(RefereeViewBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RefereeView build() => _build();

  _$RefereeView _build() {
    final _$result =
        _$v ??
        _$RefereeView._(
          active: BuiltValueNullFieldError.checkNotNull(
            active,
            r'RefereeView',
            'active',
          ),
          displayName: BuiltValueNullFieldError.checkNotNull(
            displayName,
            r'RefereeView',
            'displayName',
          ),
          id: BuiltValueNullFieldError.checkNotNull(id, r'RefereeView', 'id'),
          rowRevision: BuiltValueNullFieldError.checkNotNull(
            rowRevision,
            r'RefereeView',
            'rowRevision',
          ),
          tournamentId: BuiltValueNullFieldError.checkNotNull(
            tournamentId,
            r'RefereeView',
            'tournamentId',
          ),
          userId: userId,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
