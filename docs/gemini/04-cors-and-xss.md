You are fixing two more security findings in this FastAPI bookstore app. Work only on these.

1. Semgrep `wildcard-cors` at main.py line 41: CORS allows every origin (`["*"]`) together with
   `allow_credentials=True`. Replace it with an explicit allow-list read from the environment
   variable `ALLOWED_ORIGINS` (comma-separated), defaulting to `http://localhost:8000`. Allow only
   the methods the app uses (GET, POST) and only the `Content-Type` header. Add
   `ALLOWED_ORIGINS` to `.env.example` and the README configuration section.

2. Semgrep `innerhtml-assignment` at static/index.html line 16: review text from the server is
   written with `innerHTML`, so a stored review like `<img src=x onerror=alert(1)>` runs script
   (stored XSS). Render each review with `document.createElement('p')` and `textContent`.

Add tests to `test_security.py` (keep existing tests): an allowed origin gets the CORS header,
a different origin does not, and index.html no longer contains `innerHTML`.
You cannot run shell commands; I will run the tests and the scanner myself.
