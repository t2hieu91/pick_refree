// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bracket_match_view.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const BracketMatchViewLifecycleEnum
_$bracketMatchViewLifecycleEnum_NOT_STARTED =
    const BracketMatchViewLifecycleEnum._('NOT_STARTED');
const BracketMatchViewLifecycleEnum
_$bracketMatchViewLifecycleEnum_IN_PROGRESS =
    const BracketMatchViewLifecycleEnum._('IN_PROGRESS');
const BracketMatchViewLifecycleEnum _$bracketMatchViewLifecycleEnum_FINISHED =
    const BracketMatchViewLifecycleEnum._('FINISHED');

BracketMatchViewLifecycleEnum _$bracketMatchViewLifecycleEnumValueOf(
  String name,
) {
  switch (name) {
    case 'NOT_STARTED':
      return _$bracketMatchViewLifecycleEnum_NOT_STARTED;
    case 'IN_PROGRESS':
      return _$bracketMatchViewLifecycleEnum_IN_PROGRESS;
    case 'FINISHED':
      return _$bracketMatchViewLifecycleEnum_FINISHED;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<BracketMatchViewLifecycleEnum>
_$bracketMatchViewLifecycleEnumValues = BuiltSet<BracketMatchViewLifecycleEnum>(
  const <BracketMatchViewLifecycleEnum>[
    _$bracketMatchViewLifecycleEnum_NOT_STARTED,
    _$bracketMatchViewLifecycleEnum_IN_PROGRESS,
    _$bracketMatchViewLifecycleEnum_FINISHED,
  ],
);

Serializer<BracketMatchViewLifecycleEnum>
_$bracketMatchViewLifecycleEnumSerializer =
    _$BracketMatchViewLifecycleEnumSerializer();

class _$BracketMatchViewLifecycleEnumSerializer
    implements PrimitiveSerializer<BracketMatchViewLifecycleEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'NOT_STARTED': 'NOT_STARTED',
    'IN_PROGRESS': 'IN_PROGRESS',
    'FINISHED': 'FINISHED',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'NOT_STARTED': 'NOT_STARTED',
    'IN_PROGRESS': 'IN_PROGRESS',
    'FINISHED': 'FINISHED',
  };

  @override
  final Iterable<Type> types = const <Type>[BracketMatchViewLifecycleEnum];
  @override
  final String wireName = 'BracketMatchViewLifecycleEnum';

  @override
  Object serialize(
    Serializers serializers,
    BracketMatchViewLifecycleEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  BracketMatchViewLifecycleEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => BracketMatchViewLifecycleEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$BracketMatchView extends BracketMatchView {
  @override
  final bool? executionProtected;
  @override
  final BracketMatchViewLifecycleEnum lifecycle;
  @override
  final bool? managementLocked;
  @override
  final String matchId;
  @override
  final int matchRevision;
  @override
  final String roundKey;
  @override
  final BracketSlotView slotA;
  @override
  final BracketSlotView slotB;

  factory _$BracketMatchView([
    void Function(BracketMatchViewBuilder)? updates,
  ]) => (BracketMatchViewBuilder()..update(updates))._build();

  _$BracketMatchView._({
    this.executionProtected,
    required this.lifecycle,
    this.managementLocked,
    required this.matchId,
    required this.matchRevision,
    required this.roundKey,
    required this.slotA,
    required this.slotB,
  }) : super._();
  @override
  BracketMatchView rebuild(void Function(BracketMatchViewBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BracketMatchViewBuilder toBuilder() =>
      BracketMatchViewBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BracketMatchView &&
        executionProtected == other.executionProtected &&
        lifecycle == other.lifecycle &&
        managementLocked == other.managementLocked &&
        matchId == other.matchId &&
        matchRevision == other.matchRevision &&
        roundKey == other.roundKey &&
        slotA == other.slotA &&
        slotB == other.slotB;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, executionProtected.hashCode);
    _$hash = $jc(_$hash, lifecycle.hashCode);
    _$hash = $jc(_$hash, managementLocked.hashCode);
    _$hash = $jc(_$hash, matchId.hashCode);
    _$hash = $jc(_$hash, matchRevision.hashCode);
    _$hash = $jc(_$hash, roundKey.hashCode);
    _$hash = $jc(_$hash, slotA.hashCode);
    _$hash = $jc(_$hash, slotB.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BracketMatchView')
          ..add('executionProtected', executionProtected)
          ..add('lifecycle', lifecycle)
          ..add('managementLocked', managementLocked)
          ..add('matchId', matchId)
          ..add('matchRevision', matchRevision)
          ..add('roundKey', roundKey)
          ..add('slotA', slotA)
          ..add('slotB', slotB))
        .toString();
  }
}

class BracketMatchViewBuilder
    implements Builder<BracketMatchView, BracketMatchViewBuilder> {
  _$BracketMatchView? _$v;

  bool? _executionProtected;
  bool? get executionProtected => _$this._executionProtected;
  set executionProtected(bool? executionProtected) =>
      _$this._executionProtected = executionProtected;

  BracketMatchViewLifecycleEnum? _lifecycle;
  BracketMatchViewLifecycleEnum? get lifecycle => _$this._lifecycle;
  set lifecycle(BracketMatchViewLifecycleEnum? lifecycle) =>
      _$this._lifecycle = lifecycle;

  bool? _managementLocked;
  bool? get managementLocked => _$this._managementLocked;
  set managementLocked(bool? managementLocked) =>
      _$this._managementLocked = managementLocked;

  String? _matchId;
  String? get matchId => _$this._matchId;
  set matchId(String? matchId) => _$this._matchId = matchId;

  int? _matchRevision;
  int? get matchRevision => _$this._matchRevision;
  set matchRevision(int? matchRevision) =>
      _$this._matchRevision = matchRevision;

  String? _roundKey;
  String? get roundKey => _$this._roundKey;
  set roundKey(String? roundKey) => _$this._roundKey = roundKey;

  BracketSlotViewBuilder? _slotA;
  BracketSlotViewBuilder get slotA =>
      _$this._slotA ??= BracketSlotViewBuilder();
  set slotA(BracketSlotViewBuilder? slotA) => _$this._slotA = slotA;

  BracketSlotViewBuilder? _slotB;
  BracketSlotViewBuilder get slotB =>
      _$this._slotB ??= BracketSlotViewBuilder();
  set slotB(BracketSlotViewBuilder? slotB) => _$this._slotB = slotB;

  BracketMatchViewBuilder() {
    BracketMatchView._defaults(this);
  }

  BracketMatchViewBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _executionProtected = $v.executionProtected;
      _lifecycle = $v.lifecycle;
      _managementLocked = $v.managementLocked;
      _matchId = $v.matchId;
      _matchRevision = $v.matchRevision;
      _roundKey = $v.roundKey;
      _slotA = $v.slotA.toBuilder();
      _slotB = $v.slotB.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BracketMatchView other) {
    _$v = other as _$BracketMatchView;
  }

  @override
  void update(void Function(BracketMatchViewBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BracketMatchView build() => _build();

  _$BracketMatchView _build() {
    _$BracketMatchView _$result;
    try {
      _$result =
          _$v ??
          _$BracketMatchView._(
            executionProtected: executionProtected,
            lifecycle: BuiltValueNullFieldError.checkNotNull(
              lifecycle,
              r'BracketMatchView',
              'lifecycle',
            ),
            managementLocked: managementLocked,
            matchId: BuiltValueNullFieldError.checkNotNull(
              matchId,
              r'BracketMatchView',
              'matchId',
            ),
            matchRevision: BuiltValueNullFieldError.checkNotNull(
              matchRevision,
              r'BracketMatchView',
              'matchRevision',
            ),
            roundKey: BuiltValueNullFieldError.checkNotNull(
              roundKey,
              r'BracketMatchView',
              'roundKey',
            ),
            slotA: slotA.build(),
            slotB: slotB.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'slotA';
        slotA.build();
        _$failedField = 'slotB';
        slotB.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'BracketMatchView',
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
