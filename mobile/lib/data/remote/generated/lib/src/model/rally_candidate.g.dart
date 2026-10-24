// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rally_candidate.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const RallyCandidateEventTypeEnum _$rallyCandidateEventTypeEnum_RALLY_WON =
    const RallyCandidateEventTypeEnum._('RALLY_WON');

RallyCandidateEventTypeEnum _$rallyCandidateEventTypeEnumValueOf(String name) {
  switch (name) {
    case 'RALLY_WON':
      return _$rallyCandidateEventTypeEnum_RALLY_WON;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<RallyCandidateEventTypeEnum>
_$rallyCandidateEventTypeEnumValues = BuiltSet<RallyCandidateEventTypeEnum>(
  const <RallyCandidateEventTypeEnum>[_$rallyCandidateEventTypeEnum_RALLY_WON],
);

const RallyCandidatePayloadVersionEnum _$rallyCandidatePayloadVersionEnum_n1 =
    const RallyCandidatePayloadVersionEnum._('n1');

RallyCandidatePayloadVersionEnum _$rallyCandidatePayloadVersionEnumValueOf(
  String name,
) {
  switch (name) {
    case 'n1':
      return _$rallyCandidatePayloadVersionEnum_n1;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<RallyCandidatePayloadVersionEnum>
_$rallyCandidatePayloadVersionEnumValues =
    BuiltSet<RallyCandidatePayloadVersionEnum>(
      const <RallyCandidatePayloadVersionEnum>[
        _$rallyCandidatePayloadVersionEnum_n1,
      ],
    );

Serializer<RallyCandidateEventTypeEnum>
_$rallyCandidateEventTypeEnumSerializer =
    _$RallyCandidateEventTypeEnumSerializer();
Serializer<RallyCandidatePayloadVersionEnum>
_$rallyCandidatePayloadVersionEnumSerializer =
    _$RallyCandidatePayloadVersionEnumSerializer();

class _$RallyCandidateEventTypeEnumSerializer
    implements PrimitiveSerializer<RallyCandidateEventTypeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'RALLY_WON': 'RALLY_WON',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'RALLY_WON': 'RALLY_WON',
  };

  @override
  final Iterable<Type> types = const <Type>[RallyCandidateEventTypeEnum];
  @override
  final String wireName = 'RallyCandidateEventTypeEnum';

  @override
  Object serialize(
    Serializers serializers,
    RallyCandidateEventTypeEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  RallyCandidateEventTypeEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => RallyCandidateEventTypeEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$RallyCandidatePayloadVersionEnumSerializer
    implements PrimitiveSerializer<RallyCandidatePayloadVersionEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{'n1': '1'};
  static const Map<Object, String> _fromWire = const <Object, String>{
    '1': 'n1',
  };

  @override
  final Iterable<Type> types = const <Type>[RallyCandidatePayloadVersionEnum];
  @override
  final String wireName = 'RallyCandidatePayloadVersionEnum';

  @override
  Object serialize(
    Serializers serializers,
    RallyCandidatePayloadVersionEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  RallyCandidatePayloadVersionEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => RallyCandidatePayloadVersionEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$RallyCandidate extends RallyCandidate {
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
  final RallyCandidateEventTypeEnum eventType;
  @override
  final String grantId;
  @override
  final String manifestId;
  @override
  final int manifestRevision;
  @override
  final String matchId;
  @override
  final RallyPayload payload;
  @override
  final RallyCandidatePayloadVersionEnum payloadVersion;
  @override
  final String recoveryGenerationAtCreation;
  @override
  final int writerEpoch;

  factory _$RallyCandidate([void Function(RallyCandidateBuilder)? updates]) =>
      (RallyCandidateBuilder()..update(updates))._build();

  _$RallyCandidate._({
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
  RallyCandidate rebuild(void Function(RallyCandidateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RallyCandidateBuilder toBuilder() => RallyCandidateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RallyCandidate &&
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
    return (newBuiltValueToStringHelper(r'RallyCandidate')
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

class RallyCandidateBuilder
    implements Builder<RallyCandidate, RallyCandidateBuilder> {
  _$RallyCandidate? _$v;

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

  RallyCandidateEventTypeEnum? _eventType;
  RallyCandidateEventTypeEnum? get eventType => _$this._eventType;
  set eventType(RallyCandidateEventTypeEnum? eventType) =>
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

  RallyPayloadBuilder? _payload;
  RallyPayloadBuilder get payload => _$this._payload ??= RallyPayloadBuilder();
  set payload(RallyPayloadBuilder? payload) => _$this._payload = payload;

  RallyCandidatePayloadVersionEnum? _payloadVersion;
  RallyCandidatePayloadVersionEnum? get payloadVersion =>
      _$this._payloadVersion;
  set payloadVersion(RallyCandidatePayloadVersionEnum? payloadVersion) =>
      _$this._payloadVersion = payloadVersion;

  String? _recoveryGenerationAtCreation;
  String? get recoveryGenerationAtCreation =>
      _$this._recoveryGenerationAtCreation;
  set recoveryGenerationAtCreation(String? recoveryGenerationAtCreation) =>
      _$this._recoveryGenerationAtCreation = recoveryGenerationAtCreation;

  int? _writerEpoch;
  int? get writerEpoch => _$this._writerEpoch;
  set writerEpoch(int? writerEpoch) => _$this._writerEpoch = writerEpoch;

  RallyCandidateBuilder() {
    RallyCandidate._defaults(this);
  }

  RallyCandidateBuilder get _$this {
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
  void replace(RallyCandidate other) {
    _$v = other as _$RallyCandidate;
  }

  @override
  void update(void Function(RallyCandidateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RallyCandidate build() => _build();

  _$RallyCandidate _build() {
    _$RallyCandidate _$result;
    try {
      _$result =
          _$v ??
          _$RallyCandidate._(
            actorId: BuiltValueNullFieldError.checkNotNull(
              actorId,
              r'RallyCandidate',
              'actorId',
            ),
            anchorEventSeqAtCreation: BuiltValueNullFieldError.checkNotNull(
              anchorEventSeqAtCreation,
              r'RallyCandidate',
              'anchorEventSeqAtCreation',
            ),
            baseMatchRevisionAtCreation: BuiltValueNullFieldError.checkNotNull(
              baseMatchRevisionAtCreation,
              r'RallyCandidate',
              'baseMatchRevisionAtCreation',
            ),
            clientCreatedAt: BuiltValueNullFieldError.checkNotNull(
              clientCreatedAt,
              r'RallyCandidate',
              'clientCreatedAt',
            ),
            deviceId: BuiltValueNullFieldError.checkNotNull(
              deviceId,
              r'RallyCandidate',
              'deviceId',
            ),
            eventId: BuiltValueNullFieldError.checkNotNull(
              eventId,
              r'RallyCandidate',
              'eventId',
            ),
            eventSeq: BuiltValueNullFieldError.checkNotNull(
              eventSeq,
              r'RallyCandidate',
              'eventSeq',
            ),
            eventType: BuiltValueNullFieldError.checkNotNull(
              eventType,
              r'RallyCandidate',
              'eventType',
            ),
            grantId: BuiltValueNullFieldError.checkNotNull(
              grantId,
              r'RallyCandidate',
              'grantId',
            ),
            manifestId: BuiltValueNullFieldError.checkNotNull(
              manifestId,
              r'RallyCandidate',
              'manifestId',
            ),
            manifestRevision: BuiltValueNullFieldError.checkNotNull(
              manifestRevision,
              r'RallyCandidate',
              'manifestRevision',
            ),
            matchId: BuiltValueNullFieldError.checkNotNull(
              matchId,
              r'RallyCandidate',
              'matchId',
            ),
            payload: payload.build(),
            payloadVersion: BuiltValueNullFieldError.checkNotNull(
              payloadVersion,
              r'RallyCandidate',
              'payloadVersion',
            ),
            recoveryGenerationAtCreation: BuiltValueNullFieldError.checkNotNull(
              recoveryGenerationAtCreation,
              r'RallyCandidate',
              'recoveryGenerationAtCreation',
            ),
            writerEpoch: BuiltValueNullFieldError.checkNotNull(
              writerEpoch,
              r'RallyCandidate',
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
          r'RallyCandidate',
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
