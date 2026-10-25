# Working in this repository

Priority: correctness → requirement compliance → maintainability → token efficiency → minimal documentation.

## Scope and authority

- Follow the approved `plan.md` and `requirement.md` v1.3 for the assigned task and acceptance criteria. Do not replan, change business policy/architecture/stack, close OPEN decisions or add features without authorization.
- Do not switch tasks beyond the user's assignment or authorized `run_control`. A next-task candidate, manifest or document link alone grants no authority. Verify conflicting approved instructions before dependent work; report unresolved business/task-control conflicts for the user to decide.
- Backend, `web-admin` (including Dashboard) and Flutter `mobile` are the only product apps. Supporting infrastructure is not another product app. Preserve existing user changes.

## Context

- At session start/resume, read `docs/handoff.md` if present. Extract only `run_control`, the assigned task and direct dependency status/records from `docs/task-status.json`; never dump the whole JSON into context.
- Search scoped filenames/symbols first, then read only relevant plan/requirement/contract/fixture/source sections. Reuse accurate context already read.
- Do not routinely read the entire repository, history, checkpoints or old reports. Expand context only to resolve a dependency, conflict, error or applicable evidence. Avoid unnecessary long analysis/document summaries.

## Files and documentation

- Prefer implementation and existing structure. Create source/configuration/data/migration files only for a concrete technical need or explicit request. Build/runtime/dependency JSON/YAML is allowed; duplicate AI status/report JSON/YAML is not.
- Do not automatically create Markdown reports, checklists, checkpoints, changelogs or analysis documents after tasks/commands, or files merely describing completed work. Do not copy requirement/plan content elsewhere. Reuse an existing document when necessary.
- Use the existing manifest or task record; do not duplicate task management. An allowlist permits edits, it does not require editing every listed file. Do not create helpers/scripts/subtasks solely to update metadata.
- Before removing an existing file, verify dependencies and obtain approval if removal exceeds the assigned scope. Never erase history/evidence or user changes to save space.

## Verification

- Do not write new unit tests, automatically run unit tests, set coverage targets, create test/mock frameworks, checker programs or independent reviews/test reports. Preserve existing unit tests unless explicitly instructed otherwise. If the plan requires unit tests, report the conflict rather than changing the plan or silently substituting checks.
- Use installed Flutter/Dart analyzers, TypeScript checks, ESLint, builds, smoke checks and existing integration tools when appropriate to the change; do not install missing tooling automatically. Reuse valid evidence and avoid redundant runs.
- Apply plan section16.3 by risk: focused checks for docs/UI/local config; affected flows for ordinary features; deep appropriate verification without unit tests for scoring/serving state, sync, permissions and migrations. Do not weaken correctness to save tokens.
- Do not alter golden expectations, standard contracts, applied migrations, business policy or real data to pass checks. Do not mark complete/VERIFIED with failed or missing required checks or unmet acceptance criteria. Report actual results and skips briefly in chat.

## Progress

- Update existing progress only on completion, blockage or a meaningful state change; task start counts as meaningful under plan section8.2. No per-command metadata, duplicate status sources or routine snapshot files.
- Preserve necessary append-only history. Update `docs/handoff.md` only for important handoff information: current task, status, unresolved issues and next step. Keep it short; report routine results in chat, not a new report file.

## Resources and errors

- Reuse installed SDKs/runtimes/libraries/tools/caches. No automatic upgrades or online fallback. Never automatically download SDKs/runtimes/heavy dependencies: give one consolidated manual setup guide and wait. Ask before other unapproved downloads/network access.
- Prefer free local solutions. No cloud dependency, paid API or subscription without approval.
- Diagnose errors before changing code; handle authorized in-scope fixes without asking about routine steps. Do not loop an ineffective fix or change policy/architecture to conceal a technical failure.
- Retain plan section17.3's current stop rule: ask when issue handling fails, decisions/authority/resources are missing, scope/architecture must expand or prior side effects cannot be verified. Do not silently relax that rule to multiple unsuccessful repair attempts; that discrepancy requires the user's decision. Never ignore an error and report completion.

## Execution

Identify assigned scope → verify direct dependencies → read necessary context → implement within scope → run appropriate checks without unit tests → handle errors under the stop rule → update existing progress only when meaningful → report briefly in chat. For documentation-only work, inspect the changed content/diff instead of running product builds/tests. Stop when the assigned scope is complete.
