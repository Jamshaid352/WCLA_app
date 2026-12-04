# WCLA API backend

A self-contained FastAPI + SQLite content API for the WCLA Flutter app. The API
serves published content anonymously, provides token-protected admin content
management and bulk upsert, and stores uploaded images under `/media`.

## Requirements and setup

Use Python 3.10 or newer. From the repository root in PowerShell:

```powershell
py -m venv backend\.venv
backend\.venv\Scripts\Activate.ps1
python -m pip install -r backend\requirements.txt
$env:WCLA_ADMIN_EMAIL = "admin@example.com"
$env:WCLA_ADMIN_PASSWORD = "replace-with-a-strong-password"
$env:WCLA_JWT_SECRET = "replace-with-a-random-secret-at-least-32-characters"
$env:WCLA_CORS_ORIGINS = "http://localhost:3000"
uvicorn backend.main:app --host 0.0.0.0 --port 8000
```

The admin email, password, and token signing secret have no code defaults. Set
all three environment variables before using admin endpoints. The API returns
`503` for login if credentials or a signing secret of at least 32 bytes are
not configured. Do not commit credentials or secrets.

By default, the SQLite database is `backend/data.sqlite3` and uploaded files
are stored in `backend/media/`. Override these paths with
`WCLA_DATABASE_PATH` and `WCLA_MEDIA_DIR`. `WCLA_CORS_ORIGINS` is a comma-
separated list of allowed origins; an unset/empty value disables cross-origin
browser access.

## API

- `GET /health` (also `GET /api/v1/health`)
- `GET /api/v1/content/{collection}` — published records only
- `POST /api/v1/admin/login` — JSON `{"email":"…","password":"…"}`
- Authenticated `GET` / `POST /api/v1/admin/content/{collection}`
- Authenticated `PUT` / `DELETE /api/v1/admin/content/{collection}/{item_id}`
- Authenticated `POST /api/v1/admin/content/{collection}/bulk` — JSON
  `{"items":[{"id":"…","field":"value"}]}`; atomically creates or replaces
  each item in one collection
- Authenticated `POST /api/v1/admin/uploads` — multipart field `file`
- `GET /media/{filename}` — uploaded images

The explicit collection allowlist is maintained in `backend/main.py` and
includes `events`, `tours`, `places`, `projects`, `galleries`,
`heritage_categories`, `heritage_slides`, `transport`, `shoot_rates`,
`publications`, `site_content`, and `virtual_tours`. Items are JSON objects
with a safe string `id`; `published` defaults to `true`. Admin CRUD can read
unpublished items, while the public endpoint never returns them.

## Flutter app configuration

The Flutter app must be configured at runtime with the backend's API base URL
(for example `http://localhost:8000` during local development, or the deployed
server URL). This backend does not change or inject configuration into the
Flutter client. The client should use the `/api/v1` routes and `/media` URLs
relative to that base URL.

## Tests

```powershell
python -m pytest backend\tests
```
