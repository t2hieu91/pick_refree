// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bracket_template_preview.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BracketTemplatePreview extends BracketTemplatePreview {
  @override
  final String bracketId;
  @override
  final BuiltList<BracketDiagnostic> diagnostics;
  @override
  final BuiltList<BracketMatchDraft> matches;
  @override
  final String sourceFingerprint;
  @override
  final String templateVersion;

  factory _$BracketTemplatePreview([
    void Function(BracketTemplatePreviewBuilder)? updates,
  ]) => (BracketTemplatePreviewBuilder()..update(updates))._build();

  _$BracketTemplatePreview._({
    required this.bracketId,
    required this.diagnostics,
    required this.matches,
    required this.sourceFingerprint,
    required this.templateVersion,
  }) : super._();
  @override
  BracketTemplatePreview rebuild(
    void Function(BracketTemplatePreviewBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  BracketTemplatePreviewBuilder toBuilder() =>
      BracketTemplatePreviewBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BracketTemplatePreview &&
        bracketId == other.bracketId &&
        diagnostics == other.diagnostics &&
        matches == other.matches &&
        sourceFingerprint == other.sourceFingerprint &&
        templateVersion == other.templateVersion;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, bracketId.hashCode);
    _$hash = $jc(_$hash, diagnostics.hashCode);
    _$hash = $jc(_$hash, matches.hashCode);
    _$hash = $jc(_$hash, sourceFingerprint.hashCode);
    _$hash = $jc(_$hash, templateVersion.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BracketTemplatePreview')
          ..add('bracketId', bracketId)
          ..add('diagnostics', diagnostics)
          ..add('matches', matches)
          ..add('sourceFingerprint', sourceFingerprint)
          ..add('templateVersion', templateVersion))
        .toString();
  }
}

class BracketTemplatePreviewBuilder
    implements Builder<BracketTemplatePreview, BracketTemplatePreviewBuilder> {
  _$BracketTemplatePreview? _$v;

  String? _bracketId;
  String? get bracketId => _$this._bracketId;
  set bracketId(String? bracketId) => _$this._bracketId = bracketId;

  ListBuilder<BracketDiagnostic>? _diagnostics;
  ListBuilder<BracketDiagnostic> get diagnostics =>
      _$this._diagnostics ??= ListBuilder<BracketDiagnostic>();
  set diagnostics(ListBuilder<BracketDiagnostic>? diagnostics) =>
      _$this._diagnostics = diagnostics;

  ListBuilder<BracketMatchDraft>? _matches;
  ListBuilder<BracketMatchDraft> get matches =>
      _$this._matches ??= ListBuilder<BracketMatchDraft>();
  set matches(ListBuilder<BracketMatchDraft>? matches) =>
      _$this._matches = matches;

  String? _sourceFingerprint;
  String? get sourceFingerprint => _$this._sourceFingerprint;
  set sourceFingerprint(String? sourceFingerprint) =>
      _$this._sourceFingerprint = sourceFingerprint;

  String? _templateVersion;
  String? get templateVersion => _$this._templateVersion;
  set templateVersion(String? templateVersion) =>
      _$this._templateVersion = templateVersion;

  BracketTemplatePreviewBuilder() {
    BracketTemplatePreview._defaults(this);
  }

  BracketTemplatePreviewBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _bracketId = $v.bracketId;
      _diagnostics = $v.diagnostics.toBuilder();
      _matches = $v.matches.toBuilder();
      _sourceFingerprint = $v.sourceFingerprint;
      _templateVersion = $v.templateVersion;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BracketTemplatePreview other) {
    _$v = other as _$BracketTemplatePreview;
  }

  @override
  void update(void Function(BracketTemplatePreviewBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BracketTemplatePreview build() => _build();

  _$BracketTemplatePreview _build() {
    _$BracketTemplatePreview _$result;
    try {
      _$result =
          _$v ??
          _$BracketTemplatePreview._(
            bracketId: BuiltValueNullFieldError.checkNotNull(
              bracketId,
              r'BracketTemplatePreview',
              'bracketId',
            ),
            diagnostics: diagnostics.build(),
            matches: matches.build(),
            sourceFingerprint: BuiltValueNullFieldError.checkNotNull(
              sourceFingerprint,
              r'BracketTemplatePreview',
              'sourceFingerprint',
            ),
            templateVersion: BuiltValueNullFieldError.checkNotNull(
              templateVersion,
              r'BracketTemplatePreview',
              'templateVersion',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'diagnostics';
        diagnostics.build();
        _$failedField = 'matches';
        matches.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'BracketTemplatePreview',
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
