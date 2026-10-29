// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bracket_change_preview.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BracketChangePreview extends BracketChangePreview {
  @override
  final BuiltList<String> affectedMatchIds;
  @override
  final BuiltList<String> affectedSlotIds;
  @override
  final String bracketId;
  @override
  final int expectedRevision;
  @override
  final String impactFingerprint;
  @override
  final BuiltMap<String, String?> proposedTeamIds;
  @override
  final BuiltList<String> warnings;

  factory _$BracketChangePreview([
    void Function(BracketChangePreviewBuilder)? updates,
  ]) => (BracketChangePreviewBuilder()..update(updates))._build();

  _$BracketChangePreview._({
    required this.affectedMatchIds,
    required this.affectedSlotIds,
    required this.bracketId,
    required this.expectedRevision,
    required this.impactFingerprint,
    required this.proposedTeamIds,
    required this.warnings,
  }) : super._();
  @override
  BracketChangePreview rebuild(
    void Function(BracketChangePreviewBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  BracketChangePreviewBuilder toBuilder() =>
      BracketChangePreviewBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BracketChangePreview &&
        affectedMatchIds == other.affectedMatchIds &&
        affectedSlotIds == other.affectedSlotIds &&
        bracketId == other.bracketId &&
        expectedRevision == other.expectedRevision &&
        impactFingerprint == other.impactFingerprint &&
        proposedTeamIds == other.proposedTeamIds &&
        warnings == other.warnings;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, affectedMatchIds.hashCode);
    _$hash = $jc(_$hash, affectedSlotIds.hashCode);
    _$hash = $jc(_$hash, bracketId.hashCode);
    _$hash = $jc(_$hash, expectedRevision.hashCode);
    _$hash = $jc(_$hash, impactFingerprint.hashCode);
    _$hash = $jc(_$hash, proposedTeamIds.hashCode);
    _$hash = $jc(_$hash, warnings.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BracketChangePreview')
          ..add('affectedMatchIds', affectedMatchIds)
          ..add('affectedSlotIds', affectedSlotIds)
          ..add('bracketId', bracketId)
          ..add('expectedRevision', expectedRevision)
          ..add('impactFingerprint', impactFingerprint)
          ..add('proposedTeamIds', proposedTeamIds)
          ..add('warnings', warnings))
        .toString();
  }
}

class BracketChangePreviewBuilder
    implements Builder<BracketChangePreview, BracketChangePreviewBuilder> {
  _$BracketChangePreview? _$v;

  ListBuilder<String>? _affectedMatchIds;
  ListBuilder<String> get affectedMatchIds =>
      _$this._affectedMatchIds ??= ListBuilder<String>();
  set affectedMatchIds(ListBuilder<String>? affectedMatchIds) =>
      _$this._affectedMatchIds = affectedMatchIds;

  ListBuilder<String>? _affectedSlotIds;
  ListBuilder<String> get affectedSlotIds =>
      _$this._affectedSlotIds ??= ListBuilder<String>();
  set affectedSlotIds(ListBuilder<String>? affectedSlotIds) =>
      _$this._affectedSlotIds = affectedSlotIds;

  String? _bracketId;
  String? get bracketId => _$this._bracketId;
  set bracketId(String? bracketId) => _$this._bracketId = bracketId;

  int? _expectedRevision;
  int? get expectedRevision => _$this._expectedRevision;
  set expectedRevision(int? expectedRevision) =>
      _$this._expectedRevision = expectedRevision;

  String? _impactFingerprint;
  String? get impactFingerprint => _$this._impactFingerprint;
  set impactFingerprint(String? impactFingerprint) =>
      _$this._impactFingerprint = impactFingerprint;

  MapBuilder<String, String?>? _proposedTeamIds;
  MapBuilder<String, String?> get proposedTeamIds =>
      _$this._proposedTeamIds ??= MapBuilder<String, String?>();
  set proposedTeamIds(MapBuilder<String, String?>? proposedTeamIds) =>
      _$this._proposedTeamIds = proposedTeamIds;

  ListBuilder<String>? _warnings;
  ListBuilder<String> get warnings =>
      _$this._warnings ??= ListBuilder<String>();
  set warnings(ListBuilder<String>? warnings) => _$this._warnings = warnings;

  BracketChangePreviewBuilder() {
    BracketChangePreview._defaults(this);
  }

  BracketChangePreviewBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _affectedMatchIds = $v.affectedMatchIds.toBuilder();
      _affectedSlotIds = $v.affectedSlotIds.toBuilder();
      _bracketId = $v.bracketId;
      _expectedRevision = $v.expectedRevision;
      _impactFingerprint = $v.impactFingerprint;
      _proposedTeamIds = $v.proposedTeamIds.toBuilder();
      _warnings = $v.warnings.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BracketChangePreview other) {
    _$v = other as _$BracketChangePreview;
  }

  @override
  void update(void Function(BracketChangePreviewBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BracketChangePreview build() => _build();

  _$BracketChangePreview _build() {
    _$BracketChangePreview _$result;
    try {
      _$result =
          _$v ??
          _$BracketChangePreview._(
            affectedMatchIds: affectedMatchIds.build(),
            affectedSlotIds: affectedSlotIds.build(),
            bracketId: BuiltValueNullFieldError.checkNotNull(
              bracketId,
              r'BracketChangePreview',
              'bracketId',
            ),
            expectedRevision: BuiltValueNullFieldError.checkNotNull(
              expectedRevision,
              r'BracketChangePreview',
              'expectedRevision',
            ),
            impactFingerprint: BuiltValueNullFieldError.checkNotNull(
              impactFingerprint,
              r'BracketChangePreview',
              'impactFingerprint',
            ),
            proposedTeamIds: proposedTeamIds.build(),
            warnings: warnings.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'affectedMatchIds';
        affectedMatchIds.build();
        _$failedField = 'affectedSlotIds';
        affectedSlotIds.build();

        _$failedField = 'proposedTeamIds';
        proposedTeamIds.build();
        _$failedField = 'warnings';
        warnings.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'BracketChangePreview',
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
