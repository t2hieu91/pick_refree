// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_snapshot.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const DashboardSnapshotContractVersionEnum
_$dashboardSnapshotContractVersionEnum_n1 =
    const DashboardSnapshotContractVersionEnum._('n1');

DashboardSnapshotContractVersionEnum
_$dashboardSnapshotContractVersionEnumValueOf(String name) {
  switch (name) {
    case 'n1':
      return _$dashboardSnapshotContractVersionEnum_n1;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<DashboardSnapshotContractVersionEnum>
_$dashboardSnapshotContractVersionEnumValues =
    BuiltSet<DashboardSnapshotContractVersionEnum>(
      const <DashboardSnapshotContractVersionEnum>[
        _$dashboardSnapshotContractVersionEnum_n1,
      ],
    );

Serializer<DashboardSnapshotContractVersionEnum>
_$dashboardSnapshotContractVersionEnumSerializer =
    _$DashboardSnapshotContractVersionEnumSerializer();

class _$DashboardSnapshotContractVersionEnumSerializer
    implements PrimitiveSerializer<DashboardSnapshotContractVersionEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{'n1': '1'};
  static const Map<Object, String> _fromWire = const <Object, String>{
    '1': 'n1',
  };

  @override
  final Iterable<Type> types = const <Type>[
    DashboardSnapshotContractVersionEnum,
  ];
  @override
  final String wireName = 'DashboardSnapshotContractVersionEnum';

  @override
  Object serialize(
    Serializers serializers,
    DashboardSnapshotContractVersionEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  DashboardSnapshotContractVersionEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => DashboardSnapshotContractVersionEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$DashboardSnapshot extends DashboardSnapshot {
  @override
  final DashboardSnapshotContractVersionEnum? contractVersion;
  @override
  final BuiltList<DashboardMatch> matches;
  @override
  final DateTime observedAt;
  @override
  final int? presenceStaleSeconds;
  @override
  final String recoveryGeneration;
  @override
  final int snapshotCursor;
  @override
  final String streamId;
  @override
  final String timezone;
  @override
  final String tournamentId;

  factory _$DashboardSnapshot([
    void Function(DashboardSnapshotBuilder)? updates,
  ]) => (DashboardSnapshotBuilder()..update(updates))._build();

  _$DashboardSnapshot._({
    this.contractVersion,
    required this.matches,
    required this.observedAt,
    this.presenceStaleSeconds,
    required this.recoveryGeneration,
    required this.snapshotCursor,
    required this.streamId,
    required this.timezone,
    required this.tournamentId,
  }) : super._();
  @override
  DashboardSnapshot rebuild(void Function(DashboardSnapshotBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  DashboardSnapshotBuilder toBuilder() =>
      DashboardSnapshotBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is DashboardSnapshot &&
        contractVersion == other.contractVersion &&
        matches == other.matches &&
        observedAt == other.observedAt &&
        presenceStaleSeconds == other.presenceStaleSeconds &&
        recoveryGeneration == other.recoveryGeneration &&
        snapshotCursor == other.snapshotCursor &&
        streamId == other.streamId &&
        timezone == other.timezone &&
        tournamentId == other.tournamentId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, contractVersion.hashCode);
    _$hash = $jc(_$hash, matches.hashCode);
    _$hash = $jc(_$hash, observedAt.hashCode);
    _$hash = $jc(_$hash, presenceStaleSeconds.hashCode);
    _$hash = $jc(_$hash, recoveryGeneration.hashCode);
    _$hash = $jc(_$hash, snapshotCursor.hashCode);
    _$hash = $jc(_$hash, streamId.hashCode);
    _$hash = $jc(_$hash, timezone.hashCode);
    _$hash = $jc(_$hash, tournamentId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'DashboardSnapshot')
          ..add('contractVersion', contractVersion)
          ..add('matches', matches)
          ..add('observedAt', observedAt)
          ..add('presenceStaleSeconds', presenceStaleSeconds)
          ..add('recoveryGeneration', recoveryGeneration)
          ..add('snapshotCursor', snapshotCursor)
          ..add('streamId', streamId)
          ..add('timezone', timezone)
          ..add('tournamentId', tournamentId))
        .toString();
  }
}

class DashboardSnapshotBuilder
    implements Builder<DashboardSnapshot, DashboardSnapshotBuilder> {
  _$DashboardSnapshot? _$v;

  DashboardSnapshotContractVersionEnum? _contractVersion;
  DashboardSnapshotContractVersionEnum? get contractVersion =>
      _$this._contractVersion;
  set contractVersion(DashboardSnapshotContractVersionEnum? contractVersion) =>
      _$this._contractVersion = contractVersion;

  ListBuilder<DashboardMatch>? _matches;
  ListBuilder<DashboardMatch> get matches =>
      _$this._matches ??= ListBuilder<DashboardMatch>();
  set matches(ListBuilder<DashboardMatch>? matches) =>
      _$this._matches = matches;

  DateTime? _observedAt;
  DateTime? get observedAt => _$this._observedAt;
  set observedAt(DateTime? observedAt) => _$this._observedAt = observedAt;

  int? _presenceStaleSeconds;
  int? get presenceStaleSeconds => _$this._presenceStaleSeconds;
  set presenceStaleSeconds(int? presenceStaleSeconds) =>
      _$this._presenceStaleSeconds = presenceStaleSeconds;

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

  String? _timezone;
  String? get timezone => _$this._timezone;
  set timezone(String? timezone) => _$this._timezone = timezone;

  String? _tournamentId;
  String? get tournamentId => _$this._tournamentId;
  set tournamentId(String? tournamentId) => _$this._tournamentId = tournamentId;

  DashboardSnapshotBuilder() {
    DashboardSnapshot._defaults(this);
  }

  DashboardSnapshotBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _contractVersion = $v.contractVersion;
      _matches = $v.matches.toBuilder();
      _observedAt = $v.observedAt;
      _presenceStaleSeconds = $v.presenceStaleSeconds;
      _recoveryGeneration = $v.recoveryGeneration;
      _snapshotCursor = $v.snapshotCursor;
      _streamId = $v.streamId;
      _timezone = $v.timezone;
      _tournamentId = $v.tournamentId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(DashboardSnapshot other) {
    _$v = other as _$DashboardSnapshot;
  }

  @override
  void update(void Function(DashboardSnapshotBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  DashboardSnapshot build() => _build();

  _$DashboardSnapshot _build() {
    _$DashboardSnapshot _$result;
    try {
      _$result =
          _$v ??
          _$DashboardSnapshot._(
            contractVersion: contractVersion,
            matches: matches.build(),
            observedAt: BuiltValueNullFieldError.checkNotNull(
              observedAt,
              r'DashboardSnapshot',
              'observedAt',
            ),
            presenceStaleSeconds: presenceStaleSeconds,
            recoveryGeneration: BuiltValueNullFieldError.checkNotNull(
              recoveryGeneration,
              r'DashboardSnapshot',
              'recoveryGeneration',
            ),
            snapshotCursor: BuiltValueNullFieldError.checkNotNull(
              snapshotCursor,
              r'DashboardSnapshot',
              'snapshotCursor',
            ),
            streamId: BuiltValueNullFieldError.checkNotNull(
              streamId,
              r'DashboardSnapshot',
              'streamId',
            ),
            timezone: BuiltValueNullFieldError.checkNotNull(
              timezone,
              r'DashboardSnapshot',
              'timezone',
            ),
            tournamentId: BuiltValueNullFieldError.checkNotNull(
              tournamentId,
              r'DashboardSnapshot',
              'tournamentId',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'matches';
        matches.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'DashboardSnapshot',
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
