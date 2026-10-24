// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'timeout_start_payload.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TimeoutStartPayload extends TimeoutStartPayload {
  @override
  final DateTime startedAt;
  @override
  final String teamId;

  factory _$TimeoutStartPayload([
    void Function(TimeoutStartPayloadBuilder)? updates,
  ]) => (TimeoutStartPayloadBuilder()..update(updates))._build();

  _$TimeoutStartPayload._({required this.startedAt, required this.teamId})
    : super._();
  @override
  TimeoutStartPayload rebuild(
    void Function(TimeoutStartPayloadBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  TimeoutStartPayloadBuilder toBuilder() =>
      TimeoutStartPayloadBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TimeoutStartPayload &&
        startedAt == other.startedAt &&
        teamId == other.teamId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, startedAt.hashCode);
    _$hash = $jc(_$hash, teamId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'TimeoutStartPayload')
          ..add('startedAt', startedAt)
          ..add('teamId', teamId))
        .toString();
  }
}

class TimeoutStartPayloadBuilder
    implements Builder<TimeoutStartPayload, TimeoutStartPayloadBuilder> {
  _$TimeoutStartPayload? _$v;

  DateTime? _startedAt;
  DateTime? get startedAt => _$this._startedAt;
  set startedAt(DateTime? startedAt) => _$this._startedAt = startedAt;

  String? _teamId;
  String? get teamId => _$this._teamId;
  set teamId(String? teamId) => _$this._teamId = teamId;

  TimeoutStartPayloadBuilder() {
    TimeoutStartPayload._defaults(this);
  }

  TimeoutStartPayloadBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _startedAt = $v.startedAt;
      _teamId = $v.teamId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TimeoutStartPayload other) {
    _$v = other as _$TimeoutStartPayload;
  }

  @override
  void update(void Function(TimeoutStartPayloadBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TimeoutStartPayload build() => _build();

  _$TimeoutStartPayload _build() {
    final _$result =
        _$v ??
        _$TimeoutStartPayload._(
          startedAt: BuiltValueNullFieldError.checkNotNull(
            startedAt,
            r'TimeoutStartPayload',
            'startedAt',
          ),
          teamId: BuiltValueNullFieldError.checkNotNull(
            teamId,
            r'TimeoutStartPayload',
            'teamId',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
