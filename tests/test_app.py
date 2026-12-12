import pytest

from app.main import app


@pytest.fixture
def client():
    return app.test_client()


def test_welcome(client):
    response = client.get("/")
    assert response.status_code == 200
    assert response.get_json() == {"message": "Welcome to devops-platform!"}


def test_health(client):
    response = client.get("/health")
    assert response.status_code == 200
    assert response.get_json() == {"status": "healthy"}


def test_version(client):
    response = client.get("/version")
    assert response.status_code == 200
    assert response.get_json() == {"version": "1.0.0"}


def test_not_found(client):
    response = client.get("/test")
    assert response.status_code == 404


def test_method_not_allowed(client):
    response = client.post("/health")
    assert response.status_code == 405


def test_health_content_type(client):
    response = client.get("/health")
    assert response.content_type == "application/json"
