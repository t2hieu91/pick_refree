// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'group_order_apply_command.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$GroupOrderApplyCommand extends GroupOrderApplyCommand {
  @override
  final String commandId;
  @override
  final int expectedGenerationRevision;
  @override
  final int expectedRevision;
  @override
  final BuiltList<String> orderedMatchIds;
  @override
  final String reason;
  @override
  final int searchBudget;
  @override
  final int seed;
  @override
  final String sourceFingerprint;

  factory _$GroupOrderApplyCommand([
    void Function(GroupOrderApplyCommandBuilder)? updates,
  ]) => (GroupOrderApplyCommandBuilder()..update(updates))._build();

  _$GroupOrderApplyCommand._({
    required this.commandId,
    required this.expectedGenerationRevision,
    required this.expectedRevision,
    required this.orderedMatchIds,
    required this.reason,
    required this.searchBudget,
    required this.seed,
    required this.sourceFingerprint,
  }) : super._();
  @override
  GroupOrderApplyCommand rebuild(
    void Function(GroupOrderApplyCommandBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  GroupOrderApplyCommandBuilder toBuilder() =>
      GroupOrderApplyCommandBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GroupOrderApplyCommand &&
        commandId == other.commandId &&
        expectedGenerationRevision == other.expectedGenerationRevision &&
        expectedRevision == other.expectedRevision &&
        orderedMatchIds == other.orderedMatchIds &&
        reason == other.reason &&
        searchBudget == other.searchBudget &&
        seed == other.seed &&
        sourceFingerprint == other.sourceFingerprint;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, commandId.hashCode);
    _$hash = $jc(_$hash, expectedGenerationRevision.hashCode);
    _$hash = $jc(_$hash, expectedRevision.hashCode);
    _$hash = $jc(_$hash, orderedMatchIds.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jc(_$hash, searchBudget.hashCode);
    _$hash = $jc(_$hash, seed.hashCode);
    _$hash = $jc(_$hash, sourceFingerprint.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GroupOrderApplyCommand')
          ..add('commandId', commandId)
          ..add('expectedGenerationRevision', expectedGenerationRevision)
          ..add('expectedRevision', expectedRevision)
          ..add('orderedMatchIds', orderedMatchIds)
          ..add('reason', reason)
          ..add('searchBudget', searchBudget)
          ..add('seed', seed)
          ..add('sourceFingerprint', sourceFingerprint))
        .toString();
  }
}

class GroupOrderApplyCommandBuilder
    implements Builder<GroupOrderApplyCommand, GroupOrderApplyCommandBuilder> {
  _$GroupOrderApplyCommand? _$v;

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

  ListBuilder<String>? _orderedMatchIds;
  ListBuilder<String> get orderedMatchIds =>
      _$this._orderedMatchIds ??= ListBuilder<String>();
  set orderedMatchIds(ListBuilder<String>? orderedMatchIds) =>
      _$this._orderedMatchIds = orderedMatchIds;

  String? _reason;
  String? get reason => _$this._reason;
  set reason(String? reason) => _$this._reason = reason;

  int? _searchBudget;
  int? get searchBudget => _$this._searchBudget;
  set searchBudget(int? searchBudget) => _$this._searchBudget = searchBudget;

  int? _seed;
  int? get seed => _$this._seed;
  set seed(int? seed) => _$this._seed = seed;

  String? _sourceFingerprint;
  String? get sourceFingerprint => _$this._sourceFingerprint;
  set sourceFingerprint(String? sourceFingerprint) =>
      _$this._sourceFingerprint = sourceFingerprint;

  GroupOrderApplyCommandBuilder() {
    GroupOrderApplyCommand._defaults(this);
  }

  GroupOrderApplyCommandBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _commandId = $v.commandId;
      _expectedGenerationRevision = $v.expectedGenerationRevision;
      _expectedRevision = $v.expectedRevision;
      _orderedMatchIds = $v.orderedMatchIds.toBuilder();
      _reason = $v.reason;
      _searchBudget = $v.searchBudget;
      _seed = $v.seed;
      _sourceFingerprint = $v.sourceFingerprint;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GroupOrderApplyCommand other) {
    _$v = other as _$GroupOrderApplyCommand;
  }

  @override
  void update(void Function(GroupOrderApplyCommandBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GroupOrderApplyCommand build() => _build();

  _$GroupOrderApplyCommand _build() {
    _$GroupOrderApplyCommand _$result;
    try {
      _$result =
          _$v ??
          _$GroupOrderApplyCommand._(
            commandId: BuiltValueNullFieldError.checkNotNull(
              commandId,
              r'GroupOrderApplyCommand',
              'commandId',
            ),
            expectedGenerationRevision: BuiltValueNullFieldError.checkNotNull(
              expectedGenerationRevision,
              r'GroupOrderApplyCommand',
              'expectedGenerationRevision',
            ),
            expectedRevision: BuiltValueNullFieldError.checkNotNull(
              expectedRevision,
              r'GroupOrderApplyCommand',
              'expectedRevision',
            ),
            orderedMatchIds: orderedMatchIds.build(),
            reason: BuiltValueNullFieldError.checkNotNull(
              reason,
              r'GroupOrderApplyCommand',
              'reason',
            ),
            searchBudget: BuiltValueNullFieldError.checkNotNull(
              searchBudget,
              r'GroupOrderApplyCommand',
              'searchBudget',
            ),
            seed: BuiltValueNullFieldError.checkNotNull(
              seed,
              r'GroupOrderApplyCommand',
              'seed',
            ),
            sourceFingerprint: BuiltValueNullFieldError.checkNotNull(
              sourceFingerprint,
              r'GroupOrderApplyCommand',
              'sourceFingerprint',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'orderedMatchIds';
        orderedMatchIds.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'GroupOrderApplyCommand',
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
