// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rule_profile_view.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const RuleProfileViewRuleProfileIdEnum
_$ruleProfileViewRuleProfileIdEnum_SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP =
    const RuleProfileViewRuleProfileIdEnum._(
      'SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP',
    );
const RuleProfileViewRuleProfileIdEnum
_$ruleProfileViewRuleProfileIdEnum_SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP =
    const RuleProfileViewRuleProfileIdEnum._(
      'SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP',
    );
const RuleProfileViewRuleProfileIdEnum
_$ruleProfileViewRuleProfileIdEnum_SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP =
    const RuleProfileViewRuleProfileIdEnum._(
      'SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP',
    );

RuleProfileViewRuleProfileIdEnum _$ruleProfileViewRuleProfileIdEnumValueOf(
  String name,
) {
  switch (name) {
    case 'SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP':
      return _$ruleProfileViewRuleProfileIdEnum_SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP;
    case 'SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP':
      return _$ruleProfileViewRuleProfileIdEnum_SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP;
    case 'SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP':
      return _$ruleProfileViewRuleProfileIdEnum_SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<RuleProfileViewRuleProfileIdEnum>
_$ruleProfileViewRuleProfileIdEnumValues =
    BuiltSet<RuleProfileViewRuleProfileIdEnum>(
      const <RuleProfileViewRuleProfileIdEnum>[
        _$ruleProfileViewRuleProfileIdEnum_SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP,
        _$ruleProfileViewRuleProfileIdEnum_SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP,
        _$ruleProfileViewRuleProfileIdEnum_SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP,
      ],
    );

Serializer<RuleProfileViewRuleProfileIdEnum>
_$ruleProfileViewRuleProfileIdEnumSerializer =
    _$RuleProfileViewRuleProfileIdEnumSerializer();

class _$RuleProfileViewRuleProfileIdEnumSerializer
    implements PrimitiveSerializer<RuleProfileViewRuleProfileIdEnum> {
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
  final Iterable<Type> types = const <Type>[RuleProfileViewRuleProfileIdEnum];
  @override
  final String wireName = 'RuleProfileViewRuleProfileIdEnum';

  @override
  Object serialize(
    Serializers serializers,
    RuleProfileViewRuleProfileIdEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  RuleProfileViewRuleProfileIdEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => RuleProfileViewRuleProfileIdEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$RuleProfileView extends RuleProfileView {
  @override
  final int changeEndsAt;
  @override
  final int gamesToWin;
  @override
  final RuleProfileViewRuleProfileIdEnum ruleProfileId;
  @override
  final String rulesetVersion;
  @override
  final int scoreCap;
  @override
  final String scoring;
  @override
  final int standardTimeoutSeconds;
  @override
  final int standardTimeoutsPerTeam;
  @override
  final int targetScore;
  @override
  final int winBy;

  factory _$RuleProfileView([void Function(RuleProfileViewBuilder)? updates]) =>
      (RuleProfileViewBuilder()..update(updates))._build();

  _$RuleProfileView._({
    required this.changeEndsAt,
    required this.gamesToWin,
    required this.ruleProfileId,
    required this.rulesetVersion,
    required this.scoreCap,
    required this.scoring,
    required this.standardTimeoutSeconds,
    required this.standardTimeoutsPerTeam,
    required this.targetScore,
    required this.winBy,
  }) : super._();
  @override
  RuleProfileView rebuild(void Function(RuleProfileViewBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RuleProfileViewBuilder toBuilder() => RuleProfileViewBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RuleProfileView &&
        changeEndsAt == other.changeEndsAt &&
        gamesToWin == other.gamesToWin &&
        ruleProfileId == other.ruleProfileId &&
        rulesetVersion == other.rulesetVersion &&
        scoreCap == other.scoreCap &&
        scoring == other.scoring &&
        standardTimeoutSeconds == other.standardTimeoutSeconds &&
        standardTimeoutsPerTeam == other.standardTimeoutsPerTeam &&
        targetScore == other.targetScore &&
        winBy == other.winBy;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, changeEndsAt.hashCode);
    _$hash = $jc(_$hash, gamesToWin.hashCode);
    _$hash = $jc(_$hash, ruleProfileId.hashCode);
    _$hash = $jc(_$hash, rulesetVersion.hashCode);
    _$hash = $jc(_$hash, scoreCap.hashCode);
    _$hash = $jc(_$hash, scoring.hashCode);
    _$hash = $jc(_$hash, standardTimeoutSeconds.hashCode);
    _$hash = $jc(_$hash, standardTimeoutsPerTeam.hashCode);
    _$hash = $jc(_$hash, targetScore.hashCode);
    _$hash = $jc(_$hash, winBy.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RuleProfileView')
          ..add('changeEndsAt', changeEndsAt)
          ..add('gamesToWin', gamesToWin)
          ..add('ruleProfileId', ruleProfileId)
          ..add('rulesetVersion', rulesetVersion)
          ..add('scoreCap', scoreCap)
          ..add('scoring', scoring)
          ..add('standardTimeoutSeconds', standardTimeoutSeconds)
          ..add('standardTimeoutsPerTeam', standardTimeoutsPerTeam)
          ..add('targetScore', targetScore)
          ..add('winBy', winBy))
        .toString();
  }
}

class RuleProfileViewBuilder
    implements Builder<RuleProfileView, RuleProfileViewBuilder> {
  _$RuleProfileView? _$v;

  int? _changeEndsAt;
  int? get changeEndsAt => _$this._changeEndsAt;
  set changeEndsAt(int? changeEndsAt) => _$this._changeEndsAt = changeEndsAt;

  int? _gamesToWin;
  int? get gamesToWin => _$this._gamesToWin;
  set gamesToWin(int? gamesToWin) => _$this._gamesToWin = gamesToWin;

  RuleProfileViewRuleProfileIdEnum? _ruleProfileId;
  RuleProfileViewRuleProfileIdEnum? get ruleProfileId => _$this._ruleProfileId;
  set ruleProfileId(RuleProfileViewRuleProfileIdEnum? ruleProfileId) =>
      _$this._ruleProfileId = ruleProfileId;

  String? _rulesetVersion;
  String? get rulesetVersion => _$this._rulesetVersion;
  set rulesetVersion(String? rulesetVersion) =>
      _$this._rulesetVersion = rulesetVersion;

  int? _scoreCap;
  int? get scoreCap => _$this._scoreCap;
  set scoreCap(int? scoreCap) => _$this._scoreCap = scoreCap;

  String? _scoring;
  String? get scoring => _$this._scoring;
  set scoring(String? scoring) => _$this._scoring = scoring;

  int? _standardTimeoutSeconds;
  int? get standardTimeoutSeconds => _$this._standardTimeoutSeconds;
  set standardTimeoutSeconds(int? standardTimeoutSeconds) =>
      _$this._standardTimeoutSeconds = standardTimeoutSeconds;

  int? _standardTimeoutsPerTeam;
  int? get standardTimeoutsPerTeam => _$this._standardTimeoutsPerTeam;
  set standardTimeoutsPerTeam(int? standardTimeoutsPerTeam) =>
      _$this._standardTimeoutsPerTeam = standardTimeoutsPerTeam;

  int? _targetScore;
  int? get targetScore => _$this._targetScore;
  set targetScore(int? targetScore) => _$this._targetScore = targetScore;

  int? _winBy;
  int? get winBy => _$this._winBy;
  set winBy(int? winBy) => _$this._winBy = winBy;

  RuleProfileViewBuilder() {
    RuleProfileView._defaults(this);
  }

  RuleProfileViewBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _changeEndsAt = $v.changeEndsAt;
      _gamesToWin = $v.gamesToWin;
      _ruleProfileId = $v.ruleProfileId;
      _rulesetVersion = $v.rulesetVersion;
      _scoreCap = $v.scoreCap;
      _scoring = $v.scoring;
      _standardTimeoutSeconds = $v.standardTimeoutSeconds;
      _standardTimeoutsPerTeam = $v.standardTimeoutsPerTeam;
      _targetScore = $v.targetScore;
      _winBy = $v.winBy;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RuleProfileView other) {
    _$v = other as _$RuleProfileView;
  }

  @override
  void update(void Function(RuleProfileViewBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RuleProfileView build() => _build();

  _$RuleProfileView _build() {
    final _$result =
        _$v ??
        _$RuleProfileView._(
          changeEndsAt: BuiltValueNullFieldError.checkNotNull(
            changeEndsAt,
            r'RuleProfileView',
            'changeEndsAt',
          ),
          gamesToWin: BuiltValueNullFieldError.checkNotNull(
            gamesToWin,
            r'RuleProfileView',
            'gamesToWin',
          ),
          ruleProfileId: BuiltValueNullFieldError.checkNotNull(
            ruleProfileId,
            r'RuleProfileView',
            'ruleProfileId',
          ),
          rulesetVersion: BuiltValueNullFieldError.checkNotNull(
            rulesetVersion,
            r'RuleProfileView',
            'rulesetVersion',
          ),
          scoreCap: BuiltValueNullFieldError.checkNotNull(
            scoreCap,
            r'RuleProfileView',
            'scoreCap',
          ),
          scoring: BuiltValueNullFieldError.checkNotNull(
            scoring,
            r'RuleProfileView',
            'scoring',
          ),
          standardTimeoutSeconds: BuiltValueNullFieldError.checkNotNull(
            standardTimeoutSeconds,
            r'RuleProfileView',
            'standardTimeoutSeconds',
          ),
          standardTimeoutsPerTeam: BuiltValueNullFieldError.checkNotNull(
            standardTimeoutsPerTeam,
            r'RuleProfileView',
            'standardTimeoutsPerTeam',
          ),
          targetScore: BuiltValueNullFieldError.checkNotNull(
            targetScore,
            r'RuleProfileView',
            'targetScore',
          ),
          winBy: BuiltValueNullFieldError.checkNotNull(
            winBy,
            r'RuleProfileView',
            'winBy',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
