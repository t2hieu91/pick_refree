# Remaining T-04 work and execution boundaries

Authority: T-04 only, AUTH-T04-20261023-ONLY. This is a planning artifact, not execution approval or a substitute for exact reviewed child manifests.

1. Reconcile A03: preserve failed wrapper/native UNKNOWN, full stage inventory and selected host/process observation. Exact reconciliation manifests and independent review exist; output review is pending while observer runs.
2. T-04.8: assess preserved staging provenance and bundled first-start source. Exact assessment manifest prepared. It can read failed artifacts; it cannot use them operationally or retroactively pass original extraction checks.
3. Separate staged-tool validation unit: exact inventory pins, required binaries and loaded-library paths, process exit capture, version-only invocations; no initdb/server/service. Prepare command only after provenance review establishes eligibility.
4. Separate cluster preparation unit: outside-Git data path, ownership/service account compatibility, local secret/ACL/DPAPI design, SCRAM, exact locale/encoding/port and loopback config before first start; no app DB/migrations/seed. No secret is placed in command arguments or evidence. Path/privilege scope must be concrete before review.
5. Separate full official GUI installation unit: verify existing-cluster selection bypass in actual bundled installer before Install; exact install/data paths, components, service identity, secrets and expected persistent effects reviewed. User supplies any actual UAC/authentication interaction. Never substitute unattended/portable or start with wildcard to finish faster.
6. Separate post-install validation: actual process/service identity, effective configuration and loopback listeners, authenticated SQL and client/server versions. No application data or unrelated processes affected.
7. Existing Flutter/Android/JBR validation: use actual discovered SDK paths and metadata; validate exact version bundle and Android toolchain. No license acceptance or SDK installation inferred from files. New tool/license needs concrete authorization before action.
8. Isolated backend compatibility smoke: use verified Python and uv, exact resolved package locks, compatible Windows wheels, reproducible frozen restore, minimal FastAPI/SQLAlchemy/Alembic/PostgreSQL-driver check. Keep it outside product app roots; do not create backend skeleton early.
9. Isolated web compatibility smoke: verified Node/npm and exact package lock; React/TypeScript/Vite/UI/query/i18n compatibility with representative build. No web-admin product source or fourth app.
10. Isolated Flutter compatibility smoke: bundled Dart and exact pubspec lock, relevant native/build/generator dependency compatibility and Android build evidence; no mobile product scaffold. Actual licenses/device gates recorded honestly.
11. Exact doctor entrypoint: read-only versions/paths/config/port/health with clear missing/pending statuses and nonzero failure exit; no install/PATH/firewall/config repair or secrets printed.
12. Exact bootstrap entrypoint: only restores from real locked manifests with explicit target/config; fail before effects when product manifests are absent. No fake restore or migration/seed/system install.
13. Final toolchain lock: exact versions, source/hash, paths, compatible package-manager/dependency locks, real smoke results, limitations and reviewer. Parent graph/required outputs reviewed against all retained child outcomes; no silent cancellation or deletion of failed history.

Completion interpretation for independent review: plan17.1 requires actual app restore only after T-05 scaffold; T-04 can establish compatibility using isolated reproducible smoke packages and implement scripts that fail clearly until product manifests exist. Product build/LAN/offline/ACK/backup acceptance spanning later tasks is not claimed complete by T-04. No plan or requirement text is edited. T-05 remains NOT_STARTED.

Every subsequent behavior needs its exact files/inputs/commands/impact/review before execution. This document intentionally does not mark unprepared units READY or invent a successful test.
