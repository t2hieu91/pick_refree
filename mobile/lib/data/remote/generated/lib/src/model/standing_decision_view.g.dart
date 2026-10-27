// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'standing_decision_view.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const StandingDecisionViewStatusEnum _$standingDecisionViewStatusEnum_CURRENT =
    const StandingDecisionViewStatusEnum._('CURRENT');
const StandingDecisionViewStatusEnum
_$standingDecisionViewStatusEnum_NEEDS_REVIEW =
    const StandingDecisionViewStatusEnum._('NEEDS_REVIEW');
const StandingDecisionViewStatusEnum
_$standingDecisionViewStatusEnum_SUPERSEDED =
    const StandingDecisionViewStatusEnum._('SUPERSEDED');

StandingDecisionViewStatusEnum _$standingDecisionViewStatusEnumValueOf(
  String name,
) {
  switch (name) {
    case 'CURRENT':
      return _$standingDecisionViewStatusEnum_CURRENT;
    case 'NEEDS_REVIEW':
      return _$standingDecisionViewStatusEnum_NEEDS_REVIEW;
    case 'SUPERSEDED':
      return _$standingDecisionViewStatusEnum_SUPERSEDED;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<StandingDecisionViewStatusEnum>
_$standingDecisionViewStatusEnumValues =
    BuiltSet<StandingDecisionViewStatusEnum>(
      const <StandingDecisionViewStatusEnum>[
        _$standingDecisionViewStatusEnum_CURRENT,
        _$standingDecisionViewStatusEnum_NEEDS_REVIEW,
        _$standingDecisionViewStatusEnum_SUPERSEDED,
      ],
    );

Serializer<StandingDecisionViewStatusEnum>
_$standingDecisionViewStatusEnumSerializer =
    _$StandingDecisionViewStatusEnumSerializer();

class _$StandingDecisionViewStatusEnumSerializer
    implements PrimitiveSerializer<StandingDecisionViewStatusEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'CURRENT': 'CURRENT',
    'NEEDS_REVIEW': 'NEEDS_REVIEW',
    'SUPERSEDED': 'SUPERSEDED',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'CURRENT': 'CURRENT',
    'NEEDS_REVIEW': 'NEEDS_REVIEW',
    'SUPERSEDED': 'SUPERSEDED',
  };

  @override
  final Iterable<Type> types = const <Type>[StandingDecisionViewStatusEnum];
  @override
  final String wireName = 'StandingDecisionViewStatusEnum';

  @override
  Object serialize(
    Serializers serializers,
    StandingDecisionViewStatusEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  StandingDecisionViewStatusEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => StandingDecisionViewStatusEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$StandingDecisionView extends StandingDecisionView {
  @override
  final String actorId;
  @override
  final int decisionRevision;
  @override
  final String id;
  @override
  final BuiltList<String> orderedTeamIds;
  @override
  final String policyVersion;
  @override
  final String reason;
  @override
  final DateTime recordedAt;
  @override
  final String sourceFingerprint;
  @override
  final int sourceStandingRevision;
  @override
  final StandingDecisionViewStatusEnum status;

  factory _$StandingDecisionView([
    void Function(StandingDecisionViewBuilder)? updates,
  ]) => (StandingDecisionViewBuilder()..update(updates))._build();

  _$StandingDecisionView._({
    required this.actorId,
    required this.decisionRevision,
    required this.id,
    required this.orderedTeamIds,
    required this.policyVersion,
    required this.reason,
    required this.recordedAt,
    required this.sourceFingerprint,
    required this.sourceStandingRevision,
    required this.status,
  }) : super._();
  @override
  StandingDecisionView rebuild(
    void Function(StandingDecisionViewBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  StandingDecisionViewBuilder toBuilder() =>
      StandingDecisionViewBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is StandingDecisionView &&
        actorId == other.actorId &&
        decisionRevision == other.decisionRevision &&
        id == other.id &&
        orderedTeamIds == other.orderedTeamIds &&
        policyVersion == other.policyVersion &&
        reason == other.reason &&
        recordedAt == other.recordedAt &&
        sourceFingerprint == other.sourceFingerprint &&
        sourceStandingRevision == other.sourceStandingRevision &&
        status == other.status;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, actorId.hashCode);
    _$hash = $jc(_$hash, decisionRevision.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, orderedTeamIds.hashCode);
    _$hash = $jc(_$hash, policyVersion.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jc(_$hash, recordedAt.hashCode);
    _$hash = $jc(_$hash, sourceFingerprint.hashCode);
    _$hash = $jc(_$hash, sourceStandingRevision.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'StandingDecisionView')
          ..add('actorId', actorId)
          ..add('decisionRevision', decisionRevision)
          ..add('id', id)
          ..add('orderedTeamIds', orderedTeamIds)
          ..add('policyVersion', policyVersion)
          ..add('reason', reason)
          ..add('recordedAt', recordedAt)
          ..add('sourceFingerprint', sourceFingerprint)
          ..add('sourceStandingRevision', sourceStandingRevision)
          ..add('status', status))
        .toString();
  }
}

class StandingDecisionViewBuilder
    implements Builder<StandingDecisionView, StandingDecisionViewBuilder> {
  _$StandingDecisionView? _$v;

  String? _actorId;
  String? get actorId => _$this._actorId;
  set actorId(String? actorId) => _$this._actorId = actorId;

  int? _decisionRevision;
  int? get decisionRevision => _$this._decisionRevision;
  set decisionRevision(int? decisionRevision) =>
      _$this._decisionRevision = decisionRevision;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  ListBuilder<String>? _orderedTeamIds;
  ListBuilder<String> get orderedTeamIds =>
      _$this._orderedTeamIds ??= ListBuilder<String>();
  set orderedTeamIds(ListBuilder<String>? orderedTeamIds) =>
      _$this._orderedTeamIds = orderedTeamIds;

  String? _policyVersion;
  String? get policyVersion => _$this._policyVersion;
  set policyVersion(String? policyVersion) =>
      _$this._policyVersion = policyVersion;

  String? _reason;
  String? get reason => _$this._reason;
  set reason(String? reason) => _$this._reason = reason;

  DateTime? _recordedAt;
  DateTime? get recordedAt => _$this._recordedAt;
  set recordedAt(DateTime? recordedAt) => _$this._recordedAt = recordedAt;

  String? _sourceFingerprint;
  String? get sourceFingerprint => _$this._sourceFingerprint;
  set sourceFingerprint(String? sourceFingerprint) =>
      _$this._sourceFingerprint = sourceFingerprint;

  int? _sourceStandingRevision;
  int? get sourceStandingRevision => _$this._sourceStandingRevision;
  set sourceStandingRevision(int? sourceStandingRevision) =>
      _$this._sourceStandingRevision = sourceStandingRevision;

  StandingDecisionViewStatusEnum? _status;
  StandingDecisionViewStatusEnum? get status => _$this._status;
  set status(StandingDecisionViewStatusEnum? status) => _$this._status = status;

  StandingDecisionViewBuilder() {
    StandingDecisionView._defaults(this);
  }

  StandingDecisionViewBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _actorId = $v.actorId;
      _decisionRevision = $v.decisionRevision;
      _id = $v.id;
      _orderedTeamIds = $v.orderedTeamIds.toBuilder();
      _policyVersion = $v.policyVersion;
      _reason = $v.reason;
      _recordedAt = $v.recordedAt;
      _sourceFingerprint = $v.sourceFingerprint;
      _sourceStandingRevision = $v.sourceStandingRevision;
      _status = $v.status;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(StandingDecisionView other) {
    _$v = other as _$StandingDecisionView;
  }

  @override
  void update(void Function(StandingDecisionViewBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  StandingDecisionView build() => _build();

  _$StandingDecisionView _build() {
    _$StandingDecisionView _$result;
    try {
      _$result =
          _$v ??
          _$StandingDecisionView._(
            actorId: BuiltValueNullFieldError.checkNotNull(
              actorId,
              r'StandingDecisionView',
              'actorId',
            ),
            decisionRevision: BuiltValueNullFieldError.checkNotNull(
              decisionRevision,
              r'StandingDecisionView',
              'decisionRevision',
            ),
            id: BuiltValueNullFieldError.checkNotNull(
              id,
              r'StandingDecisionView',
              'id',
            ),
            orderedTeamIds: orderedTeamIds.build(),
            policyVersion: BuiltValueNullFieldError.checkNotNull(
              policyVersion,
              r'StandingDecisionView',
              'policyVersion',
            ),
            reason: BuiltValueNullFieldError.checkNotNull(
              reason,
              r'StandingDecisionView',
              'reason',
            ),
            recordedAt: BuiltValueNullFieldError.checkNotNull(
              recordedAt,
              r'StandingDecisionView',
              'recordedAt',
            ),
            sourceFingerprint: BuiltValueNullFieldError.checkNotNull(
              sourceFingerprint,
              r'StandingDecisionView',
              'sourceFingerprint',
            ),
            sourceStandingRevision: BuiltValueNullFieldError.checkNotNull(
              sourceStandingRevision,
              r'StandingDecisionView',
              'sourceStandingRevision',
            ),
            status: BuiltValueNullFieldError.checkNotNull(
              status,
              r'StandingDecisionView',
              'status',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'orderedTeamIds';
        orderedTeamIds.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'StandingDecisionView',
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
