// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'match_history.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$MatchHistory extends MatchHistory {
  @override
  final BuiltList<BuiltMap<String, JsonObject?>> events;
  @override
  final int headEventSeq;
  @override
  final String matchId;
  @override
  final int matchRevision;
  @override
  final String recoveryGeneration;
  @override
  final int snapshotCursor;
  @override
  final String streamId;

  factory _$MatchHistory([void Function(MatchHistoryBuilder)? updates]) =>
      (MatchHistoryBuilder()..update(updates))._build();

  _$MatchHistory._({
    required this.events,
    required this.headEventSeq,
    required this.matchId,
    required this.matchRevision,
    required this.recoveryGeneration,
    required this.snapshotCursor,
    required this.streamId,
  }) : super._();
  @override
  MatchHistory rebuild(void Function(MatchHistoryBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  MatchHistoryBuilder toBuilder() => MatchHistoryBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is MatchHistory &&
        events == other.events &&
        headEventSeq == other.headEventSeq &&
        matchId == other.matchId &&
        matchRevision == other.matchRevision &&
        recoveryGeneration == other.recoveryGeneration &&
        snapshotCursor == other.snapshotCursor &&
        streamId == other.streamId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, events.hashCode);
    _$hash = $jc(_$hash, headEventSeq.hashCode);
    _$hash = $jc(_$hash, matchId.hashCode);
    _$hash = $jc(_$hash, matchRevision.hashCode);
    _$hash = $jc(_$hash, recoveryGeneration.hashCode);
    _$hash = $jc(_$hash, snapshotCursor.hashCode);
    _$hash = $jc(_$hash, streamId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'MatchHistory')
          ..add('events', events)
          ..add('headEventSeq', headEventSeq)
          ..add('matchId', matchId)
          ..add('matchRevision', matchRevision)
          ..add('recoveryGeneration', recoveryGeneration)
          ..add('snapshotCursor', snapshotCursor)
          ..add('streamId', streamId))
        .toString();
  }
}

class MatchHistoryBuilder
    implements Builder<MatchHistory, MatchHistoryBuilder> {
  _$MatchHistory? _$v;

  ListBuilder<BuiltMap<String, JsonObject?>>? _events;
  ListBuilder<BuiltMap<String, JsonObject?>> get events =>
      _$this._events ??= ListBuilder<BuiltMap<String, JsonObject?>>();
  set events(ListBuilder<BuiltMap<String, JsonObject?>>? events) =>
      _$this._events = events;

  int? _headEventSeq;
  int? get headEventSeq => _$this._headEventSeq;
  set headEventSeq(int? headEventSeq) => _$this._headEventSeq = headEventSeq;

  String? _matchId;
  String? get matchId => _$this._matchId;
  set matchId(String? matchId) => _$this._matchId = matchId;

  int? _matchRevision;
  int? get matchRevision => _$this._matchRevision;
  set matchRevision(int? matchRevision) =>
      _$this._matchRevision = matchRevision;

  String? _recoveryGeneration;
  String? get recoveryGeneration => _$this._recoveryGeneration;
  set recoveryGeneration(String? recoveryGeneration) =>
      _$this._recoveryGeneration = recoveryGeneration;

  int? _snapshotCursor;
  int? get snapshotCursor => _$this._snapshotCursor;
  set snapshotCursor(int? snapshotCursor) =>
      _$this._snapshotCursor = snapshotCursor;

  String? _streamId;
  String? get streamId => _$this._streamId;
  set streamId(String? streamId) => _$this._streamId = streamId;

  MatchHistoryBuilder() {
    MatchHistory._defaults(this);
  }

  MatchHistoryBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _events = $v.events.toBuilder();
      _headEventSeq = $v.headEventSeq;
      _matchId = $v.matchId;
      _matchRevision = $v.matchRevision;
      _recoveryGeneration = $v.recoveryGeneration;
      _snapshotCursor = $v.snapshotCursor;
      _streamId = $v.streamId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(MatchHistory other) {
    _$v = other as _$MatchHistory;
  }

  @override
  void update(void Function(MatchHistoryBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  MatchHistory build() => _build();

  _$MatchHistory _build() {
    _$MatchHistory _$result;
    try {
      _$result =
          _$v ??
          _$MatchHistory._(
            events: events.build(),
            headEventSeq: BuiltValueNullFieldError.checkNotNull(
              headEventSeq,
              r'MatchHistory',
              'headEventSeq',
            ),
            matchId: BuiltValueNullFieldError.checkNotNull(
              matchId,
              r'MatchHistory',
              'matchId',
            ),
            matchRevision: BuiltValueNullFieldError.checkNotNull(
              matchRevision,
              r'MatchHistory',
              'matchRevision',
            ),
            recoveryGeneration: BuiltValueNullFieldError.checkNotNull(
              recoveryGeneration,
              r'MatchHistory',
              'recoveryGeneration',
            ),
            snapshotCursor: BuiltValueNullFieldError.checkNotNull(
              snapshotCursor,
              r'MatchHistory',
              'snapshotCursor',
            ),
            streamId: BuiltValueNullFieldError.checkNotNull(
              streamId,
              r'MatchHistory',
              'streamId',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'events';
        events.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'MatchHistory',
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
