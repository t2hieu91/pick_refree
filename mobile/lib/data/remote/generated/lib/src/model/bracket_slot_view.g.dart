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
  final String? effectiveTeamId;
  @override
  final int? resolutionRevision;
  @override
  final BracketSlotViewResolutionStateEnum? resolutionState;
  @override
  final String slotId;
  @override
  final ModelSource source_;

  factory _$BracketSlotView([void Function(BracketSlotViewBuilder)? updates]) =>
      (BracketSlotViewBuilder()..update(updates))._build();

  _$BracketSlotView._({
    this.effectiveTeamId,
    this.resolutionRevision,
    this.resolutionState,
    required this.slotId,
    required this.source_,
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
        effectiveTeamId == other.effectiveTeamId &&
        resolutionRevision == other.resolutionRevision &&
        resolutionState == other.resolutionState &&
        slotId == other.slotId &&
        source_ == other.source_;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, effectiveTeamId.hashCode);
    _$hash = $jc(_$hash, resolutionRevision.hashCode);
    _$hash = $jc(_$hash, resolutionState.hashCode);
    _$hash = $jc(_$hash, slotId.hashCode);
    _$hash = $jc(_$hash, source_.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BracketSlotView')
          ..add('effectiveTeamId', effectiveTeamId)
          ..add('resolutionRevision', resolutionRevision)
          ..add('resolutionState', resolutionState)
          ..add('slotId', slotId)
          ..add('source_', source_))
        .toString();
  }
}

class BracketSlotViewBuilder
    implements Builder<BracketSlotView, BracketSlotViewBuilder> {
  _$BracketSlotView? _$v;

  String? _effectiveTeamId;
  String? get effectiveTeamId => _$this._effectiveTeamId;
  set effectiveTeamId(String? effectiveTeamId) =>
      _$this._effectiveTeamId = effectiveTeamId;

  int? _resolutionRevision;
  int? get resolutionRevision => _$this._resolutionRevision;
  set resolutionRevision(int? resolutionRevision) =>
      _$this._resolutionRevision = resolutionRevision;

  BracketSlotViewResolutionStateEnum? _resolutionState;
  BracketSlotViewResolutionStateEnum? get resolutionState =>
      _$this._resolutionState;
  set resolutionState(BracketSlotViewResolutionStateEnum? resolutionState) =>
      _$this._resolutionState = resolutionState;

  String? _slotId;
  String? get slotId => _$this._slotId;
  set slotId(String? slotId) => _$this._slotId = slotId;

  ModelSourceBuilder? _source_;
  ModelSourceBuilder get source_ => _$this._source_ ??= ModelSourceBuilder();
  set source_(ModelSourceBuilder? source_) => _$this._source_ = source_;

  BracketSlotViewBuilder() {
    BracketSlotView._defaults(this);
  }

  BracketSlotViewBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _effectiveTeamId = $v.effectiveTeamId;
      _resolutionRevision = $v.resolutionRevision;
      _resolutionState = $v.resolutionState;
      _slotId = $v.slotId;
      _source_ = $v.source_.toBuilder();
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
            effectiveTeamId: effectiveTeamId,
            resolutionRevision: resolutionRevision,
            resolutionState: resolutionState,
            slotId: BuiltValueNullFieldError.checkNotNull(
              slotId,
              r'BracketSlotView',
              'slotId',
            ),
            source_: source_.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'source_';
        source_.build();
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
