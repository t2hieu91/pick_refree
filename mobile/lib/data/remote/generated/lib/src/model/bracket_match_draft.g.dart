// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bracket_match_draft.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BracketMatchDraft extends BracketMatchDraft {
  @override
  final String matchId;
  @override
  final String roundKey;
  @override
  final BracketSlot slotA;
  @override
  final BracketSlot slotB;

  factory _$BracketMatchDraft([
    void Function(BracketMatchDraftBuilder)? updates,
  ]) => (BracketMatchDraftBuilder()..update(updates))._build();

  _$BracketMatchDraft._({
    required this.matchId,
    required this.roundKey,
    required this.slotA,
    required this.slotB,
  }) : super._();
  @override
  BracketMatchDraft rebuild(void Function(BracketMatchDraftBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BracketMatchDraftBuilder toBuilder() =>
      BracketMatchDraftBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BracketMatchDraft &&
        matchId == other.matchId &&
        roundKey == other.roundKey &&
        slotA == other.slotA &&
        slotB == other.slotB;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, matchId.hashCode);
    _$hash = $jc(_$hash, roundKey.hashCode);
    _$hash = $jc(_$hash, slotA.hashCode);
    _$hash = $jc(_$hash, slotB.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BracketMatchDraft')
          ..add('matchId', matchId)
          ..add('roundKey', roundKey)
          ..add('slotA', slotA)
          ..add('slotB', slotB))
        .toString();
  }
}

class BracketMatchDraftBuilder
    implements Builder<BracketMatchDraft, BracketMatchDraftBuilder> {
  _$BracketMatchDraft? _$v;

  String? _matchId;
  String? get matchId => _$this._matchId;
  set matchId(String? matchId) => _$this._matchId = matchId;

  String? _roundKey;
  String? get roundKey => _$this._roundKey;
  set roundKey(String? roundKey) => _$this._roundKey = roundKey;

  BracketSlotBuilder? _slotA;
  BracketSlotBuilder get slotA => _$this._slotA ??= BracketSlotBuilder();
  set slotA(BracketSlotBuilder? slotA) => _$this._slotA = slotA;

  BracketSlotBuilder? _slotB;
  BracketSlotBuilder get slotB => _$this._slotB ??= BracketSlotBuilder();
  set slotB(BracketSlotBuilder? slotB) => _$this._slotB = slotB;

  BracketMatchDraftBuilder() {
    BracketMatchDraft._defaults(this);
  }

  BracketMatchDraftBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _matchId = $v.matchId;
      _roundKey = $v.roundKey;
      _slotA = $v.slotA.toBuilder();
      _slotB = $v.slotB.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BracketMatchDraft other) {
    _$v = other as _$BracketMatchDraft;
  }

  @override
  void update(void Function(BracketMatchDraftBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BracketMatchDraft build() => _build();

  _$BracketMatchDraft _build() {
    _$BracketMatchDraft _$result;
    try {
      _$result =
          _$v ??
          _$BracketMatchDraft._(
            matchId: BuiltValueNullFieldError.checkNotNull(
              matchId,
              r'BracketMatchDraft',
              'matchId',
            ),
            roundKey: BuiltValueNullFieldError.checkNotNull(
              roundKey,
              r'BracketMatchDraft',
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
          r'BracketMatchDraft',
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
