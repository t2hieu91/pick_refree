// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'timer_end_payload.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TimerEndPayload extends TimerEndPayload {
  @override
  final DateTime endedAt;
  @override
  final String startEventId;

  factory _$TimerEndPayload([void Function(TimerEndPayloadBuilder)? updates]) =>
      (TimerEndPayloadBuilder()..update(updates))._build();

  _$TimerEndPayload._({required this.endedAt, required this.startEventId})
    : super._();
  @override
  TimerEndPayload rebuild(void Function(TimerEndPayloadBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TimerEndPayloadBuilder toBuilder() => TimerEndPayloadBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TimerEndPayload &&
        endedAt == other.endedAt &&
        startEventId == other.startEventId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, endedAt.hashCode);
    _$hash = $jc(_$hash, startEventId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'TimerEndPayload')
          ..add('endedAt', endedAt)
          ..add('startEventId', startEventId))
        .toString();
  }
}

class TimerEndPayloadBuilder
    implements Builder<TimerEndPayload, TimerEndPayloadBuilder> {
  _$TimerEndPayload? _$v;

  DateTime? _endedAt;
  DateTime? get endedAt => _$this._endedAt;
  set endedAt(DateTime? endedAt) => _$this._endedAt = endedAt;

  String? _startEventId;
  String? get startEventId => _$this._startEventId;
  set startEventId(String? startEventId) => _$this._startEventId = startEventId;

  TimerEndPayloadBuilder() {
    TimerEndPayload._defaults(this);
  }

  TimerEndPayloadBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _endedAt = $v.endedAt;
      _startEventId = $v.startEventId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TimerEndPayload other) {
    _$v = other as _$TimerEndPayload;
  }

  @override
  void update(void Function(TimerEndPayloadBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TimerEndPayload build() => _build();

  _$TimerEndPayload _build() {
    final _$result =
        _$v ??
        _$TimerEndPayload._(
          endedAt: BuiltValueNullFieldError.checkNotNull(
            endedAt,
            r'TimerEndPayload',
            'endedAt',
          ),
          startEventId: BuiltValueNullFieldError.checkNotNull(
            startEventId,
            r'TimerEndPayload',
            'startEventId',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
