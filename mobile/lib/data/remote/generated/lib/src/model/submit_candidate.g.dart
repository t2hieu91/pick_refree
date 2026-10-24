// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'submit_candidate.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const SubmitCandidateEventTypeEnum
_$submitCandidateEventTypeEnum_SUBMIT_RESULT =
    const SubmitCandidateEventTypeEnum._('SUBMIT_RESULT');

SubmitCandidateEventTypeEnum _$submitCandidateEventTypeEnumValueOf(
  String name,
) {
  switch (name) {
    case 'SUBMIT_RESULT':
      return _$submitCandidateEventTypeEnum_SUBMIT_RESULT;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<SubmitCandidateEventTypeEnum>
_$submitCandidateEventTypeEnumValues = BuiltSet<SubmitCandidateEventTypeEnum>(
  const <SubmitCandidateEventTypeEnum>[
    _$submitCandidateEventTypeEnum_SUBMIT_RESULT,
  ],
);

const SubmitCandidatePayloadVersionEnum _$submitCandidatePayloadVersionEnum_n1 =
    const SubmitCandidatePayloadVersionEnum._('n1');

SubmitCandidatePayloadVersionEnum _$submitCandidatePayloadVersionEnumValueOf(
  String name,
) {
  switch (name) {
    case 'n1':
      return _$submitCandidatePayloadVersionEnum_n1;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<SubmitCandidatePayloadVersionEnum>
_$submitCandidatePayloadVersionEnumValues =
    BuiltSet<SubmitCandidatePayloadVersionEnum>(
      const <SubmitCandidatePayloadVersionEnum>[
        _$submitCandidatePayloadVersionEnum_n1,
      ],
    );

Serializer<SubmitCandidateEventTypeEnum>
_$submitCandidateEventTypeEnumSerializer =
    _$SubmitCandidateEventTypeEnumSerializer();
Serializer<SubmitCandidatePayloadVersionEnum>
_$submitCandidatePayloadVersionEnumSerializer =
    _$SubmitCandidatePayloadVersionEnumSerializer();

class _$SubmitCandidateEventTypeEnumSerializer
    implements PrimitiveSerializer<SubmitCandidateEventTypeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'SUBMIT_RESULT': 'SUBMIT_RESULT',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'SUBMIT_RESULT': 'SUBMIT_RESULT',
  };

  @override
  final Iterable<Type> types = const <Type>[SubmitCandidateEventTypeEnum];
  @override
  final String wireName = 'SubmitCandidateEventTypeEnum';

  @override
  Object serialize(
    Serializers serializers,
    SubmitCandidateEventTypeEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  SubmitCandidateEventTypeEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => SubmitCandidateEventTypeEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$SubmitCandidatePayloadVersionEnumSerializer
    implements PrimitiveSerializer<SubmitCandidatePayloadVersionEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{'n1': '1'};
  static const Map<Object, String> _fromWire = const <Object, String>{
    '1': 'n1',
  };

  @override
  final Iterable<Type> types = const <Type>[SubmitCandidatePayloadVersionEnum];
  @override
  final String wireName = 'SubmitCandidatePayloadVersionEnum';

  @override
  Object serialize(
    Serializers serializers,
    SubmitCandidatePayloadVersionEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  SubmitCandidatePayloadVersionEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => SubmitCandidatePayloadVersionEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$SubmitCandidate extends SubmitCandidate {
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
  final SubmitCandidateEventTypeEnum eventType;
  @override
  final String grantId;
  @override
  final String manifestId;
  @override
  final int manifestRevision;
  @override
  final String matchId;
  @override
  final SubmitPayload payload;
  @override
  final SubmitCandidatePayloadVersionEnum payloadVersion;
  @override
  final String recoveryGenerationAtCreation;
  @override
  final int writerEpoch;

  factory _$SubmitCandidate([void Function(SubmitCandidateBuilder)? updates]) =>
      (SubmitCandidateBuilder()..update(updates))._build();

  _$SubmitCandidate._({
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
  SubmitCandidate rebuild(void Function(SubmitCandidateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SubmitCandidateBuilder toBuilder() => SubmitCandidateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SubmitCandidate &&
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
    return (newBuiltValueToStringHelper(r'SubmitCandidate')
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

class SubmitCandidateBuilder
    implements Builder<SubmitCandidate, SubmitCandidateBuilder> {
  _$SubmitCandidate? _$v;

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

  SubmitCandidateEventTypeEnum? _eventType;
  SubmitCandidateEventTypeEnum? get eventType => _$this._eventType;
  set eventType(SubmitCandidateEventTypeEnum? eventType) =>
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

  SubmitPayloadBuilder? _payload;
  SubmitPayloadBuilder get payload =>
      _$this._payload ??= SubmitPayloadBuilder();
  set payload(SubmitPayloadBuilder? payload) => _$this._payload = payload;

  SubmitCandidatePayloadVersionEnum? _payloadVersion;
  SubmitCandidatePayloadVersionEnum? get payloadVersion =>
      _$this._payloadVersion;
  set payloadVersion(SubmitCandidatePayloadVersionEnum? payloadVersion) =>
      _$this._payloadVersion = payloadVersion;

  String? _recoveryGenerationAtCreation;
  String? get recoveryGenerationAtCreation =>
      _$this._recoveryGenerationAtCreation;
  set recoveryGenerationAtCreation(String? recoveryGenerationAtCreation) =>
      _$this._recoveryGenerationAtCreation = recoveryGenerationAtCreation;

  int? _writerEpoch;
  int? get writerEpoch => _$this._writerEpoch;
  set writerEpoch(int? writerEpoch) => _$this._writerEpoch = writerEpoch;

  SubmitCandidateBuilder() {
    SubmitCandidate._defaults(this);
  }

  SubmitCandidateBuilder get _$this {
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
  void replace(SubmitCandidate other) {
    _$v = other as _$SubmitCandidate;
  }

  @override
  void update(void Function(SubmitCandidateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SubmitCandidate build() => _build();

  _$SubmitCandidate _build() {
    _$SubmitCandidate _$result;
    try {
      _$result =
          _$v ??
          _$SubmitCandidate._(
            actorId: BuiltValueNullFieldError.checkNotNull(
              actorId,
              r'SubmitCandidate',
              'actorId',
            ),
            anchorEventSeqAtCreation: BuiltValueNullFieldError.checkNotNull(
              anchorEventSeqAtCreation,
              r'SubmitCandidate',
              'anchorEventSeqAtCreation',
            ),
            baseMatchRevisionAtCreation: BuiltValueNullFieldError.checkNotNull(
              baseMatchRevisionAtCreation,
              r'SubmitCandidate',
              'baseMatchRevisionAtCreation',
            ),
            clientCreatedAt: BuiltValueNullFieldError.checkNotNull(
              clientCreatedAt,
              r'SubmitCandidate',
              'clientCreatedAt',
            ),
            deviceId: BuiltValueNullFieldError.checkNotNull(
              deviceId,
              r'SubmitCandidate',
              'deviceId',
            ),
            eventId: BuiltValueNullFieldError.checkNotNull(
              eventId,
              r'SubmitCandidate',
              'eventId',
            ),
            eventSeq: BuiltValueNullFieldError.checkNotNull(
              eventSeq,
              r'SubmitCandidate',
              'eventSeq',
            ),
            eventType: BuiltValueNullFieldError.checkNotNull(
              eventType,
              r'SubmitCandidate',
              'eventType',
            ),
            grantId: BuiltValueNullFieldError.checkNotNull(
              grantId,
              r'SubmitCandidate',
              'grantId',
            ),
            manifestId: BuiltValueNullFieldError.checkNotNull(
              manifestId,
              r'SubmitCandidate',
              'manifestId',
            ),
            manifestRevision: BuiltValueNullFieldError.checkNotNull(
              manifestRevision,
              r'SubmitCandidate',
              'manifestRevision',
            ),
            matchId: BuiltValueNullFieldError.checkNotNull(
              matchId,
              r'SubmitCandidate',
              'matchId',
            ),
            payload: payload.build(),
            payloadVersion: BuiltValueNullFieldError.checkNotNull(
              payloadVersion,
              r'SubmitCandidate',
              'payloadVersion',
            ),
            recoveryGenerationAtCreation: BuiltValueNullFieldError.checkNotNull(
              recoveryGenerationAtCreation,
              r'SubmitCandidate',
              'recoveryGenerationAtCreation',
            ),
            writerEpoch: BuiltValueNullFieldError.checkNotNull(
              writerEpoch,
              r'SubmitCandidate',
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
          r'SubmitCandidate',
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
