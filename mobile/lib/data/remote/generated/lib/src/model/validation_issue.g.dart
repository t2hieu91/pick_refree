// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'validation_issue.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ValidationIssue extends ValidationIssue {
  @override
  final String code;
  @override
  final String path;

  factory _$ValidationIssue([void Function(ValidationIssueBuilder)? updates]) =>
      (ValidationIssueBuilder()..update(updates))._build();

  _$ValidationIssue._({required this.code, required this.path}) : super._();
  @override
  ValidationIssue rebuild(void Function(ValidationIssueBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ValidationIssueBuilder toBuilder() => ValidationIssueBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ValidationIssue && code == other.code && path == other.path;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, path.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ValidationIssue')
          ..add('code', code)
          ..add('path', path))
        .toString();
  }
}

class ValidationIssueBuilder
    implements Builder<ValidationIssue, ValidationIssueBuilder> {
  _$ValidationIssue? _$v;

  String? _code;
  String? get code => _$this._code;
  set code(String? code) => _$this._code = code;

  String? _path;
  String? get path => _$this._path;
  set path(String? path) => _$this._path = path;

  ValidationIssueBuilder() {
    ValidationIssue._defaults(this);
  }

  ValidationIssueBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _code = $v.code;
      _path = $v.path;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ValidationIssue other) {
    _$v = other as _$ValidationIssue;
  }

  @override
  void update(void Function(ValidationIssueBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ValidationIssue build() => _build();

  _$ValidationIssue _build() {
    final _$result =
        _$v ??
        _$ValidationIssue._(
          code: BuiltValueNullFieldError.checkNotNull(
            code,
            r'ValidationIssue',
            'code',
          ),
          path: BuiltValueNullFieldError.checkNotNull(
            path,
            r'ValidationIssue',
            'path',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
