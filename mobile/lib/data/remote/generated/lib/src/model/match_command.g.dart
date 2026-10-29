// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'match_command.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$MatchCommand extends MatchCommand {
  @override
  final String commandId;
  @override
  final int expectedRevision;
  @override
  final String reason;

  factory _$MatchCommand([void Function(MatchCommandBuilder)? updates]) =>
      (MatchCommandBuilder()..update(updates))._build();

  _$MatchCommand._({
    required this.commandId,
    required this.expectedRevision,
    required this.reason,
  }) : super._();
  @override
  MatchCommand rebuild(void Function(MatchCommandBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  MatchCommandBuilder toBuilder() => MatchCommandBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is MatchCommand &&
        commandId == other.commandId &&
        expectedRevision == other.expectedRevision &&
        reason == other.reason;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, commandId.hashCode);
    _$hash = $jc(_$hash, expectedRevision.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'MatchCommand')
          ..add('commandId', commandId)
          ..add('expectedRevision', expectedRevision)
          ..add('reason', reason))
        .toString();
  }
}

class MatchCommandBuilder
    implements Builder<MatchCommand, MatchCommandBuilder> {
  _$MatchCommand? _$v;

  String? _commandId;
  String? get commandId => _$this._commandId;
  set commandId(String? commandId) => _$this._commandId = commandId;

  int? _expectedRevision;
  int? get expectedRevision => _$this._expectedRevision;
  set expectedRevision(int? expectedRevision) =>
      _$this._expectedRevision = expectedRevision;

  String? _reason;
  String? get reason => _$this._reason;
  set reason(String? reason) => _$this._reason = reason;

  MatchCommandBuilder() {
    MatchCommand._defaults(this);
  }

  MatchCommandBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _commandId = $v.commandId;
      _expectedRevision = $v.expectedRevision;
      _reason = $v.reason;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(MatchCommand other) {
    _$v = other as _$MatchCommand;
  }

  @override
  void update(void Function(MatchCommandBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  MatchCommand build() => _build();

  _$MatchCommand _build() {
    final _$result =
        _$v ??
        _$MatchCommand._(
          commandId: BuiltValueNullFieldError.checkNotNull(
            commandId,
            r'MatchCommand',
            'commandId',
          ),
          expectedRevision: BuiltValueNullFieldError.checkNotNull(
            expectedRevision,
            r'MatchCommand',
            'expectedRevision',
          ),
          reason: BuiltValueNullFieldError.checkNotNull(
            reason,
            r'MatchCommand',
            'reason',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
