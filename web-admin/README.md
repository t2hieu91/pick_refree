# Web Admin and Dashboard

M6/T-52: **Nhánh đấu** → chọn giải/nội dung → chọn nhánh. Dữ liệu thật hỗ trợ mẫu 2 bảng lấy 2 đội, bán kết chéo và chung kết đã duyệt; tạo cấu trúc, cập nhật đội từ nguồn chính thức, xem trạng thái/provenance và quyết định tay. Chọn thao tác → nhập vị trí/đội/trận và lý do → xem trước ảnh hưởng/cảnh báo → xác nhận áp dụng. Có đặt đội, hoán đổi, gỡ/review quyết định và khóa/mở khóa quản trị; không mở được bảo vệ checkout/kết quả. Nguồn đổi cần review, resolver không ghi đè quyết định tay. Web lấy lại dữ liệu server sau ghi; retry giữ nguyên yêu cầu. **Xem dữ liệu mẫu** vẫn là preview riêng không lưu. Không BYE/Lucky Loser/play-off hoặc mẫu khác chưa duyệt. Fixture `T41 SYNTHETIC resolver only` chỉ kiểm resolver/khóa, không thay thế nghiệm thu duyệt kết quả M7. T-52 chưa VERIFIED: lần sinh Dart client cho trường hiển thị bảo vệ trận bị Windows khóa file, chờ giải phóng rồi sinh lại và chạy analyzer.

M6/T-51: đăng nhập Admin → **Bảng đấu** → chọn giải/nội dung → tạo hoặc chọn bảng → chọn đội thủ công/bốc ngẫu nhiên có mã → xem trước và lưu toàn bộ cặp → tìm và lưu thứ tự tránh đánh liên tiếp. Tải lại lấy dữ liệu server. Trận đã phân công/checkout/bắt đầu chặn thay thế generation/thứ tự; generation cũ vẫn giữ lịch sử. FOUND, PROVEN_UNSAT và SEARCH_LIMIT được hiển thị riêng; thứ tự chưa là lịch theo giờ/sân.

Chính sách đã duyệt: số trận thắng giảm dần; cùng số trận thắng thì Admin quyết định với lý do và audit. Chỉ đếm kết quả CONFIRMED hiện hành không cần review; chưa đủ kết quả thì chưa chốt hạng. Ở **Xếp hạng**, **Cập nhật phiên bản xếp hạng** lưu nguồn hiện hành; sau đó mở **Quyết định thứ hạng đồng hạng**, chọn mỗi đội một lần trong cùng nhóm số thắng và ghi lý do. Lịch sử giữ người thực hiện, lý do, thời gian theo múi giờ giải và phiên bản nguồn. Nguồn đổi thì quyết định cũ **Cần xem xét lại**; cập nhật phiên bản rồi **Xem xét và quyết định lại**, không tự áp lại quyết định cũ. Web lấy GET hiện hành sau ghi/retry, không dùng receipt cũ làm nguồn mới. Chưa tự chọn số suất đi tiếp, Lucky Loser, BYE hoặc mẫu nhánh; các phần đó của OPEN-05/06 vẫn giữ nguyên.

Nút **Xem dữ liệu mẫu** mở preview riêng: chọn 5 đội cho 10 cặp; thay membership hủy preview cũ. Mẫu chỉ nằm trong bộ nhớ và tải lại sẽ đặt lại, không ghi giải thật. Fixture tích hợp M6 nằm trong database riêng `pick_refree_test_m6`; bảng `M6 three teams` có nguồn kết quả giả chuyên biệt để kiểm thống kê, không phải bằng chứng đã hoàn tất luồng duyệt kết quả M7.

T-50/M1 nối đăng nhập và quản lý giải/nội dung/VĐV/đội/sân với API thật. Mở `/` → đăng nhập Admin → chọn giải → Nội dung & đội / Vận động viên / Sân. Có tạo/sửa/lưu trữ, chuyển trạng thái giải, preview/apply cấu hình và đội hình, lịch sử cấu hình, cảnh báo trùng và lỗi revision. Dữ liệu được lưu trên PostgreSQL của backend, không phải dữ liệu mẫu trong Web.

M4 Dashboard: đăng nhập Admin toàn giải → **Dashboard điều hành** → chọn giải,lọc nội dung/sân/trọng tài/trạng thái → **Chi tiết trận** để đọc lịch sử accepted. Mặc định dùng dữ liệu server; nút **Xem dữ liệu mẫu** mở preview có nhãn riêng. Hoàn thành chấm khác kết quả chính thức; nguồn Mobile UNKNOWN/RECENT/STALE tách khỏi kết nối Web. Heartbeat dev cần cấu hình Backend/Mobile trong README tương ứng.

Để dùng Backend thử ở cổng khác, đặt process `DEV_BACKEND_URL=http://127.0.0.1:56138` trước lệnh Vite hiện có; có thể thêm `-- --port 5174 --strictPort`. Phải thêm exact Origin `http://127.0.0.1:5174` vào cấu hình Backend. Proxy hỗ trợ WebSocket; cookie vẫn do Backend quản lý. Không đổi mặc định8000/5173 nếu không đặt biến này.

T-35 tự reconnect/catch-up qua journal. Web chỉ báo đã cập nhật đủ sau snapshot và ranh giới caught-up; trạng thái này không chứng minh Mobile đang online. Khi Backend ngừng, Dashboard giữ điểm server cuối và báo mất kết nối; khởi động lại Backend cùng database/stream sẽ tự phục hồi. Cache Dashboard dùng chung kiểm cursor/revision cho snapshot và invalidation, bỏ response GET cũ, phát hiện gap/conflict, lấy snapshot mới khi stream/generation đổi và xóa dữ liệu theo phiên/quyền. Chi tiết đọc lịch sử accepted theo head hiện hành. Không có thao tác duyệt kết quả ở M4.

Single React/TypeScript/Vite app. Dashboard remains inside `src/features/dashboard`; there is no public fourth app. Bundled vi/en resources default to vi. Groups/brackets/schedule, live scoring/Dashboard, result approval, handover and correction remain their assigned tasks; management does not grant execution rights.

For local development, start the existing backend on `127.0.0.1:8000` with an explicitly provisioned dev DB and Admin account. Set backend `ALLOWED_ORIGINS='["http://127.0.0.1:5173"]'` and `AUTH_ALLOW_HTTP_DEV='true'` only in dev/test. Run Web with `npm run dev -- --host 127.0.0.1 --port 5173 --strictPort`, then open `http://127.0.0.1:5173/`. Vite proxies `/api/v1` without changing Origin. Missing DB/schema/account requires manual setup per [Backend README](../backend/README.md); Web never bootstraps or migrates a DB. This proxy is development only; `vite preview` is not an event deployment.

Web uses HttpOnly cookies and memory-only CSRF recovered through `/me`; no credentials or business records are persisted in localStorage. Session expiry requires sign-in; it does not silently replay writes. Requests have a 15-second timeout. Retry freezes the exact command ID, payload and expected revision; after an uncertain failure, reconcile before editing or starting another operation. Reload fetches authoritative data; mutation receipts never overwrite the query cache with older revisions. Court availability is a server observation refreshed explicitly, not a live/scheduling claim. Archived records are omitted from active lists; history remains server-side. Division Admin accesses only granted divisions and uses explicit Player IDs where tournament-wide profile enumeration is forbidden.

Run from this folder with the selected Node/npm on the process PATH:

```powershell
npm run typecheck
npm run build
npm run dev
```

Development and preview bind loopback. Dependencies are the exact T-04 versions, with npm as the sole manager. Restores use the existing cache in offline mode; if a package is missing, stop and provide manual download instructions rather than fetching automatically.

The shadcn CLI is already in the locked tooling set; no `init`/`add` or remote registry request was run in T-05. T-12 adds the Web locale foundation below; full feature forms/layout and business behavior remain their assigned tasks.

## Web language foundation (T-12)

- First use defaults to `vi`, independent of OS/browser language. The selector offers only `vi` and `en`; an explicit choice is stored under `pickle-referee.locale` in localStorage and restored after reload/reopen on the same origin. Invalid/unsupported stored values fall back to vi. localStorage holds only this preference, never auth tokens. If storage is unavailable, language still changes for this session and the selector explains that it could not save the choice.
- `src/i18n/vi.ts` and `en.ts` are the sole bundled resources; the old JSON shell resources are replaced. No remote resource loader, translation service, language detector or new library is introduced. Already-loaded translation resources work without backend/Internet access; this does not claim a PWA/offline navigation cache.
- `en.ts` uses a typed schema derived from vi to reject missing/extra keys. `resources.ts` enforces matching interpolation names through `ResourceContract`; `i18next.d.ts` gives the existing compiler typed translation keys. Resource text uses simple `{{name}}` placeholders with matching names. Run the existing typecheck/build after adding or editing a key; fallback vi is a runtime safeguard, not a substitute for complete en resources.
- Components use `useTranslation` and render translated text through React. Do not hard-code user-facing labels, store translated strings in domain/query data, translate names or change IDs/error codes according to locale. The root/query client remains in `main.tsx`; no locale key/provider remount or cache clearing is added.
- `src/api/adapters/errors.ts` accepts wire snake_case or generated camelCase error envelopes. Known version1 codes map exhaustively to bundled messages; unknown/version-mismatched errors use a generic message. Only a valid correlation UUID is interpolated. Arbitrary server message keys, raw messages, params and details are not displayed or treated as markup. Call the adapter at presentation time after locale changes; it does not refresh/login/mutate permissions or decide business retries.
- `src/i18n/format.ts` uses built-in Intl (`vi-VN`/`en-GB`) for finite numbers and explicit UTC timestamps. Dates require the tournament's configured IANA timezone; no machine-timezone fallback or inferred business timezone. Invalid timestamps/zones fail rather than silently displaying a fabricated time. Formatting returns display strings and does not rewrite the original wire value.
- Document language/title follow the selected locale. The native select has an associated translated label and keyboard focus styling. The current desktop shell was checked in both languages; future forms, long player-name layouts and target-device approval remain their respective feature tasks/OPEN-09.

[Actual T-12 verification and remaining UI/device limits](../docs/verification/T-12.md).
