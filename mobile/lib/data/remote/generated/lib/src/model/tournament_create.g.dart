// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tournament_create.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TournamentCreate extends TournamentCreate {
  @override
  final String authorityTournamentId;
  @override
  final String commandId;
  @override
  final DateTime? endsAt;
  @override
  final int expectedRevision;
  @override
  final String? location;
  @override
  final String name;
  @override
  final String reason;
  @override
  final DateTime? startsAt;
  @override
  final String timezone;
  @override
  final String tournamentId;

  factory _$TournamentCreate([
    void Function(TournamentCreateBuilder)? updates,
  ]) => (TournamentCreateBuilder()..update(updates))._build();

  _$TournamentCreate._({
    required this.authorityTournamentId,
    required this.commandId,
    this.endsAt,
    required this.expectedRevision,
    this.location,
    required this.name,
    required this.reason,
    this.startsAt,
    required this.timezone,
    required this.tournamentId,
  }) : super._();
  @override
  TournamentCreate rebuild(void Function(TournamentCreateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TournamentCreateBuilder toBuilder() =>
      TournamentCreateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TournamentCreate &&
        authorityTournamentId == other.authorityTournamentId &&
        commandId == other.commandId &&
        endsAt == other.endsAt &&
        expectedRevision == other.expectedRevision &&
        location == other.location &&
        name == other.name &&
        reason == other.reason &&
        startsAt == other.startsAt &&
        timezone == other.timezone &&
        tournamentId == other.tournamentId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, authorityTournamentId.hashCode);
    _$hash = $jc(_$hash, commandId.hashCode);
    _$hash = $jc(_$hash, endsAt.hashCode);
    _$hash = $jc(_$hash, expectedRevision.hashCode);
    _$hash = $jc(_$hash, location.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jc(_$hash, startsAt.hashCode);
    _$hash = $jc(_$hash, timezone.hashCode);
    _$hash = $jc(_$hash, tournamentId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'TournamentCreate')
          ..add('authorityTournamentId', authorityTournamentId)
          ..add('commandId', commandId)
          ..add('endsAt', endsAt)
          ..add('expectedRevision', expectedRevision)
          ..add('location', location)
          ..add('name', name)
          ..add('reason', reason)
          ..add('startsAt', startsAt)
          ..add('timezone', timezone)
          ..add('tournamentId', tournamentId))
        .toString();
  }
}

class TournamentCreateBuilder
    implements Builder<TournamentCreate, TournamentCreateBuilder> {
  _$TournamentCreate? _$v;

  String? _authorityTournamentId;
  String? get authorityTournamentId => _$this._authorityTournamentId;
  set authorityTournamentId(String? authorityTournamentId) =>
      _$this._authorityTournamentId = authorityTournamentId;

  String? _commandId;
  String? get commandId => _$this._commandId;
  set commandId(String? commandId) => _$this._commandId = commandId;

  DateTime? _endsAt;
  DateTime? get endsAt => _$this._endsAt;
  set endsAt(DateTime? endsAt) => _$this._endsAt = endsAt;

  int? _expectedRevision;
  int? get expectedRevision => _$this._expectedRevision;
  set expectedRevision(int? expectedRevision) =>
      _$this._expectedRevision = expectedRevision;

  String? _location;
  String? get location => _$this._location;
  set location(String? location) => _$this._location = location;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _reason;
  String? get reason => _$this._reason;
  set reason(String? reason) => _$this._reason = reason;

  DateTime? _startsAt;
  DateTime? get startsAt => _$this._startsAt;
  set startsAt(DateTime? startsAt) => _$this._startsAt = startsAt;

  String? _timezone;
  String? get timezone => _$this._timezone;
  set timezone(String? timezone) => _$this._timezone = timezone;

  String? _tournamentId;
  String? get tournamentId => _$this._tournamentId;
  set tournamentId(String? tournamentId) => _$this._tournamentId = tournamentId;

  TournamentCreateBuilder() {
    TournamentCreate._defaults(this);
  }

  TournamentCreateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _authorityTournamentId = $v.authorityTournamentId;
      _commandId = $v.commandId;
      _endsAt = $v.endsAt;
      _expectedRevision = $v.expectedRevision;
      _location = $v.location;
      _name = $v.name;
      _reason = $v.reason;
      _startsAt = $v.startsAt;
      _timezone = $v.timezone;
      _tournamentId = $v.tournamentId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TournamentCreate other) {
    _$v = other as _$TournamentCreate;
  }

  @override
  void update(void Function(TournamentCreateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TournamentCreate build() => _build();

  _$TournamentCreate _build() {
    final _$result =
        _$v ??
        _$TournamentCreate._(
          authorityTournamentId: BuiltValueNullFieldError.checkNotNull(
            authorityTournamentId,
            r'TournamentCreate',
            'authorityTournamentId',
          ),
          commandId: BuiltValueNullFieldError.checkNotNull(
            commandId,
            r'TournamentCreate',
            'commandId',
          ),
          endsAt: endsAt,
          expectedRevision: BuiltValueNullFieldError.checkNotNull(
            expectedRevision,
            r'TournamentCreate',
            'expectedRevision',
          ),
          location: location,
          name: BuiltValueNullFieldError.checkNotNull(
            name,
            r'TournamentCreate',
            'name',
          ),
          reason: BuiltValueNullFieldError.checkNotNull(
            reason,
            r'TournamentCreate',
            'reason',
          ),
          startsAt: startsAt,
          timezone: BuiltValueNullFieldError.checkNotNull(
            timezone,
            r'TournamentCreate',
            'timezone',
          ),
          tournamentId: BuiltValueNullFieldError.checkNotNull(
            tournamentId,
            r'TournamentCreate',
            'tournamentId',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
