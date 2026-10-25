# Web Admin and Dashboard

Ưu tiên tiếp theo là T-50/M1 quản lý giải cơ bản. Xem [mốc sản phẩm và cách chạy Web](../docs/product-milestones.md#r-web--mở-web-trên-laptop). Hiện shell chưa có form/login/proxy API; bản preview và bản tích hợp phải ghi rõ nguồn dữ liệu, đường thao tác và giới hạn. Không coi việc khởi động Web/backend là đã nối CRUD.

Single React/TypeScript/Vite app. Dashboard remains inside `src/features/dashboard`; there is no public fourth app. The shell renders the application identity and a language selector, with bundled vi/en resources and default vi. No tournament, authentication or live-score behavior is simulated.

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

Actual T-12 evidence is in [the verification report](../docs/verification/T-12.md). Existing npm typecheck/build and focused compiler/runtime/browser checks were used; no unit tests, checker program, test framework, independent review or download is added. Android/Flutter localization is T-13, not this task.
