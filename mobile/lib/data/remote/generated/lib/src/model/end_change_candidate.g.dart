// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'end_change_candidate.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const EndChangeCandidateEventTypeEnum
_$endChangeCandidateEventTypeEnum_END_CHANGE_CONFIRMED =
    const EndChangeCandidateEventTypeEnum._('END_CHANGE_CONFIRMED');

EndChangeCandidateEventTypeEnum _$endChangeCandidateEventTypeEnumValueOf(
  String name,
) {
  switch (name) {
    case 'END_CHANGE_CONFIRMED':
      return _$endChangeCandidateEventTypeEnum_END_CHANGE_CONFIRMED;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<EndChangeCandidateEventTypeEnum>
_$endChangeCandidateEventTypeEnumValues =
    BuiltSet<EndChangeCandidateEventTypeEnum>(
      const <EndChangeCandidateEventTypeEnum>[
        _$endChangeCandidateEventTypeEnum_END_CHANGE_CONFIRMED,
      ],
    );

const EndChangeCandidatePayloadVersionEnum
_$endChangeCandidatePayloadVersionEnum_n1 =
    const EndChangeCandidatePayloadVersionEnum._('n1');

EndChangeCandidatePayloadVersionEnum
_$endChangeCandidatePayloadVersionEnumValueOf(String name) {
  switch (name) {
    case 'n1':
      return _$endChangeCandidatePayloadVersionEnum_n1;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<EndChangeCandidatePayloadVersionEnum>
_$endChangeCandidatePayloadVersionEnumValues =
    BuiltSet<EndChangeCandidatePayloadVersionEnum>(
      const <EndChangeCandidatePayloadVersionEnum>[
        _$endChangeCandidatePayloadVersionEnum_n1,
      ],
    );

Serializer<EndChangeCandidateEventTypeEnum>
_$endChangeCandidateEventTypeEnumSerializer =
    _$EndChangeCandidateEventTypeEnumSerializer();
Serializer<EndChangeCandidatePayloadVersionEnum>
_$endChangeCandidatePayloadVersionEnumSerializer =
    _$EndChangeCandidatePayloadVersionEnumSerializer();

class _$EndChangeCandidateEventTypeEnumSerializer
    implements PrimitiveSerializer<EndChangeCandidateEventTypeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'END_CHANGE_CONFIRMED': 'END_CHANGE_CONFIRMED',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'END_CHANGE_CONFIRMED': 'END_CHANGE_CONFIRMED',
  };

  @override
  final Iterable<Type> types = const <Type>[EndChangeCandidateEventTypeEnum];
  @override
  final String wireName = 'EndChangeCandidateEventTypeEnum';

  @override
  Object serialize(
    Serializers serializers,
    EndChangeCandidateEventTypeEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  EndChangeCandidateEventTypeEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => EndChangeCandidateEventTypeEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$EndChangeCandidatePayloadVersionEnumSerializer
    implements PrimitiveSerializer<EndChangeCandidatePayloadVersionEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{'n1': '1'};
  static const Map<Object, String> _fromWire = const <Object, String>{
    '1': 'n1',
  };

  @override
  final Iterable<Type> types = const <Type>[
    EndChangeCandidatePayloadVersionEnum,
  ];
  @override
  final String wireName = 'EndChangeCandidatePayloadVersionEnum';

  @override
  Object serialize(
    Serializers serializers,
    EndChangeCandidatePayloadVersionEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  EndChangeCandidatePayloadVersionEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => EndChangeCandidatePayloadVersionEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$EndChangeCandidate extends EndChangeCandidate {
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
  final EndChangeCandidateEventTypeEnum eventType;
  @override
  final String grantId;
  @override
  final String manifestId;
  @override
  final int manifestRevision;
  @override
  final String matchId;
  @override
  final EndChangePayload payload;
  @override
  final EndChangeCandidatePayloadVersionEnum payloadVersion;
  @override
  final String recoveryGenerationAtCreation;
  @override
  final int writerEpoch;

  factory _$EndChangeCandidate([
    void Function(EndChangeCandidateBuilder)? updates,
  ]) => (EndChangeCandidateBuilder()..update(updates))._build();

  _$EndChangeCandidate._({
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
  EndChangeCandidate rebuild(
    void Function(EndChangeCandidateBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  EndChangeCandidateBuilder toBuilder() =>
      EndChangeCandidateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is EndChangeCandidate &&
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
    return (newBuiltValueToStringHelper(r'EndChangeCandidate')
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

class EndChangeCandidateBuilder
    implements Builder<EndChangeCandidate, EndChangeCandidateBuilder> {
  _$EndChangeCandidate? _$v;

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

  EndChangeCandidateEventTypeEnum? _eventType;
  EndChangeCandidateEventTypeEnum? get eventType => _$this._eventType;
  set eventType(EndChangeCandidateEventTypeEnum? eventType) =>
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

  EndChangePayloadBuilder? _payload;
  EndChangePayloadBuilder get payload =>
      _$this._payload ??= EndChangePayloadBuilder();
  set payload(EndChangePayloadBuilder? payload) => _$this._payload = payload;

  EndChangeCandidatePayloadVersionEnum? _payloadVersion;
  EndChangeCandidatePayloadVersionEnum? get payloadVersion =>
      _$this._payloadVersion;
  set payloadVersion(EndChangeCandidatePayloadVersionEnum? payloadVersion) =>
      _$this._payloadVersion = payloadVersion;

  String? _recoveryGenerationAtCreation;
  String? get recoveryGenerationAtCreation =>
      _$this._recoveryGenerationAtCreation;
  set recoveryGenerationAtCreation(String? recoveryGenerationAtCreation) =>
      _$this._recoveryGenerationAtCreation = recoveryGenerationAtCreation;

  int? _writerEpoch;
  int? get writerEpoch => _$this._writerEpoch;
  set writerEpoch(int? writerEpoch) => _$this._writerEpoch = writerEpoch;

  EndChangeCandidateBuilder() {
    EndChangeCandidate._defaults(this);
  }

  EndChangeCandidateBuilder get _$this {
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
  void replace(EndChangeCandidate other) {
    _$v = other as _$EndChangeCandidate;
  }

  @override
  void update(void Function(EndChangeCandidateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  EndChangeCandidate build() => _build();

  _$EndChangeCandidate _build() {
    _$EndChangeCandidate _$result;
    try {
      _$result =
          _$v ??
          _$EndChangeCandidate._(
            actorId: BuiltValueNullFieldError.checkNotNull(
              actorId,
              r'EndChangeCandidate',
              'actorId',
            ),
            anchorEventSeqAtCreation: BuiltValueNullFieldError.checkNotNull(
              anchorEventSeqAtCreation,
              r'EndChangeCandidate',
              'anchorEventSeqAtCreation',
            ),
            baseMatchRevisionAtCreation: BuiltValueNullFieldError.checkNotNull(
              baseMatchRevisionAtCreation,
              r'EndChangeCandidate',
              'baseMatchRevisionAtCreation',
            ),
            clientCreatedAt: BuiltValueNullFieldError.checkNotNull(
              clientCreatedAt,
              r'EndChangeCandidate',
              'clientCreatedAt',
            ),
            deviceId: BuiltValueNullFieldError.checkNotNull(
              deviceId,
              r'EndChangeCandidate',
              'deviceId',
            ),
            eventId: BuiltValueNullFieldError.checkNotNull(
              eventId,
              r'EndChangeCandidate',
              'eventId',
            ),
            eventSeq: BuiltValueNullFieldError.checkNotNull(
              eventSeq,
              r'EndChangeCandidate',
              'eventSeq',
            ),
            eventType: BuiltValueNullFieldError.checkNotNull(
              eventType,
              r'EndChangeCandidate',
              'eventType',
            ),
            grantId: BuiltValueNullFieldError.checkNotNull(
              grantId,
              r'EndChangeCandidate',
              'grantId',
            ),
            manifestId: BuiltValueNullFieldError.checkNotNull(
              manifestId,
              r'EndChangeCandidate',
              'manifestId',
            ),
            manifestRevision: BuiltValueNullFieldError.checkNotNull(
              manifestRevision,
              r'EndChangeCandidate',
              'manifestRevision',
            ),
            matchId: BuiltValueNullFieldError.checkNotNull(
              matchId,
              r'EndChangeCandidate',
              'matchId',
            ),
            payload: payload.build(),
            payloadVersion: BuiltValueNullFieldError.checkNotNull(
              payloadVersion,
              r'EndChangeCandidate',
              'payloadVersion',
            ),
            recoveryGenerationAtCreation: BuiltValueNullFieldError.checkNotNull(
              recoveryGenerationAtCreation,
              r'EndChangeCandidate',
              'recoveryGenerationAtCreation',
            ),
            writerEpoch: BuiltValueNullFieldError.checkNotNull(
              writerEpoch,
              r'EndChangeCandidate',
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
          r'EndChangeCandidate',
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
