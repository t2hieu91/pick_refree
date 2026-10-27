// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'direct_team_payload.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$DirectTeamPayload extends DirectTeamPayload {
  @override
  final String teamId;

  factory _$DirectTeamPayload([
    void Function(DirectTeamPayloadBuilder)? updates,
  ]) => (DirectTeamPayloadBuilder()..update(updates))._build();

  _$DirectTeamPayload._({required this.teamId}) : super._();
  @override
  DirectTeamPayload rebuild(void Function(DirectTeamPayloadBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  DirectTeamPayloadBuilder toBuilder() =>
      DirectTeamPayloadBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is DirectTeamPayload && teamId == other.teamId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, teamId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'DirectTeamPayload',
    )..add('teamId', teamId)).toString();
  }
}

class DirectTeamPayloadBuilder
    implements Builder<DirectTeamPayload, DirectTeamPayloadBuilder> {
  _$DirectTeamPayload? _$v;

  String? _teamId;
  String? get teamId => _$this._teamId;
  set teamId(String? teamId) => _$this._teamId = teamId;

  DirectTeamPayloadBuilder() {
    DirectTeamPayload._defaults(this);
  }

  DirectTeamPayloadBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _teamId = $v.teamId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(DirectTeamPayload other) {
    _$v = other as _$DirectTeamPayload;
  }

  @override
  void update(void Function(DirectTeamPayloadBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  DirectTeamPayload build() => _build();

  _$DirectTeamPayload _build() {
    final _$result =
        _$v ??
        _$DirectTeamPayload._(
          teamId: BuiltValueNullFieldError.checkNotNull(
            teamId,
            r'DirectTeamPayload',
            'teamId',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
