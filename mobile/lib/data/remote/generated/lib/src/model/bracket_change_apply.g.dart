// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bracket_change_apply.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const BracketChangeApplyOperationEnum _$bracketChangeApplyOperationEnum_ASSIGN =
    const BracketChangeApplyOperationEnum._('ASSIGN');
const BracketChangeApplyOperationEnum _$bracketChangeApplyOperationEnum_SWAP =
    const BracketChangeApplyOperationEnum._('SWAP');
const BracketChangeApplyOperationEnum _$bracketChangeApplyOperationEnum_REMOVE =
    const BracketChangeApplyOperationEnum._('REMOVE');
const BracketChangeApplyOperationEnum _$bracketChangeApplyOperationEnum_REBASE =
    const BracketChangeApplyOperationEnum._('REBASE');
const BracketChangeApplyOperationEnum _$bracketChangeApplyOperationEnum_LOCK =
    const BracketChangeApplyOperationEnum._('LOCK');
const BracketChangeApplyOperationEnum _$bracketChangeApplyOperationEnum_UNLOCK =
    const BracketChangeApplyOperationEnum._('UNLOCK');

BracketChangeApplyOperationEnum _$bracketChangeApplyOperationEnumValueOf(
  String name,
) {
  switch (name) {
    case 'ASSIGN':
      return _$bracketChangeApplyOperationEnum_ASSIGN;
    case 'SWAP':
      return _$bracketChangeApplyOperationEnum_SWAP;
    case 'REMOVE':
      return _$bracketChangeApplyOperationEnum_REMOVE;
    case 'REBASE':
      return _$bracketChangeApplyOperationEnum_REBASE;
    case 'LOCK':
      return _$bracketChangeApplyOperationEnum_LOCK;
    case 'UNLOCK':
      return _$bracketChangeApplyOperationEnum_UNLOCK;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<BracketChangeApplyOperationEnum>
_$bracketChangeApplyOperationEnumValues =
    BuiltSet<BracketChangeApplyOperationEnum>(
      const <BracketChangeApplyOperationEnum>[
        _$bracketChangeApplyOperationEnum_ASSIGN,
        _$bracketChangeApplyOperationEnum_SWAP,
        _$bracketChangeApplyOperationEnum_REMOVE,
        _$bracketChangeApplyOperationEnum_REBASE,
        _$bracketChangeApplyOperationEnum_LOCK,
        _$bracketChangeApplyOperationEnum_UNLOCK,
      ],
    );

Serializer<BracketChangeApplyOperationEnum>
_$bracketChangeApplyOperationEnumSerializer =
    _$BracketChangeApplyOperationEnumSerializer();

class _$BracketChangeApplyOperationEnumSerializer
    implements PrimitiveSerializer<BracketChangeApplyOperationEnum> {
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
  final Iterable<Type> types = const <Type>[BracketChangeApplyOperationEnum];
  @override
  final String wireName = 'BracketChangeApplyOperationEnum';

  @override
  Object serialize(
    Serializers serializers,
    BracketChangeApplyOperationEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  BracketChangeApplyOperationEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => BracketChangeApplyOperationEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$BracketChangeApply extends BracketChangeApply {
  @override
  final String commandId;
  @override
  final int expectedRevision;
  @override
  final String impactFingerprint;
  @override
  final String? matchId;
  @override
  final BracketChangeApplyOperationEnum operation;
  @override
  final String? otherSlotId;
  @override
  final String reason;
  @override
  final String? slotId;
  @override
  final String? teamId;

  factory _$BracketChangeApply([
    void Function(BracketChangeApplyBuilder)? updates,
  ]) => (BracketChangeApplyBuilder()..update(updates))._build();

  _$BracketChangeApply._({
    required this.commandId,
    required this.expectedRevision,
    required this.impactFingerprint,
    this.matchId,
    required this.operation,
    this.otherSlotId,
    required this.reason,
    this.slotId,
    this.teamId,
  }) : super._();
  @override
  BracketChangeApply rebuild(
    void Function(BracketChangeApplyBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  BracketChangeApplyBuilder toBuilder() =>
      BracketChangeApplyBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BracketChangeApply &&
        commandId == other.commandId &&
        expectedRevision == other.expectedRevision &&
        impactFingerprint == other.impactFingerprint &&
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
    _$hash = $jc(_$hash, impactFingerprint.hashCode);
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
    return (newBuiltValueToStringHelper(r'BracketChangeApply')
          ..add('commandId', commandId)
          ..add('expectedRevision', expectedRevision)
          ..add('impactFingerprint', impactFingerprint)
          ..add('matchId', matchId)
          ..add('operation', operation)
          ..add('otherSlotId', otherSlotId)
          ..add('reason', reason)
          ..add('slotId', slotId)
          ..add('teamId', teamId))
        .toString();
  }
}

class BracketChangeApplyBuilder
    implements Builder<BracketChangeApply, BracketChangeApplyBuilder> {
  _$BracketChangeApply? _$v;

  String? _commandId;
  String? get commandId => _$this._commandId;
  set commandId(String? commandId) => _$this._commandId = commandId;

  int? _expectedRevision;
  int? get expectedRevision => _$this._expectedRevision;
  set expectedRevision(int? expectedRevision) =>
      _$this._expectedRevision = expectedRevision;

  String? _impactFingerprint;
  String? get impactFingerprint => _$this._impactFingerprint;
  set impactFingerprint(String? impactFingerprint) =>
      _$this._impactFingerprint = impactFingerprint;

  String? _matchId;
  String? get matchId => _$this._matchId;
  set matchId(String? matchId) => _$this._matchId = matchId;

  BracketChangeApplyOperationEnum? _operation;
  BracketChangeApplyOperationEnum? get operation => _$this._operation;
  set operation(BracketChangeApplyOperationEnum? operation) =>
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

  BracketChangeApplyBuilder() {
    BracketChangeApply._defaults(this);
  }

  BracketChangeApplyBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _commandId = $v.commandId;
      _expectedRevision = $v.expectedRevision;
      _impactFingerprint = $v.impactFingerprint;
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
  void replace(BracketChangeApply other) {
    _$v = other as _$BracketChangeApply;
  }

  @override
  void update(void Function(BracketChangeApplyBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BracketChangeApply build() => _build();

  _$BracketChangeApply _build() {
    final _$result =
        _$v ??
        _$BracketChangeApply._(
          commandId: BuiltValueNullFieldError.checkNotNull(
            commandId,
            r'BracketChangeApply',
            'commandId',
          ),
          expectedRevision: BuiltValueNullFieldError.checkNotNull(
            expectedRevision,
            r'BracketChangeApply',
            'expectedRevision',
          ),
          impactFingerprint: BuiltValueNullFieldError.checkNotNull(
            impactFingerprint,
            r'BracketChangeApply',
            'impactFingerprint',
          ),
          matchId: matchId,
          operation: BuiltValueNullFieldError.checkNotNull(
            operation,
            r'BracketChangeApply',
            'operation',
          ),
          otherSlotId: otherSlotId,
          reason: BuiltValueNullFieldError.checkNotNull(
            reason,
            r'BracketChangeApply',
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
