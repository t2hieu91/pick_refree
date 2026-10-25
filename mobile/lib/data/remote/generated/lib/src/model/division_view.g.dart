// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'division_view.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const DivisionViewRuleProfileIdEnum
_$divisionViewRuleProfileIdEnum_SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP =
    const DivisionViewRuleProfileIdEnum._(
      'SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP',
    );
const DivisionViewRuleProfileIdEnum
_$divisionViewRuleProfileIdEnum_SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP =
    const DivisionViewRuleProfileIdEnum._(
      'SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP',
    );
const DivisionViewRuleProfileIdEnum
_$divisionViewRuleProfileIdEnum_SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP =
    const DivisionViewRuleProfileIdEnum._(
      'SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP',
    );

DivisionViewRuleProfileIdEnum _$divisionViewRuleProfileIdEnumValueOf(
  String name,
) {
  switch (name) {
    case 'SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP':
      return _$divisionViewRuleProfileIdEnum_SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP;
    case 'SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP':
      return _$divisionViewRuleProfileIdEnum_SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP;
    case 'SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP':
      return _$divisionViewRuleProfileIdEnum_SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<DivisionViewRuleProfileIdEnum>
_$divisionViewRuleProfileIdEnumValues = BuiltSet<DivisionViewRuleProfileIdEnum>(
  const <DivisionViewRuleProfileIdEnum>[
    _$divisionViewRuleProfileIdEnum_SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP,
    _$divisionViewRuleProfileIdEnum_SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP,
    _$divisionViewRuleProfileIdEnum_SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP,
  ],
);

Serializer<DivisionViewRuleProfileIdEnum>
_$divisionViewRuleProfileIdEnumSerializer =
    _$DivisionViewRuleProfileIdEnumSerializer();

class _$DivisionViewRuleProfileIdEnumSerializer
    implements PrimitiveSerializer<DivisionViewRuleProfileIdEnum> {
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
  final Iterable<Type> types = const <Type>[DivisionViewRuleProfileIdEnum];
  @override
  final String wireName = 'DivisionViewRuleProfileIdEnum';

  @override
  Object serialize(
    Serializers serializers,
    DivisionViewRuleProfileIdEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  DivisionViewRuleProfileIdEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => DivisionViewRuleProfileIdEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$DivisionView extends DivisionView {
  @override
  final DateTime? archivedAt;
  @override
  final int configVersion;
  @override
  final String id;
  @override
  final String name;
  @override
  final int rowRevision;
  @override
  final DivisionViewRuleProfileIdEnum? ruleProfileId;
  @override
  final String? rulesetVersion;
  @override
  final String tournamentId;

  factory _$DivisionView([void Function(DivisionViewBuilder)? updates]) =>
      (DivisionViewBuilder()..update(updates))._build();

  _$DivisionView._({
    this.archivedAt,
    required this.configVersion,
    required this.id,
    required this.name,
    required this.rowRevision,
    this.ruleProfileId,
    this.rulesetVersion,
    required this.tournamentId,
  }) : super._();
  @override
  DivisionView rebuild(void Function(DivisionViewBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  DivisionViewBuilder toBuilder() => DivisionViewBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is DivisionView &&
        archivedAt == other.archivedAt &&
        configVersion == other.configVersion &&
        id == other.id &&
        name == other.name &&
        rowRevision == other.rowRevision &&
        ruleProfileId == other.ruleProfileId &&
        rulesetVersion == other.rulesetVersion &&
        tournamentId == other.tournamentId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, archivedAt.hashCode);
    _$hash = $jc(_$hash, configVersion.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, rowRevision.hashCode);
    _$hash = $jc(_$hash, ruleProfileId.hashCode);
    _$hash = $jc(_$hash, rulesetVersion.hashCode);
    _$hash = $jc(_$hash, tournamentId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'DivisionView')
          ..add('archivedAt', archivedAt)
          ..add('configVersion', configVersion)
          ..add('id', id)
          ..add('name', name)
          ..add('rowRevision', rowRevision)
          ..add('ruleProfileId', ruleProfileId)
          ..add('rulesetVersion', rulesetVersion)
          ..add('tournamentId', tournamentId))
        .toString();
  }
}

class DivisionViewBuilder
    implements Builder<DivisionView, DivisionViewBuilder> {
  _$DivisionView? _$v;

  DateTime? _archivedAt;
  DateTime? get archivedAt => _$this._archivedAt;
  set archivedAt(DateTime? archivedAt) => _$this._archivedAt = archivedAt;

  int? _configVersion;
  int? get configVersion => _$this._configVersion;
  set configVersion(int? configVersion) =>
      _$this._configVersion = configVersion;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  int? _rowRevision;
  int? get rowRevision => _$this._rowRevision;
  set rowRevision(int? rowRevision) => _$this._rowRevision = rowRevision;

  DivisionViewRuleProfileIdEnum? _ruleProfileId;
  DivisionViewRuleProfileIdEnum? get ruleProfileId => _$this._ruleProfileId;
  set ruleProfileId(DivisionViewRuleProfileIdEnum? ruleProfileId) =>
      _$this._ruleProfileId = ruleProfileId;

  String? _rulesetVersion;
  String? get rulesetVersion => _$this._rulesetVersion;
  set rulesetVersion(String? rulesetVersion) =>
      _$this._rulesetVersion = rulesetVersion;

  String? _tournamentId;
  String? get tournamentId => _$this._tournamentId;
  set tournamentId(String? tournamentId) => _$this._tournamentId = tournamentId;

  DivisionViewBuilder() {
    DivisionView._defaults(this);
  }

  DivisionViewBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _archivedAt = $v.archivedAt;
      _configVersion = $v.configVersion;
      _id = $v.id;
      _name = $v.name;
      _rowRevision = $v.rowRevision;
      _ruleProfileId = $v.ruleProfileId;
      _rulesetVersion = $v.rulesetVersion;
      _tournamentId = $v.tournamentId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(DivisionView other) {
    _$v = other as _$DivisionView;
  }

  @override
  void update(void Function(DivisionViewBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  DivisionView build() => _build();

  _$DivisionView _build() {
    final _$result =
        _$v ??
        _$DivisionView._(
          archivedAt: archivedAt,
          configVersion: BuiltValueNullFieldError.checkNotNull(
            configVersion,
            r'DivisionView',
            'configVersion',
          ),
          id: BuiltValueNullFieldError.checkNotNull(id, r'DivisionView', 'id'),
          name: BuiltValueNullFieldError.checkNotNull(
            name,
            r'DivisionView',
            'name',
          ),
          rowRevision: BuiltValueNullFieldError.checkNotNull(
            rowRevision,
            r'DivisionView',
            'rowRevision',
          ),
          ruleProfileId: ruleProfileId,
          rulesetVersion: rulesetVersion,
          tournamentId: BuiltValueNullFieldError.checkNotNull(
            tournamentId,
            r'DivisionView',
            'tournamentId',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
