// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'group_membership_command.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const GroupMembershipCommandAllocationModeEnum
_$groupMembershipCommandAllocationModeEnum_MANUAL =
    const GroupMembershipCommandAllocationModeEnum._('MANUAL');
const GroupMembershipCommandAllocationModeEnum
_$groupMembershipCommandAllocationModeEnum_RANDOM =
    const GroupMembershipCommandAllocationModeEnum._('RANDOM');

GroupMembershipCommandAllocationModeEnum
_$groupMembershipCommandAllocationModeEnumValueOf(String name) {
  switch (name) {
    case 'MANUAL':
      return _$groupMembershipCommandAllocationModeEnum_MANUAL;
    case 'RANDOM':
      return _$groupMembershipCommandAllocationModeEnum_RANDOM;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<GroupMembershipCommandAllocationModeEnum>
_$groupMembershipCommandAllocationModeEnumValues =
    BuiltSet<GroupMembershipCommandAllocationModeEnum>(
      const <GroupMembershipCommandAllocationModeEnum>[
        _$groupMembershipCommandAllocationModeEnum_MANUAL,
        _$groupMembershipCommandAllocationModeEnum_RANDOM,
      ],
    );

Serializer<GroupMembershipCommandAllocationModeEnum>
_$groupMembershipCommandAllocationModeEnumSerializer =
    _$GroupMembershipCommandAllocationModeEnumSerializer();

class _$GroupMembershipCommandAllocationModeEnumSerializer
    implements PrimitiveSerializer<GroupMembershipCommandAllocationModeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'MANUAL': 'MANUAL',
    'RANDOM': 'RANDOM',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'MANUAL': 'MANUAL',
    'RANDOM': 'RANDOM',
  };

  @override
  final Iterable<Type> types = const <Type>[
    GroupMembershipCommandAllocationModeEnum,
  ];
  @override
  final String wireName = 'GroupMembershipCommandAllocationModeEnum';

  @override
  Object serialize(
    Serializers serializers,
    GroupMembershipCommandAllocationModeEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  GroupMembershipCommandAllocationModeEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => GroupMembershipCommandAllocationModeEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$GroupMembershipCommand extends GroupMembershipCommand {
  @override
  final GroupMembershipCommandAllocationModeEnum allocationMode;
  @override
  final String commandId;
  @override
  final int expectedRevision;
  @override
  final int memberCount;
  @override
  final String name;
  @override
  final String reason;
  @override
  final int? seed;
  @override
  final BuiltList<String> teamIds;

  factory _$GroupMembershipCommand([
    void Function(GroupMembershipCommandBuilder)? updates,
  ]) => (GroupMembershipCommandBuilder()..update(updates))._build();

  _$GroupMembershipCommand._({
    required this.allocationMode,
    required this.commandId,
    required this.expectedRevision,
    required this.memberCount,
    required this.name,
    required this.reason,
    this.seed,
    required this.teamIds,
  }) : super._();
  @override
  GroupMembershipCommand rebuild(
    void Function(GroupMembershipCommandBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  GroupMembershipCommandBuilder toBuilder() =>
      GroupMembershipCommandBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GroupMembershipCommand &&
        allocationMode == other.allocationMode &&
        commandId == other.commandId &&
        expectedRevision == other.expectedRevision &&
        memberCount == other.memberCount &&
        name == other.name &&
        reason == other.reason &&
        seed == other.seed &&
        teamIds == other.teamIds;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, allocationMode.hashCode);
    _$hash = $jc(_$hash, commandId.hashCode);
    _$hash = $jc(_$hash, expectedRevision.hashCode);
    _$hash = $jc(_$hash, memberCount.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jc(_$hash, seed.hashCode);
    _$hash = $jc(_$hash, teamIds.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GroupMembershipCommand')
          ..add('allocationMode', allocationMode)
          ..add('commandId', commandId)
          ..add('expectedRevision', expectedRevision)
          ..add('memberCount', memberCount)
          ..add('name', name)
          ..add('reason', reason)
          ..add('seed', seed)
          ..add('teamIds', teamIds))
        .toString();
  }
}

class GroupMembershipCommandBuilder
    implements Builder<GroupMembershipCommand, GroupMembershipCommandBuilder> {
  _$GroupMembershipCommand? _$v;

  GroupMembershipCommandAllocationModeEnum? _allocationMode;
  GroupMembershipCommandAllocationModeEnum? get allocationMode =>
      _$this._allocationMode;
  set allocationMode(
    GroupMembershipCommandAllocationModeEnum? allocationMode,
  ) => _$this._allocationMode = allocationMode;

  String? _commandId;
  String? get commandId => _$this._commandId;
  set commandId(String? commandId) => _$this._commandId = commandId;

  int? _expectedRevision;
  int? get expectedRevision => _$this._expectedRevision;
  set expectedRevision(int? expectedRevision) =>
      _$this._expectedRevision = expectedRevision;

  int? _memberCount;
  int? get memberCount => _$this._memberCount;
  set memberCount(int? memberCount) => _$this._memberCount = memberCount;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _reason;
  String? get reason => _$this._reason;
  set reason(String? reason) => _$this._reason = reason;

  int? _seed;
  int? get seed => _$this._seed;
  set seed(int? seed) => _$this._seed = seed;

  ListBuilder<String>? _teamIds;
  ListBuilder<String> get teamIds => _$this._teamIds ??= ListBuilder<String>();
  set teamIds(ListBuilder<String>? teamIds) => _$this._teamIds = teamIds;

  GroupMembershipCommandBuilder() {
    GroupMembershipCommand._defaults(this);
  }

  GroupMembershipCommandBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _allocationMode = $v.allocationMode;
      _commandId = $v.commandId;
      _expectedRevision = $v.expectedRevision;
      _memberCount = $v.memberCount;
      _name = $v.name;
      _reason = $v.reason;
      _seed = $v.seed;
      _teamIds = $v.teamIds.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GroupMembershipCommand other) {
    _$v = other as _$GroupMembershipCommand;
  }

  @override
  void update(void Function(GroupMembershipCommandBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GroupMembershipCommand build() => _build();

  _$GroupMembershipCommand _build() {
    _$GroupMembershipCommand _$result;
    try {
      _$result =
          _$v ??
          _$GroupMembershipCommand._(
            allocationMode: BuiltValueNullFieldError.checkNotNull(
              allocationMode,
              r'GroupMembershipCommand',
              'allocationMode',
            ),
            commandId: BuiltValueNullFieldError.checkNotNull(
              commandId,
              r'GroupMembershipCommand',
              'commandId',
            ),
            expectedRevision: BuiltValueNullFieldError.checkNotNull(
              expectedRevision,
              r'GroupMembershipCommand',
              'expectedRevision',
            ),
            memberCount: BuiltValueNullFieldError.checkNotNull(
              memberCount,
              r'GroupMembershipCommand',
              'memberCount',
            ),
            name: BuiltValueNullFieldError.checkNotNull(
              name,
              r'GroupMembershipCommand',
              'name',
            ),
            reason: BuiltValueNullFieldError.checkNotNull(
              reason,
              r'GroupMembershipCommand',
              'reason',
            ),
            seed: seed,
            teamIds: teamIds.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'teamIds';
        teamIds.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'GroupMembershipCommand',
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
