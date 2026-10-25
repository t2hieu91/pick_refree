// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'division_create.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$DivisionCreate extends DivisionCreate {
  @override
  final String commandId;
  @override
  final String divisionId;
  @override
  final int expectedRevision;
  @override
  final String name;
  @override
  final String reason;

  factory _$DivisionCreate([void Function(DivisionCreateBuilder)? updates]) =>
      (DivisionCreateBuilder()..update(updates))._build();

  _$DivisionCreate._({
    required this.commandId,
    required this.divisionId,
    required this.expectedRevision,
    required this.name,
    required this.reason,
  }) : super._();
  @override
  DivisionCreate rebuild(void Function(DivisionCreateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  DivisionCreateBuilder toBuilder() => DivisionCreateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is DivisionCreate &&
        commandId == other.commandId &&
        divisionId == other.divisionId &&
        expectedRevision == other.expectedRevision &&
        name == other.name &&
        reason == other.reason;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, commandId.hashCode);
    _$hash = $jc(_$hash, divisionId.hashCode);
    _$hash = $jc(_$hash, expectedRevision.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'DivisionCreate')
          ..add('commandId', commandId)
          ..add('divisionId', divisionId)
          ..add('expectedRevision', expectedRevision)
          ..add('name', name)
          ..add('reason', reason))
        .toString();
  }
}

class DivisionCreateBuilder
    implements Builder<DivisionCreate, DivisionCreateBuilder> {
  _$DivisionCreate? _$v;

  String? _commandId;
  String? get commandId => _$this._commandId;
  set commandId(String? commandId) => _$this._commandId = commandId;

  String? _divisionId;
  String? get divisionId => _$this._divisionId;
  set divisionId(String? divisionId) => _$this._divisionId = divisionId;

  int? _expectedRevision;
  int? get expectedRevision => _$this._expectedRevision;
  set expectedRevision(int? expectedRevision) =>
      _$this._expectedRevision = expectedRevision;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _reason;
  String? get reason => _$this._reason;
  set reason(String? reason) => _$this._reason = reason;

  DivisionCreateBuilder() {
    DivisionCreate._defaults(this);
  }

  DivisionCreateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _commandId = $v.commandId;
      _divisionId = $v.divisionId;
      _expectedRevision = $v.expectedRevision;
      _name = $v.name;
      _reason = $v.reason;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(DivisionCreate other) {
    _$v = other as _$DivisionCreate;
  }

  @override
  void update(void Function(DivisionCreateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  DivisionCreate build() => _build();

  _$DivisionCreate _build() {
    final _$result =
        _$v ??
        _$DivisionCreate._(
          commandId: BuiltValueNullFieldError.checkNotNull(
            commandId,
            r'DivisionCreate',
            'commandId',
          ),
          divisionId: BuiltValueNullFieldError.checkNotNull(
            divisionId,
            r'DivisionCreate',
            'divisionId',
          ),
          expectedRevision: BuiltValueNullFieldError.checkNotNull(
            expectedRevision,
            r'DivisionCreate',
            'expectedRevision',
          ),
          name: BuiltValueNullFieldError.checkNotNull(
            name,
            r'DivisionCreate',
            'name',
          ),
          reason: BuiltValueNullFieldError.checkNotNull(
            reason,
            r'DivisionCreate',
            'reason',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
