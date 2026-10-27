// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'group_generation_preview.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$GroupGenerationPreview extends GroupGenerationPreview {
  @override
  final int generationRevision;
  @override
  final String groupId;
  @override
  final int groupRevision;
  @override
  final BuiltList<String> lockedMatchIds;
  @override
  final BuiltList<GroupPairView> pairs;
  @override
  final String sourceFingerprint;
  @override
  final BuiltList<String> teamIds;

  factory _$GroupGenerationPreview([
    void Function(GroupGenerationPreviewBuilder)? updates,
  ]) => (GroupGenerationPreviewBuilder()..update(updates))._build();

  _$GroupGenerationPreview._({
    required this.generationRevision,
    required this.groupId,
    required this.groupRevision,
    required this.lockedMatchIds,
    required this.pairs,
    required this.sourceFingerprint,
    required this.teamIds,
  }) : super._();
  @override
  GroupGenerationPreview rebuild(
    void Function(GroupGenerationPreviewBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  GroupGenerationPreviewBuilder toBuilder() =>
      GroupGenerationPreviewBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GroupGenerationPreview &&
        generationRevision == other.generationRevision &&
        groupId == other.groupId &&
        groupRevision == other.groupRevision &&
        lockedMatchIds == other.lockedMatchIds &&
        pairs == other.pairs &&
        sourceFingerprint == other.sourceFingerprint &&
        teamIds == other.teamIds;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, generationRevision.hashCode);
    _$hash = $jc(_$hash, groupId.hashCode);
    _$hash = $jc(_$hash, groupRevision.hashCode);
    _$hash = $jc(_$hash, lockedMatchIds.hashCode);
    _$hash = $jc(_$hash, pairs.hashCode);
    _$hash = $jc(_$hash, sourceFingerprint.hashCode);
    _$hash = $jc(_$hash, teamIds.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GroupGenerationPreview')
          ..add('generationRevision', generationRevision)
          ..add('groupId', groupId)
          ..add('groupRevision', groupRevision)
          ..add('lockedMatchIds', lockedMatchIds)
          ..add('pairs', pairs)
          ..add('sourceFingerprint', sourceFingerprint)
          ..add('teamIds', teamIds))
        .toString();
  }
}

class GroupGenerationPreviewBuilder
    implements Builder<GroupGenerationPreview, GroupGenerationPreviewBuilder> {
  _$GroupGenerationPreview? _$v;

  int? _generationRevision;
  int? get generationRevision => _$this._generationRevision;
  set generationRevision(int? generationRevision) =>
      _$this._generationRevision = generationRevision;

  String? _groupId;
  String? get groupId => _$this._groupId;
  set groupId(String? groupId) => _$this._groupId = groupId;

  int? _groupRevision;
  int? get groupRevision => _$this._groupRevision;
  set groupRevision(int? groupRevision) =>
      _$this._groupRevision = groupRevision;

  ListBuilder<String>? _lockedMatchIds;
  ListBuilder<String> get lockedMatchIds =>
      _$this._lockedMatchIds ??= ListBuilder<String>();
  set lockedMatchIds(ListBuilder<String>? lockedMatchIds) =>
      _$this._lockedMatchIds = lockedMatchIds;

  ListBuilder<GroupPairView>? _pairs;
  ListBuilder<GroupPairView> get pairs =>
      _$this._pairs ??= ListBuilder<GroupPairView>();
  set pairs(ListBuilder<GroupPairView>? pairs) => _$this._pairs = pairs;

  String? _sourceFingerprint;
  String? get sourceFingerprint => _$this._sourceFingerprint;
  set sourceFingerprint(String? sourceFingerprint) =>
      _$this._sourceFingerprint = sourceFingerprint;

  ListBuilder<String>? _teamIds;
  ListBuilder<String> get teamIds => _$this._teamIds ??= ListBuilder<String>();
  set teamIds(ListBuilder<String>? teamIds) => _$this._teamIds = teamIds;

  GroupGenerationPreviewBuilder() {
    GroupGenerationPreview._defaults(this);
  }

  GroupGenerationPreviewBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _generationRevision = $v.generationRevision;
      _groupId = $v.groupId;
      _groupRevision = $v.groupRevision;
      _lockedMatchIds = $v.lockedMatchIds.toBuilder();
      _pairs = $v.pairs.toBuilder();
      _sourceFingerprint = $v.sourceFingerprint;
      _teamIds = $v.teamIds.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GroupGenerationPreview other) {
    _$v = other as _$GroupGenerationPreview;
  }

  @override
  void update(void Function(GroupGenerationPreviewBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GroupGenerationPreview build() => _build();

  _$GroupGenerationPreview _build() {
    _$GroupGenerationPreview _$result;
    try {
      _$result =
          _$v ??
          _$GroupGenerationPreview._(
            generationRevision: BuiltValueNullFieldError.checkNotNull(
              generationRevision,
              r'GroupGenerationPreview',
              'generationRevision',
            ),
            groupId: BuiltValueNullFieldError.checkNotNull(
              groupId,
              r'GroupGenerationPreview',
              'groupId',
            ),
            groupRevision: BuiltValueNullFieldError.checkNotNull(
              groupRevision,
              r'GroupGenerationPreview',
              'groupRevision',
            ),
            lockedMatchIds: lockedMatchIds.build(),
            pairs: pairs.build(),
            sourceFingerprint: BuiltValueNullFieldError.checkNotNull(
              sourceFingerprint,
              r'GroupGenerationPreview',
              'sourceFingerprint',
            ),
            teamIds: teamIds.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'lockedMatchIds';
        lockedMatchIds.build();
        _$failedField = 'pairs';
        pairs.build();

        _$failedField = 'teamIds';
        teamIds.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'GroupGenerationPreview',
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
