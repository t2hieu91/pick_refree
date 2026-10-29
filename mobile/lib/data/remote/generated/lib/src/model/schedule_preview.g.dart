// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'schedule_preview.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SchedulePreview extends SchedulePreview {
  @override
  final bool canApply;
  @override
  final ScheduleEntryView proposed;
  @override
  final String sourceFingerprint;

  factory _$SchedulePreview([void Function(SchedulePreviewBuilder)? updates]) =>
      (SchedulePreviewBuilder()..update(updates))._build();

  _$SchedulePreview._({
    required this.canApply,
    required this.proposed,
    required this.sourceFingerprint,
  }) : super._();
  @override
  SchedulePreview rebuild(void Function(SchedulePreviewBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SchedulePreviewBuilder toBuilder() => SchedulePreviewBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SchedulePreview &&
        canApply == other.canApply &&
        proposed == other.proposed &&
        sourceFingerprint == other.sourceFingerprint;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, canApply.hashCode);
    _$hash = $jc(_$hash, proposed.hashCode);
    _$hash = $jc(_$hash, sourceFingerprint.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SchedulePreview')
          ..add('canApply', canApply)
          ..add('proposed', proposed)
          ..add('sourceFingerprint', sourceFingerprint))
        .toString();
  }
}

class SchedulePreviewBuilder
    implements Builder<SchedulePreview, SchedulePreviewBuilder> {
  _$SchedulePreview? _$v;

  bool? _canApply;
  bool? get canApply => _$this._canApply;
  set canApply(bool? canApply) => _$this._canApply = canApply;

  ScheduleEntryViewBuilder? _proposed;
  ScheduleEntryViewBuilder get proposed =>
      _$this._proposed ??= ScheduleEntryViewBuilder();
  set proposed(ScheduleEntryViewBuilder? proposed) =>
      _$this._proposed = proposed;

  String? _sourceFingerprint;
  String? get sourceFingerprint => _$this._sourceFingerprint;
  set sourceFingerprint(String? sourceFingerprint) =>
      _$this._sourceFingerprint = sourceFingerprint;

  SchedulePreviewBuilder() {
    SchedulePreview._defaults(this);
  }

  SchedulePreviewBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _canApply = $v.canApply;
      _proposed = $v.proposed.toBuilder();
      _sourceFingerprint = $v.sourceFingerprint;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SchedulePreview other) {
    _$v = other as _$SchedulePreview;
  }

  @override
  void update(void Function(SchedulePreviewBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SchedulePreview build() => _build();

  _$SchedulePreview _build() {
    _$SchedulePreview _$result;
    try {
      _$result =
          _$v ??
          _$SchedulePreview._(
            canApply: BuiltValueNullFieldError.checkNotNull(
              canApply,
              r'SchedulePreview',
              'canApply',
            ),
            proposed: proposed.build(),
            sourceFingerprint: BuiltValueNullFieldError.checkNotNull(
              sourceFingerprint,
              r'SchedulePreview',
              'sourceFingerprint',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'proposed';
        proposed.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'SchedulePreview',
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
