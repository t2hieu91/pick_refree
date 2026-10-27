// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bracket_slot.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BracketSlot extends BracketSlot {
  @override
  final String slotId;
  @override
  final ModelSource source_;

  factory _$BracketSlot([void Function(BracketSlotBuilder)? updates]) =>
      (BracketSlotBuilder()..update(updates))._build();

  _$BracketSlot._({required this.slotId, required this.source_}) : super._();
  @override
  BracketSlot rebuild(void Function(BracketSlotBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BracketSlotBuilder toBuilder() => BracketSlotBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BracketSlot &&
        slotId == other.slotId &&
        source_ == other.source_;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, slotId.hashCode);
    _$hash = $jc(_$hash, source_.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BracketSlot')
          ..add('slotId', slotId)
          ..add('source_', source_))
        .toString();
  }
}

class BracketSlotBuilder implements Builder<BracketSlot, BracketSlotBuilder> {
  _$BracketSlot? _$v;

  String? _slotId;
  String? get slotId => _$this._slotId;
  set slotId(String? slotId) => _$this._slotId = slotId;

  ModelSourceBuilder? _source_;
  ModelSourceBuilder get source_ => _$this._source_ ??= ModelSourceBuilder();
  set source_(ModelSourceBuilder? source_) => _$this._source_ = source_;

  BracketSlotBuilder() {
    BracketSlot._defaults(this);
  }

  BracketSlotBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _slotId = $v.slotId;
      _source_ = $v.source_.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BracketSlot other) {
    _$v = other as _$BracketSlot;
  }

  @override
  void update(void Function(BracketSlotBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BracketSlot build() => _build();

  _$BracketSlot _build() {
    _$BracketSlot _$result;
    try {
      _$result =
          _$v ??
          _$BracketSlot._(
            slotId: BuiltValueNullFieldError.checkNotNull(
              slotId,
              r'BracketSlot',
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
          r'BracketSlot',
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
