// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'referee_update.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RefereeUpdate extends RefereeUpdate {
  @override
  final bool active;
  @override
  final String commandId;
  @override
  final String displayName;
  @override
  final int expectedRevision;
  @override
  final String reason;

  factory _$RefereeUpdate([void Function(RefereeUpdateBuilder)? updates]) =>
      (RefereeUpdateBuilder()..update(updates))._build();

  _$RefereeUpdate._({
    required this.active,
    required this.commandId,
    required this.displayName,
    required this.expectedRevision,
    required this.reason,
  }) : super._();
  @override
  RefereeUpdate rebuild(void Function(RefereeUpdateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RefereeUpdateBuilder toBuilder() => RefereeUpdateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RefereeUpdate &&
        active == other.active &&
        commandId == other.commandId &&
        displayName == other.displayName &&
        expectedRevision == other.expectedRevision &&
        reason == other.reason;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, active.hashCode);
    _$hash = $jc(_$hash, commandId.hashCode);
    _$hash = $jc(_$hash, displayName.hashCode);
    _$hash = $jc(_$hash, expectedRevision.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RefereeUpdate')
          ..add('active', active)
          ..add('commandId', commandId)
          ..add('displayName', displayName)
          ..add('expectedRevision', expectedRevision)
          ..add('reason', reason))
        .toString();
  }
}

class RefereeUpdateBuilder
    implements Builder<RefereeUpdate, RefereeUpdateBuilder> {
  _$RefereeUpdate? _$v;

  bool? _active;
  bool? get active => _$this._active;
  set active(bool? active) => _$this._active = active;

  String? _commandId;
  String? get commandId => _$this._commandId;
  set commandId(String? commandId) => _$this._commandId = commandId;

  String? _displayName;
  String? get displayName => _$this._displayName;
  set displayName(String? displayName) => _$this._displayName = displayName;

  int? _expectedRevision;
  int? get expectedRevision => _$this._expectedRevision;
  set expectedRevision(int? expectedRevision) =>
      _$this._expectedRevision = expectedRevision;

  String? _reason;
  String? get reason => _$this._reason;
  set reason(String? reason) => _$this._reason = reason;

  RefereeUpdateBuilder() {
    RefereeUpdate._defaults(this);
  }

  RefereeUpdateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _active = $v.active;
      _commandId = $v.commandId;
      _displayName = $v.displayName;
      _expectedRevision = $v.expectedRevision;
      _reason = $v.reason;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RefereeUpdate other) {
    _$v = other as _$RefereeUpdate;
  }

  @override
  void update(void Function(RefereeUpdateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RefereeUpdate build() => _build();

  _$RefereeUpdate _build() {
    final _$result =
        _$v ??
        _$RefereeUpdate._(
          active: BuiltValueNullFieldError.checkNotNull(
            active,
            r'RefereeUpdate',
            'active',
          ),
          commandId: BuiltValueNullFieldError.checkNotNull(
            commandId,
            r'RefereeUpdate',
            'commandId',
          ),
          displayName: BuiltValueNullFieldError.checkNotNull(
            displayName,
            r'RefereeUpdate',
            'displayName',
          ),
          expectedRevision: BuiltValueNullFieldError.checkNotNull(
            expectedRevision,
            r'RefereeUpdate',
            'expectedRevision',
          ),
          reason: BuiltValueNullFieldError.checkNotNull(
            reason,
            r'RefereeUpdate',
            'reason',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
