// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'undo_candidate.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const UndoCandidateEventTypeEnum _$undoCandidateEventTypeEnum_UNDO_APPLIED =
    const UndoCandidateEventTypeEnum._('UNDO_APPLIED');

UndoCandidateEventTypeEnum _$undoCandidateEventTypeEnumValueOf(String name) {
  switch (name) {
    case 'UNDO_APPLIED':
      return _$undoCandidateEventTypeEnum_UNDO_APPLIED;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<UndoCandidateEventTypeEnum> _$undoCandidateEventTypeEnumValues =
    BuiltSet<UndoCandidateEventTypeEnum>(const <UndoCandidateEventTypeEnum>[
      _$undoCandidateEventTypeEnum_UNDO_APPLIED,
    ]);

const UndoCandidatePayloadVersionEnum _$undoCandidatePayloadVersionEnum_n1 =
    const UndoCandidatePayloadVersionEnum._('n1');

UndoCandidatePayloadVersionEnum _$undoCandidatePayloadVersionEnumValueOf(
  String name,
) {
  switch (name) {
    case 'n1':
      return _$undoCandidatePayloadVersionEnum_n1;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<UndoCandidatePayloadVersionEnum>
_$undoCandidatePayloadVersionEnumValues =
    BuiltSet<UndoCandidatePayloadVersionEnum>(
      const <UndoCandidatePayloadVersionEnum>[
        _$undoCandidatePayloadVersionEnum_n1,
      ],
    );

Serializer<UndoCandidateEventTypeEnum> _$undoCandidateEventTypeEnumSerializer =
    _$UndoCandidateEventTypeEnumSerializer();
Serializer<UndoCandidatePayloadVersionEnum>
_$undoCandidatePayloadVersionEnumSerializer =
    _$UndoCandidatePayloadVersionEnumSerializer();

class _$UndoCandidateEventTypeEnumSerializer
    implements PrimitiveSerializer<UndoCandidateEventTypeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'UNDO_APPLIED': 'UNDO_APPLIED',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'UNDO_APPLIED': 'UNDO_APPLIED',
  };

  @override
  final Iterable<Type> types = const <Type>[UndoCandidateEventTypeEnum];
  @override
  final String wireName = 'UndoCandidateEventTypeEnum';

  @override
  Object serialize(
    Serializers serializers,
    UndoCandidateEventTypeEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  UndoCandidateEventTypeEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => UndoCandidateEventTypeEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$UndoCandidatePayloadVersionEnumSerializer
    implements PrimitiveSerializer<UndoCandidatePayloadVersionEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{'n1': '1'};
  static const Map<Object, String> _fromWire = const <Object, String>{
    '1': 'n1',
  };

  @override
  final Iterable<Type> types = const <Type>[UndoCandidatePayloadVersionEnum];
  @override
  final String wireName = 'UndoCandidatePayloadVersionEnum';

  @override
  Object serialize(
    Serializers serializers,
    UndoCandidatePayloadVersionEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  UndoCandidatePayloadVersionEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => UndoCandidatePayloadVersionEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$UndoCandidate extends UndoCandidate {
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
  final UndoCandidateEventTypeEnum eventType;
  @override
  final String grantId;
  @override
  final String manifestId;
  @override
  final int manifestRevision;
  @override
  final String matchId;
  @override
  final UndoPayload payload;
  @override
  final UndoCandidatePayloadVersionEnum payloadVersion;
  @override
  final String recoveryGenerationAtCreation;
  @override
  final int writerEpoch;

  factory _$UndoCandidate([void Function(UndoCandidateBuilder)? updates]) =>
      (UndoCandidateBuilder()..update(updates))._build();

  _$UndoCandidate._({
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
  UndoCandidate rebuild(void Function(UndoCandidateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  UndoCandidateBuilder toBuilder() => UndoCandidateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UndoCandidate &&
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
    return (newBuiltValueToStringHelper(r'UndoCandidate')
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

class UndoCandidateBuilder
    implements Builder<UndoCandidate, UndoCandidateBuilder> {
  _$UndoCandidate? _$v;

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

  UndoCandidateEventTypeEnum? _eventType;
  UndoCandidateEventTypeEnum? get eventType => _$this._eventType;
  set eventType(UndoCandidateEventTypeEnum? eventType) =>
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

  UndoPayloadBuilder? _payload;
  UndoPayloadBuilder get payload => _$this._payload ??= UndoPayloadBuilder();
  set payload(UndoPayloadBuilder? payload) => _$this._payload = payload;

  UndoCandidatePayloadVersionEnum? _payloadVersion;
  UndoCandidatePayloadVersionEnum? get payloadVersion => _$this._payloadVersion;
  set payloadVersion(UndoCandidatePayloadVersionEnum? payloadVersion) =>
      _$this._payloadVersion = payloadVersion;

  String? _recoveryGenerationAtCreation;
  String? get recoveryGenerationAtCreation =>
      _$this._recoveryGenerationAtCreation;
  set recoveryGenerationAtCreation(String? recoveryGenerationAtCreation) =>
      _$this._recoveryGenerationAtCreation = recoveryGenerationAtCreation;

  int? _writerEpoch;
  int? get writerEpoch => _$this._writerEpoch;
  set writerEpoch(int? writerEpoch) => _$this._writerEpoch = writerEpoch;

  UndoCandidateBuilder() {
    UndoCandidate._defaults(this);
  }

  UndoCandidateBuilder get _$this {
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
  void replace(UndoCandidate other) {
    _$v = other as _$UndoCandidate;
  }

  @override
  void update(void Function(UndoCandidateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  UndoCandidate build() => _build();

  _$UndoCandidate _build() {
    _$UndoCandidate _$result;
    try {
      _$result =
          _$v ??
          _$UndoCandidate._(
            actorId: BuiltValueNullFieldError.checkNotNull(
              actorId,
              r'UndoCandidate',
              'actorId',
            ),
            anchorEventSeqAtCreation: BuiltValueNullFieldError.checkNotNull(
              anchorEventSeqAtCreation,
              r'UndoCandidate',
              'anchorEventSeqAtCreation',
            ),
            baseMatchRevisionAtCreation: BuiltValueNullFieldError.checkNotNull(
              baseMatchRevisionAtCreation,
              r'UndoCandidate',
              'baseMatchRevisionAtCreation',
            ),
            clientCreatedAt: BuiltValueNullFieldError.checkNotNull(
              clientCreatedAt,
              r'UndoCandidate',
              'clientCreatedAt',
            ),
            deviceId: BuiltValueNullFieldError.checkNotNull(
              deviceId,
              r'UndoCandidate',
              'deviceId',
            ),
            eventId: BuiltValueNullFieldError.checkNotNull(
              eventId,
              r'UndoCandidate',
              'eventId',
            ),
            eventSeq: BuiltValueNullFieldError.checkNotNull(
              eventSeq,
              r'UndoCandidate',
              'eventSeq',
            ),
            eventType: BuiltValueNullFieldError.checkNotNull(
              eventType,
              r'UndoCandidate',
              'eventType',
            ),
            grantId: BuiltValueNullFieldError.checkNotNull(
              grantId,
              r'UndoCandidate',
              'grantId',
            ),
            manifestId: BuiltValueNullFieldError.checkNotNull(
              manifestId,
              r'UndoCandidate',
              'manifestId',
            ),
            manifestRevision: BuiltValueNullFieldError.checkNotNull(
              manifestRevision,
              r'UndoCandidate',
              'manifestRevision',
            ),
            matchId: BuiltValueNullFieldError.checkNotNull(
              matchId,
              r'UndoCandidate',
              'matchId',
            ),
            payload: payload.build(),
            payloadVersion: BuiltValueNullFieldError.checkNotNull(
              payloadVersion,
              r'UndoCandidate',
              'payloadVersion',
            ),
            recoveryGenerationAtCreation: BuiltValueNullFieldError.checkNotNull(
              recoveryGenerationAtCreation,
              r'UndoCandidate',
              'recoveryGenerationAtCreation',
            ),
            writerEpoch: BuiltValueNullFieldError.checkNotNull(
              writerEpoch,
              r'UndoCandidate',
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
          r'UndoCandidate',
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
