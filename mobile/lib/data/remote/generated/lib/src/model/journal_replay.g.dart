// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'journal_replay.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$JournalReplay extends JournalReplay {
  @override
  final int caughtUpCursor;
  @override
  final BuiltList<JournalEnvelope> events;
  @override
  final DateTime observedAt;
  @override
  final String recoveryGeneration;
  @override
  final String streamId;
  @override
  final String tournamentId;

  factory _$JournalReplay([void Function(JournalReplayBuilder)? updates]) =>
      (JournalReplayBuilder()..update(updates))._build();

  _$JournalReplay._({
    required this.caughtUpCursor,
    required this.events,
    required this.observedAt,
    required this.recoveryGeneration,
    required this.streamId,
    required this.tournamentId,
  }) : super._();
  @override
  JournalReplay rebuild(void Function(JournalReplayBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  JournalReplayBuilder toBuilder() => JournalReplayBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is JournalReplay &&
        caughtUpCursor == other.caughtUpCursor &&
        events == other.events &&
        observedAt == other.observedAt &&
        recoveryGeneration == other.recoveryGeneration &&
        streamId == other.streamId &&
        tournamentId == other.tournamentId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, caughtUpCursor.hashCode);
    _$hash = $jc(_$hash, events.hashCode);
    _$hash = $jc(_$hash, observedAt.hashCode);
    _$hash = $jc(_$hash, recoveryGeneration.hashCode);
    _$hash = $jc(_$hash, streamId.hashCode);
    _$hash = $jc(_$hash, tournamentId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'JournalReplay')
          ..add('caughtUpCursor', caughtUpCursor)
          ..add('events', events)
          ..add('observedAt', observedAt)
          ..add('recoveryGeneration', recoveryGeneration)
          ..add('streamId', streamId)
          ..add('tournamentId', tournamentId))
        .toString();
  }
}

class JournalReplayBuilder
    implements Builder<JournalReplay, JournalReplayBuilder> {
  _$JournalReplay? _$v;

  int? _caughtUpCursor;
  int? get caughtUpCursor => _$this._caughtUpCursor;
  set caughtUpCursor(int? caughtUpCursor) =>
      _$this._caughtUpCursor = caughtUpCursor;

  ListBuilder<JournalEnvelope>? _events;
  ListBuilder<JournalEnvelope> get events =>
      _$this._events ??= ListBuilder<JournalEnvelope>();
  set events(ListBuilder<JournalEnvelope>? events) => _$this._events = events;

  DateTime? _observedAt;
  DateTime? get observedAt => _$this._observedAt;
  set observedAt(DateTime? observedAt) => _$this._observedAt = observedAt;

  String? _recoveryGeneration;
  String? get recoveryGeneration => _$this._recoveryGeneration;
  set recoveryGeneration(String? recoveryGeneration) =>
      _$this._recoveryGeneration = recoveryGeneration;

  String? _streamId;
  String? get streamId => _$this._streamId;
  set streamId(String? streamId) => _$this._streamId = streamId;

  String? _tournamentId;
  String? get tournamentId => _$this._tournamentId;
  set tournamentId(String? tournamentId) => _$this._tournamentId = tournamentId;

  JournalReplayBuilder() {
    JournalReplay._defaults(this);
  }

  JournalReplayBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _caughtUpCursor = $v.caughtUpCursor;
      _events = $v.events.toBuilder();
      _observedAt = $v.observedAt;
      _recoveryGeneration = $v.recoveryGeneration;
      _streamId = $v.streamId;
      _tournamentId = $v.tournamentId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(JournalReplay other) {
    _$v = other as _$JournalReplay;
  }

  @override
  void update(void Function(JournalReplayBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  JournalReplay build() => _build();

  _$JournalReplay _build() {
    _$JournalReplay _$result;
    try {
      _$result =
          _$v ??
          _$JournalReplay._(
            caughtUpCursor: BuiltValueNullFieldError.checkNotNull(
              caughtUpCursor,
              r'JournalReplay',
              'caughtUpCursor',
            ),
            events: events.build(),
            observedAt: BuiltValueNullFieldError.checkNotNull(
              observedAt,
              r'JournalReplay',
              'observedAt',
            ),
            recoveryGeneration: BuiltValueNullFieldError.checkNotNull(
              recoveryGeneration,
              r'JournalReplay',
              'recoveryGeneration',
            ),
            streamId: BuiltValueNullFieldError.checkNotNull(
              streamId,
              r'JournalReplay',
              'streamId',
            ),
            tournamentId: BuiltValueNullFieldError.checkNotNull(
              tournamentId,
              r'JournalReplay',
              'tournamentId',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'events';
        events.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'JournalReplay',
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
