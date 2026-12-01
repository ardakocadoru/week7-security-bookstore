from fastapi.testclient import TestClient

from main import app

client = TestClient(app)


def test_normal_search():
    r = client.get("/books", params={"q": "Clean"})
    assert r.status_code == 200
    books = r.json()
    assert len(books) > 0
    assert any("Clean Code" in b["title"] for b in books)


def test_sql_injection_payload():
    r = client.get("/books", params={"q": "' OR '1'='1"})
    assert r.status_code == 200
    books = r.json()
    assert books == []


def test_single_quote_query():
    r = client.get("/books", params={"q": "O'Reilly"})
    assert r.status_code == 200
    assert isinstance(r.json(), list)
