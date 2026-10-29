// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bracket_slot_view.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const BracketSlotViewResolutionStateEnum
_$bracketSlotViewResolutionStateEnum_UNRESOLVED =
    const BracketSlotViewResolutionStateEnum._('UNRESOLVED');
const BracketSlotViewResolutionStateEnum
_$bracketSlotViewResolutionStateEnum_CURRENT =
    const BracketSlotViewResolutionStateEnum._('CURRENT');
const BracketSlotViewResolutionStateEnum
_$bracketSlotViewResolutionStateEnum_NEEDS_REVIEW =
    const BracketSlotViewResolutionStateEnum._('NEEDS_REVIEW');
const BracketSlotViewResolutionStateEnum
_$bracketSlotViewResolutionStateEnum_BLOCKED =
    const BracketSlotViewResolutionStateEnum._('BLOCKED');

BracketSlotViewResolutionStateEnum _$bracketSlotViewResolutionStateEnumValueOf(
  String name,
) {
  switch (name) {
    case 'UNRESOLVED':
      return _$bracketSlotViewResolutionStateEnum_UNRESOLVED;
    case 'CURRENT':
      return _$bracketSlotViewResolutionStateEnum_CURRENT;
    case 'NEEDS_REVIEW':
      return _$bracketSlotViewResolutionStateEnum_NEEDS_REVIEW;
    case 'BLOCKED':
      return _$bracketSlotViewResolutionStateEnum_BLOCKED;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<BracketSlotViewResolutionStateEnum>
_$bracketSlotViewResolutionStateEnumValues =
    BuiltSet<BracketSlotViewResolutionStateEnum>(
      const <BracketSlotViewResolutionStateEnum>[
        _$bracketSlotViewResolutionStateEnum_UNRESOLVED,
        _$bracketSlotViewResolutionStateEnum_CURRENT,
        _$bracketSlotViewResolutionStateEnum_NEEDS_REVIEW,
        _$bracketSlotViewResolutionStateEnum_BLOCKED,
      ],
    );

Serializer<BracketSlotViewResolutionStateEnum>
_$bracketSlotViewResolutionStateEnumSerializer =
    _$BracketSlotViewResolutionStateEnumSerializer();

class _$BracketSlotViewResolutionStateEnumSerializer
    implements PrimitiveSerializer<BracketSlotViewResolutionStateEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'UNRESOLVED': 'UNRESOLVED',
    'CURRENT': 'CURRENT',
    'NEEDS_REVIEW': 'NEEDS_REVIEW',
    'BLOCKED': 'BLOCKED',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'UNRESOLVED': 'UNRESOLVED',
    'CURRENT': 'CURRENT',
    'NEEDS_REVIEW': 'NEEDS_REVIEW',
    'BLOCKED': 'BLOCKED',
  };

  @override
  final Iterable<Type> types = const <Type>[BracketSlotViewResolutionStateEnum];
  @override
  final String wireName = 'BracketSlotViewResolutionStateEnum';

  @override
  Object serialize(
    Serializers serializers,
    BracketSlotViewResolutionStateEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  BracketSlotViewResolutionStateEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => BracketSlotViewResolutionStateEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$BracketSlotView extends BracketSlotView {
  @override
  final String? candidateTeamId;
  @override
  final String? effectiveTeamId;
  @override
  final String? observedSourceFingerprint;
  @override
  final BracketOverrideDecision? overrideDecision;
  @override
  final String? resolutionReason;
  @override
  final int? resolutionRevision;
  @override
  final BracketSlotViewResolutionStateEnum? resolutionState;
  @override
  final String? resolvedSourceFingerprint;
  @override
  final String slotId;
  @override
  final ModelSource source_;
  @override
  final BuiltList<BracketSourceDependency>? sourceDependencies;

  factory _$BracketSlotView([void Function(BracketSlotViewBuilder)? updates]) =>
      (BracketSlotViewBuilder()..update(updates))._build();

  _$BracketSlotView._({
    this.candidateTeamId,
    this.effectiveTeamId,
    this.observedSourceFingerprint,
    this.overrideDecision,
    this.resolutionReason,
    this.resolutionRevision,
    this.resolutionState,
    this.resolvedSourceFingerprint,
    required this.slotId,
    required this.source_,
    this.sourceDependencies,
  }) : super._();
  @override
  BracketSlotView rebuild(void Function(BracketSlotViewBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BracketSlotViewBuilder toBuilder() => BracketSlotViewBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BracketSlotView &&
        candidateTeamId == other.candidateTeamId &&
        effectiveTeamId == other.effectiveTeamId &&
        observedSourceFingerprint == other.observedSourceFingerprint &&
        overrideDecision == other.overrideDecision &&
        resolutionReason == other.resolutionReason &&
        resolutionRevision == other.resolutionRevision &&
        resolutionState == other.resolutionState &&
        resolvedSourceFingerprint == other.resolvedSourceFingerprint &&
        slotId == other.slotId &&
        source_ == other.source_ &&
        sourceDependencies == other.sourceDependencies;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, candidateTeamId.hashCode);
    _$hash = $jc(_$hash, effectiveTeamId.hashCode);
    _$hash = $jc(_$hash, observedSourceFingerprint.hashCode);
    _$hash = $jc(_$hash, overrideDecision.hashCode);
    _$hash = $jc(_$hash, resolutionReason.hashCode);
    _$hash = $jc(_$hash, resolutionRevision.hashCode);
    _$hash = $jc(_$hash, resolutionState.hashCode);
    _$hash = $jc(_$hash, resolvedSourceFingerprint.hashCode);
    _$hash = $jc(_$hash, slotId.hashCode);
    _$hash = $jc(_$hash, source_.hashCode);
    _$hash = $jc(_$hash, sourceDependencies.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BracketSlotView')
          ..add('candidateTeamId', candidateTeamId)
          ..add('effectiveTeamId', effectiveTeamId)
          ..add('observedSourceFingerprint', observedSourceFingerprint)
          ..add('overrideDecision', overrideDecision)
          ..add('resolutionReason', resolutionReason)
          ..add('resolutionRevision', resolutionRevision)
          ..add('resolutionState', resolutionState)
          ..add('resolvedSourceFingerprint', resolvedSourceFingerprint)
          ..add('slotId', slotId)
          ..add('source_', source_)
          ..add('sourceDependencies', sourceDependencies))
        .toString();
  }
}

class BracketSlotViewBuilder
    implements Builder<BracketSlotView, BracketSlotViewBuilder> {
  _$BracketSlotView? _$v;

  String? _candidateTeamId;
  String? get candidateTeamId => _$this._candidateTeamId;
  set candidateTeamId(String? candidateTeamId) =>
      _$this._candidateTeamId = candidateTeamId;

  String? _effectiveTeamId;
  String? get effectiveTeamId => _$this._effectiveTeamId;
  set effectiveTeamId(String? effectiveTeamId) =>
      _$this._effectiveTeamId = effectiveTeamId;

  String? _observedSourceFingerprint;
  String? get observedSourceFingerprint => _$this._observedSourceFingerprint;
  set observedSourceFingerprint(String? observedSourceFingerprint) =>
      _$this._observedSourceFingerprint = observedSourceFingerprint;

  BracketOverrideDecisionBuilder? _overrideDecision;
  BracketOverrideDecisionBuilder get overrideDecision =>
      _$this._overrideDecision ??= BracketOverrideDecisionBuilder();
  set overrideDecision(BracketOverrideDecisionBuilder? overrideDecision) =>
      _$this._overrideDecision = overrideDecision;

  String? _resolutionReason;
  String? get resolutionReason => _$this._resolutionReason;
  set resolutionReason(String? resolutionReason) =>
      _$this._resolutionReason = resolutionReason;

  int? _resolutionRevision;
  int? get resolutionRevision => _$this._resolutionRevision;
  set resolutionRevision(int? resolutionRevision) =>
      _$this._resolutionRevision = resolutionRevision;

  BracketSlotViewResolutionStateEnum? _resolutionState;
  BracketSlotViewResolutionStateEnum? get resolutionState =>
      _$this._resolutionState;
  set resolutionState(BracketSlotViewResolutionStateEnum? resolutionState) =>
      _$this._resolutionState = resolutionState;

  String? _resolvedSourceFingerprint;
  String? get resolvedSourceFingerprint => _$this._resolvedSourceFingerprint;
  set resolvedSourceFingerprint(String? resolvedSourceFingerprint) =>
      _$this._resolvedSourceFingerprint = resolvedSourceFingerprint;

  String? _slotId;
  String? get slotId => _$this._slotId;
  set slotId(String? slotId) => _$this._slotId = slotId;

  ModelSourceBuilder? _source_;
  ModelSourceBuilder get source_ => _$this._source_ ??= ModelSourceBuilder();
  set source_(ModelSourceBuilder? source_) => _$this._source_ = source_;

  ListBuilder<BracketSourceDependency>? _sourceDependencies;
  ListBuilder<BracketSourceDependency> get sourceDependencies =>
      _$this._sourceDependencies ??= ListBuilder<BracketSourceDependency>();
  set sourceDependencies(
    ListBuilder<BracketSourceDependency>? sourceDependencies,
  ) => _$this._sourceDependencies = sourceDependencies;

  BracketSlotViewBuilder() {
    BracketSlotView._defaults(this);
  }

  BracketSlotViewBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _candidateTeamId = $v.candidateTeamId;
      _effectiveTeamId = $v.effectiveTeamId;
      _observedSourceFingerprint = $v.observedSourceFingerprint;
      _overrideDecision = $v.overrideDecision?.toBuilder();
      _resolutionReason = $v.resolutionReason;
      _resolutionRevision = $v.resolutionRevision;
      _resolutionState = $v.resolutionState;
      _resolvedSourceFingerprint = $v.resolvedSourceFingerprint;
      _slotId = $v.slotId;
      _source_ = $v.source_.toBuilder();
      _sourceDependencies = $v.sourceDependencies?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BracketSlotView other) {
    _$v = other as _$BracketSlotView;
  }

  @override
  void update(void Function(BracketSlotViewBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BracketSlotView build() => _build();

  _$BracketSlotView _build() {
    _$BracketSlotView _$result;
    try {
      _$result =
          _$v ??
          _$BracketSlotView._(
            candidateTeamId: candidateTeamId,
            effectiveTeamId: effectiveTeamId,
            observedSourceFingerprint: observedSourceFingerprint,
            overrideDecision: _overrideDecision?.build(),
            resolutionReason: resolutionReason,
            resolutionRevision: resolutionRevision,
            resolutionState: resolutionState,
            resolvedSourceFingerprint: resolvedSourceFingerprint,
            slotId: BuiltValueNullFieldError.checkNotNull(
              slotId,
              r'BracketSlotView',
              'slotId',
            ),
            source_: source_.build(),
            sourceDependencies: _sourceDependencies?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'overrideDecision';
        _overrideDecision?.build();

        _$failedField = 'source_';
        source_.build();
        _$failedField = 'sourceDependencies';
        _sourceDependencies?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'BracketSlotView',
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
