// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'timeout_start_candidate.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const TimeoutStartCandidateEventTypeEnum
_$timeoutStartCandidateEventTypeEnum_TIMEOUT_STARTED =
    const TimeoutStartCandidateEventTypeEnum._('TIMEOUT_STARTED');

TimeoutStartCandidateEventTypeEnum _$timeoutStartCandidateEventTypeEnumValueOf(
  String name,
) {
  switch (name) {
    case 'TIMEOUT_STARTED':
      return _$timeoutStartCandidateEventTypeEnum_TIMEOUT_STARTED;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<TimeoutStartCandidateEventTypeEnum>
_$timeoutStartCandidateEventTypeEnumValues =
    BuiltSet<TimeoutStartCandidateEventTypeEnum>(
      const <TimeoutStartCandidateEventTypeEnum>[
        _$timeoutStartCandidateEventTypeEnum_TIMEOUT_STARTED,
      ],
    );

const TimeoutStartCandidatePayloadVersionEnum
_$timeoutStartCandidatePayloadVersionEnum_n1 =
    const TimeoutStartCandidatePayloadVersionEnum._('n1');

TimeoutStartCandidatePayloadVersionEnum
_$timeoutStartCandidatePayloadVersionEnumValueOf(String name) {
  switch (name) {
    case 'n1':
      return _$timeoutStartCandidatePayloadVersionEnum_n1;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<TimeoutStartCandidatePayloadVersionEnum>
_$timeoutStartCandidatePayloadVersionEnumValues =
    BuiltSet<TimeoutStartCandidatePayloadVersionEnum>(
      const <TimeoutStartCandidatePayloadVersionEnum>[
        _$timeoutStartCandidatePayloadVersionEnum_n1,
      ],
    );

Serializer<TimeoutStartCandidateEventTypeEnum>
_$timeoutStartCandidateEventTypeEnumSerializer =
    _$TimeoutStartCandidateEventTypeEnumSerializer();
Serializer<TimeoutStartCandidatePayloadVersionEnum>
_$timeoutStartCandidatePayloadVersionEnumSerializer =
    _$TimeoutStartCandidatePayloadVersionEnumSerializer();

class _$TimeoutStartCandidateEventTypeEnumSerializer
    implements PrimitiveSerializer<TimeoutStartCandidateEventTypeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'TIMEOUT_STARTED': 'TIMEOUT_STARTED',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'TIMEOUT_STARTED': 'TIMEOUT_STARTED',
  };

  @override
  final Iterable<Type> types = const <Type>[TimeoutStartCandidateEventTypeEnum];
  @override
  final String wireName = 'TimeoutStartCandidateEventTypeEnum';

  @override
  Object serialize(
    Serializers serializers,
    TimeoutStartCandidateEventTypeEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  TimeoutStartCandidateEventTypeEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => TimeoutStartCandidateEventTypeEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$TimeoutStartCandidatePayloadVersionEnumSerializer
    implements PrimitiveSerializer<TimeoutStartCandidatePayloadVersionEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{'n1': '1'};
  static const Map<Object, String> _fromWire = const <Object, String>{
    '1': 'n1',
  };

  @override
  final Iterable<Type> types = const <Type>[
    TimeoutStartCandidatePayloadVersionEnum,
  ];
  @override
  final String wireName = 'TimeoutStartCandidatePayloadVersionEnum';

  @override
  Object serialize(
    Serializers serializers,
    TimeoutStartCandidatePayloadVersionEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  TimeoutStartCandidatePayloadVersionEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => TimeoutStartCandidatePayloadVersionEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$TimeoutStartCandidate extends TimeoutStartCandidate {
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
  final TimeoutStartCandidateEventTypeEnum eventType;
  @override
  final String grantId;
  @override
  final String manifestId;
  @override
  final int manifestRevision;
  @override
  final String matchId;
  @override
  final TimeoutStartPayload payload;
  @override
  final TimeoutStartCandidatePayloadVersionEnum payloadVersion;
  @override
  final String recoveryGenerationAtCreation;
  @override
  final int writerEpoch;

  factory _$TimeoutStartCandidate([
    void Function(TimeoutStartCandidateBuilder)? updates,
  ]) => (TimeoutStartCandidateBuilder()..update(updates))._build();

  _$TimeoutStartCandidate._({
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
  TimeoutStartCandidate rebuild(
    void Function(TimeoutStartCandidateBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  TimeoutStartCandidateBuilder toBuilder() =>
      TimeoutStartCandidateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TimeoutStartCandidate &&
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
    return (newBuiltValueToStringHelper(r'TimeoutStartCandidate')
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

class TimeoutStartCandidateBuilder
    implements Builder<TimeoutStartCandidate, TimeoutStartCandidateBuilder> {
  _$TimeoutStartCandidate? _$v;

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

  TimeoutStartCandidateEventTypeEnum? _eventType;
  TimeoutStartCandidateEventTypeEnum? get eventType => _$this._eventType;
  set eventType(TimeoutStartCandidateEventTypeEnum? eventType) =>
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

  TimeoutStartPayloadBuilder? _payload;
  TimeoutStartPayloadBuilder get payload =>
      _$this._payload ??= TimeoutStartPayloadBuilder();
  set payload(TimeoutStartPayloadBuilder? payload) => _$this._payload = payload;

  TimeoutStartCandidatePayloadVersionEnum? _payloadVersion;
  TimeoutStartCandidatePayloadVersionEnum? get payloadVersion =>
      _$this._payloadVersion;
  set payloadVersion(TimeoutStartCandidatePayloadVersionEnum? payloadVersion) =>
      _$this._payloadVersion = payloadVersion;

  String? _recoveryGenerationAtCreation;
  String? get recoveryGenerationAtCreation =>
      _$this._recoveryGenerationAtCreation;
  set recoveryGenerationAtCreation(String? recoveryGenerationAtCreation) =>
      _$this._recoveryGenerationAtCreation = recoveryGenerationAtCreation;

  int? _writerEpoch;
  int? get writerEpoch => _$this._writerEpoch;
  set writerEpoch(int? writerEpoch) => _$this._writerEpoch = writerEpoch;

  TimeoutStartCandidateBuilder() {
    TimeoutStartCandidate._defaults(this);
  }

  TimeoutStartCandidateBuilder get _$this {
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
  void replace(TimeoutStartCandidate other) {
    _$v = other as _$TimeoutStartCandidate;
  }

  @override
  void update(void Function(TimeoutStartCandidateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TimeoutStartCandidate build() => _build();

  _$TimeoutStartCandidate _build() {
    _$TimeoutStartCandidate _$result;
    try {
      _$result =
          _$v ??
          _$TimeoutStartCandidate._(
            actorId: BuiltValueNullFieldError.checkNotNull(
              actorId,
              r'TimeoutStartCandidate',
              'actorId',
            ),
            anchorEventSeqAtCreation: BuiltValueNullFieldError.checkNotNull(
              anchorEventSeqAtCreation,
              r'TimeoutStartCandidate',
              'anchorEventSeqAtCreation',
            ),
            baseMatchRevisionAtCreation: BuiltValueNullFieldError.checkNotNull(
              baseMatchRevisionAtCreation,
              r'TimeoutStartCandidate',
              'baseMatchRevisionAtCreation',
            ),
            clientCreatedAt: BuiltValueNullFieldError.checkNotNull(
              clientCreatedAt,
              r'TimeoutStartCandidate',
              'clientCreatedAt',
            ),
            deviceId: BuiltValueNullFieldError.checkNotNull(
              deviceId,
              r'TimeoutStartCandidate',
              'deviceId',
            ),
            eventId: BuiltValueNullFieldError.checkNotNull(
              eventId,
              r'TimeoutStartCandidate',
              'eventId',
            ),
            eventSeq: BuiltValueNullFieldError.checkNotNull(
              eventSeq,
              r'TimeoutStartCandidate',
              'eventSeq',
            ),
            eventType: BuiltValueNullFieldError.checkNotNull(
              eventType,
              r'TimeoutStartCandidate',
              'eventType',
            ),
            grantId: BuiltValueNullFieldError.checkNotNull(
              grantId,
              r'TimeoutStartCandidate',
              'grantId',
            ),
            manifestId: BuiltValueNullFieldError.checkNotNull(
              manifestId,
              r'TimeoutStartCandidate',
              'manifestId',
            ),
            manifestRevision: BuiltValueNullFieldError.checkNotNull(
              manifestRevision,
              r'TimeoutStartCandidate',
              'manifestRevision',
            ),
            matchId: BuiltValueNullFieldError.checkNotNull(
              matchId,
              r'TimeoutStartCandidate',
              'matchId',
            ),
            payload: payload.build(),
            payloadVersion: BuiltValueNullFieldError.checkNotNull(
              payloadVersion,
              r'TimeoutStartCandidate',
              'payloadVersion',
            ),
            recoveryGenerationAtCreation: BuiltValueNullFieldError.checkNotNull(
              recoveryGenerationAtCreation,
              r'TimeoutStartCandidate',
              'recoveryGenerationAtCreation',
            ),
            writerEpoch: BuiltValueNullFieldError.checkNotNull(
              writerEpoch,
              r'TimeoutStartCandidate',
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
          r'TimeoutStartCandidate',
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
