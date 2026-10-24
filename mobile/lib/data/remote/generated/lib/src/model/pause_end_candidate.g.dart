// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pause_end_candidate.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const PauseEndCandidateEventTypeEnum
_$pauseEndCandidateEventTypeEnum_PAUSE_ENDED =
    const PauseEndCandidateEventTypeEnum._('PAUSE_ENDED');

PauseEndCandidateEventTypeEnum _$pauseEndCandidateEventTypeEnumValueOf(
  String name,
) {
  switch (name) {
    case 'PAUSE_ENDED':
      return _$pauseEndCandidateEventTypeEnum_PAUSE_ENDED;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<PauseEndCandidateEventTypeEnum>
_$pauseEndCandidateEventTypeEnumValues =
    BuiltSet<PauseEndCandidateEventTypeEnum>(
      const <PauseEndCandidateEventTypeEnum>[
        _$pauseEndCandidateEventTypeEnum_PAUSE_ENDED,
      ],
    );

const PauseEndCandidatePayloadVersionEnum
_$pauseEndCandidatePayloadVersionEnum_n1 =
    const PauseEndCandidatePayloadVersionEnum._('n1');

PauseEndCandidatePayloadVersionEnum
_$pauseEndCandidatePayloadVersionEnumValueOf(String name) {
  switch (name) {
    case 'n1':
      return _$pauseEndCandidatePayloadVersionEnum_n1;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<PauseEndCandidatePayloadVersionEnum>
_$pauseEndCandidatePayloadVersionEnumValues =
    BuiltSet<PauseEndCandidatePayloadVersionEnum>(
      const <PauseEndCandidatePayloadVersionEnum>[
        _$pauseEndCandidatePayloadVersionEnum_n1,
      ],
    );

Serializer<PauseEndCandidateEventTypeEnum>
_$pauseEndCandidateEventTypeEnumSerializer =
    _$PauseEndCandidateEventTypeEnumSerializer();
Serializer<PauseEndCandidatePayloadVersionEnum>
_$pauseEndCandidatePayloadVersionEnumSerializer =
    _$PauseEndCandidatePayloadVersionEnumSerializer();

class _$PauseEndCandidateEventTypeEnumSerializer
    implements PrimitiveSerializer<PauseEndCandidateEventTypeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'PAUSE_ENDED': 'PAUSE_ENDED',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'PAUSE_ENDED': 'PAUSE_ENDED',
  };

  @override
  final Iterable<Type> types = const <Type>[PauseEndCandidateEventTypeEnum];
  @override
  final String wireName = 'PauseEndCandidateEventTypeEnum';

  @override
  Object serialize(
    Serializers serializers,
    PauseEndCandidateEventTypeEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  PauseEndCandidateEventTypeEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => PauseEndCandidateEventTypeEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$PauseEndCandidatePayloadVersionEnumSerializer
    implements PrimitiveSerializer<PauseEndCandidatePayloadVersionEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{'n1': '1'};
  static const Map<Object, String> _fromWire = const <Object, String>{
    '1': 'n1',
  };

  @override
  final Iterable<Type> types = const <Type>[
    PauseEndCandidatePayloadVersionEnum,
  ];
  @override
  final String wireName = 'PauseEndCandidatePayloadVersionEnum';

  @override
  Object serialize(
    Serializers serializers,
    PauseEndCandidatePayloadVersionEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  PauseEndCandidatePayloadVersionEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => PauseEndCandidatePayloadVersionEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$PauseEndCandidate extends PauseEndCandidate {
  @override
  final String actorId;
  @override
  final int anchorEventSeqAtCreation;
  @override
  final int baseMatchRevisionAtCreation;
  @override
  final DateTime clientCreatedAt;
  @override
  final String deviceId;
  @override
  final String eventId;
  @override
  final int eventSeq;
  @override
  final PauseEndCandidateEventTypeEnum eventType;
  @override
  final String grantId;
  @override
  final String manifestId;
  @override
  final int manifestRevision;
  @override
  final String matchId;
  @override
  final TimerEndPayload payload;
  @override
  final PauseEndCandidatePayloadVersionEnum payloadVersion;
  @override
  final String recoveryGenerationAtCreation;
  @override
  final int writerEpoch;

  factory _$PauseEndCandidate([
    void Function(PauseEndCandidateBuilder)? updates,
  ]) => (PauseEndCandidateBuilder()..update(updates))._build();

  _$PauseEndCandidate._({
    required this.actorId,
    required this.anchorEventSeqAtCreation,
    required this.baseMatchRevisionAtCreation,
    required this.clientCreatedAt,
    required this.deviceId,
    required this.eventId,
    required this.eventSeq,
    required this.eventType,
    required this.grantId,
    required this.manifestId,
    required this.manifestRevision,
    required this.matchId,
    required this.payload,
    required this.payloadVersion,
    required this.recoveryGenerationAtCreation,
    required this.writerEpoch,
  }) : super._();
  @override
  PauseEndCandidate rebuild(void Function(PauseEndCandidateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PauseEndCandidateBuilder toBuilder() =>
      PauseEndCandidateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PauseEndCandidate &&
        actorId == other.actorId &&
        anchorEventSeqAtCreation == other.anchorEventSeqAtCreation &&
        baseMatchRevisionAtCreation == other.baseMatchRevisionAtCreation &&
        clientCreatedAt == other.clientCreatedAt &&
        deviceId == other.deviceId &&
        eventId == other.eventId &&
        eventSeq == other.eventSeq &&
        eventType == other.eventType &&
        grantId == other.grantId &&
        manifestId == other.manifestId &&
        manifestRevision == other.manifestRevision &&
        matchId == other.matchId &&
        payload == other.payload &&
        payloadVersion == other.payloadVersion &&
        recoveryGenerationAtCreation == other.recoveryGenerationAtCreation &&
        writerEpoch == other.writerEpoch;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, actorId.hashCode);
    _$hash = $jc(_$hash, anchorEventSeqAtCreation.hashCode);
    _$hash = $jc(_$hash, baseMatchRevisionAtCreation.hashCode);
    _$hash = $jc(_$hash, clientCreatedAt.hashCode);
    _$hash = $jc(_$hash, deviceId.hashCode);
    _$hash = $jc(_$hash, eventId.hashCode);
    _$hash = $jc(_$hash, eventSeq.hashCode);
    _$hash = $jc(_$hash, eventType.hashCode);
    _$hash = $jc(_$hash, grantId.hashCode);
    _$hash = $jc(_$hash, manifestId.hashCode);
    _$hash = $jc(_$hash, manifestRevision.hashCode);
    _$hash = $jc(_$hash, matchId.hashCode);
    _$hash = $jc(_$hash, payload.hashCode);
    _$hash = $jc(_$hash, payloadVersion.hashCode);
    _$hash = $jc(_$hash, recoveryGenerationAtCreation.hashCode);
    _$hash = $jc(_$hash, writerEpoch.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PauseEndCandidate')
          ..add('actorId', actorId)
          ..add('anchorEventSeqAtCreation', anchorEventSeqAtCreation)
          ..add('baseMatchRevisionAtCreation', baseMatchRevisionAtCreation)
          ..add('clientCreatedAt', clientCreatedAt)
          ..add('deviceId', deviceId)
          ..add('eventId', eventId)
          ..add('eventSeq', eventSeq)
          ..add('eventType', eventType)
          ..add('grantId', grantId)
          ..add('manifestId', manifestId)
          ..add('manifestRevision', manifestRevision)
          ..add('matchId', matchId)
          ..add('payload', payload)
          ..add('payloadVersion', payloadVersion)
          ..add('recoveryGenerationAtCreation', recoveryGenerationAtCreation)
          ..add('writerEpoch', writerEpoch))
        .toString();
  }
}

class PauseEndCandidateBuilder
    implements Builder<PauseEndCandidate, PauseEndCandidateBuilder> {
  _$PauseEndCandidate? _$v;

  String? _actorId;
  String? get actorId => _$this._actorId;
  set actorId(String? actorId) => _$this._actorId = actorId;

  int? _anchorEventSeqAtCreation;
  int? get anchorEventSeqAtCreation => _$this._anchorEventSeqAtCreation;
  set anchorEventSeqAtCreation(int? anchorEventSeqAtCreation) =>
      _$this._anchorEventSeqAtCreation = anchorEventSeqAtCreation;

  int? _baseMatchRevisionAtCreation;
  int? get baseMatchRevisionAtCreation => _$this._baseMatchRevisionAtCreation;
  set baseMatchRevisionAtCreation(int? baseMatchRevisionAtCreation) =>
      _$this._baseMatchRevisionAtCreation = baseMatchRevisionAtCreation;

  DateTime? _clientCreatedAt;
  DateTime? get clientCreatedAt => _$this._clientCreatedAt;
  set clientCreatedAt(DateTime? clientCreatedAt) =>
      _$this._clientCreatedAt = clientCreatedAt;

  String? _deviceId;
  String? get deviceId => _$this._deviceId;
  set deviceId(String? deviceId) => _$this._deviceId = deviceId;

  String? _eventId;
  String? get eventId => _$this._eventId;
  set eventId(String? eventId) => _$this._eventId = eventId;

  int? _eventSeq;
  int? get eventSeq => _$this._eventSeq;
  set eventSeq(int? eventSeq) => _$this._eventSeq = eventSeq;

  PauseEndCandidateEventTypeEnum? _eventType;
  PauseEndCandidateEventTypeEnum? get eventType => _$this._eventType;
  set eventType(PauseEndCandidateEventTypeEnum? eventType) =>
      _$this._eventType = eventType;

  String? _grantId;
  String? get grantId => _$this._grantId;
  set grantId(String? grantId) => _$this._grantId = grantId;

  String? _manifestId;
  String? get manifestId => _$this._manifestId;
  set manifestId(String? manifestId) => _$this._manifestId = manifestId;

  int? _manifestRevision;
  int? get manifestRevision => _$this._manifestRevision;
  set manifestRevision(int? manifestRevision) =>
      _$this._manifestRevision = manifestRevision;

  String? _matchId;
  String? get matchId => _$this._matchId;
  set matchId(String? matchId) => _$this._matchId = matchId;

  TimerEndPayloadBuilder? _payload;
  TimerEndPayloadBuilder get payload =>
      _$this._payload ??= TimerEndPayloadBuilder();
  set payload(TimerEndPayloadBuilder? payload) => _$this._payload = payload;

  PauseEndCandidatePayloadVersionEnum? _payloadVersion;
  PauseEndCandidatePayloadVersionEnum? get payloadVersion =>
      _$this._payloadVersion;
  set payloadVersion(PauseEndCandidatePayloadVersionEnum? payloadVersion) =>
      _$this._payloadVersion = payloadVersion;

  String? _recoveryGenerationAtCreation;
  String? get recoveryGenerationAtCreation =>
      _$this._recoveryGenerationAtCreation;
  set recoveryGenerationAtCreation(String? recoveryGenerationAtCreation) =>
      _$this._recoveryGenerationAtCreation = recoveryGenerationAtCreation;

  int? _writerEpoch;
  int? get writerEpoch => _$this._writerEpoch;
  set writerEpoch(int? writerEpoch) => _$this._writerEpoch = writerEpoch;

  PauseEndCandidateBuilder() {
    PauseEndCandidate._defaults(this);
  }

  PauseEndCandidateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _actorId = $v.actorId;
      _anchorEventSeqAtCreation = $v.anchorEventSeqAtCreation;
      _baseMatchRevisionAtCreation = $v.baseMatchRevisionAtCreation;
      _clientCreatedAt = $v.clientCreatedAt;
      _deviceId = $v.deviceId;
      _eventId = $v.eventId;
      _eventSeq = $v.eventSeq;
      _eventType = $v.eventType;
      _grantId = $v.grantId;
      _manifestId = $v.manifestId;
      _manifestRevision = $v.manifestRevision;
      _matchId = $v.matchId;
      _payload = $v.payload.toBuilder();
      _payloadVersion = $v.payloadVersion;
      _recoveryGenerationAtCreation = $v.recoveryGenerationAtCreation;
      _writerEpoch = $v.writerEpoch;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PauseEndCandidate other) {
    _$v = other as _$PauseEndCandidate;
  }

  @override
  void update(void Function(PauseEndCandidateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PauseEndCandidate build() => _build();

  _$PauseEndCandidate _build() {
    _$PauseEndCandidate _$result;
    try {
      _$result =
          _$v ??
          _$PauseEndCandidate._(
            actorId: BuiltValueNullFieldError.checkNotNull(
              actorId,
              r'PauseEndCandidate',
              'actorId',
            ),
            anchorEventSeqAtCreation: BuiltValueNullFieldError.checkNotNull(
              anchorEventSeqAtCreation,
              r'PauseEndCandidate',
              'anchorEventSeqAtCreation',
            ),
            baseMatchRevisionAtCreation: BuiltValueNullFieldError.checkNotNull(
              baseMatchRevisionAtCreation,
              r'PauseEndCandidate',
              'baseMatchRevisionAtCreation',
            ),
            clientCreatedAt: BuiltValueNullFieldError.checkNotNull(
              clientCreatedAt,
              r'PauseEndCandidate',
              'clientCreatedAt',
            ),
            deviceId: BuiltValueNullFieldError.checkNotNull(
              deviceId,
              r'PauseEndCandidate',
              'deviceId',
            ),
            eventId: BuiltValueNullFieldError.checkNotNull(
              eventId,
              r'PauseEndCandidate',
              'eventId',
            ),
            eventSeq: BuiltValueNullFieldError.checkNotNull(
              eventSeq,
              r'PauseEndCandidate',
              'eventSeq',
            ),
            eventType: BuiltValueNullFieldError.checkNotNull(
              eventType,
              r'PauseEndCandidate',
              'eventType',
            ),
            grantId: BuiltValueNullFieldError.checkNotNull(
              grantId,
              r'PauseEndCandidate',
              'grantId',
            ),
            manifestId: BuiltValueNullFieldError.checkNotNull(
              manifestId,
              r'PauseEndCandidate',
              'manifestId',
            ),
            manifestRevision: BuiltValueNullFieldError.checkNotNull(
              manifestRevision,
              r'PauseEndCandidate',
              'manifestRevision',
            ),
            matchId: BuiltValueNullFieldError.checkNotNull(
              matchId,
              r'PauseEndCandidate',
              'matchId',
            ),
            payload: payload.build(),
            payloadVersion: BuiltValueNullFieldError.checkNotNull(
              payloadVersion,
              r'PauseEndCandidate',
              'payloadVersion',
            ),
            recoveryGenerationAtCreation: BuiltValueNullFieldError.checkNotNull(
              recoveryGenerationAtCreation,
              r'PauseEndCandidate',
              'recoveryGenerationAtCreation',
            ),
            writerEpoch: BuiltValueNullFieldError.checkNotNull(
              writerEpoch,
              r'PauseEndCandidate',
              'writerEpoch',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'payload';
        payload.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'PauseEndCandidate',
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
