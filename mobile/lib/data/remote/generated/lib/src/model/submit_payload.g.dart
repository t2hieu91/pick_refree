// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'submit_payload.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SubmitPayload extends SubmitPayload {
  @override
  final int confirmedEventSeq;
  @override
  final BuiltList<GameScore> gameScores;
  @override
  final String winningTeamId;

  factory _$SubmitPayload([void Function(SubmitPayloadBuilder)? updates]) =>
      (SubmitPayloadBuilder()..update(updates))._build();

  _$SubmitPayload._({
    required this.confirmedEventSeq,
    required this.gameScores,
    required this.winningTeamId,
  }) : super._();
  @override
  SubmitPayload rebuild(void Function(SubmitPayloadBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SubmitPayloadBuilder toBuilder() => SubmitPayloadBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SubmitPayload &&
        confirmedEventSeq == other.confirmedEventSeq &&
        gameScores == other.gameScores &&
        winningTeamId == other.winningTeamId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, confirmedEventSeq.hashCode);
    _$hash = $jc(_$hash, gameScores.hashCode);
    _$hash = $jc(_$hash, winningTeamId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SubmitPayload')
          ..add('confirmedEventSeq', confirmedEventSeq)
          ..add('gameScores', gameScores)
          ..add('winningTeamId', winningTeamId))
        .toString();
  }
}

class SubmitPayloadBuilder
    implements Builder<SubmitPayload, SubmitPayloadBuilder> {
  _$SubmitPayload? _$v;

  int? _confirmedEventSeq;
  int? get confirmedEventSeq => _$this._confirmedEventSeq;
  set confirmedEventSeq(int? confirmedEventSeq) =>
      _$this._confirmedEventSeq = confirmedEventSeq;

  ListBuilder<GameScore>? _gameScores;
  ListBuilder<GameScore> get gameScores =>
      _$this._gameScores ??= ListBuilder<GameScore>();
  set gameScores(ListBuilder<GameScore>? gameScores) =>
      _$this._gameScores = gameScores;

  String? _winningTeamId;
  String? get winningTeamId => _$this._winningTeamId;
  set winningTeamId(String? winningTeamId) =>
      _$this._winningTeamId = winningTeamId;

  SubmitPayloadBuilder() {
    SubmitPayload._defaults(this);
  }

  SubmitPayloadBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _confirmedEventSeq = $v.confirmedEventSeq;
      _gameScores = $v.gameScores.toBuilder();
      _winningTeamId = $v.winningTeamId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SubmitPayload other) {
    _$v = other as _$SubmitPayload;
  }

  @override
  void update(void Function(SubmitPayloadBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SubmitPayload build() => _build();

  _$SubmitPayload _build() {
    _$SubmitPayload _$result;
    try {
      _$result =
          _$v ??
          _$SubmitPayload._(
            confirmedEventSeq: BuiltValueNullFieldError.checkNotNull(
              confirmedEventSeq,
              r'SubmitPayload',
              'confirmedEventSeq',
            ),
            gameScores: gameScores.build(),
            winningTeamId: BuiltValueNullFieldError.checkNotNull(
              winningTeamId,
              r'SubmitPayload',
              'winningTeamId',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'gameScores';
        gameScores.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'SubmitPayload',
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
