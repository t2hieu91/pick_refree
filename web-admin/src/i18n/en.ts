import type vi from './vi';
import type {TranslationShape} from './resource-types';
const en = {
  app: {title: 'Pickle Referee', description: 'Pickleball tournament operations'},
  language: {
    label: 'Language', vi: 'Tiếng Việt', en: 'English',
    notSaved: 'Could not save the language preference. It still applies for this session.',
  },
  errors: {
    unknown: 'Could not complete the request. Please try again.',
    reference: 'Reference: {{id}}',
    AUTH_REQUIRED: 'Please sign in again. Unsent data is preserved.',
    FORBIDDEN: 'You do not have permission to perform this action.',
    VALIDATION_FAILED: 'The data is invalid. Please check it again.',
    REVISION_CONFLICT: 'The data has changed. Reload it to reconcile.',
    POLICY_NOT_CONFIGURED: 'The required policy has not been configured.',
    MATCH_NOT_OFFLINE_READY: 'The match is not ready for offline scoring.',
    OWNERSHIP_REVOKED: 'Write permission was revoked. Keep unsent data for reconciliation.',
    MISSING_SEQUENCE: 'An action is missing from the history. Reconcile before continuing.',
    EVENT_ID_PAYLOAD_MISMATCH: 'The action content does not match its recorded ID.',
    INVALID_TRANSITION: 'This action is not allowed in the current state.',
    UNSUPPORTED_VERSION: 'This data version is not supported.',
    DEPENDENCY_LOCKED: 'Related data is protected. Follow the authorized workflow.',
    RECOVERY_RECONCILIATION_REQUIRED: 'Reconcile the data after server recovery.',
    REANCHOR_REQUIRED: 'Reconcile the synchronization anchor before sending more data.',
    LOG_SEALED: 'The scoring history is sealed. Use an authorized correction workflow.',
    IDEMPOTENCY_KEY_REUSED: 'This request ID was already used for different content.',
    IMPACT_PREVIEW_STALE: 'The data has changed. Review the impact again before applying.',
    RESET_REQUIRED: 'Reload the displayed data from the server.',
  },
} as const satisfies TranslationShape<typeof vi>;
export default en;
