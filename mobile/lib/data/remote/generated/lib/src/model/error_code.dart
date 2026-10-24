//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'error_code.g.dart';

class ErrorCode extends EnumClass {

  @BuiltValueEnumConst(wireName: r'AUTH_REQUIRED')
  static const ErrorCode AUTH_REQUIRED = _$AUTH_REQUIRED;
  @BuiltValueEnumConst(wireName: r'FORBIDDEN')
  static const ErrorCode FORBIDDEN = _$FORBIDDEN;
  @BuiltValueEnumConst(wireName: r'VALIDATION_FAILED')
  static const ErrorCode VALIDATION_FAILED = _$VALIDATION_FAILED;
  @BuiltValueEnumConst(wireName: r'REVISION_CONFLICT')
  static const ErrorCode REVISION_CONFLICT = _$REVISION_CONFLICT;
  @BuiltValueEnumConst(wireName: r'POLICY_NOT_CONFIGURED')
  static const ErrorCode POLICY_NOT_CONFIGURED = _$POLICY_NOT_CONFIGURED;
  @BuiltValueEnumConst(wireName: r'MATCH_NOT_OFFLINE_READY')
  static const ErrorCode MATCH_NOT_OFFLINE_READY = _$MATCH_NOT_OFFLINE_READY;
  @BuiltValueEnumConst(wireName: r'OWNERSHIP_REVOKED')
  static const ErrorCode OWNERSHIP_REVOKED = _$OWNERSHIP_REVOKED;
  @BuiltValueEnumConst(wireName: r'MISSING_SEQUENCE')
  static const ErrorCode MISSING_SEQUENCE = _$MISSING_SEQUENCE;
  @BuiltValueEnumConst(wireName: r'EVENT_ID_PAYLOAD_MISMATCH')
  static const ErrorCode EVENT_ID_PAYLOAD_MISMATCH = _$EVENT_ID_PAYLOAD_MISMATCH;
  @BuiltValueEnumConst(wireName: r'INVALID_TRANSITION')
  static const ErrorCode INVALID_TRANSITION = _$INVALID_TRANSITION;
  @BuiltValueEnumConst(wireName: r'UNSUPPORTED_VERSION')
  static const ErrorCode UNSUPPORTED_VERSION = _$UNSUPPORTED_VERSION;
  @BuiltValueEnumConst(wireName: r'DEPENDENCY_LOCKED')
  static const ErrorCode DEPENDENCY_LOCKED = _$DEPENDENCY_LOCKED;
  @BuiltValueEnumConst(wireName: r'RECOVERY_RECONCILIATION_REQUIRED')
  static const ErrorCode RECOVERY_RECONCILIATION_REQUIRED = _$RECOVERY_RECONCILIATION_REQUIRED;
  @BuiltValueEnumConst(wireName: r'REANCHOR_REQUIRED')
  static const ErrorCode REANCHOR_REQUIRED = _$REANCHOR_REQUIRED;
  @BuiltValueEnumConst(wireName: r'LOG_SEALED')
  static const ErrorCode LOG_SEALED = _$LOG_SEALED;
  @BuiltValueEnumConst(wireName: r'IDEMPOTENCY_KEY_REUSED')
  static const ErrorCode IDEMPOTENCY_KEY_REUSED = _$IDEMPOTENCY_KEY_REUSED;
  @BuiltValueEnumConst(wireName: r'IMPACT_PREVIEW_STALE')
  static const ErrorCode IMPACT_PREVIEW_STALE = _$IMPACT_PREVIEW_STALE;
  @BuiltValueEnumConst(wireName: r'RESET_REQUIRED')
  static const ErrorCode RESET_REQUIRED = _$RESET_REQUIRED;

  static Serializer<ErrorCode> get serializer => _$errorCodeSerializer;

  const ErrorCode._(String name): super(name);

  static BuiltSet<ErrorCode> get values => _$values;
  static ErrorCode valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class ErrorCodeMixin = Object with _$ErrorCodeMixin;

