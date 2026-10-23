# T-04.11 controlled implementation correction

A01 fixed WindowsPowerShell5 -File child exit1 before helper ran. Independent sanitized diagnostic confirmed PSSecurityException/UnauthorizedAccess/SecurityError; all five configured scopes Undefined in WindowsPS5, while tools PowerShell7 LocalMachine is RemoteSigned. Preserve A01 sources/manifest/receipts. No SQL or PostgreSQL mutation by failed A01. Do not modify either shell policy.

Preparation allowlist: this impact; contracts/task-manifests/T-04.11-attempt-002.json; docs/verification/T-04.11/attempt-002/*; docs/verification/T-04.11/failure-review-001.json,failure-coordination-review-001.json,failure-state-result-001.json; docs/verification/T-04/coordinate-postmanual-failure.py,coordinate-postmanual-recovery.py.

Exact failure metadata160->161 after independent approval: docs/checkpoints/T-04.11/failure-003.json,state-before-r160-failure.json; docs/.task-status-t04-r161.tmp; state/history/handoff/exclusive lock. No other task/OPEN/definition/source change.

A02 candidate invokes exact hash-pinned reviewed read-only helper text as ScriptBlock command only if all configured WindowsPS5 policy scopes remain Undefined. No -ExecutionPolicy override, Set-ExecutionPolicy, account elevation or system change. This was the earlier independently reviewed T04 command-source method for default unconfigured policy. Identical read-only assessment inputs/output checks; new immutable A02 receipts/output and separately reviewed claim162/currentassessment163. Original host helper stays immutable. No secret disclosure, server/service/config/ACL mutation, install/update/upgrade or parent VERIFIED.
