// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bracket_change_command.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const BracketChangeCommandOperationEnum
_$bracketChangeCommandOperationEnum_ASSIGN =
    const BracketChangeCommandOperationEnum._('ASSIGN');
const BracketChangeCommandOperationEnum
_$bracketChangeCommandOperationEnum_SWAP =
    const BracketChangeCommandOperationEnum._('SWAP');
const BracketChangeCommandOperationEnum
_$bracketChangeCommandOperationEnum_REMOVE =
    const BracketChangeCommandOperationEnum._('REMOVE');
const BracketChangeCommandOperationEnum
_$bracketChangeCommandOperationEnum_REBASE =
    const BracketChangeCommandOperationEnum._('REBASE');
const BracketChangeCommandOperationEnum
_$bracketChangeCommandOperationEnum_LOCK =
    const BracketChangeCommandOperationEnum._('LOCK');
const BracketChangeCommandOperationEnum
_$bracketChangeCommandOperationEnum_UNLOCK =
    const BracketChangeCommandOperationEnum._('UNLOCK');

BracketChangeCommandOperationEnum _$bracketChangeCommandOperationEnumValueOf(
  String name,
) {
  switch (name) {
    case 'ASSIGN':
      return _$bracketChangeCommandOperationEnum_ASSIGN;
    case 'SWAP':
      return _$bracketChangeCommandOperationEnum_SWAP;
    case 'REMOVE':
      return _$bracketChangeCommandOperationEnum_REMOVE;
    case 'REBASE':
      return _$bracketChangeCommandOperationEnum_REBASE;
    case 'LOCK':
      return _$bracketChangeCommandOperationEnum_LOCK;
    case 'UNLOCK':
      return _$bracketChangeCommandOperationEnum_UNLOCK;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<BracketChangeCommandOperationEnum>
_$bracketChangeCommandOperationEnumValues =
    BuiltSet<BracketChangeCommandOperationEnum>(
      const <BracketChangeCommandOperationEnum>[
        _$bracketChangeCommandOperationEnum_ASSIGN,
        _$bracketChangeCommandOperationEnum_SWAP,
        _$bracketChangeCommandOperationEnum_REMOVE,
        _$bracketChangeCommandOperationEnum_REBASE,
        _$bracketChangeCommandOperationEnum_LOCK,
        _$bracketChangeCommandOperationEnum_UNLOCK,
      ],
    );

Serializer<BracketChangeCommandOperationEnum>
_$bracketChangeCommandOperationEnumSerializer =
    _$BracketChangeCommandOperationEnumSerializer();

class _$BracketChangeCommandOperationEnumSerializer
    implements PrimitiveSerializer<BracketChangeCommandOperationEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'ASSIGN': 'ASSIGN',
    'SWAP': 'SWAP',
    'REMOVE': 'REMOVE',
    'REBASE': 'REBASE',
    'LOCK': 'LOCK',
    'UNLOCK': 'UNLOCK',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'ASSIGN': 'ASSIGN',
    'SWAP': 'SWAP',
    'REMOVE': 'REMOVE',
    'REBASE': 'REBASE',
    'LOCK': 'LOCK',
    'UNLOCK': 'UNLOCK',
  };

  @override
  final Iterable<Type> types = const <Type>[BracketChangeCommandOperationEnum];
  @override
  final String wireName = 'BracketChangeCommandOperationEnum';

  @override
  Object serialize(
    Serializers serializers,
    BracketChangeCommandOperationEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  BracketChangeCommandOperationEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => BracketChangeCommandOperationEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$BracketChangeCommand extends BracketChangeCommand {
  @override
  final String commandId;
  @override
  final int expectedRevision;
  @override
  final String? matchId;
  @override
  final BracketChangeCommandOperationEnum operation;
  @override
  final String? otherSlotId;
  @override
  final String reason;
  @override
  final String? slotId;
  @override
  final String? teamId;

  factory _$BracketChangeCommand([
    void Function(BracketChangeCommandBuilder)? updates,
  ]) => (BracketChangeCommandBuilder()..update(updates))._build();

  _$BracketChangeCommand._({
    required this.commandId,
    required this.expectedRevision,
    this.matchId,
    required this.operation,
    this.otherSlotId,
    required this.reason,
    this.slotId,
    this.teamId,
  }) : super._();
  @override
  BracketChangeCommand rebuild(
    void Function(BracketChangeCommandBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  BracketChangeCommandBuilder toBuilder() =>
      BracketChangeCommandBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BracketChangeCommand &&
        commandId == other.commandId &&
        expectedRevision == other.expectedRevision &&
        matchId == other.matchId &&
        operation == other.operation &&
        otherSlotId == other.otherSlotId &&
        reason == other.reason &&
        slotId == other.slotId &&
        teamId == other.teamId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, commandId.hashCode);
    _$hash = $jc(_$hash, expectedRevision.hashCode);
    _$hash = $jc(_$hash, matchId.hashCode);
    _$hash = $jc(_$hash, operation.hashCode);
    _$hash = $jc(_$hash, otherSlotId.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jc(_$hash, slotId.hashCode);
    _$hash = $jc(_$hash, teamId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BracketChangeCommand')
          ..add('commandId', commandId)
          ..add('expectedRevision', expectedRevision)
          ..add('matchId', matchId)
          ..add('operation', operation)
          ..add('otherSlotId', otherSlotId)
          ..add('reason', reason)
          ..add('slotId', slotId)
          ..add('teamId', teamId))
        .toString();
  }
}

class BracketChangeCommandBuilder
    implements Builder<BracketChangeCommand, BracketChangeCommandBuilder> {
  _$BracketChangeCommand? _$v;

  String? _commandId;
  String? get commandId => _$this._commandId;
  set commandId(String? commandId) => _$this._commandId = commandId;

  int? _expectedRevision;
  int? get expectedRevision => _$this._expectedRevision;
  set expectedRevision(int? expectedRevision) =>
      _$this._expectedRevision = expectedRevision;

  String? _matchId;
  String? get matchId => _$this._matchId;
  set matchId(String? matchId) => _$this._matchId = matchId;

  BracketChangeCommandOperationEnum? _operation;
  BracketChangeCommandOperationEnum? get operation => _$this._operation;
  set operation(BracketChangeCommandOperationEnum? operation) =>
      _$this._operation = operation;

  String? _otherSlotId;
  String? get otherSlotId => _$this._otherSlotId;
  set otherSlotId(String? otherSlotId) => _$this._otherSlotId = otherSlotId;

  String? _reason;
  String? get reason => _$this._reason;
  set reason(String? reason) => _$this._reason = reason;

  String? _slotId;
  String? get slotId => _$this._slotId;
  set slotId(String? slotId) => _$this._slotId = slotId;

  String? _teamId;
  String? get teamId => _$this._teamId;
  set teamId(String? teamId) => _$this._teamId = teamId;

  BracketChangeCommandBuilder() {
    BracketChangeCommand._defaults(this);
  }

  BracketChangeCommandBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _commandId = $v.commandId;
      _expectedRevision = $v.expectedRevision;
      _matchId = $v.matchId;
      _operation = $v.operation;
      _otherSlotId = $v.otherSlotId;
      _reason = $v.reason;
      _slotId = $v.slotId;
      _teamId = $v.teamId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BracketChangeCommand other) {
    _$v = other as _$BracketChangeCommand;
  }

  @override
  void update(void Function(BracketChangeCommandBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BracketChangeCommand build() => _build();

  _$BracketChangeCommand _build() {
    final _$result =
        _$v ??
        _$BracketChangeCommand._(
          commandId: BuiltValueNullFieldError.checkNotNull(
            commandId,
            r'BracketChangeCommand',
            'commandId',
          ),
          expectedRevision: BuiltValueNullFieldError.checkNotNull(
            expectedRevision,
            r'BracketChangeCommand',
            'expectedRevision',
          ),
          matchId: matchId,
          operation: BuiltValueNullFieldError.checkNotNull(
            operation,
            r'BracketChangeCommand',
            'operation',
          ),
          otherSlotId: otherSlotId,
          reason: BuiltValueNullFieldError.checkNotNull(
            reason,
            r'BracketChangeCommand',
            'reason',
          ),
          slotId: slotId,
          teamId: teamId,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
