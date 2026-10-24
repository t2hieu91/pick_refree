// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'correction_candidate.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const CorrectionCandidateEventTypeEnum
_$correctionCandidateEventTypeEnum_STATE_CORRECTION_APPLIED =
    const CorrectionCandidateEventTypeEnum._('STATE_CORRECTION_APPLIED');

CorrectionCandidateEventTypeEnum _$correctionCandidateEventTypeEnumValueOf(
  String name,
) {
  switch (name) {
    case 'STATE_CORRECTION_APPLIED':
      return _$correctionCandidateEventTypeEnum_STATE_CORRECTION_APPLIED;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<CorrectionCandidateEventTypeEnum>
_$correctionCandidateEventTypeEnumValues =
    BuiltSet<CorrectionCandidateEventTypeEnum>(
      const <CorrectionCandidateEventTypeEnum>[
        _$correctionCandidateEventTypeEnum_STATE_CORRECTION_APPLIED,
      ],
    );

const CorrectionCandidatePayloadVersionEnum
_$correctionCandidatePayloadVersionEnum_n1 =
    const CorrectionCandidatePayloadVersionEnum._('n1');

CorrectionCandidatePayloadVersionEnum
_$correctionCandidatePayloadVersionEnumValueOf(String name) {
  switch (name) {
    case 'n1':
      return _$correctionCandidatePayloadVersionEnum_n1;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<CorrectionCandidatePayloadVersionEnum>
_$correctionCandidatePayloadVersionEnumValues =
    BuiltSet<CorrectionCandidatePayloadVersionEnum>(
      const <CorrectionCandidatePayloadVersionEnum>[
        _$correctionCandidatePayloadVersionEnum_n1,
      ],
    );

Serializer<CorrectionCandidateEventTypeEnum>
_$correctionCandidateEventTypeEnumSerializer =
    _$CorrectionCandidateEventTypeEnumSerializer();
Serializer<CorrectionCandidatePayloadVersionEnum>
_$correctionCandidatePayloadVersionEnumSerializer =
    _$CorrectionCandidatePayloadVersionEnumSerializer();

class _$CorrectionCandidateEventTypeEnumSerializer
    implements PrimitiveSerializer<CorrectionCandidateEventTypeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'STATE_CORRECTION_APPLIED': 'STATE_CORRECTION_APPLIED',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'STATE_CORRECTION_APPLIED': 'STATE_CORRECTION_APPLIED',
  };

  @override
  final Iterable<Type> types = const <Type>[CorrectionCandidateEventTypeEnum];
  @override
  final String wireName = 'CorrectionCandidateEventTypeEnum';

  @override
  Object serialize(
    Serializers serializers,
    CorrectionCandidateEventTypeEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  CorrectionCandidateEventTypeEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => CorrectionCandidateEventTypeEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$CorrectionCandidatePayloadVersionEnumSerializer
    implements PrimitiveSerializer<CorrectionCandidatePayloadVersionEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{'n1': '1'};
  static const Map<Object, String> _fromWire = const <Object, String>{
    '1': 'n1',
  };

  @override
  final Iterable<Type> types = const <Type>[
    CorrectionCandidatePayloadVersionEnum,
  ];
  @override
  final String wireName = 'CorrectionCandidatePayloadVersionEnum';

  @override
  Object serialize(
    Serializers serializers,
    CorrectionCandidatePayloadVersionEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  CorrectionCandidatePayloadVersionEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => CorrectionCandidatePayloadVersionEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$CorrectionCandidate extends CorrectionCandidate {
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
  final CorrectionCandidateEventTypeEnum eventType;
  @override
  final String grantId;
  @override
  final String manifestId;
  @override
  final int manifestRevision;
  @override
  final String matchId;
  @override
  final CorrectionPayload payload;
  @override
  final CorrectionCandidatePayloadVersionEnum payloadVersion;
  @override
  final String recoveryGenerationAtCreation;
  @override
  final int writerEpoch;

  factory _$CorrectionCandidate([
    void Function(CorrectionCandidateBuilder)? updates,
  ]) => (CorrectionCandidateBuilder()..update(updates))._build();

  _$CorrectionCandidate._({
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
  CorrectionCandidate rebuild(
    void Function(CorrectionCandidateBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  CorrectionCandidateBuilder toBuilder() =>
      CorrectionCandidateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CorrectionCandidate &&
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
    return (newBuiltValueToStringHelper(r'CorrectionCandidate')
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

class CorrectionCandidateBuilder
    implements Builder<CorrectionCandidate, CorrectionCandidateBuilder> {
  _$CorrectionCandidate? _$v;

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

  CorrectionCandidateEventTypeEnum? _eventType;
  CorrectionCandidateEventTypeEnum? get eventType => _$this._eventType;
  set eventType(CorrectionCandidateEventTypeEnum? eventType) =>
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

  CorrectionPayloadBuilder? _payload;
  CorrectionPayloadBuilder get payload =>
      _$this._payload ??= CorrectionPayloadBuilder();
  set payload(CorrectionPayloadBuilder? payload) => _$this._payload = payload;

  CorrectionCandidatePayloadVersionEnum? _payloadVersion;
  CorrectionCandidatePayloadVersionEnum? get payloadVersion =>
      _$this._payloadVersion;
  set payloadVersion(CorrectionCandidatePayloadVersionEnum? payloadVersion) =>
      _$this._payloadVersion = payloadVersion;

  String? _recoveryGenerationAtCreation;
  String? get recoveryGenerationAtCreation =>
      _$this._recoveryGenerationAtCreation;
  set recoveryGenerationAtCreation(String? recoveryGenerationAtCreation) =>
      _$this._recoveryGenerationAtCreation = recoveryGenerationAtCreation;

  int? _writerEpoch;
  int? get writerEpoch => _$this._writerEpoch;
  set writerEpoch(int? writerEpoch) => _$this._writerEpoch = writerEpoch;

  CorrectionCandidateBuilder() {
    CorrectionCandidate._defaults(this);
  }

  CorrectionCandidateBuilder get _$this {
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
  void replace(CorrectionCandidate other) {
    _$v = other as _$CorrectionCandidate;
  }

  @override
  void update(void Function(CorrectionCandidateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CorrectionCandidate build() => _build();

  _$CorrectionCandidate _build() {
    _$CorrectionCandidate _$result;
    try {
      _$result =
          _$v ??
          _$CorrectionCandidate._(
            actorId: BuiltValueNullFieldError.checkNotNull(
              actorId,
              r'CorrectionCandidate',
              'actorId',
            ),
            anchorEventSeqAtCreation: BuiltValueNullFieldError.checkNotNull(
              anchorEventSeqAtCreation,
              r'CorrectionCandidate',
              'anchorEventSeqAtCreation',
            ),
            baseMatchRevisionAtCreation: BuiltValueNullFieldError.checkNotNull(
              baseMatchRevisionAtCreation,
              r'CorrectionCandidate',
              'baseMatchRevisionAtCreation',
            ),
            clientCreatedAt: BuiltValueNullFieldError.checkNotNull(
              clientCreatedAt,
              r'CorrectionCandidate',
              'clientCreatedAt',
            ),
            deviceId: BuiltValueNullFieldError.checkNotNull(
              deviceId,
              r'CorrectionCandidate',
              'deviceId',
            ),
            eventId: BuiltValueNullFieldError.checkNotNull(
              eventId,
              r'CorrectionCandidate',
              'eventId',
            ),
            eventSeq: BuiltValueNullFieldError.checkNotNull(
              eventSeq,
              r'CorrectionCandidate',
              'eventSeq',
            ),
            eventType: BuiltValueNullFieldError.checkNotNull(
              eventType,
              r'CorrectionCandidate',
              'eventType',
            ),
            grantId: BuiltValueNullFieldError.checkNotNull(
              grantId,
              r'CorrectionCandidate',
              'grantId',
            ),
            manifestId: BuiltValueNullFieldError.checkNotNull(
              manifestId,
              r'CorrectionCandidate',
              'manifestId',
            ),
            manifestRevision: BuiltValueNullFieldError.checkNotNull(
              manifestRevision,
              r'CorrectionCandidate',
              'manifestRevision',
            ),
            matchId: BuiltValueNullFieldError.checkNotNull(
              matchId,
              r'CorrectionCandidate',
              'matchId',
            ),
            payload: payload.build(),
            payloadVersion: BuiltValueNullFieldError.checkNotNull(
              payloadVersion,
              r'CorrectionCandidate',
              'payloadVersion',
            ),
            recoveryGenerationAtCreation: BuiltValueNullFieldError.checkNotNull(
              recoveryGenerationAtCreation,
              r'CorrectionCandidate',
              'recoveryGenerationAtCreation',
            ),
            writerEpoch: BuiltValueNullFieldError.checkNotNull(
              writerEpoch,
              r'CorrectionCandidate',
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
          r'CorrectionCandidate',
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
