// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'court_update.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CourtUpdate extends CourtUpdate {
  @override
  final String commandId;
  @override
  final int expectedRevision;
  @override
  final String name;
  @override
  final String reason;

  factory _$CourtUpdate([void Function(CourtUpdateBuilder)? updates]) =>
      (CourtUpdateBuilder()..update(updates))._build();

  _$CourtUpdate._({
    required this.commandId,
    required this.expectedRevision,
    required this.name,
    required this.reason,
  }) : super._();
  @override
  CourtUpdate rebuild(void Function(CourtUpdateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CourtUpdateBuilder toBuilder() => CourtUpdateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CourtUpdate &&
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
    return (newBuiltValueToStringHelper(r'CourtUpdate')
          ..add('commandId', commandId)
          ..add('expectedRevision', expectedRevision)
          ..add('name', name)
          ..add('reason', reason))
        .toString();
  }
}

class CourtUpdateBuilder implements Builder<CourtUpdate, CourtUpdateBuilder> {
  _$CourtUpdate? _$v;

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

  CourtUpdateBuilder() {
    CourtUpdate._defaults(this);
  }

  CourtUpdateBuilder get _$this {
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
  void replace(CourtUpdate other) {
    _$v = other as _$CourtUpdate;
  }

  @override
  void update(void Function(CourtUpdateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CourtUpdate build() => _build();

  _$CourtUpdate _build() {
    final _$result =
        _$v ??
        _$CourtUpdate._(
          commandId: BuiltValueNullFieldError.checkNotNull(
            commandId,
            r'CourtUpdate',
            'commandId',
          ),
          expectedRevision: BuiltValueNullFieldError.checkNotNull(
            expectedRevision,
            r'CourtUpdate',
            'expectedRevision',
          ),
          name: BuiltValueNullFieldError.checkNotNull(
            name,
            r'CourtUpdate',
            'name',
          ),
          reason: BuiltValueNullFieldError.checkNotNull(
            reason,
            r'CourtUpdate',
            'reason',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
