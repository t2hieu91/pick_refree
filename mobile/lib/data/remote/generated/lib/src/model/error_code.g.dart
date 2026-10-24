// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'error_code.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const ErrorCode _$AUTH_REQUIRED = const ErrorCode._('AUTH_REQUIRED');
const ErrorCode _$FORBIDDEN = const ErrorCode._('FORBIDDEN');
const ErrorCode _$VALIDATION_FAILED = const ErrorCode._('VALIDATION_FAILED');
const ErrorCode _$REVISION_CONFLICT = const ErrorCode._('REVISION_CONFLICT');
const ErrorCode _$POLICY_NOT_CONFIGURED = const ErrorCode._(
  'POLICY_NOT_CONFIGURED',
);
const ErrorCode _$MATCH_NOT_OFFLINE_READY = const ErrorCode._(
  'MATCH_NOT_OFFLINE_READY',
);
const ErrorCode _$OWNERSHIP_REVOKED = const ErrorCode._('OWNERSHIP_REVOKED');
const ErrorCode _$MISSING_SEQUENCE = const ErrorCode._('MISSING_SEQUENCE');
const ErrorCode _$EVENT_ID_PAYLOAD_MISMATCH = const ErrorCode._(
  'EVENT_ID_PAYLOAD_MISMATCH',
);
const ErrorCode _$INVALID_TRANSITION = const ErrorCode._('INVALID_TRANSITION');
const ErrorCode _$UNSUPPORTED_VERSION = const ErrorCode._(
  'UNSUPPORTED_VERSION',
);
const ErrorCode _$DEPENDENCY_LOCKED = const ErrorCode._('DEPENDENCY_LOCKED');
const ErrorCode _$RECOVERY_RECONCILIATION_REQUIRED = const ErrorCode._(
  'RECOVERY_RECONCILIATION_REQUIRED',
);
const ErrorCode _$REANCHOR_REQUIRED = const ErrorCode._('REANCHOR_REQUIRED');
const ErrorCode _$LOG_SEALED = const ErrorCode._('LOG_SEALED');
const ErrorCode _$IDEMPOTENCY_KEY_REUSED = const ErrorCode._(
  'IDEMPOTENCY_KEY_REUSED',
);
const ErrorCode _$IMPACT_PREVIEW_STALE = const ErrorCode._(
  'IMPACT_PREVIEW_STALE',
);
const ErrorCode _$RESET_REQUIRED = const ErrorCode._('RESET_REQUIRED');

ErrorCode _$valueOf(String name) {
  switch (name) {
    case 'AUTH_REQUIRED':
      return _$AUTH_REQUIRED;
    case 'FORBIDDEN':
      return _$FORBIDDEN;
    case 'VALIDATION_FAILED':
      return _$VALIDATION_FAILED;
    case 'REVISION_CONFLICT':
      return _$REVISION_CONFLICT;
    case 'POLICY_NOT_CONFIGURED':
      return _$POLICY_NOT_CONFIGURED;
    case 'MATCH_NOT_OFFLINE_READY':
      return _$MATCH_NOT_OFFLINE_READY;
    case 'OWNERSHIP_REVOKED':
      return _$OWNERSHIP_REVOKED;
    case 'MISSING_SEQUENCE':
      return _$MISSING_SEQUENCE;
    case 'EVENT_ID_PAYLOAD_MISMATCH':
      return _$EVENT_ID_PAYLOAD_MISMATCH;
    case 'INVALID_TRANSITION':
      return _$INVALID_TRANSITION;
    case 'UNSUPPORTED_VERSION':
      return _$UNSUPPORTED_VERSION;
    case 'DEPENDENCY_LOCKED':
      return _$DEPENDENCY_LOCKED;
    case 'RECOVERY_RECONCILIATION_REQUIRED':
      return _$RECOVERY_RECONCILIATION_REQUIRED;
    case 'REANCHOR_REQUIRED':
      return _$REANCHOR_REQUIRED;
    case 'LOG_SEALED':
      return _$LOG_SEALED;
    case 'IDEMPOTENCY_KEY_REUSED':
      return _$IDEMPOTENCY_KEY_REUSED;
    case 'IMPACT_PREVIEW_STALE':
      return _$IMPACT_PREVIEW_STALE;
    case 'RESET_REQUIRED':
      return _$RESET_REQUIRED;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ErrorCode> _$values = BuiltSet<ErrorCode>(const <ErrorCode>[
  _$AUTH_REQUIRED,
  _$FORBIDDEN,
  _$VALIDATION_FAILED,
  _$REVISION_CONFLICT,
  _$POLICY_NOT_CONFIGURED,
  _$MATCH_NOT_OFFLINE_READY,
  _$OWNERSHIP_REVOKED,
  _$MISSING_SEQUENCE,
  _$EVENT_ID_PAYLOAD_MISMATCH,
  _$INVALID_TRANSITION,
  _$UNSUPPORTED_VERSION,
  _$DEPENDENCY_LOCKED,
  _$RECOVERY_RECONCILIATION_REQUIRED,
  _$REANCHOR_REQUIRED,
  _$LOG_SEALED,
  _$IDEMPOTENCY_KEY_REUSED,
  _$IMPACT_PREVIEW_STALE,
  _$RESET_REQUIRED,
]);

class _$ErrorCodeMeta {
  const _$ErrorCodeMeta();
  ErrorCode get AUTH_REQUIRED => _$AUTH_REQUIRED;
  ErrorCode get FORBIDDEN => _$FORBIDDEN;
  ErrorCode get VALIDATION_FAILED => _$VALIDATION_FAILED;
  ErrorCode get REVISION_CONFLICT => _$REVISION_CONFLICT;
  ErrorCode get POLICY_NOT_CONFIGURED => _$POLICY_NOT_CONFIGURED;
  ErrorCode get MATCH_NOT_OFFLINE_READY => _$MATCH_NOT_OFFLINE_READY;
  ErrorCode get OWNERSHIP_REVOKED => _$OWNERSHIP_REVOKED;
  ErrorCode get MISSING_SEQUENCE => _$MISSING_SEQUENCE;
  ErrorCode get EVENT_ID_PAYLOAD_MISMATCH => _$EVENT_ID_PAYLOAD_MISMATCH;
  ErrorCode get INVALID_TRANSITION => _$INVALID_TRANSITION;
  ErrorCode get UNSUPPORTED_VERSION => _$UNSUPPORTED_VERSION;
  ErrorCode get DEPENDENCY_LOCKED => _$DEPENDENCY_LOCKED;
  ErrorCode get RECOVERY_RECONCILIATION_REQUIRED =>
      _$RECOVERY_RECONCILIATION_REQUIRED;
  ErrorCode get REANCHOR_REQUIRED => _$REANCHOR_REQUIRED;
  ErrorCode get LOG_SEALED => _$LOG_SEALED;
  ErrorCode get IDEMPOTENCY_KEY_REUSED => _$IDEMPOTENCY_KEY_REUSED;
  ErrorCode get IMPACT_PREVIEW_STALE => _$IMPACT_PREVIEW_STALE;
  ErrorCode get RESET_REQUIRED => _$RESET_REQUIRED;
  ErrorCode valueOf(String name) => _$valueOf(name);
  BuiltSet<ErrorCode> get values => _$values;
}

mixin _$ErrorCodeMixin {
  // ignore: non_constant_identifier_names
  _$ErrorCodeMeta get ErrorCode => const _$ErrorCodeMeta();
}

Serializer<ErrorCode> _$errorCodeSerializer = _$ErrorCodeSerializer();

class _$ErrorCodeSerializer implements PrimitiveSerializer<ErrorCode> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'AUTH_REQUIRED': 'AUTH_REQUIRED',
    'FORBIDDEN': 'FORBIDDEN',
    'VALIDATION_FAILED': 'VALIDATION_FAILED',
    'REVISION_CONFLICT': 'REVISION_CONFLICT',
    'POLICY_NOT_CONFIGURED': 'POLICY_NOT_CONFIGURED',
    'MATCH_NOT_OFFLINE_READY': 'MATCH_NOT_OFFLINE_READY',
    'OWNERSHIP_REVOKED': 'OWNERSHIP_REVOKED',
    'MISSING_SEQUENCE': 'MISSING_SEQUENCE',
    'EVENT_ID_PAYLOAD_MISMATCH': 'EVENT_ID_PAYLOAD_MISMATCH',
    'INVALID_TRANSITION': 'INVALID_TRANSITION',
    'UNSUPPORTED_VERSION': 'UNSUPPORTED_VERSION',
    'DEPENDENCY_LOCKED': 'DEPENDENCY_LOCKED',
    'RECOVERY_RECONCILIATION_REQUIRED': 'RECOVERY_RECONCILIATION_REQUIRED',
    'REANCHOR_REQUIRED': 'REANCHOR_REQUIRED',
    'LOG_SEALED': 'LOG_SEALED',
    'IDEMPOTENCY_KEY_REUSED': 'IDEMPOTENCY_KEY_REUSED',
    'IMPACT_PREVIEW_STALE': 'IMPACT_PREVIEW_STALE',
    'RESET_REQUIRED': 'RESET_REQUIRED',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'AUTH_REQUIRED': 'AUTH_REQUIRED',
    'FORBIDDEN': 'FORBIDDEN',
    'VALIDATION_FAILED': 'VALIDATION_FAILED',
    'REVISION_CONFLICT': 'REVISION_CONFLICT',
    'POLICY_NOT_CONFIGURED': 'POLICY_NOT_CONFIGURED',
    'MATCH_NOT_OFFLINE_READY': 'MATCH_NOT_OFFLINE_READY',
    'OWNERSHIP_REVOKED': 'OWNERSHIP_REVOKED',
    'MISSING_SEQUENCE': 'MISSING_SEQUENCE',
    'EVENT_ID_PAYLOAD_MISMATCH': 'EVENT_ID_PAYLOAD_MISMATCH',
    'INVALID_TRANSITION': 'INVALID_TRANSITION',
    'UNSUPPORTED_VERSION': 'UNSUPPORTED_VERSION',
    'DEPENDENCY_LOCKED': 'DEPENDENCY_LOCKED',
    'RECOVERY_RECONCILIATION_REQUIRED': 'RECOVERY_RECONCILIATION_REQUIRED',
    'REANCHOR_REQUIRED': 'REANCHOR_REQUIRED',
    'LOG_SEALED': 'LOG_SEALED',
    'IDEMPOTENCY_KEY_REUSED': 'IDEMPOTENCY_KEY_REUSED',
    'IMPACT_PREVIEW_STALE': 'IMPACT_PREVIEW_STALE',
    'RESET_REQUIRED': 'RESET_REQUIRED',
  };

  @override
  final Iterable<Type> types = const <Type>[ErrorCode];
  @override
  final String wireName = 'ErrorCode';

  @override
  Object serialize(
    Serializers serializers,
    ErrorCode object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  ErrorCode deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => ErrorCode.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
