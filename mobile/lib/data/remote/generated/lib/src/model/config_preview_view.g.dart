// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'config_preview_view.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const ConfigPreviewViewRuleProfileIdEnum
_$configPreviewViewRuleProfileIdEnum_SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP =
    const ConfigPreviewViewRuleProfileIdEnum._(
      'SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP',
    );
const ConfigPreviewViewRuleProfileIdEnum
_$configPreviewViewRuleProfileIdEnum_SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP =
    const ConfigPreviewViewRuleProfileIdEnum._(
      'SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP',
    );
const ConfigPreviewViewRuleProfileIdEnum
_$configPreviewViewRuleProfileIdEnum_SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP =
    const ConfigPreviewViewRuleProfileIdEnum._(
      'SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP',
    );

ConfigPreviewViewRuleProfileIdEnum _$configPreviewViewRuleProfileIdEnumValueOf(
  String name,
) {
  switch (name) {
    case 'SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP':
      return _$configPreviewViewRuleProfileIdEnum_SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP;
    case 'SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP':
      return _$configPreviewViewRuleProfileIdEnum_SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP;
    case 'SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP':
      return _$configPreviewViewRuleProfileIdEnum_SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ConfigPreviewViewRuleProfileIdEnum>
_$configPreviewViewRuleProfileIdEnumValues =
    BuiltSet<ConfigPreviewViewRuleProfileIdEnum>(const <
      ConfigPreviewViewRuleProfileIdEnum
    >[
      _$configPreviewViewRuleProfileIdEnum_SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP,
      _$configPreviewViewRuleProfileIdEnum_SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP,
      _$configPreviewViewRuleProfileIdEnum_SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP,
    ]);

Serializer<ConfigPreviewViewRuleProfileIdEnum>
_$configPreviewViewRuleProfileIdEnumSerializer =
    _$ConfigPreviewViewRuleProfileIdEnumSerializer();

class _$ConfigPreviewViewRuleProfileIdEnumSerializer
    implements PrimitiveSerializer<ConfigPreviewViewRuleProfileIdEnum> {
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
  final Iterable<Type> types = const <Type>[ConfigPreviewViewRuleProfileIdEnum];
  @override
  final String wireName = 'ConfigPreviewViewRuleProfileIdEnum';

  @override
  Object serialize(
    Serializers serializers,
    ConfigPreviewViewRuleProfileIdEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  ConfigPreviewViewRuleProfileIdEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => ConfigPreviewViewRuleProfileIdEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$ConfigPreviewView extends ConfigPreviewView {
  @override
  final String divisionId;
  @override
  final int expectedRevision;
  @override
  final BuiltList<String> frozenMatchIds;
  @override
  final BuiltList<String> futureMatchIds;
  @override
  final String previewId;
  @override
  final ConfigPreviewViewRuleProfileIdEnum? ruleProfileId;
  @override
  final String tournamentId;

  factory _$ConfigPreviewView([
    void Function(ConfigPreviewViewBuilder)? updates,
  ]) => (ConfigPreviewViewBuilder()..update(updates))._build();

  _$ConfigPreviewView._({
    required this.divisionId,
    required this.expectedRevision,
    required this.frozenMatchIds,
    required this.futureMatchIds,
    required this.previewId,
    this.ruleProfileId,
    required this.tournamentId,
  }) : super._();
  @override
  ConfigPreviewView rebuild(void Function(ConfigPreviewViewBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ConfigPreviewViewBuilder toBuilder() =>
      ConfigPreviewViewBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ConfigPreviewView &&
        divisionId == other.divisionId &&
        expectedRevision == other.expectedRevision &&
        frozenMatchIds == other.frozenMatchIds &&
        futureMatchIds == other.futureMatchIds &&
        previewId == other.previewId &&
        ruleProfileId == other.ruleProfileId &&
        tournamentId == other.tournamentId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, divisionId.hashCode);
    _$hash = $jc(_$hash, expectedRevision.hashCode);
    _$hash = $jc(_$hash, frozenMatchIds.hashCode);
    _$hash = $jc(_$hash, futureMatchIds.hashCode);
    _$hash = $jc(_$hash, previewId.hashCode);
    _$hash = $jc(_$hash, ruleProfileId.hashCode);
    _$hash = $jc(_$hash, tournamentId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ConfigPreviewView')
          ..add('divisionId', divisionId)
          ..add('expectedRevision', expectedRevision)
          ..add('frozenMatchIds', frozenMatchIds)
          ..add('futureMatchIds', futureMatchIds)
          ..add('previewId', previewId)
          ..add('ruleProfileId', ruleProfileId)
          ..add('tournamentId', tournamentId))
        .toString();
  }
}

class ConfigPreviewViewBuilder
    implements Builder<ConfigPreviewView, ConfigPreviewViewBuilder> {
  _$ConfigPreviewView? _$v;

  String? _divisionId;
  String? get divisionId => _$this._divisionId;
  set divisionId(String? divisionId) => _$this._divisionId = divisionId;

  int? _expectedRevision;
  int? get expectedRevision => _$this._expectedRevision;
  set expectedRevision(int? expectedRevision) =>
      _$this._expectedRevision = expectedRevision;

  ListBuilder<String>? _frozenMatchIds;
  ListBuilder<String> get frozenMatchIds =>
      _$this._frozenMatchIds ??= ListBuilder<String>();
  set frozenMatchIds(ListBuilder<String>? frozenMatchIds) =>
      _$this._frozenMatchIds = frozenMatchIds;

  ListBuilder<String>? _futureMatchIds;
  ListBuilder<String> get futureMatchIds =>
      _$this._futureMatchIds ??= ListBuilder<String>();
  set futureMatchIds(ListBuilder<String>? futureMatchIds) =>
      _$this._futureMatchIds = futureMatchIds;

  String? _previewId;
  String? get previewId => _$this._previewId;
  set previewId(String? previewId) => _$this._previewId = previewId;

  ConfigPreviewViewRuleProfileIdEnum? _ruleProfileId;
  ConfigPreviewViewRuleProfileIdEnum? get ruleProfileId =>
      _$this._ruleProfileId;
  set ruleProfileId(ConfigPreviewViewRuleProfileIdEnum? ruleProfileId) =>
      _$this._ruleProfileId = ruleProfileId;

  String? _tournamentId;
  String? get tournamentId => _$this._tournamentId;
  set tournamentId(String? tournamentId) => _$this._tournamentId = tournamentId;

  ConfigPreviewViewBuilder() {
    ConfigPreviewView._defaults(this);
  }

  ConfigPreviewViewBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _divisionId = $v.divisionId;
      _expectedRevision = $v.expectedRevision;
      _frozenMatchIds = $v.frozenMatchIds.toBuilder();
      _futureMatchIds = $v.futureMatchIds.toBuilder();
      _previewId = $v.previewId;
      _ruleProfileId = $v.ruleProfileId;
      _tournamentId = $v.tournamentId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ConfigPreviewView other) {
    _$v = other as _$ConfigPreviewView;
  }

  @override
  void update(void Function(ConfigPreviewViewBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ConfigPreviewView build() => _build();

  _$ConfigPreviewView _build() {
    _$ConfigPreviewView _$result;
    try {
      _$result =
          _$v ??
          _$ConfigPreviewView._(
            divisionId: BuiltValueNullFieldError.checkNotNull(
              divisionId,
              r'ConfigPreviewView',
              'divisionId',
            ),
            expectedRevision: BuiltValueNullFieldError.checkNotNull(
              expectedRevision,
              r'ConfigPreviewView',
              'expectedRevision',
            ),
            frozenMatchIds: frozenMatchIds.build(),
            futureMatchIds: futureMatchIds.build(),
            previewId: BuiltValueNullFieldError.checkNotNull(
              previewId,
              r'ConfigPreviewView',
              'previewId',
            ),
            ruleProfileId: ruleProfileId,
            tournamentId: BuiltValueNullFieldError.checkNotNull(
              tournamentId,
              r'ConfigPreviewView',
              'tournamentId',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'frozenMatchIds';
        frozenMatchIds.build();
        _$failedField = 'futureMatchIds';
        futureMatchIds.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ConfigPreviewView',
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
