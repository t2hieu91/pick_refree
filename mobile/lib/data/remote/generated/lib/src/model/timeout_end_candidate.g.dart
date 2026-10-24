// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'timeout_end_candidate.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const TimeoutEndCandidateEventTypeEnum
_$timeoutEndCandidateEventTypeEnum_TIMEOUT_ENDED =
    const TimeoutEndCandidateEventTypeEnum._('TIMEOUT_ENDED');

TimeoutEndCandidateEventTypeEnum _$timeoutEndCandidateEventTypeEnumValueOf(
  String name,
) {
  switch (name) {
    case 'TIMEOUT_ENDED':
      return _$timeoutEndCandidateEventTypeEnum_TIMEOUT_ENDED;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<TimeoutEndCandidateEventTypeEnum>
_$timeoutEndCandidateEventTypeEnumValues =
    BuiltSet<TimeoutEndCandidateEventTypeEnum>(
      const <TimeoutEndCandidateEventTypeEnum>[
        _$timeoutEndCandidateEventTypeEnum_TIMEOUT_ENDED,
      ],
    );

const TimeoutEndCandidatePayloadVersionEnum
_$timeoutEndCandidatePayloadVersionEnum_n1 =
    const TimeoutEndCandidatePayloadVersionEnum._('n1');

TimeoutEndCandidatePayloadVersionEnum
_$timeoutEndCandidatePayloadVersionEnumValueOf(String name) {
  switch (name) {
    case 'n1':
      return _$timeoutEndCandidatePayloadVersionEnum_n1;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<TimeoutEndCandidatePayloadVersionEnum>
_$timeoutEndCandidatePayloadVersionEnumValues =
    BuiltSet<TimeoutEndCandidatePayloadVersionEnum>(
      const <TimeoutEndCandidatePayloadVersionEnum>[
        _$timeoutEndCandidatePayloadVersionEnum_n1,
      ],
    );

Serializer<TimeoutEndCandidateEventTypeEnum>
_$timeoutEndCandidateEventTypeEnumSerializer =
    _$TimeoutEndCandidateEventTypeEnumSerializer();
Serializer<TimeoutEndCandidatePayloadVersionEnum>
_$timeoutEndCandidatePayloadVersionEnumSerializer =
    _$TimeoutEndCandidatePayloadVersionEnumSerializer();

class _$TimeoutEndCandidateEventTypeEnumSerializer
    implements PrimitiveSerializer<TimeoutEndCandidateEventTypeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'TIMEOUT_ENDED': 'TIMEOUT_ENDED',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'TIMEOUT_ENDED': 'TIMEOUT_ENDED',
  };

  @override
  final Iterable<Type> types = const <Type>[TimeoutEndCandidateEventTypeEnum];
  @override
  final String wireName = 'TimeoutEndCandidateEventTypeEnum';

  @override
  Object serialize(
    Serializers serializers,
    TimeoutEndCandidateEventTypeEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  TimeoutEndCandidateEventTypeEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => TimeoutEndCandidateEventTypeEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$TimeoutEndCandidatePayloadVersionEnumSerializer
    implements PrimitiveSerializer<TimeoutEndCandidatePayloadVersionEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{'n1': '1'};
  static const Map<Object, String> _fromWire = const <Object, String>{
    '1': 'n1',
  };

  @override
  final Iterable<Type> types = const <Type>[
    TimeoutEndCandidatePayloadVersionEnum,
  ];
  @override
  final String wireName = 'TimeoutEndCandidatePayloadVersionEnum';

  @override
  Object serialize(
    Serializers serializers,
    TimeoutEndCandidatePayloadVersionEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  TimeoutEndCandidatePayloadVersionEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => TimeoutEndCandidatePayloadVersionEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$TimeoutEndCandidate extends TimeoutEndCandidate {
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
  final TimeoutEndCandidateEventTypeEnum eventType;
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
  final TimeoutEndCandidatePayloadVersionEnum payloadVersion;
  @override
  final String recoveryGenerationAtCreation;
  @override
  final int writerEpoch;

  factory _$TimeoutEndCandidate([
    void Function(TimeoutEndCandidateBuilder)? updates,
  ]) => (TimeoutEndCandidateBuilder()..update(updates))._build();

  _$TimeoutEndCandidate._({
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
  TimeoutEndCandidate rebuild(
    void Function(TimeoutEndCandidateBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  TimeoutEndCandidateBuilder toBuilder() =>
      TimeoutEndCandidateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TimeoutEndCandidate &&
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
    return (newBuiltValueToStringHelper(r'TimeoutEndCandidate')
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

class TimeoutEndCandidateBuilder
    implements Builder<TimeoutEndCandidate, TimeoutEndCandidateBuilder> {
  _$TimeoutEndCandidate? _$v;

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

  TimeoutEndCandidateEventTypeEnum? _eventType;
  TimeoutEndCandidateEventTypeEnum? get eventType => _$this._eventType;
  set eventType(TimeoutEndCandidateEventTypeEnum? eventType) =>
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

  TimeoutEndCandidatePayloadVersionEnum? _payloadVersion;
  TimeoutEndCandidatePayloadVersionEnum? get payloadVersion =>
      _$this._payloadVersion;
  set payloadVersion(TimeoutEndCandidatePayloadVersionEnum? payloadVersion) =>
      _$this._payloadVersion = payloadVersion;

  String? _recoveryGenerationAtCreation;
  String? get recoveryGenerationAtCreation =>
      _$this._recoveryGenerationAtCreation;
  set recoveryGenerationAtCreation(String? recoveryGenerationAtCreation) =>
      _$this._recoveryGenerationAtCreation = recoveryGenerationAtCreation;

  int? _writerEpoch;
  int? get writerEpoch => _$this._writerEpoch;
  set writerEpoch(int? writerEpoch) => _$this._writerEpoch = writerEpoch;

  TimeoutEndCandidateBuilder() {
    TimeoutEndCandidate._defaults(this);
  }

  TimeoutEndCandidateBuilder get _$this {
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
  void replace(TimeoutEndCandidate other) {
    _$v = other as _$TimeoutEndCandidate;
  }

  @override
  void update(void Function(TimeoutEndCandidateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TimeoutEndCandidate build() => _build();

  _$TimeoutEndCandidate _build() {
    _$TimeoutEndCandidate _$result;
    try {
      _$result =
          _$v ??
          _$TimeoutEndCandidate._(
            actorId: BuiltValueNullFieldError.checkNotNull(
              actorId,
              r'TimeoutEndCandidate',
              'actorId',
            ),
            anchorEventSeqAtCreation: BuiltValueNullFieldError.checkNotNull(
              anchorEventSeqAtCreation,
              r'TimeoutEndCandidate',
              'anchorEventSeqAtCreation',
            ),
            baseMatchRevisionAtCreation: BuiltValueNullFieldError.checkNotNull(
              baseMatchRevisionAtCreation,
              r'TimeoutEndCandidate',
              'baseMatchRevisionAtCreation',
            ),
            clientCreatedAt: BuiltValueNullFieldError.checkNotNull(
              clientCreatedAt,
              r'TimeoutEndCandidate',
              'clientCreatedAt',
            ),
            deviceId: BuiltValueNullFieldError.checkNotNull(
              deviceId,
              r'TimeoutEndCandidate',
              'deviceId',
            ),
            eventId: BuiltValueNullFieldError.checkNotNull(
              eventId,
              r'TimeoutEndCandidate',
              'eventId',
            ),
            eventSeq: BuiltValueNullFieldError.checkNotNull(
              eventSeq,
              r'TimeoutEndCandidate',
              'eventSeq',
            ),
            eventType: BuiltValueNullFieldError.checkNotNull(
              eventType,
              r'TimeoutEndCandidate',
              'eventType',
            ),
            grantId: BuiltValueNullFieldError.checkNotNull(
              grantId,
              r'TimeoutEndCandidate',
              'grantId',
            ),
            manifestId: BuiltValueNullFieldError.checkNotNull(
              manifestId,
              r'TimeoutEndCandidate',
              'manifestId',
            ),
            manifestRevision: BuiltValueNullFieldError.checkNotNull(
              manifestRevision,
              r'TimeoutEndCandidate',
              'manifestRevision',
            ),
            matchId: BuiltValueNullFieldError.checkNotNull(
              matchId,
              r'TimeoutEndCandidate',
              'matchId',
            ),
            payload: payload.build(),
            payloadVersion: BuiltValueNullFieldError.checkNotNull(
              payloadVersion,
              r'TimeoutEndCandidate',
              'payloadVersion',
            ),
            recoveryGenerationAtCreation: BuiltValueNullFieldError.checkNotNull(
              recoveryGenerationAtCreation,
              r'TimeoutEndCandidate',
              'recoveryGenerationAtCreation',
            ),
            writerEpoch: BuiltValueNullFieldError.checkNotNull(
              writerEpoch,
              r'TimeoutEndCandidate',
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
          r'TimeoutEndCandidate',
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
