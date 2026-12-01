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


def test_no_hardcoded_credentials():
    import pathlib
    main_path = pathlib.Path(__file__).parent / "main.py"
    content = main_path.read_text()
    assert "sk-live-8f3c1d9e2b7a4f60bookstore-demo-key" not in content
    assert "supersecret-admin-token" not in content


def test_cors_allowed_origin():
    headers = {"Origin": "http://localhost:8000"}
    r = client.get("/books", headers=headers)
    assert r.status_code == 200
    assert r.headers.get("access-control-allow-origin") == "http://localhost:8000"


def test_cors_disallowed_origin():
    headers = {"Origin": "http://malicious.com"}
    r = client.get("/books", headers=headers)
    assert r.status_code == 200
    assert "access-control-allow-origin" not in r.headers


def test_index_no_innerhtml():
    import pathlib
    index_path = pathlib.Path(__file__).parent / "static" / "index.html"
    content = index_path.read_text()
    assert "innerHTML" not in content

