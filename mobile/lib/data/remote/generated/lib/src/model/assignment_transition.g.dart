// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'assignment_transition.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const AssignmentTransitionStatusEnum _$assignmentTransitionStatusEnum_WAITING =
    const AssignmentTransitionStatusEnum._('WAITING');
const AssignmentTransitionStatusEnum _$assignmentTransitionStatusEnum_ACCEPTED =
    const AssignmentTransitionStatusEnum._('ACCEPTED');
const AssignmentTransitionStatusEnum
_$assignmentTransitionStatusEnum_IN_PROGRESS =
    const AssignmentTransitionStatusEnum._('IN_PROGRESS');
const AssignmentTransitionStatusEnum
_$assignmentTransitionStatusEnum_COMPLETED =
    const AssignmentTransitionStatusEnum._('COMPLETED');
const AssignmentTransitionStatusEnum
_$assignmentTransitionStatusEnum_CANCELLED =
    const AssignmentTransitionStatusEnum._('CANCELLED');

AssignmentTransitionStatusEnum _$assignmentTransitionStatusEnumValueOf(
  String name,
) {
  switch (name) {
    case 'WAITING':
      return _$assignmentTransitionStatusEnum_WAITING;
    case 'ACCEPTED':
      return _$assignmentTransitionStatusEnum_ACCEPTED;
    case 'IN_PROGRESS':
      return _$assignmentTransitionStatusEnum_IN_PROGRESS;
    case 'COMPLETED':
      return _$assignmentTransitionStatusEnum_COMPLETED;
    case 'CANCELLED':
      return _$assignmentTransitionStatusEnum_CANCELLED;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<AssignmentTransitionStatusEnum>
_$assignmentTransitionStatusEnumValues =
    BuiltSet<AssignmentTransitionStatusEnum>(
      const <AssignmentTransitionStatusEnum>[
        _$assignmentTransitionStatusEnum_WAITING,
        _$assignmentTransitionStatusEnum_ACCEPTED,
        _$assignmentTransitionStatusEnum_IN_PROGRESS,
        _$assignmentTransitionStatusEnum_COMPLETED,
        _$assignmentTransitionStatusEnum_CANCELLED,
      ],
    );

Serializer<AssignmentTransitionStatusEnum>
_$assignmentTransitionStatusEnumSerializer =
    _$AssignmentTransitionStatusEnumSerializer();

class _$AssignmentTransitionStatusEnumSerializer
    implements PrimitiveSerializer<AssignmentTransitionStatusEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'WAITING': 'WAITING',
    'ACCEPTED': 'ACCEPTED',
    'IN_PROGRESS': 'IN_PROGRESS',
    'COMPLETED': 'COMPLETED',
    'CANCELLED': 'CANCELLED',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'WAITING': 'WAITING',
    'ACCEPTED': 'ACCEPTED',
    'IN_PROGRESS': 'IN_PROGRESS',
    'COMPLETED': 'COMPLETED',
    'CANCELLED': 'CANCELLED',
  };

  @override
  final Iterable<Type> types = const <Type>[AssignmentTransitionStatusEnum];
  @override
  final String wireName = 'AssignmentTransitionStatusEnum';

  @override
  Object serialize(
    Serializers serializers,
    AssignmentTransitionStatusEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  AssignmentTransitionStatusEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => AssignmentTransitionStatusEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$AssignmentTransition extends AssignmentTransition {
  @override
  final String commandId;
  @override
  final int expectedRevision;
  @override
  final String reason;
  @override
  final AssignmentTransitionStatusEnum status;

  factory _$AssignmentTransition([
    void Function(AssignmentTransitionBuilder)? updates,
  ]) => (AssignmentTransitionBuilder()..update(updates))._build();

  _$AssignmentTransition._({
    required this.commandId,
    required this.expectedRevision,
    required this.reason,
    required this.status,
  }) : super._();
  @override
  AssignmentTransition rebuild(
    void Function(AssignmentTransitionBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  AssignmentTransitionBuilder toBuilder() =>
      AssignmentTransitionBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AssignmentTransition &&
        commandId == other.commandId &&
        expectedRevision == other.expectedRevision &&
        reason == other.reason &&
        status == other.status;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, commandId.hashCode);
    _$hash = $jc(_$hash, expectedRevision.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AssignmentTransition')
          ..add('commandId', commandId)
          ..add('expectedRevision', expectedRevision)
          ..add('reason', reason)
          ..add('status', status))
        .toString();
  }
}

class AssignmentTransitionBuilder
    implements Builder<AssignmentTransition, AssignmentTransitionBuilder> {
  _$AssignmentTransition? _$v;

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

  AssignmentTransitionStatusEnum? _status;
  AssignmentTransitionStatusEnum? get status => _$this._status;
  set status(AssignmentTransitionStatusEnum? status) => _$this._status = status;

  AssignmentTransitionBuilder() {
    AssignmentTransition._defaults(this);
  }

  AssignmentTransitionBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _commandId = $v.commandId;
      _expectedRevision = $v.expectedRevision;
      _reason = $v.reason;
      _status = $v.status;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AssignmentTransition other) {
    _$v = other as _$AssignmentTransition;
  }

  @override
  void update(void Function(AssignmentTransitionBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AssignmentTransition build() => _build();

  _$AssignmentTransition _build() {
    final _$result =
        _$v ??
        _$AssignmentTransition._(
          commandId: BuiltValueNullFieldError.checkNotNull(
            commandId,
            r'AssignmentTransition',
            'commandId',
          ),
          expectedRevision: BuiltValueNullFieldError.checkNotNull(
            expectedRevision,
            r'AssignmentTransition',
            'expectedRevision',
          ),
          reason: BuiltValueNullFieldError.checkNotNull(
            reason,
            r'AssignmentTransition',
            'reason',
          ),
          status: BuiltValueNullFieldError.checkNotNull(
            status,
            r'AssignmentTransition',
            'status',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
