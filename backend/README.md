# Backend

Application entrypoint: `src/pickle_referee/main.py`. `/health` reports process liveness only; database/schema/auth/business routes are not implemented.

The selected manager is uv. `requirements.lock` is the exact hash lock already exercised in T-04, including the existing development tools; no new test framework is introduced. `pyproject.toml` declares runtime and development dependencies. This is a source application (`tool.uv.package=false`); no editable package build or build-backend download is needed.

From the repository root, using the restored local environment:

```powershell
& .\backend\.venv\Scripts\python.exe -m uvicorn pickle_referee.main:app --app-dir backend/src --host 127.0.0.1 --port 8000
```

Open `http://127.0.0.1:8000/health`. The expected liveness body is `{"status":"ok","service":"backend"}`. Interactive schema is at `/docs`; no generated contract is checked in before T-08.

Local `.env` files stay outside Git. The example is configuration guidance, not an operational database selection or secret. PostgreSQL, migrations and accounts are untouched by this skeleton.
