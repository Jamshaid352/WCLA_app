import pytest
from fastapi.testclient import TestClient

from backend import main
from backend.main import MAX_UPLOAD_BYTES, TOKEN_TTL_SECONDS, create_app


@pytest.fixture
def client(tmp_path, monkeypatch):
    monkeypatch.setenv("WCLA_ADMIN_EMAIL", "editor@example.test")
    monkeypatch.setenv("WCLA_ADMIN_PASSWORD", "test-password")
    monkeypatch.setenv("WCLA_JWT_SECRET", "test-only-signing-secret-that-is-long-enough")
    app = create_app(tmp_path / "test.sqlite3", tmp_path / "media")
    with TestClient(app) as test_client:
        yield test_client


def login(client):
    response = client.post(
        "/api/v1/admin/login",
        json={"email": "editor@example.test", "password": "test-password"},
    )
    assert response.status_code == 200
    assert response.json()["expires_in"] == TOKEN_TTL_SECONDS
    return {"Authorization": f"Bearer {response.json()['access_token']}"}


def test_login_and_admin_routes_require_valid_token(client):
    assert client.get("/api/v1/admin/content/events").status_code == 401
    assert (
        client.post(
            "/api/v1/admin/login",
            json={"email": "editor@example.test", "password": "wrong"},
        ).status_code
        == 401
    )
    headers = login(client)
    assert client.get("/api/v1/admin/content/events", headers=headers).status_code == 200
    payload, signature = headers["Authorization"].split()[1].split(".")
    headers["Authorization"] = f"Bearer {payload}.{signature[:-1]}x"
    assert client.get("/api/v1/admin/content/events", headers=headers).status_code == 401


def test_admin_token_expires(client, monkeypatch):
    monkeypatch.setattr(main.time, "time", lambda: 1_000)
    headers = login(client)
    monkeypatch.setattr(main.time, "time", lambda: 1_000 + TOKEN_TTL_SECONDS)
    assert client.get("/api/v1/admin/content/events", headers=headers).status_code == 401


def test_public_content_excludes_unpublished_and_admin_sees_all(client):
    headers = login(client)
    for item in (
        {"id": "public-1", "title": "Public"},
        {"id": "private-1", "title": "Private", "published": False},
    ):
        assert (
            client.post(
                "/api/v1/admin/content/events", json=item, headers=headers
            ).status_code
            == 200
        )
    assert [item["id"] for item in client.get("/api/v1/content/events").json()] == [
        "public-1"
    ]
    assert len(client.get("/api/v1/admin/content/events", headers=headers).json()) == 2
    assert client.get("/api/v1/content/site_content").status_code == 200
    assert client.get("/api/v1/content/not-a-collection").status_code == 404


def test_crud_defaults_published_and_handles_duplicates_and_invalid_json(client):
    headers = login(client)
    create_url = "/api/v1/admin/content/places"
    created = client.post(
        create_url, json={"id": "place-1", "name": "First"}, headers=headers
    )
    assert created.status_code == 200
    assert created.json()["published"] is True
    assert (
        client.post(
            create_url, json={"id": "place-1"}, headers=headers
        ).status_code
        == 409
    )
    updated = client.put(
        f"{create_url}/place-1",
        json={"name": "Updated", "published": False},
        headers=headers,
    )
    assert updated.status_code == 200
    assert updated.json()["name"] == "Updated"
    assert client.get("/api/v1/content/places").json() == []
    assert (
        client.put(
            f"{create_url}/place-1",
            json={"id": "different", "name": "bad"},
            headers=headers,
        ).status_code
        == 422
    )
    invalid_json = client.post(
        create_url,
        content=b'{"id":',
        headers={**headers, "Content-Type": "application/json"},
    )
    assert invalid_json.status_code == 400
    assert (
        client.delete(f"{create_url}/place-1", headers=headers).json()
        == {"deleted": True}
    )
    assert client.delete(f"{create_url}/place-1", headers=headers).status_code == 404


def test_bulk_upsert_is_atomic_validates_ids_and_returns_items(client):
    headers = login(client)
    url = "/api/v1/admin/content/virtual_tours/bulk"
    response = client.post(
        url,
        json={"items": [{"id": "tour-1", "title": "One"}, {"id": "tour-2"}]},
        headers=headers,
    )
    assert response.status_code == 200
    assert [item["id"] for item in response.json()] == ["tour-1", "tour-2"]

    updated = client.post(
        url,
        json={"items": [{"id": "tour-1", "title": "Updated"}]},
        headers=headers,
    )
    assert updated.json() == [
        {"published": True, "title": "Updated", "id": "tour-1"}
    ]

    duplicate = client.post(
        url,
        json={"items": [{"id": "new-1"}, {"id": "new-1"}]},
        headers=headers,
    )
    assert duplicate.status_code == 422
    invalid = client.post(
        url,
        json={"items": [{"id": "new-2"}, {"id": "../unsafe"}]},
        headers=headers,
    )
    assert invalid.status_code == 422
    ids = {
        item["id"]
        for item in client.get(
            "/api/v1/admin/content/virtual_tours", headers=headers
        ).json()
    }
    assert ids == {"tour-1", "tour-2"}


def test_upload_requires_auth_and_rejects_bad_type_and_oversize(client):
    tiny_png = b"\x89PNG\r\n\x1a\n" + b"valid-test-content"
    assert (
        client.post(
            "/api/v1/admin/uploads",
            files={"file": ("image.png", tiny_png, "image/png")},
        ).status_code
        == 401
    )
    headers = login(client)
    invalid = client.post(
        "/api/v1/admin/uploads",
        files={"file": ("image.png", b"not an image", "image/png")},
        headers=headers,
    )
    assert invalid.status_code == 415
    mismatch = client.post(
        "/api/v1/admin/uploads",
        files={"file": ("image.jpg", tiny_png, "image/png")},
        headers=headers,
    )
    assert mismatch.status_code == 415
    oversized = client.post(
        "/api/v1/admin/uploads",
        files={
            "file": (
                "large.png",
                b"\x89PNG\r\n\x1a\n" + b"x" * MAX_UPLOAD_BYTES,
                "image/png",
            )
        },
        headers=headers,
    )
    assert oversized.status_code == 413


def test_upload_saves_supported_image_under_generated_safe_name(client):
    headers = login(client)
    png = b"\x89PNG\r\n\x1a\n" + b"valid-test-content"
    response = client.post(
        "/api/v1/admin/uploads",
        files={"file": ("../../unsafe.png", png, "image/png")},
        headers=headers,
    )
    assert response.status_code == 422
    uploaded = client.post(
        "/api/v1/admin/uploads",
        files={"file": ("photo.PNG", png, "image/png")},
        headers=headers,
    )
    assert uploaded.status_code == 200
    url = uploaded.json()["url"]
    assert url.startswith("/media/") and ".." not in url
    served = client.get(url)
    assert served.status_code == 200
    assert served.content == png
