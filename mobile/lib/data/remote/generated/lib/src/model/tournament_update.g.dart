// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tournament_update.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TournamentUpdate extends TournamentUpdate {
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

  factory _$TournamentUpdate([
    void Function(TournamentUpdateBuilder)? updates,
  ]) => (TournamentUpdateBuilder()..update(updates))._build();

  _$TournamentUpdate._({
    required this.commandId,
    this.endsAt,
    required this.expectedRevision,
    this.location,
    required this.name,
    required this.reason,
    this.startsAt,
    required this.timezone,
  }) : super._();
  @override
  TournamentUpdate rebuild(void Function(TournamentUpdateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TournamentUpdateBuilder toBuilder() =>
      TournamentUpdateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TournamentUpdate &&
        commandId == other.commandId &&
        endsAt == other.endsAt &&
        expectedRevision == other.expectedRevision &&
        location == other.location &&
        name == other.name &&
        reason == other.reason &&
        startsAt == other.startsAt &&
        timezone == other.timezone;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, commandId.hashCode);
    _$hash = $jc(_$hash, endsAt.hashCode);
    _$hash = $jc(_$hash, expectedRevision.hashCode);
    _$hash = $jc(_$hash, location.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jc(_$hash, startsAt.hashCode);
    _$hash = $jc(_$hash, timezone.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'TournamentUpdate')
          ..add('commandId', commandId)
          ..add('endsAt', endsAt)
          ..add('expectedRevision', expectedRevision)
          ..add('location', location)
          ..add('name', name)
          ..add('reason', reason)
          ..add('startsAt', startsAt)
          ..add('timezone', timezone))
        .toString();
  }
}

class TournamentUpdateBuilder
    implements Builder<TournamentUpdate, TournamentUpdateBuilder> {
  _$TournamentUpdate? _$v;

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

  TournamentUpdateBuilder() {
    TournamentUpdate._defaults(this);
  }

  TournamentUpdateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _commandId = $v.commandId;
      _endsAt = $v.endsAt;
      _expectedRevision = $v.expectedRevision;
      _location = $v.location;
      _name = $v.name;
      _reason = $v.reason;
      _startsAt = $v.startsAt;
      _timezone = $v.timezone;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TournamentUpdate other) {
    _$v = other as _$TournamentUpdate;
  }

  @override
  void update(void Function(TournamentUpdateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TournamentUpdate build() => _build();

  _$TournamentUpdate _build() {
    final _$result =
        _$v ??
        _$TournamentUpdate._(
          commandId: BuiltValueNullFieldError.checkNotNull(
            commandId,
            r'TournamentUpdate',
            'commandId',
          ),
          endsAt: endsAt,
          expectedRevision: BuiltValueNullFieldError.checkNotNull(
            expectedRevision,
            r'TournamentUpdate',
            'expectedRevision',
          ),
          location: location,
          name: BuiltValueNullFieldError.checkNotNull(
            name,
            r'TournamentUpdate',
            'name',
          ),
          reason: BuiltValueNullFieldError.checkNotNull(
            reason,
            r'TournamentUpdate',
            'reason',
          ),
          startsAt: startsAt,
          timezone: BuiltValueNullFieldError.checkNotNull(
            timezone,
            r'TournamentUpdate',
            'timezone',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
