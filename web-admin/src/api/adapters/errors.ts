import {ErrorCode} from '../generated/models/ErrorCode';
import i18n from '../../i18n';
const messages = {
  AUTH_REQUIRED: 'errors.AUTH_REQUIRED', FORBIDDEN: 'errors.FORBIDDEN',
  VALIDATION_FAILED: 'errors.VALIDATION_FAILED', REVISION_CONFLICT: 'errors.REVISION_CONFLICT',
  POLICY_NOT_CONFIGURED: 'errors.POLICY_NOT_CONFIGURED', MATCH_NOT_OFFLINE_READY: 'errors.MATCH_NOT_OFFLINE_READY',
  OWNERSHIP_REVOKED: 'errors.OWNERSHIP_REVOKED', MISSING_SEQUENCE: 'errors.MISSING_SEQUENCE',
  EVENT_ID_PAYLOAD_MISMATCH: 'errors.EVENT_ID_PAYLOAD_MISMATCH', INVALID_TRANSITION: 'errors.INVALID_TRANSITION',
  UNSUPPORTED_VERSION: 'errors.UNSUPPORTED_VERSION', DEPENDENCY_LOCKED: 'errors.DEPENDENCY_LOCKED',
  RECOVERY_RECONCILIATION_REQUIRED: 'errors.RECOVERY_RECONCILIATION_REQUIRED', REANCHOR_REQUIRED: 'errors.REANCHOR_REQUIRED',
  LOG_SEALED: 'errors.LOG_SEALED', IDEMPOTENCY_KEY_REUSED: 'errors.IDEMPOTENCY_KEY_REUSED',
  IMPACT_PREVIEW_STALE: 'errors.IMPACT_PREVIEW_STALE', RESET_REQUIRED: 'errors.RESET_REQUIRED',
} as const satisfies Record<ErrorCode, `errors.${ErrorCode}`>;
const uuid4 = /^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$/i;
function record(value: unknown): value is Record<string, unknown> {
  return typeof value === 'object' && value !== null && !Array.isArray(value);
}
function knownCode(code: unknown): code is ErrorCode {
  return Object.values(ErrorCode).some(value => value === code);
}
/** Wire or generated DTO naming; never display arbitrary server message/params. */
export function describeApiError(problem: unknown): {message: string; reference: string | null} {
  if (!record(problem) || (problem.contract_version ?? problem.contractVersion) !== '1'
    || !knownCode(problem.code)) {
    return {message: i18n.t('errors.unknown'), reference: null};
  }
  const correlation = problem.correlation_id ?? problem.correlationId;
  return {
    message: i18n.t(messages[problem.code]),
    reference: typeof correlation === 'string' && uuid4.test(correlation)
      ? i18n.t('errors.reference', {id: correlation}) : null,
  };
}
