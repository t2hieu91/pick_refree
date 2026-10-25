// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lifecycle_command.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const LifecycleCommandLifecycleEnum _$lifecycleCommandLifecycleEnum_DRAFT =
    const LifecycleCommandLifecycleEnum._('DRAFT');
const LifecycleCommandLifecycleEnum _$lifecycleCommandLifecycleEnum_PREPARING =
    const LifecycleCommandLifecycleEnum._('PREPARING');
const LifecycleCommandLifecycleEnum _$lifecycleCommandLifecycleEnum_RUNNING =
    const LifecycleCommandLifecycleEnum._('RUNNING');
const LifecycleCommandLifecycleEnum _$lifecycleCommandLifecycleEnum_COMPLETED =
    const LifecycleCommandLifecycleEnum._('COMPLETED');

LifecycleCommandLifecycleEnum _$lifecycleCommandLifecycleEnumValueOf(
  String name,
) {
  switch (name) {
    case 'DRAFT':
      return _$lifecycleCommandLifecycleEnum_DRAFT;
    case 'PREPARING':
      return _$lifecycleCommandLifecycleEnum_PREPARING;
    case 'RUNNING':
      return _$lifecycleCommandLifecycleEnum_RUNNING;
    case 'COMPLETED':
      return _$lifecycleCommandLifecycleEnum_COMPLETED;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<LifecycleCommandLifecycleEnum>
_$lifecycleCommandLifecycleEnumValues = BuiltSet<LifecycleCommandLifecycleEnum>(
  const <LifecycleCommandLifecycleEnum>[
    _$lifecycleCommandLifecycleEnum_DRAFT,
    _$lifecycleCommandLifecycleEnum_PREPARING,
    _$lifecycleCommandLifecycleEnum_RUNNING,
    _$lifecycleCommandLifecycleEnum_COMPLETED,
  ],
);

Serializer<LifecycleCommandLifecycleEnum>
_$lifecycleCommandLifecycleEnumSerializer =
    _$LifecycleCommandLifecycleEnumSerializer();

class _$LifecycleCommandLifecycleEnumSerializer
    implements PrimitiveSerializer<LifecycleCommandLifecycleEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'DRAFT': 'DRAFT',
    'PREPARING': 'PREPARING',
    'RUNNING': 'RUNNING',
    'COMPLETED': 'COMPLETED',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'DRAFT': 'DRAFT',
    'PREPARING': 'PREPARING',
    'RUNNING': 'RUNNING',
    'COMPLETED': 'COMPLETED',
  };

  @override
  final Iterable<Type> types = const <Type>[LifecycleCommandLifecycleEnum];
  @override
  final String wireName = 'LifecycleCommandLifecycleEnum';

  @override
  Object serialize(
    Serializers serializers,
    LifecycleCommandLifecycleEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  LifecycleCommandLifecycleEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => LifecycleCommandLifecycleEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$LifecycleCommand extends LifecycleCommand {
  @override
  final String commandId;
  @override
  final int expectedRevision;
  @override
  final LifecycleCommandLifecycleEnum lifecycle;
  @override
  final String reason;

  factory _$LifecycleCommand([
    void Function(LifecycleCommandBuilder)? updates,
  ]) => (LifecycleCommandBuilder()..update(updates))._build();

  _$LifecycleCommand._({
    required this.commandId,
    required this.expectedRevision,
    required this.lifecycle,
    required this.reason,
  }) : super._();
  @override
  LifecycleCommand rebuild(void Function(LifecycleCommandBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  LifecycleCommandBuilder toBuilder() =>
      LifecycleCommandBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is LifecycleCommand &&
        commandId == other.commandId &&
        expectedRevision == other.expectedRevision &&
        lifecycle == other.lifecycle &&
        reason == other.reason;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, commandId.hashCode);
    _$hash = $jc(_$hash, expectedRevision.hashCode);
    _$hash = $jc(_$hash, lifecycle.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'LifecycleCommand')
          ..add('commandId', commandId)
          ..add('expectedRevision', expectedRevision)
          ..add('lifecycle', lifecycle)
          ..add('reason', reason))
        .toString();
  }
}

class LifecycleCommandBuilder
    implements Builder<LifecycleCommand, LifecycleCommandBuilder> {
  _$LifecycleCommand? _$v;

  String? _commandId;
  String? get commandId => _$this._commandId;
  set commandId(String? commandId) => _$this._commandId = commandId;

  int? _expectedRevision;
  int? get expectedRevision => _$this._expectedRevision;
  set expectedRevision(int? expectedRevision) =>
      _$this._expectedRevision = expectedRevision;

  LifecycleCommandLifecycleEnum? _lifecycle;
  LifecycleCommandLifecycleEnum? get lifecycle => _$this._lifecycle;
  set lifecycle(LifecycleCommandLifecycleEnum? lifecycle) =>
      _$this._lifecycle = lifecycle;

  String? _reason;
  String? get reason => _$this._reason;
  set reason(String? reason) => _$this._reason = reason;

  LifecycleCommandBuilder() {
    LifecycleCommand._defaults(this);
  }

  LifecycleCommandBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _commandId = $v.commandId;
      _expectedRevision = $v.expectedRevision;
      _lifecycle = $v.lifecycle;
      _reason = $v.reason;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(LifecycleCommand other) {
    _$v = other as _$LifecycleCommand;
  }

  @override
  void update(void Function(LifecycleCommandBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  LifecycleCommand build() => _build();

  _$LifecycleCommand _build() {
    final _$result =
        _$v ??
        _$LifecycleCommand._(
          commandId: BuiltValueNullFieldError.checkNotNull(
            commandId,
            r'LifecycleCommand',
            'commandId',
          ),
          expectedRevision: BuiltValueNullFieldError.checkNotNull(
            expectedRevision,
            r'LifecycleCommand',
            'expectedRevision',
          ),
          lifecycle: BuiltValueNullFieldError.checkNotNull(
            lifecycle,
            r'LifecycleCommand',
            'lifecycle',
          ),
          reason: BuiltValueNullFieldError.checkNotNull(
            reason,
            r'LifecycleCommand',
            'reason',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
