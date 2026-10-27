// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'group_order_search_command.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$GroupOrderSearchCommand extends GroupOrderSearchCommand {
  @override
  final String commandId;
  @override
  final int expectedGenerationRevision;
  @override
  final int expectedRevision;
  @override
  final String reason;
  @override
  final int searchBudget;
  @override
  final int seed;

  factory _$GroupOrderSearchCommand([
    void Function(GroupOrderSearchCommandBuilder)? updates,
  ]) => (GroupOrderSearchCommandBuilder()..update(updates))._build();

  _$GroupOrderSearchCommand._({
    required this.commandId,
    required this.expectedGenerationRevision,
    required this.expectedRevision,
    required this.reason,
    required this.searchBudget,
    required this.seed,
  }) : super._();
  @override
  GroupOrderSearchCommand rebuild(
    void Function(GroupOrderSearchCommandBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  GroupOrderSearchCommandBuilder toBuilder() =>
      GroupOrderSearchCommandBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GroupOrderSearchCommand &&
        commandId == other.commandId &&
        expectedGenerationRevision == other.expectedGenerationRevision &&
        expectedRevision == other.expectedRevision &&
        reason == other.reason &&
        searchBudget == other.searchBudget &&
        seed == other.seed;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, commandId.hashCode);
    _$hash = $jc(_$hash, expectedGenerationRevision.hashCode);
    _$hash = $jc(_$hash, expectedRevision.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jc(_$hash, searchBudget.hashCode);
    _$hash = $jc(_$hash, seed.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GroupOrderSearchCommand')
          ..add('commandId', commandId)
          ..add('expectedGenerationRevision', expectedGenerationRevision)
          ..add('expectedRevision', expectedRevision)
          ..add('reason', reason)
          ..add('searchBudget', searchBudget)
          ..add('seed', seed))
        .toString();
  }
}

class GroupOrderSearchCommandBuilder
    implements
        Builder<GroupOrderSearchCommand, GroupOrderSearchCommandBuilder> {
  _$GroupOrderSearchCommand? _$v;

  String? _commandId;
  String? get commandId => _$this._commandId;
  set commandId(String? commandId) => _$this._commandId = commandId;

  int? _expectedGenerationRevision;
  int? get expectedGenerationRevision => _$this._expectedGenerationRevision;
  set expectedGenerationRevision(int? expectedGenerationRevision) =>
      _$this._expectedGenerationRevision = expectedGenerationRevision;

  int? _expectedRevision;
  int? get expectedRevision => _$this._expectedRevision;
  set expectedRevision(int? expectedRevision) =>
      _$this._expectedRevision = expectedRevision;

  String? _reason;
  String? get reason => _$this._reason;
  set reason(String? reason) => _$this._reason = reason;

  int? _searchBudget;
  int? get searchBudget => _$this._searchBudget;
  set searchBudget(int? searchBudget) => _$this._searchBudget = searchBudget;

  int? _seed;
  int? get seed => _$this._seed;
  set seed(int? seed) => _$this._seed = seed;

  GroupOrderSearchCommandBuilder() {
    GroupOrderSearchCommand._defaults(this);
  }

  GroupOrderSearchCommandBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _commandId = $v.commandId;
      _expectedGenerationRevision = $v.expectedGenerationRevision;
      _expectedRevision = $v.expectedRevision;
      _reason = $v.reason;
      _searchBudget = $v.searchBudget;
      _seed = $v.seed;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GroupOrderSearchCommand other) {
    _$v = other as _$GroupOrderSearchCommand;
  }

  @override
  void update(void Function(GroupOrderSearchCommandBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GroupOrderSearchCommand build() => _build();

  _$GroupOrderSearchCommand _build() {
    final _$result =
        _$v ??
        _$GroupOrderSearchCommand._(
          commandId: BuiltValueNullFieldError.checkNotNull(
            commandId,
            r'GroupOrderSearchCommand',
            'commandId',
          ),
          expectedGenerationRevision: BuiltValueNullFieldError.checkNotNull(
            expectedGenerationRevision,
            r'GroupOrderSearchCommand',
            'expectedGenerationRevision',
          ),
          expectedRevision: BuiltValueNullFieldError.checkNotNull(
            expectedRevision,
            r'GroupOrderSearchCommand',
            'expectedRevision',
          ),
          reason: BuiltValueNullFieldError.checkNotNull(
            reason,
            r'GroupOrderSearchCommand',
            'reason',
          ),
          searchBudget: BuiltValueNullFieldError.checkNotNull(
            searchBudget,
            r'GroupOrderSearchCommand',
            'searchBudget',
          ),
          seed: BuiltValueNullFieldError.checkNotNull(
            seed,
            r'GroupOrderSearchCommand',
            'seed',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
