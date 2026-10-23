# PostgreSQL installation method decision

Source: direct user message on 2026-10-23: “Tôi chọn: 1. **Cài theo plan**, bạn cấp quyền Administrator/UAC.”

Confirmed: retain official Windows installer method from plan13.3.4 and request Administrator/UAC for that installation. No portable substitution is approved. This authorizes a reviewed elevation capability probe and the plan-compliant installer preparation; Windows UAC consent/administrator credentials still must be supplied by the human if requested. The agent cannot confer Windows Administrator membership or bypass UAC.

Does not prove elevation succeeded, resolve other OPENs, permit firewall changes, database migration/seed, app role/schema creation, or alter already verified tasks. Record actual environment outcome before clearing the environment blocker. Preserve historical ENV-PG-ADMIN-20261023-01 evidence.