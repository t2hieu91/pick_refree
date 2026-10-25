# Offline grant expiry — partial OPEN-16 approval

Approved directly by user2026-10-25: “Tối đa 24 giờ từ lúc cấp: grant hết hạn không được nhận sự kiện mới vào lịch sử chính thức; giữ queue để đối soát.”

Every SETUP_ONLY or EXECUTE_MATCH grant expires exactly86400seconds after its server-issued timestamp. Issuance/expiry checks use server UTC,not client-created audit timestamps. Exact command retry/read/upload does not renew expiry. A new explicitly authorized grant,including SETUP_ONLY->EXECUTE_MATCH promotion,has its own24h issue window.

Once expired,the grant cannot accept any new event into the server accepted scoring stream,even if client_created_at claims an earlier instant. Local candidate/outbox/evidence is retained for reconciliation. An authenticated authorized exact duplicate of an already accepted event still receives its original receipt;API authentication is never bypassed. Api session expiry still requires refresh/relogin before synchronization and does not delete offline data.

Expiry is not permission to transfer ownership,reset counters,release court/players/referee or silently extend/reissue the grant. Existing reservation guards and authorized release/handover workflows remain. No forced handover/correction authority or success policy is approved:that part of OPEN16 and OPEN15 remains OPEN for its assigned tasks. Web24h/Mobile access24h/refresh-family7days policy is unchanged.
