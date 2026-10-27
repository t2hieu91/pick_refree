// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'group_create.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const GroupCreateAllocationModeEnum _$groupCreateAllocationModeEnum_MANUAL =
    const GroupCreateAllocationModeEnum._('MANUAL');
const GroupCreateAllocationModeEnum _$groupCreateAllocationModeEnum_RANDOM =
    const GroupCreateAllocationModeEnum._('RANDOM');

GroupCreateAllocationModeEnum _$groupCreateAllocationModeEnumValueOf(
  String name,
) {
  switch (name) {
    case 'MANUAL':
      return _$groupCreateAllocationModeEnum_MANUAL;
    case 'RANDOM':
      return _$groupCreateAllocationModeEnum_RANDOM;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<GroupCreateAllocationModeEnum>
_$groupCreateAllocationModeEnumValues = BuiltSet<GroupCreateAllocationModeEnum>(
  const <GroupCreateAllocationModeEnum>[
    _$groupCreateAllocationModeEnum_MANUAL,
    _$groupCreateAllocationModeEnum_RANDOM,
  ],
);

Serializer<GroupCreateAllocationModeEnum>
_$groupCreateAllocationModeEnumSerializer =
    _$GroupCreateAllocationModeEnumSerializer();

class _$GroupCreateAllocationModeEnumSerializer
    implements PrimitiveSerializer<GroupCreateAllocationModeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'MANUAL': 'MANUAL',
    'RANDOM': 'RANDOM',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'MANUAL': 'MANUAL',
    'RANDOM': 'RANDOM',
  };

  @override
  final Iterable<Type> types = const <Type>[GroupCreateAllocationModeEnum];
  @override
  final String wireName = 'GroupCreateAllocationModeEnum';

  @override
  Object serialize(
    Serializers serializers,
    GroupCreateAllocationModeEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  GroupCreateAllocationModeEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => GroupCreateAllocationModeEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$GroupCreate extends GroupCreate {
  @override
  final GroupCreateAllocationModeEnum allocationMode;
  @override
  final String commandId;
  @override
  final int expectedRevision;
  @override
  final String groupId;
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

  factory _$GroupCreate([void Function(GroupCreateBuilder)? updates]) =>
      (GroupCreateBuilder()..update(updates))._build();

  _$GroupCreate._({
    required this.allocationMode,
    required this.commandId,
    required this.expectedRevision,
    required this.groupId,
    required this.memberCount,
    required this.name,
    required this.reason,
    this.seed,
    required this.teamIds,
  }) : super._();
  @override
  GroupCreate rebuild(void Function(GroupCreateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GroupCreateBuilder toBuilder() => GroupCreateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GroupCreate &&
        allocationMode == other.allocationMode &&
        commandId == other.commandId &&
        expectedRevision == other.expectedRevision &&
        groupId == other.groupId &&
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
    _$hash = $jc(_$hash, groupId.hashCode);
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
    return (newBuiltValueToStringHelper(r'GroupCreate')
          ..add('allocationMode', allocationMode)
          ..add('commandId', commandId)
          ..add('expectedRevision', expectedRevision)
          ..add('groupId', groupId)
          ..add('memberCount', memberCount)
          ..add('name', name)
          ..add('reason', reason)
          ..add('seed', seed)
          ..add('teamIds', teamIds))
        .toString();
  }
}

class GroupCreateBuilder implements Builder<GroupCreate, GroupCreateBuilder> {
  _$GroupCreate? _$v;

  GroupCreateAllocationModeEnum? _allocationMode;
  GroupCreateAllocationModeEnum? get allocationMode => _$this._allocationMode;
  set allocationMode(GroupCreateAllocationModeEnum? allocationMode) =>
      _$this._allocationMode = allocationMode;

  String? _commandId;
  String? get commandId => _$this._commandId;
  set commandId(String? commandId) => _$this._commandId = commandId;

  int? _expectedRevision;
  int? get expectedRevision => _$this._expectedRevision;
  set expectedRevision(int? expectedRevision) =>
      _$this._expectedRevision = expectedRevision;

  String? _groupId;
  String? get groupId => _$this._groupId;
  set groupId(String? groupId) => _$this._groupId = groupId;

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

  GroupCreateBuilder() {
    GroupCreate._defaults(this);
  }

  GroupCreateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _allocationMode = $v.allocationMode;
      _commandId = $v.commandId;
      _expectedRevision = $v.expectedRevision;
      _groupId = $v.groupId;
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
  void replace(GroupCreate other) {
    _$v = other as _$GroupCreate;
  }

  @override
  void update(void Function(GroupCreateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GroupCreate build() => _build();

  _$GroupCreate _build() {
    _$GroupCreate _$result;
    try {
      _$result =
          _$v ??
          _$GroupCreate._(
            allocationMode: BuiltValueNullFieldError.checkNotNull(
              allocationMode,
              r'GroupCreate',
              'allocationMode',
            ),
            commandId: BuiltValueNullFieldError.checkNotNull(
              commandId,
              r'GroupCreate',
              'commandId',
            ),
            expectedRevision: BuiltValueNullFieldError.checkNotNull(
              expectedRevision,
              r'GroupCreate',
              'expectedRevision',
            ),
            groupId: BuiltValueNullFieldError.checkNotNull(
              groupId,
              r'GroupCreate',
              'groupId',
            ),
            memberCount: BuiltValueNullFieldError.checkNotNull(
              memberCount,
              r'GroupCreate',
              'memberCount',
            ),
            name: BuiltValueNullFieldError.checkNotNull(
              name,
              r'GroupCreate',
              'name',
            ),
            reason: BuiltValueNullFieldError.checkNotNull(
              reason,
              r'GroupCreate',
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
          r'GroupCreate',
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
