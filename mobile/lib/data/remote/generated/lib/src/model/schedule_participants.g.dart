// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'schedule_participants.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const ScheduleParticipantsCompletenessEnum
_$scheduleParticipantsCompletenessEnum_KNOWN =
    const ScheduleParticipantsCompletenessEnum._('KNOWN');
const ScheduleParticipantsCompletenessEnum
_$scheduleParticipantsCompletenessEnum_CANDIDATES =
    const ScheduleParticipantsCompletenessEnum._('CANDIDATES');
const ScheduleParticipantsCompletenessEnum
_$scheduleParticipantsCompletenessEnum_UNKNOWN =
    const ScheduleParticipantsCompletenessEnum._('UNKNOWN');

ScheduleParticipantsCompletenessEnum
_$scheduleParticipantsCompletenessEnumValueOf(String name) {
  switch (name) {
    case 'KNOWN':
      return _$scheduleParticipantsCompletenessEnum_KNOWN;
    case 'CANDIDATES':
      return _$scheduleParticipantsCompletenessEnum_CANDIDATES;
    case 'UNKNOWN':
      return _$scheduleParticipantsCompletenessEnum_UNKNOWN;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ScheduleParticipantsCompletenessEnum>
_$scheduleParticipantsCompletenessEnumValues =
    BuiltSet<ScheduleParticipantsCompletenessEnum>(
      const <ScheduleParticipantsCompletenessEnum>[
        _$scheduleParticipantsCompletenessEnum_KNOWN,
        _$scheduleParticipantsCompletenessEnum_CANDIDATES,
        _$scheduleParticipantsCompletenessEnum_UNKNOWN,
      ],
    );

Serializer<ScheduleParticipantsCompletenessEnum>
_$scheduleParticipantsCompletenessEnumSerializer =
    _$ScheduleParticipantsCompletenessEnumSerializer();

class _$ScheduleParticipantsCompletenessEnumSerializer
    implements PrimitiveSerializer<ScheduleParticipantsCompletenessEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'KNOWN': 'KNOWN',
    'CANDIDATES': 'CANDIDATES',
    'UNKNOWN': 'UNKNOWN',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'KNOWN': 'KNOWN',
    'CANDIDATES': 'CANDIDATES',
    'UNKNOWN': 'UNKNOWN',
  };

  @override
  final Iterable<Type> types = const <Type>[
    ScheduleParticipantsCompletenessEnum,
  ];
  @override
  final String wireName = 'ScheduleParticipantsCompletenessEnum';

  @override
  Object serialize(
    Serializers serializers,
    ScheduleParticipantsCompletenessEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  ScheduleParticipantsCompletenessEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => ScheduleParticipantsCompletenessEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$ScheduleParticipants extends ScheduleParticipants {
  @override
  final BuiltList<String> candidatePlayerIds;
  @override
  final BuiltList<String> candidateTeamIds;
  @override
  final ScheduleParticipantsCompletenessEnum completeness;
  @override
  final BuiltList<String> playerIds;
  @override
  final String sourceFingerprint;
  @override
  final BuiltList<String> teamIds;

  factory _$ScheduleParticipants([
    void Function(ScheduleParticipantsBuilder)? updates,
  ]) => (ScheduleParticipantsBuilder()..update(updates))._build();

  _$ScheduleParticipants._({
    required this.candidatePlayerIds,
    required this.candidateTeamIds,
    required this.completeness,
    required this.playerIds,
    required this.sourceFingerprint,
    required this.teamIds,
  }) : super._();
  @override
  ScheduleParticipants rebuild(
    void Function(ScheduleParticipantsBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ScheduleParticipantsBuilder toBuilder() =>
      ScheduleParticipantsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ScheduleParticipants &&
        candidatePlayerIds == other.candidatePlayerIds &&
        candidateTeamIds == other.candidateTeamIds &&
        completeness == other.completeness &&
        playerIds == other.playerIds &&
        sourceFingerprint == other.sourceFingerprint &&
        teamIds == other.teamIds;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, candidatePlayerIds.hashCode);
    _$hash = $jc(_$hash, candidateTeamIds.hashCode);
    _$hash = $jc(_$hash, completeness.hashCode);
    _$hash = $jc(_$hash, playerIds.hashCode);
    _$hash = $jc(_$hash, sourceFingerprint.hashCode);
    _$hash = $jc(_$hash, teamIds.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ScheduleParticipants')
          ..add('candidatePlayerIds', candidatePlayerIds)
          ..add('candidateTeamIds', candidateTeamIds)
          ..add('completeness', completeness)
          ..add('playerIds', playerIds)
          ..add('sourceFingerprint', sourceFingerprint)
          ..add('teamIds', teamIds))
        .toString();
  }
}

class ScheduleParticipantsBuilder
    implements Builder<ScheduleParticipants, ScheduleParticipantsBuilder> {
  _$ScheduleParticipants? _$v;

  ListBuilder<String>? _candidatePlayerIds;
  ListBuilder<String> get candidatePlayerIds =>
      _$this._candidatePlayerIds ??= ListBuilder<String>();
  set candidatePlayerIds(ListBuilder<String>? candidatePlayerIds) =>
      _$this._candidatePlayerIds = candidatePlayerIds;

  ListBuilder<String>? _candidateTeamIds;
  ListBuilder<String> get candidateTeamIds =>
      _$this._candidateTeamIds ??= ListBuilder<String>();
  set candidateTeamIds(ListBuilder<String>? candidateTeamIds) =>
      _$this._candidateTeamIds = candidateTeamIds;

  ScheduleParticipantsCompletenessEnum? _completeness;
  ScheduleParticipantsCompletenessEnum? get completeness =>
      _$this._completeness;
  set completeness(ScheduleParticipantsCompletenessEnum? completeness) =>
      _$this._completeness = completeness;

  ListBuilder<String>? _playerIds;
  ListBuilder<String> get playerIds =>
      _$this._playerIds ??= ListBuilder<String>();
  set playerIds(ListBuilder<String>? playerIds) =>
      _$this._playerIds = playerIds;

  String? _sourceFingerprint;
  String? get sourceFingerprint => _$this._sourceFingerprint;
  set sourceFingerprint(String? sourceFingerprint) =>
      _$this._sourceFingerprint = sourceFingerprint;

  ListBuilder<String>? _teamIds;
  ListBuilder<String> get teamIds => _$this._teamIds ??= ListBuilder<String>();
  set teamIds(ListBuilder<String>? teamIds) => _$this._teamIds = teamIds;

  ScheduleParticipantsBuilder() {
    ScheduleParticipants._defaults(this);
  }

  ScheduleParticipantsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _candidatePlayerIds = $v.candidatePlayerIds.toBuilder();
      _candidateTeamIds = $v.candidateTeamIds.toBuilder();
      _completeness = $v.completeness;
      _playerIds = $v.playerIds.toBuilder();
      _sourceFingerprint = $v.sourceFingerprint;
      _teamIds = $v.teamIds.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ScheduleParticipants other) {
    _$v = other as _$ScheduleParticipants;
  }

  @override
  void update(void Function(ScheduleParticipantsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ScheduleParticipants build() => _build();

  _$ScheduleParticipants _build() {
    _$ScheduleParticipants _$result;
    try {
      _$result =
          _$v ??
          _$ScheduleParticipants._(
            candidatePlayerIds: candidatePlayerIds.build(),
            candidateTeamIds: candidateTeamIds.build(),
            completeness: BuiltValueNullFieldError.checkNotNull(
              completeness,
              r'ScheduleParticipants',
              'completeness',
            ),
            playerIds: playerIds.build(),
            sourceFingerprint: BuiltValueNullFieldError.checkNotNull(
              sourceFingerprint,
              r'ScheduleParticipants',
              'sourceFingerprint',
            ),
            teamIds: teamIds.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'candidatePlayerIds';
        candidatePlayerIds.build();
        _$failedField = 'candidateTeamIds';
        candidateTeamIds.build();

        _$failedField = 'playerIds';
        playerIds.build();

        _$failedField = 'teamIds';
        teamIds.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ScheduleParticipants',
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
