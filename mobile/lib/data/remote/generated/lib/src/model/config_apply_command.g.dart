// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'config_apply_command.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const ConfigApplyCommandRuleProfileIdEnum
_$configApplyCommandRuleProfileIdEnum_SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP =
    const ConfigApplyCommandRuleProfileIdEnum._(
      'SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP',
    );
const ConfigApplyCommandRuleProfileIdEnum
_$configApplyCommandRuleProfileIdEnum_SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP =
    const ConfigApplyCommandRuleProfileIdEnum._(
      'SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP',
    );
const ConfigApplyCommandRuleProfileIdEnum
_$configApplyCommandRuleProfileIdEnum_SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP =
    const ConfigApplyCommandRuleProfileIdEnum._(
      'SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP',
    );

ConfigApplyCommandRuleProfileIdEnum
_$configApplyCommandRuleProfileIdEnumValueOf(String name) {
  switch (name) {
    case 'SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP':
      return _$configApplyCommandRuleProfileIdEnum_SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP;
    case 'SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP':
      return _$configApplyCommandRuleProfileIdEnum_SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP;
    case 'SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP':
      return _$configApplyCommandRuleProfileIdEnum_SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ConfigApplyCommandRuleProfileIdEnum>
_$configApplyCommandRuleProfileIdEnumValues =
    BuiltSet<ConfigApplyCommandRuleProfileIdEnum>(const <
      ConfigApplyCommandRuleProfileIdEnum
    >[
      _$configApplyCommandRuleProfileIdEnum_SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP,
      _$configApplyCommandRuleProfileIdEnum_SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP,
      _$configApplyCommandRuleProfileIdEnum_SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP,
    ]);

Serializer<ConfigApplyCommandRuleProfileIdEnum>
_$configApplyCommandRuleProfileIdEnumSerializer =
    _$ConfigApplyCommandRuleProfileIdEnumSerializer();

class _$ConfigApplyCommandRuleProfileIdEnumSerializer
    implements PrimitiveSerializer<ConfigApplyCommandRuleProfileIdEnum> {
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
    ConfigApplyCommandRuleProfileIdEnum,
  ];
  @override
  final String wireName = 'ConfigApplyCommandRuleProfileIdEnum';

  @override
  Object serialize(
    Serializers serializers,
    ConfigApplyCommandRuleProfileIdEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  ConfigApplyCommandRuleProfileIdEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => ConfigApplyCommandRuleProfileIdEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$ConfigApplyCommand extends ConfigApplyCommand {
  @override
  final String commandId;
  @override
  final int expectedRevision;
  @override
  final String previewId;
  @override
  final String reason;
  @override
  final ConfigApplyCommandRuleProfileIdEnum? ruleProfileId;

  factory _$ConfigApplyCommand([
    void Function(ConfigApplyCommandBuilder)? updates,
  ]) => (ConfigApplyCommandBuilder()..update(updates))._build();

  _$ConfigApplyCommand._({
    required this.commandId,
    required this.expectedRevision,
    required this.previewId,
    required this.reason,
    this.ruleProfileId,
  }) : super._();
  @override
  ConfigApplyCommand rebuild(
    void Function(ConfigApplyCommandBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ConfigApplyCommandBuilder toBuilder() =>
      ConfigApplyCommandBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ConfigApplyCommand &&
        commandId == other.commandId &&
        expectedRevision == other.expectedRevision &&
        previewId == other.previewId &&
        reason == other.reason &&
        ruleProfileId == other.ruleProfileId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, commandId.hashCode);
    _$hash = $jc(_$hash, expectedRevision.hashCode);
    _$hash = $jc(_$hash, previewId.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jc(_$hash, ruleProfileId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ConfigApplyCommand')
          ..add('commandId', commandId)
          ..add('expectedRevision', expectedRevision)
          ..add('previewId', previewId)
          ..add('reason', reason)
          ..add('ruleProfileId', ruleProfileId))
        .toString();
  }
}

class ConfigApplyCommandBuilder
    implements Builder<ConfigApplyCommand, ConfigApplyCommandBuilder> {
  _$ConfigApplyCommand? _$v;

  String? _commandId;
  String? get commandId => _$this._commandId;
  set commandId(String? commandId) => _$this._commandId = commandId;

  int? _expectedRevision;
  int? get expectedRevision => _$this._expectedRevision;
  set expectedRevision(int? expectedRevision) =>
      _$this._expectedRevision = expectedRevision;

  String? _previewId;
  String? get previewId => _$this._previewId;
  set previewId(String? previewId) => _$this._previewId = previewId;

  String? _reason;
  String? get reason => _$this._reason;
  set reason(String? reason) => _$this._reason = reason;

  ConfigApplyCommandRuleProfileIdEnum? _ruleProfileId;
  ConfigApplyCommandRuleProfileIdEnum? get ruleProfileId =>
      _$this._ruleProfileId;
  set ruleProfileId(ConfigApplyCommandRuleProfileIdEnum? ruleProfileId) =>
      _$this._ruleProfileId = ruleProfileId;

  ConfigApplyCommandBuilder() {
    ConfigApplyCommand._defaults(this);
  }

  ConfigApplyCommandBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _commandId = $v.commandId;
      _expectedRevision = $v.expectedRevision;
      _previewId = $v.previewId;
      _reason = $v.reason;
      _ruleProfileId = $v.ruleProfileId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ConfigApplyCommand other) {
    _$v = other as _$ConfigApplyCommand;
  }

  @override
  void update(void Function(ConfigApplyCommandBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ConfigApplyCommand build() => _build();

  _$ConfigApplyCommand _build() {
    final _$result =
        _$v ??
        _$ConfigApplyCommand._(
          commandId: BuiltValueNullFieldError.checkNotNull(
            commandId,
            r'ConfigApplyCommand',
            'commandId',
          ),
          expectedRevision: BuiltValueNullFieldError.checkNotNull(
            expectedRevision,
            r'ConfigApplyCommand',
            'expectedRevision',
          ),
          previewId: BuiltValueNullFieldError.checkNotNull(
            previewId,
            r'ConfigApplyCommand',
            'previewId',
          ),
          reason: BuiltValueNullFieldError.checkNotNull(
            reason,
            r'ConfigApplyCommand',
            'reason',
          ),
          ruleProfileId: ruleProfileId,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
