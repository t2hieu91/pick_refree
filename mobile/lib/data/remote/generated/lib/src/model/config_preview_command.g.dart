// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'config_preview_command.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const ConfigPreviewCommandRuleProfileIdEnum
_$configPreviewCommandRuleProfileIdEnum_SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP =
    const ConfigPreviewCommandRuleProfileIdEnum._(
      'SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP',
    );
const ConfigPreviewCommandRuleProfileIdEnum
_$configPreviewCommandRuleProfileIdEnum_SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP =
    const ConfigPreviewCommandRuleProfileIdEnum._(
      'SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP',
    );
const ConfigPreviewCommandRuleProfileIdEnum
_$configPreviewCommandRuleProfileIdEnum_SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP =
    const ConfigPreviewCommandRuleProfileIdEnum._(
      'SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP',
    );

ConfigPreviewCommandRuleProfileIdEnum
_$configPreviewCommandRuleProfileIdEnumValueOf(String name) {
  switch (name) {
    case 'SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP':
      return _$configPreviewCommandRuleProfileIdEnum_SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP;
    case 'SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP':
      return _$configPreviewCommandRuleProfileIdEnum_SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP;
    case 'SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP':
      return _$configPreviewCommandRuleProfileIdEnum_SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ConfigPreviewCommandRuleProfileIdEnum>
_$configPreviewCommandRuleProfileIdEnumValues =
    BuiltSet<ConfigPreviewCommandRuleProfileIdEnum>(const <
      ConfigPreviewCommandRuleProfileIdEnum
    >[
      _$configPreviewCommandRuleProfileIdEnum_SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP,
      _$configPreviewCommandRuleProfileIdEnum_SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP,
      _$configPreviewCommandRuleProfileIdEnum_SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP,
    ]);

Serializer<ConfigPreviewCommandRuleProfileIdEnum>
_$configPreviewCommandRuleProfileIdEnumSerializer =
    _$ConfigPreviewCommandRuleProfileIdEnumSerializer();

class _$ConfigPreviewCommandRuleProfileIdEnumSerializer
    implements PrimitiveSerializer<ConfigPreviewCommandRuleProfileIdEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP':
        'SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP',
    'SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP':
        'SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP',
    'SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP':
        'SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP':
        'SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP',
    'SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP':
        'SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP',
    'SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP':
        'SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP',
  };

  @override
  final Iterable<Type> types = const <Type>[
    ConfigPreviewCommandRuleProfileIdEnum,
  ];
  @override
  final String wireName = 'ConfigPreviewCommandRuleProfileIdEnum';

  @override
  Object serialize(
    Serializers serializers,
    ConfigPreviewCommandRuleProfileIdEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  ConfigPreviewCommandRuleProfileIdEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => ConfigPreviewCommandRuleProfileIdEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$ConfigPreviewCommand extends ConfigPreviewCommand {
  @override
  final String commandId;
  @override
  final int expectedRevision;
  @override
  final String reason;
  @override
  final ConfigPreviewCommandRuleProfileIdEnum? ruleProfileId;

  factory _$ConfigPreviewCommand([
    void Function(ConfigPreviewCommandBuilder)? updates,
  ]) => (ConfigPreviewCommandBuilder()..update(updates))._build();

  _$ConfigPreviewCommand._({
    required this.commandId,
    required this.expectedRevision,
    required this.reason,
    this.ruleProfileId,
  }) : super._();
  @override
  ConfigPreviewCommand rebuild(
    void Function(ConfigPreviewCommandBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ConfigPreviewCommandBuilder toBuilder() =>
      ConfigPreviewCommandBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ConfigPreviewCommand &&
        commandId == other.commandId &&
        expectedRevision == other.expectedRevision &&
        reason == other.reason &&
        ruleProfileId == other.ruleProfileId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, commandId.hashCode);
    _$hash = $jc(_$hash, expectedRevision.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jc(_$hash, ruleProfileId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ConfigPreviewCommand')
          ..add('commandId', commandId)
          ..add('expectedRevision', expectedRevision)
          ..add('reason', reason)
          ..add('ruleProfileId', ruleProfileId))
        .toString();
  }
}

class ConfigPreviewCommandBuilder
    implements Builder<ConfigPreviewCommand, ConfigPreviewCommandBuilder> {
  _$ConfigPreviewCommand? _$v;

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

  ConfigPreviewCommandRuleProfileIdEnum? _ruleProfileId;
  ConfigPreviewCommandRuleProfileIdEnum? get ruleProfileId =>
      _$this._ruleProfileId;
  set ruleProfileId(ConfigPreviewCommandRuleProfileIdEnum? ruleProfileId) =>
      _$this._ruleProfileId = ruleProfileId;

  ConfigPreviewCommandBuilder() {
    ConfigPreviewCommand._defaults(this);
  }

  ConfigPreviewCommandBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _commandId = $v.commandId;
      _expectedRevision = $v.expectedRevision;
      _reason = $v.reason;
      _ruleProfileId = $v.ruleProfileId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ConfigPreviewCommand other) {
    _$v = other as _$ConfigPreviewCommand;
  }

  @override
  void update(void Function(ConfigPreviewCommandBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ConfigPreviewCommand build() => _build();

  _$ConfigPreviewCommand _build() {
    final _$result =
        _$v ??
        _$ConfigPreviewCommand._(
          commandId: BuiltValueNullFieldError.checkNotNull(
            commandId,
            r'ConfigPreviewCommand',
            'commandId',
          ),
          expectedRevision: BuiltValueNullFieldError.checkNotNull(
            expectedRevision,
            r'ConfigPreviewCommand',
            'expectedRevision',
          ),
          reason: BuiltValueNullFieldError.checkNotNull(
            reason,
            r'ConfigPreviewCommand',
            'reason',
          ),
          ruleProfileId: ruleProfileId,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
