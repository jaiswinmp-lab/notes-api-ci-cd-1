
import pytest
import app as notes_app


@pytest.fixture
def client(monkeypatch):
    # Reset notes before every test
    monkeypatch.setattr(notes_app, "notes", [])
    monkeypatch.setattr(notes_app, "next_id", 1)

    notes_app.app.config["TESTING"] = True

    with notes_app.app.test_client() as client:
        yield client


def test_health_endpoint(client):
    response = client.get("/health")

    assert response.status_code == 200
    assert response.json == {"status": "ok"}


def test_get_all_notes(client):
    response = client.get("/notes")

    assert response.status_code == 200
    assert response.json == []


def test_create_note(client):
    response = client.post(
        "/notes",
        json={"text": "Learn GitHub Actions"}
    )

    assert response.status_code == 201
    assert response.json == {
        "id": 1,
        "text": "Learn GitHub Actions"
    }


def test_create_note_without_text(client):
    response = client.post("/notes", json={})

    assert response.status_code == 400
    assert response.json == {
        "error": "text is required"
    }


def test_create_note_with_empty_text(client):
    response = client.post(
        "/notes",
        json={"text": "   "}
    )

    assert response.status_code == 400


def test_notes_list_after_creation(client):
    client.post(
        "/notes",
        json={"text": "Practice Python"}
    )

    response = client.get("/notes")

    assert response.status_code == 200
    assert response.json == [
        {"id": 1, "text": "Practice Python"}
    ]


def test_multiple_notes(client):
    client.post("/notes", json={"text": "First note"})
    client.post("/notes", json={"text": "Second note"})

    response = client.get("/notes")

    assert response.status_code == 200
    assert len(response.json) == 2
