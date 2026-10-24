// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'undo_payload.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$UndoPayload extends UndoPayload {
  @override
  final String? reason;
  @override
  final String targetEventId;

  factory _$UndoPayload([void Function(UndoPayloadBuilder)? updates]) =>
      (UndoPayloadBuilder()..update(updates))._build();

  _$UndoPayload._({this.reason, required this.targetEventId}) : super._();
  @override
  UndoPayload rebuild(void Function(UndoPayloadBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  UndoPayloadBuilder toBuilder() => UndoPayloadBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UndoPayload &&
        reason == other.reason &&
        targetEventId == other.targetEventId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jc(_$hash, targetEventId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'UndoPayload')
          ..add('reason', reason)
          ..add('targetEventId', targetEventId))
        .toString();
  }
}

class UndoPayloadBuilder implements Builder<UndoPayload, UndoPayloadBuilder> {
  _$UndoPayload? _$v;

  String? _reason;
  String? get reason => _$this._reason;
  set reason(String? reason) => _$this._reason = reason;

  String? _targetEventId;
  String? get targetEventId => _$this._targetEventId;
  set targetEventId(String? targetEventId) =>
      _$this._targetEventId = targetEventId;

  UndoPayloadBuilder() {
    UndoPayload._defaults(this);
  }

  UndoPayloadBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _reason = $v.reason;
      _targetEventId = $v.targetEventId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(UndoPayload other) {
    _$v = other as _$UndoPayload;
  }

  @override
  void update(void Function(UndoPayloadBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  UndoPayload build() => _build();

  _$UndoPayload _build() {
    final _$result =
        _$v ??
        _$UndoPayload._(
          reason: reason,
          targetEventId: BuiltValueNullFieldError.checkNotNull(
            targetEventId,
            r'UndoPayload',
            'targetEventId',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
