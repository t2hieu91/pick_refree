// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rally_payload.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RallyPayload extends RallyPayload {
  @override
  final String winningTeamId;

  factory _$RallyPayload([void Function(RallyPayloadBuilder)? updates]) =>
      (RallyPayloadBuilder()..update(updates))._build();

  _$RallyPayload._({required this.winningTeamId}) : super._();
  @override
  RallyPayload rebuild(void Function(RallyPayloadBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RallyPayloadBuilder toBuilder() => RallyPayloadBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RallyPayload && winningTeamId == other.winningTeamId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, winningTeamId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'RallyPayload',
    )..add('winningTeamId', winningTeamId)).toString();
  }
}

class RallyPayloadBuilder
    implements Builder<RallyPayload, RallyPayloadBuilder> {
  _$RallyPayload? _$v;

  String? _winningTeamId;
  String? get winningTeamId => _$this._winningTeamId;
  set winningTeamId(String? winningTeamId) =>
      _$this._winningTeamId = winningTeamId;

  RallyPayloadBuilder() {
    RallyPayload._defaults(this);
  }

  RallyPayloadBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _winningTeamId = $v.winningTeamId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RallyPayload other) {
    _$v = other as _$RallyPayload;
  }

  @override
  void update(void Function(RallyPayloadBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RallyPayload build() => _build();

  _$RallyPayload _build() {
    final _$result =
        _$v ??
        _$RallyPayload._(
          winningTeamId: BuiltValueNullFieldError.checkNotNull(
            winningTeamId,
            r'RallyPayload',
            'winningTeamId',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
