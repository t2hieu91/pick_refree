# API session policy — T-11

Approved directly by the user on 2026-10-25: “Phiên Web: 24 giờ/ngày. Access Mobile: 24 giờ / ngày. Refresh Mobile: 7 ngày”.

Web session: absolute24h from login, no sliding extension. Mobile access:24h from issue; refresh family:absolute7days from initial login, rotation cannot extend it. Access issued at refresh is capped at the family deadline. Expiry requires refresh/relogin before API access; local candidate/outbox data is preserved.

This approval resolves only API session durations. OPEN-16 offline grant expiry, forced handover and correction authority remain OPEN; T-11 cannot grant writer ownership or accept offline events.
