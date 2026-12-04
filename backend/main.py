import base64
import hashlib
import hmac
import json
import os
import re
import sqlite3
import time
import uuid
from contextlib import contextmanager
from pathlib import Path
from typing import Any

from fastapi import Depends, FastAPI, File, Header, HTTPException, Request, UploadFile
from fastapi.middleware.cors import CORSMiddleware
from fastapi.staticfiles import StaticFiles


COLLECTIONS = frozenset(
    {
        "events",
        "tours",
        "places",
        "projects",
        "galleries",
        "heritage_categories",
        "heritage_slides",
        "transport",
        "shoot_rates",
        "publications",
        "site_content",
        "virtual_tours",
    }
)
TOKEN_TTL_SECONDS = 3600
MAX_UPLOAD_BYTES = 8 * 1024 * 1024
ID_PATTERN = re.compile(r"^[A-Za-z0-9][A-Za-z0-9._:-]{0,127}$")
IMAGE_TYPES = {
    ".jpg": ("image/jpeg", lambda data: data.startswith(b"\xff\xd8\xff")),
    ".jpeg": ("image/jpeg", lambda data: data.startswith(b"\xff\xd8\xff")),
    ".png": ("image/png", lambda data: data.startswith(b"\x89PNG\r\n\x1a\n")),
    ".gif": ("image/gif", lambda data: data.startswith((b"GIF87a", b"GIF89a"))),
    ".webp": (
        "image/webp",
        lambda data: data.startswith(b"RIFF") and data[8:12] == b"WEBP",
    ),
}

BASE_DIR = Path(__file__).resolve().parent


def _secret() -> str:
    secret = os.environ.get("WCLA_JWT_SECRET")
    if not secret or len(secret.encode("utf-8")) < 32:
        raise HTTPException(
            status_code=503,
            detail="Admin authentication is not configured",
        )
    return secret


def _b64url_encode(value: bytes) -> str:
    return base64.urlsafe_b64encode(value).rstrip(b"=").decode("ascii")


def _b64url_decode(value: str) -> bytes:
    return base64.urlsafe_b64decode(value + "=" * (-len(value) % 4))


def _create_token(email: str) -> str:
    payload = _b64url_encode(
        json.dumps(
            {"sub": email, "exp": int(time.time()) + TOKEN_TTL_SECONDS},
            separators=(",", ":"),
        ).encode("utf-8")
    )
    signature = hmac.new(
        _secret().encode("utf-8"), payload.encode("ascii"), hashlib.sha256
    ).digest()
    return f"{payload}.{_b64url_encode(signature)}"


def _unauthorized() -> HTTPException:
    return HTTPException(
        status_code=401,
        detail="Invalid or expired admin token",
        headers={"WWW-Authenticate": "Bearer"},
    )


def _require_admin(authorization: str | None = Header(default=None)) -> str:
    if not authorization or not authorization.startswith("Bearer "):
        raise _unauthorized()
    token = authorization[7:]
    if not token or len(token) > 4096 or token.count(".") != 1:
        raise _unauthorized()
    payload, signature = token.split(".", 1)
    try:
        expected = hmac.new(
            _secret().encode("utf-8"), payload.encode("ascii"), hashlib.sha256
        ).digest()
        supplied = _b64url_decode(signature)
        if not hmac.compare_digest(expected, supplied):
            raise _unauthorized()
        claims = json.loads(_b64url_decode(payload))
    except HTTPException:
        raise
    except (ValueError, UnicodeError, json.JSONDecodeError):
        raise _unauthorized()
    if (
        not isinstance(claims, dict)
        or not isinstance(claims.get("sub"), str)
        or not isinstance(claims.get("exp"), int)
        or isinstance(claims.get("exp"), bool)
        or claims["exp"] <= int(time.time())
    ):
        raise _unauthorized()
    return claims["sub"]


async def _json_body(request: Request) -> Any:
    try:
        return json.loads(await request.body())
    except (ValueError, UnicodeDecodeError):
        raise HTTPException(status_code=400, detail="Invalid JSON body")


def _validate_id(value: Any) -> str:
    if not isinstance(value, str) or not ID_PATTERN.fullmatch(value):
        raise HTTPException(
            status_code=422,
            detail="id must be 1-128 safe ASCII characters and start with a letter or digit",
        )
    return value


def _normalize_item(item: Any, item_id: str | None = None) -> tuple[str, dict[str, Any]]:
    if not isinstance(item, dict):
        raise HTTPException(status_code=422, detail="Each item must be a JSON object")
    supplied_id = item.get("id")
    if item_id is not None:
        if "id" in item and supplied_id != item_id:
            raise HTTPException(status_code=422, detail="Body id must match item_id")
        key = _validate_id(item_id)
    else:
        key = _validate_id(supplied_id)

    published = item.get("published", True)
    if not isinstance(published, bool):
        raise HTTPException(status_code=422, detail="published must be a boolean")
    fields = {name: value for name, value in item.items() if name != "id"}
    fields["published"] = published
    return key, fields


def _serialize(row: sqlite3.Row) -> dict[str, Any]:
    result = json.loads(row["data"])
    result["id"] = row["id"]
    result["published"] = bool(row["published"])
    return result


def create_app(
    database_path: str | Path | None = None,
    media_dir: str | Path | None = None,
    cors_origins: list[str] | None = None,
) -> FastAPI:
    db_path = Path(
        database_path
        or os.environ.get("WCLA_DATABASE_PATH", str(BASE_DIR / "data.sqlite3"))
    ).resolve()
    uploads_path = Path(
        media_dir or os.environ.get("WCLA_MEDIA_DIR", str(BASE_DIR / "media"))
    ).resolve()
    db_path.parent.mkdir(parents=True, exist_ok=True)
    uploads_path.mkdir(parents=True, exist_ok=True)

    @contextmanager
    def connect():
        connection = sqlite3.connect(db_path, timeout=10)
        connection.row_factory = sqlite3.Row
        connection.execute("PRAGMA busy_timeout = 10000")
        try:
            yield connection
            connection.commit()
        except Exception:
            connection.rollback()
            raise
        finally:
            connection.close()

    with connect() as connection:
        connection.execute(
            """
            CREATE TABLE IF NOT EXISTS content (
                collection TEXT NOT NULL,
                id TEXT NOT NULL,
                data TEXT NOT NULL,
                published INTEGER NOT NULL CHECK (published IN (0, 1)),
                PRIMARY KEY (collection, id)
            )
            """
        )

    app = FastAPI(title="WCLA Content API", version="1.0.0")
    origins = cors_origins
    if origins is None:
        origins = [
            origin.strip()
            for origin in os.environ.get("WCLA_CORS_ORIGINS", "").split(",")
            if origin.strip()
        ]
    app.add_middleware(
        CORSMiddleware,
        allow_origins=origins,
        allow_credentials=False,
        allow_methods=["GET", "POST", "PUT", "DELETE", "OPTIONS"],
        allow_headers=["Authorization", "Content-Type"],
    )

    def check_collection(collection: str) -> None:
        if collection not in COLLECTIONS:
            raise HTTPException(status_code=404, detail="Unknown content collection")

    @app.get("/health")
    @app.get("/api/v1/health")
    def health() -> dict[str, str]:
        return {"status": "ok"}

    @app.get("/api/v1/content/{collection}")
    def public_content(collection: str) -> list[dict[str, Any]]:
        check_collection(collection)
        with connect() as connection:
            rows = connection.execute(
                "SELECT id, data, published FROM content "
                "WHERE collection = ? AND published = 1 ORDER BY id",
                (collection,),
            ).fetchall()
        return [_serialize(row) for row in rows]

    @app.post("/api/v1/admin/login")
    async def login(request: Request) -> dict[str, Any]:
        body = await _json_body(request)
        if not isinstance(body, dict):
            raise HTTPException(status_code=422, detail="Expected a JSON object")
        configured_email = os.environ.get("WCLA_ADMIN_EMAIL")
        configured_password = os.environ.get("WCLA_ADMIN_PASSWORD")
        if not configured_email or not configured_password:
            raise HTTPException(
                status_code=503, detail="Admin authentication is not configured"
            )
        _secret()
        email = body.get("email")
        password = body.get("password")
        valid_email = isinstance(email, str) and hmac.compare_digest(
            email.encode("utf-8"), configured_email.encode("utf-8")
        )
        valid_password = isinstance(password, str) and hmac.compare_digest(
            password.encode("utf-8"), configured_password.encode("utf-8")
        )
        if not (valid_email and valid_password):
            raise HTTPException(status_code=401, detail="Invalid email or password")
        return {
            "access_token": _create_token(configured_email),
            "expires_in": TOKEN_TTL_SECONDS,
        }

    @app.get("/api/v1/admin/content/{collection}")
    def list_admin_content(
        collection: str, _: str = Depends(_require_admin)
    ) -> list[dict[str, Any]]:
        check_collection(collection)
        with connect() as connection:
            rows = connection.execute(
                "SELECT id, data, published FROM content "
                "WHERE collection = ? ORDER BY id",
                (collection,),
            ).fetchall()
        return [_serialize(row) for row in rows]

    @app.post("/api/v1/admin/content/{collection}")
    async def create_content(
        collection: str,
        request: Request,
        _: str = Depends(_require_admin),
    ) -> dict[str, Any]:
        check_collection(collection)
        item_id, fields = _normalize_item(await _json_body(request))
        try:
            with connect() as connection:
                connection.execute(
                    "INSERT INTO content (collection, id, data, published) "
                    "VALUES (?, ?, ?, ?)",
                    (
                        collection,
                        item_id,
                        json.dumps(fields, ensure_ascii=False, separators=(",", ":")),
                        int(fields["published"]),
                    ),
                )
                row = connection.execute(
                    "SELECT id, data, published FROM content "
                    "WHERE collection = ? AND id = ?",
                    (collection, item_id),
                ).fetchone()
        except sqlite3.IntegrityError:
            raise HTTPException(status_code=409, detail="Item id already exists")
        return _serialize(row)

    @app.post("/api/v1/admin/content/{collection}/bulk")
    async def bulk_upsert_content(
        collection: str,
        request: Request,
        _: str = Depends(_require_admin),
    ) -> list[dict[str, Any]]:
        check_collection(collection)
        body = await _json_body(request)
        if not isinstance(body, dict) or not isinstance(body.get("items"), list):
            raise HTTPException(
                status_code=422, detail="Expected an object with an items array"
            )
        normalized: list[tuple[str, dict[str, Any]]] = []
        seen: set[str] = set()
        for item in body["items"]:
            item_id, fields = _normalize_item(item)
            if item_id in seen:
                raise HTTPException(
                    status_code=422, detail="Duplicate id within bulk request"
                )
            seen.add(item_id)
            normalized.append((item_id, fields))

        saved = []
        with connect() as connection:
            connection.execute("BEGIN IMMEDIATE")
            for item_id, fields in normalized:
                connection.execute(
                    """
                    INSERT INTO content (collection, id, data, published)
                    VALUES (?, ?, ?, ?)
                    ON CONFLICT(collection, id) DO UPDATE SET
                        data = excluded.data,
                        published = excluded.published
                    """,
                    (
                        collection,
                        item_id,
                        json.dumps(fields, ensure_ascii=False, separators=(",", ":")),
                        int(fields["published"]),
                    ),
                )
                row = connection.execute(
                    "SELECT id, data, published FROM content "
                    "WHERE collection = ? AND id = ?",
                    (collection, item_id),
                ).fetchone()
                saved.append(_serialize(row))
        return saved

    @app.put("/api/v1/admin/content/{collection}/{item_id}")
    async def update_content(
        collection: str,
        item_id: str,
        request: Request,
        _: str = Depends(_require_admin),
    ) -> dict[str, Any]:
        check_collection(collection)
        key, fields = _normalize_item(await _json_body(request), item_id)
        with connect() as connection:
            cursor = connection.execute(
                "UPDATE content SET data = ?, published = ? "
                "WHERE collection = ? AND id = ?",
                (
                    json.dumps(fields, ensure_ascii=False, separators=(",", ":")),
                    int(fields["published"]),
                    collection,
                    key,
                ),
            )
            if cursor.rowcount == 0:
                raise HTTPException(status_code=404, detail="Item not found")
            row = connection.execute(
                "SELECT id, data, published FROM content "
                "WHERE collection = ? AND id = ?",
                (collection, key),
            ).fetchone()
        return _serialize(row)

    @app.delete("/api/v1/admin/content/{collection}/{item_id}")
    def delete_content(
        collection: str, item_id: str, _: str = Depends(_require_admin)
    ) -> dict[str, bool]:
        check_collection(collection)
        key = _validate_id(item_id)
        with connect() as connection:
            cursor = connection.execute(
                "DELETE FROM content WHERE collection = ? AND id = ?",
                (collection, key),
            )
        if cursor.rowcount == 0:
            raise HTTPException(status_code=404, detail="Item not found")
        return {"deleted": True}

    @app.post("/api/v1/admin/uploads")
    async def upload_image(
        file: UploadFile = File(...),
        _: str = Depends(_require_admin),
    ) -> dict[str, str]:
        original_name = file.filename or ""
        if not original_name or "/" in original_name or "\\" in original_name:
            raise HTTPException(status_code=422, detail="Invalid filename")
        extension = Path(original_name).suffix.lower()
        image_type = IMAGE_TYPES.get(extension)
        if image_type is None or file.content_type != image_type[0]:
            raise HTTPException(
                status_code=415, detail="Unsupported image type or extension"
            )
        content = await file.read(MAX_UPLOAD_BYTES + 1)
        if len(content) > MAX_UPLOAD_BYTES:
            raise HTTPException(status_code=413, detail="Image exceeds 8 MiB limit")
        if not image_type[1](content):
            raise HTTPException(status_code=415, detail="Invalid image file")
        filename = f"{uuid.uuid4().hex}{extension}"
        destination = uploads_path / filename
        with destination.open("xb") as uploaded:
            uploaded.write(content)
        return {"url": f"/media/{filename}"}

    app.mount("/media", StaticFiles(directory=uploads_path), name="media")
    return app


app = create_app()
