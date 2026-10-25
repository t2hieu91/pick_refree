// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'court_create.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CourtCreate extends CourtCreate {
  @override
  final String commandId;
  @override
  final String courtId;
  @override
  final int expectedRevision;
  @override
  final String name;
  @override
  final String reason;

  factory _$CourtCreate([void Function(CourtCreateBuilder)? updates]) =>
      (CourtCreateBuilder()..update(updates))._build();

  _$CourtCreate._({
    required this.commandId,
    required this.courtId,
    required this.expectedRevision,
    required this.name,
    required this.reason,
  }) : super._();
  @override
  CourtCreate rebuild(void Function(CourtCreateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CourtCreateBuilder toBuilder() => CourtCreateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CourtCreate &&
        commandId == other.commandId &&
        courtId == other.courtId &&
        expectedRevision == other.expectedRevision &&
        name == other.name &&
        reason == other.reason;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, commandId.hashCode);
    _$hash = $jc(_$hash, courtId.hashCode);
    _$hash = $jc(_$hash, expectedRevision.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CourtCreate')
          ..add('commandId', commandId)
          ..add('courtId', courtId)
          ..add('expectedRevision', expectedRevision)
          ..add('name', name)
          ..add('reason', reason))
        .toString();
  }
}

class CourtCreateBuilder implements Builder<CourtCreate, CourtCreateBuilder> {
  _$CourtCreate? _$v;

  String? _commandId;
  String? get commandId => _$this._commandId;
  set commandId(String? commandId) => _$this._commandId = commandId;

  String? _courtId;
  String? get courtId => _$this._courtId;
  set courtId(String? courtId) => _$this._courtId = courtId;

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

  CourtCreateBuilder() {
    CourtCreate._defaults(this);
  }

  CourtCreateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _commandId = $v.commandId;
      _courtId = $v.courtId;
      _expectedRevision = $v.expectedRevision;
      _name = $v.name;
      _reason = $v.reason;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CourtCreate other) {
    _$v = other as _$CourtCreate;
  }

  @override
  void update(void Function(CourtCreateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CourtCreate build() => _build();

  _$CourtCreate _build() {
    final _$result =
        _$v ??
        _$CourtCreate._(
          commandId: BuiltValueNullFieldError.checkNotNull(
            commandId,
            r'CourtCreate',
            'commandId',
          ),
          courtId: BuiltValueNullFieldError.checkNotNull(
            courtId,
            r'CourtCreate',
            'courtId',
          ),
          expectedRevision: BuiltValueNullFieldError.checkNotNull(
            expectedRevision,
            r'CourtCreate',
            'expectedRevision',
          ),
          name: BuiltValueNullFieldError.checkNotNull(
            name,
            r'CourtCreate',
            'name',
          ),
          reason: BuiltValueNullFieldError.checkNotNull(
            reason,
            r'CourtCreate',
            'reason',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
