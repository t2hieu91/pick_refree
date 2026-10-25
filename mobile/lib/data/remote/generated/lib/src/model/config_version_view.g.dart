// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'config_version_view.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const ConfigVersionViewRuleProfileIdEnum
_$configVersionViewRuleProfileIdEnum_SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP =
    const ConfigVersionViewRuleProfileIdEnum._(
      'SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP',
    );
const ConfigVersionViewRuleProfileIdEnum
_$configVersionViewRuleProfileIdEnum_SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP =
    const ConfigVersionViewRuleProfileIdEnum._(
      'SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP',
    );
const ConfigVersionViewRuleProfileIdEnum
_$configVersionViewRuleProfileIdEnum_SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP =
    const ConfigVersionViewRuleProfileIdEnum._(
      'SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP',
    );

ConfigVersionViewRuleProfileIdEnum _$configVersionViewRuleProfileIdEnumValueOf(
  String name,
) {
  switch (name) {
    case 'SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP':
      return _$configVersionViewRuleProfileIdEnum_SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP;
    case 'SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP':
      return _$configVersionViewRuleProfileIdEnum_SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP;
    case 'SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP':
      return _$configVersionViewRuleProfileIdEnum_SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ConfigVersionViewRuleProfileIdEnum>
_$configVersionViewRuleProfileIdEnumValues =
    BuiltSet<ConfigVersionViewRuleProfileIdEnum>(const <
      ConfigVersionViewRuleProfileIdEnum
    >[
      _$configVersionViewRuleProfileIdEnum_SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP,
      _$configVersionViewRuleProfileIdEnum_SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP,
      _$configVersionViewRuleProfileIdEnum_SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP,
    ]);

const ConfigVersionViewSource_Enum _$configVersionViewSourceEnum_MIGRATION =
    const ConfigVersionViewSource_Enum._('MIGRATION');
const ConfigVersionViewSource_Enum _$configVersionViewSourceEnum_COMMAND =
    const ConfigVersionViewSource_Enum._('COMMAND');

ConfigVersionViewSource_Enum _$configVersionViewSourceEnumValueOf(String name) {
  switch (name) {
    case 'MIGRATION':
      return _$configVersionViewSourceEnum_MIGRATION;
    case 'COMMAND':
      return _$configVersionViewSourceEnum_COMMAND;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ConfigVersionViewSource_Enum>
_$configVersionViewSourceEnumValues = BuiltSet<ConfigVersionViewSource_Enum>(
  const <ConfigVersionViewSource_Enum>[
    _$configVersionViewSourceEnum_MIGRATION,
    _$configVersionViewSourceEnum_COMMAND,
  ],
);

Serializer<ConfigVersionViewRuleProfileIdEnum>
_$configVersionViewRuleProfileIdEnumSerializer =
    _$ConfigVersionViewRuleProfileIdEnumSerializer();
Serializer<ConfigVersionViewSource_Enum>
_$configVersionViewSourceEnumSerializer =
    _$ConfigVersionViewSource_EnumSerializer();

class _$ConfigVersionViewRuleProfileIdEnumSerializer
    implements PrimitiveSerializer<ConfigVersionViewRuleProfileIdEnum> {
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
  final Iterable<Type> types = const <Type>[ConfigVersionViewRuleProfileIdEnum];
  @override
  final String wireName = 'ConfigVersionViewRuleProfileIdEnum';

  @override
  Object serialize(
    Serializers serializers,
    ConfigVersionViewRuleProfileIdEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  ConfigVersionViewRuleProfileIdEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => ConfigVersionViewRuleProfileIdEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$ConfigVersionViewSource_EnumSerializer
    implements PrimitiveSerializer<ConfigVersionViewSource_Enum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'MIGRATION': 'MIGRATION',
    'COMMAND': 'COMMAND',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'MIGRATION': 'MIGRATION',
    'COMMAND': 'COMMAND',
  };

  @override
  final Iterable<Type> types = const <Type>[ConfigVersionViewSource_Enum];
  @override
  final String wireName = 'ConfigVersionViewSource_Enum';

  @override
  Object serialize(
    Serializers serializers,
    ConfigVersionViewSource_Enum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  ConfigVersionViewSource_Enum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => ConfigVersionViewSource_Enum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$ConfigVersionView extends ConfigVersionView {
  @override
  final String? actorId;
  @override
  final String divisionId;
  @override
  final String id;
  @override
  final String reason;
  @override
  final DateTime recordedAt;
  @override
  final ConfigVersionViewRuleProfileIdEnum? ruleProfileId;
  @override
  final String? rulesetVersion;
  @override
  final ConfigVersionViewSource_Enum source_;
  @override
  final String tournamentId;
  @override
  final int version;

  factory _$ConfigVersionView([
    void Function(ConfigVersionViewBuilder)? updates,
  ]) => (ConfigVersionViewBuilder()..update(updates))._build();

  _$ConfigVersionView._({
    this.actorId,
    required this.divisionId,
    required this.id,
    required this.reason,
    required this.recordedAt,
    this.ruleProfileId,
    this.rulesetVersion,
    required this.source_,
    required this.tournamentId,
    required this.version,
  }) : super._();
  @override
  ConfigVersionView rebuild(void Function(ConfigVersionViewBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ConfigVersionViewBuilder toBuilder() =>
      ConfigVersionViewBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ConfigVersionView &&
        actorId == other.actorId &&
        divisionId == other.divisionId &&
        id == other.id &&
        reason == other.reason &&
        recordedAt == other.recordedAt &&
        ruleProfileId == other.ruleProfileId &&
        rulesetVersion == other.rulesetVersion &&
        source_ == other.source_ &&
        tournamentId == other.tournamentId &&
        version == other.version;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, actorId.hashCode);
    _$hash = $jc(_$hash, divisionId.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jc(_$hash, recordedAt.hashCode);
    _$hash = $jc(_$hash, ruleProfileId.hashCode);
    _$hash = $jc(_$hash, rulesetVersion.hashCode);
    _$hash = $jc(_$hash, source_.hashCode);
    _$hash = $jc(_$hash, tournamentId.hashCode);
    _$hash = $jc(_$hash, version.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ConfigVersionView')
          ..add('actorId', actorId)
          ..add('divisionId', divisionId)
          ..add('id', id)
          ..add('reason', reason)
          ..add('recordedAt', recordedAt)
          ..add('ruleProfileId', ruleProfileId)
          ..add('rulesetVersion', rulesetVersion)
          ..add('source_', source_)
          ..add('tournamentId', tournamentId)
          ..add('version', version))
        .toString();
  }
}

class ConfigVersionViewBuilder
    implements Builder<ConfigVersionView, ConfigVersionViewBuilder> {
  _$ConfigVersionView? _$v;

  String? _actorId;
  String? get actorId => _$this._actorId;
  set actorId(String? actorId) => _$this._actorId = actorId;

  String? _divisionId;
  String? get divisionId => _$this._divisionId;
  set divisionId(String? divisionId) => _$this._divisionId = divisionId;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _reason;
  String? get reason => _$this._reason;
  set reason(String? reason) => _$this._reason = reason;

  DateTime? _recordedAt;
  DateTime? get recordedAt => _$this._recordedAt;
  set recordedAt(DateTime? recordedAt) => _$this._recordedAt = recordedAt;

  ConfigVersionViewRuleProfileIdEnum? _ruleProfileId;
  ConfigVersionViewRuleProfileIdEnum? get ruleProfileId =>
      _$this._ruleProfileId;
  set ruleProfileId(ConfigVersionViewRuleProfileIdEnum? ruleProfileId) =>
      _$this._ruleProfileId = ruleProfileId;

  String? _rulesetVersion;
  String? get rulesetVersion => _$this._rulesetVersion;
  set rulesetVersion(String? rulesetVersion) =>
      _$this._rulesetVersion = rulesetVersion;

  ConfigVersionViewSource_Enum? _source_;
  ConfigVersionViewSource_Enum? get source_ => _$this._source_;
  set source_(ConfigVersionViewSource_Enum? source_) =>
      _$this._source_ = source_;

  String? _tournamentId;
  String? get tournamentId => _$this._tournamentId;
  set tournamentId(String? tournamentId) => _$this._tournamentId = tournamentId;

  int? _version;
  int? get version => _$this._version;
  set version(int? version) => _$this._version = version;

  ConfigVersionViewBuilder() {
    ConfigVersionView._defaults(this);
  }

  ConfigVersionViewBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _actorId = $v.actorId;
      _divisionId = $v.divisionId;
      _id = $v.id;
      _reason = $v.reason;
      _recordedAt = $v.recordedAt;
      _ruleProfileId = $v.ruleProfileId;
      _rulesetVersion = $v.rulesetVersion;
      _source_ = $v.source_;
      _tournamentId = $v.tournamentId;
      _version = $v.version;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ConfigVersionView other) {
    _$v = other as _$ConfigVersionView;
  }

  @override
  void update(void Function(ConfigVersionViewBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ConfigVersionView build() => _build();

  _$ConfigVersionView _build() {
    final _$result =
        _$v ??
        _$ConfigVersionView._(
          actorId: actorId,
          divisionId: BuiltValueNullFieldError.checkNotNull(
            divisionId,
            r'ConfigVersionView',
            'divisionId',
          ),
          id: BuiltValueNullFieldError.checkNotNull(
            id,
            r'ConfigVersionView',
            'id',
          ),
          reason: BuiltValueNullFieldError.checkNotNull(
            reason,
            r'ConfigVersionView',
            'reason',
          ),
          recordedAt: BuiltValueNullFieldError.checkNotNull(
            recordedAt,
            r'ConfigVersionView',
            'recordedAt',
          ),
          ruleProfileId: ruleProfileId,
          rulesetVersion: rulesetVersion,
          source_: BuiltValueNullFieldError.checkNotNull(
            source_,
            r'ConfigVersionView',
            'source_',
          ),
          tournamentId: BuiltValueNullFieldError.checkNotNull(
            tournamentId,
            r'ConfigVersionView',
            'tournamentId',
          ),
          version: BuiltValueNullFieldError.checkNotNull(
            version,
            r'ConfigVersionView',
            'version',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
