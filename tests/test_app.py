from src.app import app


def test_home():
    client = app.test_client()
    response = client.get("/")
    assert response.status_code == 200
    assert b"Hello DevSecOps!" in response.data


def test_health():
    client = app.test_client()
    response = client.get("/health")
    assert response.status_code == 200


def test_admin_requires_authorization():
    client = app.test_client()
    response = client.get("/admin")
    assert response.status_code == 403


def test_admin_allows_authorized_user():
    client = app.test_client()
    response = client.get("/admin", headers={"X-API-Key": "password12345"})
    assert response.status_code == 200
