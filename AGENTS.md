# Working in this repository

Read `docs/task-status.json` and `docs/handoff.md` first, then the assigned task and relevant source/requirements. Follow `plan.md` and `requirement.md` v1.3; these links do not grant authority to start another task.

- Work only in the assigned scope; preserve existing user changes.
- Do not create new unit tests, coverage targets, checker programs, test frameworks or independent reviews.
- Use existing build/typecheck/smoke/integration tools according to the risk in plan section16.3. Report actual results and anything skipped.
- Reuse installed tools and caches. Never automatically download SDKs, runtimes or heavy dependencies; provide one manual setup guide and wait. Ask before other downloads; no automatic upgrades or online fallback.
- Stop and ask when issue handling fails, authority/decisions are missing or changes would exceed scope.
- Do not alter golden expected values, applied migrations, business policy or real data to make checks pass.
- Save concise progress only at meaningful milestones. Keep previous evidence/history; do not create a helper or subtask just to update metadata.
- Backend, `web-admin` (including Dashboard) and Flutter `mobile` are the only product apps. No public fourth app, cloud dependency or alternative stack.
