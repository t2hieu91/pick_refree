// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'group_standings_view.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const GroupStandingsViewCompletenessEnum
_$groupStandingsViewCompletenessEnum_INCOMPLETE =
    const GroupStandingsViewCompletenessEnum._('INCOMPLETE');
const GroupStandingsViewCompletenessEnum
_$groupStandingsViewCompletenessEnum_COMPLETE =
    const GroupStandingsViewCompletenessEnum._('COMPLETE');

GroupStandingsViewCompletenessEnum _$groupStandingsViewCompletenessEnumValueOf(
  String name,
) {
  switch (name) {
    case 'INCOMPLETE':
      return _$groupStandingsViewCompletenessEnum_INCOMPLETE;
    case 'COMPLETE':
      return _$groupStandingsViewCompletenessEnum_COMPLETE;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<GroupStandingsViewCompletenessEnum>
_$groupStandingsViewCompletenessEnumValues =
    BuiltSet<GroupStandingsViewCompletenessEnum>(
      const <GroupStandingsViewCompletenessEnum>[
        _$groupStandingsViewCompletenessEnum_INCOMPLETE,
        _$groupStandingsViewCompletenessEnum_COMPLETE,
      ],
    );

const GroupStandingsViewRankStatusEnum
_$groupStandingsViewRankStatusEnum_POLICY_NOT_CONFIGURED =
    const GroupStandingsViewRankStatusEnum._('POLICY_NOT_CONFIGURED');
const GroupStandingsViewRankStatusEnum
_$groupStandingsViewRankStatusEnum_INCOMPLETE =
    const GroupStandingsViewRankStatusEnum._('INCOMPLETE');
const GroupStandingsViewRankStatusEnum
_$groupStandingsViewRankStatusEnum_TIE_UNRESOLVED =
    const GroupStandingsViewRankStatusEnum._('TIE_UNRESOLVED');
const GroupStandingsViewRankStatusEnum
_$groupStandingsViewRankStatusEnum_CURRENT =
    const GroupStandingsViewRankStatusEnum._('CURRENT');
const GroupStandingsViewRankStatusEnum
_$groupStandingsViewRankStatusEnum_NEEDS_REVIEW =
    const GroupStandingsViewRankStatusEnum._('NEEDS_REVIEW');

GroupStandingsViewRankStatusEnum _$groupStandingsViewRankStatusEnumValueOf(
  String name,
) {
  switch (name) {
    case 'POLICY_NOT_CONFIGURED':
      return _$groupStandingsViewRankStatusEnum_POLICY_NOT_CONFIGURED;
    case 'INCOMPLETE':
      return _$groupStandingsViewRankStatusEnum_INCOMPLETE;
    case 'TIE_UNRESOLVED':
      return _$groupStandingsViewRankStatusEnum_TIE_UNRESOLVED;
    case 'CURRENT':
      return _$groupStandingsViewRankStatusEnum_CURRENT;
    case 'NEEDS_REVIEW':
      return _$groupStandingsViewRankStatusEnum_NEEDS_REVIEW;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<GroupStandingsViewRankStatusEnum>
_$groupStandingsViewRankStatusEnumValues =
    BuiltSet<GroupStandingsViewRankStatusEnum>(
      const <GroupStandingsViewRankStatusEnum>[
        _$groupStandingsViewRankStatusEnum_POLICY_NOT_CONFIGURED,
        _$groupStandingsViewRankStatusEnum_INCOMPLETE,
        _$groupStandingsViewRankStatusEnum_TIE_UNRESOLVED,
        _$groupStandingsViewRankStatusEnum_CURRENT,
        _$groupStandingsViewRankStatusEnum_NEEDS_REVIEW,
      ],
    );

Serializer<GroupStandingsViewCompletenessEnum>
_$groupStandingsViewCompletenessEnumSerializer =
    _$GroupStandingsViewCompletenessEnumSerializer();
Serializer<GroupStandingsViewRankStatusEnum>
_$groupStandingsViewRankStatusEnumSerializer =
    _$GroupStandingsViewRankStatusEnumSerializer();

class _$GroupStandingsViewCompletenessEnumSerializer
    implements PrimitiveSerializer<GroupStandingsViewCompletenessEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'INCOMPLETE': 'INCOMPLETE',
    'COMPLETE': 'COMPLETE',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'INCOMPLETE': 'INCOMPLETE',
    'COMPLETE': 'COMPLETE',
  };

  @override
  final Iterable<Type> types = const <Type>[GroupStandingsViewCompletenessEnum];
  @override
  final String wireName = 'GroupStandingsViewCompletenessEnum';

  @override
  Object serialize(
    Serializers serializers,
    GroupStandingsViewCompletenessEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  GroupStandingsViewCompletenessEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => GroupStandingsViewCompletenessEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$GroupStandingsViewRankStatusEnumSerializer
    implements PrimitiveSerializer<GroupStandingsViewRankStatusEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'POLICY_NOT_CONFIGURED': 'POLICY_NOT_CONFIGURED',
    'INCOMPLETE': 'INCOMPLETE',
    'TIE_UNRESOLVED': 'TIE_UNRESOLVED',
    'CURRENT': 'CURRENT',
    'NEEDS_REVIEW': 'NEEDS_REVIEW',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'POLICY_NOT_CONFIGURED': 'POLICY_NOT_CONFIGURED',
    'INCOMPLETE': 'INCOMPLETE',
    'TIE_UNRESOLVED': 'TIE_UNRESOLVED',
    'CURRENT': 'CURRENT',
    'NEEDS_REVIEW': 'NEEDS_REVIEW',
  };

  @override
  final Iterable<Type> types = const <Type>[GroupStandingsViewRankStatusEnum];
  @override
  final String wireName = 'GroupStandingsViewRankStatusEnum';

  @override
  Object serialize(
    Serializers serializers,
    GroupStandingsViewRankStatusEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  GroupStandingsViewRankStatusEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => GroupStandingsViewRankStatusEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$GroupStandingsView extends GroupStandingsView {
  @override
  final GroupStandingsViewCompletenessEnum completeness;
  @override
  final int confirmedMatches;
  @override
  final int expectedMatches;
  @override
  final String? generationId;
  @override
  final String groupId;
  @override
  final int groupRevision;
  @override
  final StandingDecisionView? manualDecision;
  @override
  final String? policyVersion;
  @override
  final bool? qualificationReady;
  @override
  final GroupStandingsViewRankStatusEnum? rankStatus;
  @override
  final BuiltList<GroupResultSource> resultSources;
  @override
  final BuiltList<String> reviewMatchIds;
  @override
  final BuiltList<GroupStandingRow> rows;
  @override
  final String sourceFingerprint;
  @override
  final int? standingRevision;
  @override
  final int? storedStandingRevision;

  factory _$GroupStandingsView([
    void Function(GroupStandingsViewBuilder)? updates,
  ]) => (GroupStandingsViewBuilder()..update(updates))._build();

  _$GroupStandingsView._({
    required this.completeness,
    required this.confirmedMatches,
    required this.expectedMatches,
    this.generationId,
    required this.groupId,
    required this.groupRevision,
    this.manualDecision,
    this.policyVersion,
    this.qualificationReady,
    this.rankStatus,
    required this.resultSources,
    required this.reviewMatchIds,
    required this.rows,
    required this.sourceFingerprint,
    this.standingRevision,
    this.storedStandingRevision,
  }) : super._();
  @override
  GroupStandingsView rebuild(
    void Function(GroupStandingsViewBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  GroupStandingsViewBuilder toBuilder() =>
      GroupStandingsViewBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GroupStandingsView &&
        completeness == other.completeness &&
        confirmedMatches == other.confirmedMatches &&
        expectedMatches == other.expectedMatches &&
        generationId == other.generationId &&
        groupId == other.groupId &&
        groupRevision == other.groupRevision &&
        manualDecision == other.manualDecision &&
        policyVersion == other.policyVersion &&
        qualificationReady == other.qualificationReady &&
        rankStatus == other.rankStatus &&
        resultSources == other.resultSources &&
        reviewMatchIds == other.reviewMatchIds &&
        rows == other.rows &&
        sourceFingerprint == other.sourceFingerprint &&
        standingRevision == other.standingRevision &&
        storedStandingRevision == other.storedStandingRevision;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, completeness.hashCode);
    _$hash = $jc(_$hash, confirmedMatches.hashCode);
    _$hash = $jc(_$hash, expectedMatches.hashCode);
    _$hash = $jc(_$hash, generationId.hashCode);
    _$hash = $jc(_$hash, groupId.hashCode);
    _$hash = $jc(_$hash, groupRevision.hashCode);
    _$hash = $jc(_$hash, manualDecision.hashCode);
    _$hash = $jc(_$hash, policyVersion.hashCode);
    _$hash = $jc(_$hash, qualificationReady.hashCode);
    _$hash = $jc(_$hash, rankStatus.hashCode);
    _$hash = $jc(_$hash, resultSources.hashCode);
    _$hash = $jc(_$hash, reviewMatchIds.hashCode);
    _$hash = $jc(_$hash, rows.hashCode);
    _$hash = $jc(_$hash, sourceFingerprint.hashCode);
    _$hash = $jc(_$hash, standingRevision.hashCode);
    _$hash = $jc(_$hash, storedStandingRevision.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GroupStandingsView')
          ..add('completeness', completeness)
          ..add('confirmedMatches', confirmedMatches)
          ..add('expectedMatches', expectedMatches)
          ..add('generationId', generationId)
          ..add('groupId', groupId)
          ..add('groupRevision', groupRevision)
          ..add('manualDecision', manualDecision)
          ..add('policyVersion', policyVersion)
          ..add('qualificationReady', qualificationReady)
          ..add('rankStatus', rankStatus)
          ..add('resultSources', resultSources)
          ..add('reviewMatchIds', reviewMatchIds)
          ..add('rows', rows)
          ..add('sourceFingerprint', sourceFingerprint)
          ..add('standingRevision', standingRevision)
          ..add('storedStandingRevision', storedStandingRevision))
        .toString();
  }
}

class GroupStandingsViewBuilder
    implements Builder<GroupStandingsView, GroupStandingsViewBuilder> {
  _$GroupStandingsView? _$v;

  GroupStandingsViewCompletenessEnum? _completeness;
  GroupStandingsViewCompletenessEnum? get completeness => _$this._completeness;
  set completeness(GroupStandingsViewCompletenessEnum? completeness) =>
      _$this._completeness = completeness;

  int? _confirmedMatches;
  int? get confirmedMatches => _$this._confirmedMatches;
  set confirmedMatches(int? confirmedMatches) =>
      _$this._confirmedMatches = confirmedMatches;

  int? _expectedMatches;
  int? get expectedMatches => _$this._expectedMatches;
  set expectedMatches(int? expectedMatches) =>
      _$this._expectedMatches = expectedMatches;

  String? _generationId;
  String? get generationId => _$this._generationId;
  set generationId(String? generationId) => _$this._generationId = generationId;

  String? _groupId;
  String? get groupId => _$this._groupId;
  set groupId(String? groupId) => _$this._groupId = groupId;

  int? _groupRevision;
  int? get groupRevision => _$this._groupRevision;
  set groupRevision(int? groupRevision) =>
      _$this._groupRevision = groupRevision;

  StandingDecisionViewBuilder? _manualDecision;
  StandingDecisionViewBuilder get manualDecision =>
      _$this._manualDecision ??= StandingDecisionViewBuilder();
  set manualDecision(StandingDecisionViewBuilder? manualDecision) =>
      _$this._manualDecision = manualDecision;

  String? _policyVersion;
  String? get policyVersion => _$this._policyVersion;
  set policyVersion(String? policyVersion) =>
      _$this._policyVersion = policyVersion;

  bool? _qualificationReady;
  bool? get qualificationReady => _$this._qualificationReady;
  set qualificationReady(bool? qualificationReady) =>
      _$this._qualificationReady = qualificationReady;

  GroupStandingsViewRankStatusEnum? _rankStatus;
  GroupStandingsViewRankStatusEnum? get rankStatus => _$this._rankStatus;
  set rankStatus(GroupStandingsViewRankStatusEnum? rankStatus) =>
      _$this._rankStatus = rankStatus;

  ListBuilder<GroupResultSource>? _resultSources;
  ListBuilder<GroupResultSource> get resultSources =>
      _$this._resultSources ??= ListBuilder<GroupResultSource>();
  set resultSources(ListBuilder<GroupResultSource>? resultSources) =>
      _$this._resultSources = resultSources;

  ListBuilder<String>? _reviewMatchIds;
  ListBuilder<String> get reviewMatchIds =>
      _$this._reviewMatchIds ??= ListBuilder<String>();
  set reviewMatchIds(ListBuilder<String>? reviewMatchIds) =>
      _$this._reviewMatchIds = reviewMatchIds;

  ListBuilder<GroupStandingRow>? _rows;
  ListBuilder<GroupStandingRow> get rows =>
      _$this._rows ??= ListBuilder<GroupStandingRow>();
  set rows(ListBuilder<GroupStandingRow>? rows) => _$this._rows = rows;

  String? _sourceFingerprint;
  String? get sourceFingerprint => _$this._sourceFingerprint;
  set sourceFingerprint(String? sourceFingerprint) =>
      _$this._sourceFingerprint = sourceFingerprint;

  int? _standingRevision;
  int? get standingRevision => _$this._standingRevision;
  set standingRevision(int? standingRevision) =>
      _$this._standingRevision = standingRevision;

  int? _storedStandingRevision;
  int? get storedStandingRevision => _$this._storedStandingRevision;
  set storedStandingRevision(int? storedStandingRevision) =>
      _$this._storedStandingRevision = storedStandingRevision;

  GroupStandingsViewBuilder() {
    GroupStandingsView._defaults(this);
  }

  GroupStandingsViewBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _completeness = $v.completeness;
      _confirmedMatches = $v.confirmedMatches;
      _expectedMatches = $v.expectedMatches;
      _generationId = $v.generationId;
      _groupId = $v.groupId;
      _groupRevision = $v.groupRevision;
      _manualDecision = $v.manualDecision?.toBuilder();
      _policyVersion = $v.policyVersion;
      _qualificationReady = $v.qualificationReady;
      _rankStatus = $v.rankStatus;
      _resultSources = $v.resultSources.toBuilder();
      _reviewMatchIds = $v.reviewMatchIds.toBuilder();
      _rows = $v.rows.toBuilder();
      _sourceFingerprint = $v.sourceFingerprint;
      _standingRevision = $v.standingRevision;
      _storedStandingRevision = $v.storedStandingRevision;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GroupStandingsView other) {
    _$v = other as _$GroupStandingsView;
  }

  @override
  void update(void Function(GroupStandingsViewBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GroupStandingsView build() => _build();

  _$GroupStandingsView _build() {
    _$GroupStandingsView _$result;
    try {
      _$result =
          _$v ??
          _$GroupStandingsView._(
            completeness: BuiltValueNullFieldError.checkNotNull(
              completeness,
              r'GroupStandingsView',
              'completeness',
            ),
            confirmedMatches: BuiltValueNullFieldError.checkNotNull(
              confirmedMatches,
              r'GroupStandingsView',
              'confirmedMatches',
            ),
            expectedMatches: BuiltValueNullFieldError.checkNotNull(
              expectedMatches,
              r'GroupStandingsView',
              'expectedMatches',
            ),
            generationId: generationId,
            groupId: BuiltValueNullFieldError.checkNotNull(
              groupId,
              r'GroupStandingsView',
              'groupId',
            ),
            groupRevision: BuiltValueNullFieldError.checkNotNull(
              groupRevision,
              r'GroupStandingsView',
              'groupRevision',
            ),
            manualDecision: _manualDecision?.build(),
            policyVersion: policyVersion,
            qualificationReady: qualificationReady,
            rankStatus: rankStatus,
            resultSources: resultSources.build(),
            reviewMatchIds: reviewMatchIds.build(),
            rows: rows.build(),
            sourceFingerprint: BuiltValueNullFieldError.checkNotNull(
              sourceFingerprint,
              r'GroupStandingsView',
              'sourceFingerprint',
            ),
            standingRevision: standingRevision,
            storedStandingRevision: storedStandingRevision,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'manualDecision';
        _manualDecision?.build();

        _$failedField = 'resultSources';
        resultSources.build();
        _$failedField = 'reviewMatchIds';
        reviewMatchIds.build();
        _$failedField = 'rows';
        rows.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'GroupStandingsView',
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
