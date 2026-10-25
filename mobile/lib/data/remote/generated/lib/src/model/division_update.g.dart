// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'division_update.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$DivisionUpdate extends DivisionUpdate {
  @override
  final String commandId;
  @override
  final int expectedRevision;
  @override
  final String name;
  @override
  final String reason;

  factory _$DivisionUpdate([void Function(DivisionUpdateBuilder)? updates]) =>
      (DivisionUpdateBuilder()..update(updates))._build();

  _$DivisionUpdate._({
    required this.commandId,
    required this.expectedRevision,
    required this.name,
    required this.reason,
  }) : super._();
  @override
  DivisionUpdate rebuild(void Function(DivisionUpdateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  DivisionUpdateBuilder toBuilder() => DivisionUpdateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is DivisionUpdate &&
        commandId == other.commandId &&
        expectedRevision == other.expectedRevision &&
        name == other.name &&
        reason == other.reason;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, commandId.hashCode);
    _$hash = $jc(_$hash, expectedRevision.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'DivisionUpdate')
          ..add('commandId', commandId)
          ..add('expectedRevision', expectedRevision)
          ..add('name', name)
          ..add('reason', reason))
        .toString();
  }
}

class DivisionUpdateBuilder
    implements Builder<DivisionUpdate, DivisionUpdateBuilder> {
  _$DivisionUpdate? _$v;

  String? _commandId;
  String? get commandId => _$this._commandId;
  set commandId(String? commandId) => _$this._commandId = commandId;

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

  DivisionUpdateBuilder() {
    DivisionUpdate._defaults(this);
  }

  DivisionUpdateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _commandId = $v.commandId;
      _expectedRevision = $v.expectedRevision;
      _name = $v.name;
      _reason = $v.reason;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(DivisionUpdate other) {
    _$v = other as _$DivisionUpdate;
  }

  @override
  void update(void Function(DivisionUpdateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  DivisionUpdate build() => _build();

  _$DivisionUpdate _build() {
    final _$result =
        _$v ??
        _$DivisionUpdate._(
          commandId: BuiltValueNullFieldError.checkNotNull(
            commandId,
            r'DivisionUpdate',
            'commandId',
          ),
          expectedRevision: BuiltValueNullFieldError.checkNotNull(
            expectedRevision,
            r'DivisionUpdate',
            'expectedRevision',
          ),
          name: BuiltValueNullFieldError.checkNotNull(
            name,
            r'DivisionUpdate',
            'name',
          ),
          reason: BuiltValueNullFieldError.checkNotNull(
            reason,
            r'DivisionUpdate',
            'reason',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
