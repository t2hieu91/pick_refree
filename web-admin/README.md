# Web Admin and Dashboard

Single React/TypeScript/Vite app. Dashboard remains inside `src/features/dashboard`; there is no public fourth app. The current shell renders only the application identity, with bundled vi/en resources and default vi. No tournament, authentication or live-score behavior is simulated.

Run from this folder with the selected Node/npm on the process PATH:

```powershell
npm run typecheck
npm run build
npm run dev
```

Development and preview bind loopback. Dependencies are the exact T-04 versions, with npm as the sole manager. Restores use the existing cache in offline mode; if a package is missing, stop and provide manual download instructions rather than fetching automatically.

The shadcn CLI is already in the locked tooling set; no `init`/`add` or remote registry request is run in T-05. Full locale preference/errors/layout and business API adapters remain their assigned tasks.
