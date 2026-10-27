// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bracket_structure_command.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BracketStructureCommand extends BracketStructureCommand {
  @override
  final String bracketId;
  @override
  final String commandId;
  @override
  final int expectedRevision;
  @override
  final BuiltList<BracketMatchDraft> matches;
  @override
  final String name;
  @override
  final String reason;
  @override
  final String? templateVersion;

  factory _$BracketStructureCommand([
    void Function(BracketStructureCommandBuilder)? updates,
  ]) => (BracketStructureCommandBuilder()..update(updates))._build();

  _$BracketStructureCommand._({
    required this.bracketId,
    required this.commandId,
    required this.expectedRevision,
    required this.matches,
    required this.name,
    required this.reason,
    this.templateVersion,
  }) : super._();
  @override
  BracketStructureCommand rebuild(
    void Function(BracketStructureCommandBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  BracketStructureCommandBuilder toBuilder() =>
      BracketStructureCommandBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BracketStructureCommand &&
        bracketId == other.bracketId &&
        commandId == other.commandId &&
        expectedRevision == other.expectedRevision &&
        matches == other.matches &&
        name == other.name &&
        reason == other.reason &&
        templateVersion == other.templateVersion;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, bracketId.hashCode);
    _$hash = $jc(_$hash, commandId.hashCode);
    _$hash = $jc(_$hash, expectedRevision.hashCode);
    _$hash = $jc(_$hash, matches.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jc(_$hash, templateVersion.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BracketStructureCommand')
          ..add('bracketId', bracketId)
          ..add('commandId', commandId)
          ..add('expectedRevision', expectedRevision)
          ..add('matches', matches)
          ..add('name', name)
          ..add('reason', reason)
          ..add('templateVersion', templateVersion))
        .toString();
  }
}

class BracketStructureCommandBuilder
    implements
        Builder<BracketStructureCommand, BracketStructureCommandBuilder> {
  _$BracketStructureCommand? _$v;

  String? _bracketId;
  String? get bracketId => _$this._bracketId;
  set bracketId(String? bracketId) => _$this._bracketId = bracketId;

  String? _commandId;
  String? get commandId => _$this._commandId;
  set commandId(String? commandId) => _$this._commandId = commandId;

  int? _expectedRevision;
  int? get expectedRevision => _$this._expectedRevision;
  set expectedRevision(int? expectedRevision) =>
      _$this._expectedRevision = expectedRevision;

  ListBuilder<BracketMatchDraft>? _matches;
  ListBuilder<BracketMatchDraft> get matches =>
      _$this._matches ??= ListBuilder<BracketMatchDraft>();
  set matches(ListBuilder<BracketMatchDraft>? matches) =>
      _$this._matches = matches;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _reason;
  String? get reason => _$this._reason;
  set reason(String? reason) => _$this._reason = reason;

  String? _templateVersion;
  String? get templateVersion => _$this._templateVersion;
  set templateVersion(String? templateVersion) =>
      _$this._templateVersion = templateVersion;

  BracketStructureCommandBuilder() {
    BracketStructureCommand._defaults(this);
  }

  BracketStructureCommandBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _bracketId = $v.bracketId;
      _commandId = $v.commandId;
      _expectedRevision = $v.expectedRevision;
      _matches = $v.matches.toBuilder();
      _name = $v.name;
      _reason = $v.reason;
      _templateVersion = $v.templateVersion;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BracketStructureCommand other) {
    _$v = other as _$BracketStructureCommand;
  }

  @override
  void update(void Function(BracketStructureCommandBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BracketStructureCommand build() => _build();

  _$BracketStructureCommand _build() {
    _$BracketStructureCommand _$result;
    try {
      _$result =
          _$v ??
          _$BracketStructureCommand._(
            bracketId: BuiltValueNullFieldError.checkNotNull(
              bracketId,
              r'BracketStructureCommand',
              'bracketId',
            ),
            commandId: BuiltValueNullFieldError.checkNotNull(
              commandId,
              r'BracketStructureCommand',
              'commandId',
            ),
            expectedRevision: BuiltValueNullFieldError.checkNotNull(
              expectedRevision,
              r'BracketStructureCommand',
              'expectedRevision',
            ),
            matches: matches.build(),
            name: BuiltValueNullFieldError.checkNotNull(
              name,
              r'BracketStructureCommand',
              'name',
            ),
            reason: BuiltValueNullFieldError.checkNotNull(
              reason,
              r'BracketStructureCommand',
              'reason',
            ),
            templateVersion: templateVersion,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'matches';
        matches.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'BracketStructureCommand',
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
