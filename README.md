# Starter — Vulnerable Bookstore

⚠️ **This app contains INTENTIONAL vulnerabilities** for the scan-and-fix exercise.
Do **not** deploy it or reuse this code in real projects. The planted issues are listed
in the header of `main.py` — that's your answer key.

## Setup
```bash
pip install -r requirements.txt
pytest                      # 17 tests should pass
uvicorn main:app --reload   # http://localhost:8000  (docs at /docs)
```

## Configuration
Copy `.env.example` to `.env` and set the required environment variables:
```bash
cp .env.example .env
export BOOKSTORE_API_KEY="your-api-key"
export BOOKSTORE_ADMIN_TOKEN="your-admin-token"
export ALLOWED_ORIGINS="http://localhost:8000"
```

## Scan
```bash
./scan.sh after          # Semgrep (registry rulesets + semgrep-rules/local.yml), gitleaks, pip-audit
python injection_eval.py after   # prompt-injection evaluation against llama3.1:8b
```
`--config auto` needs Semgrep metrics turned on, so `scan.sh` names the rulesets explicitly.
pip-audit runs from its own environment: `python3 -m venv .venv-tools && .venv-tools/bin/pip install pip-audit`.
See [`writeup.md`](writeup.md) for the findings, the fixes and the prompt-injection results.

## Endpoints
- `GET /books?q=...`, `GET /books/{id}`
- `POST /reviews` `{ "book_id": 1, "text": ... }`, `GET /reviews/{id}`
- `POST /summarize-review` `{ "text": ... }` — needs Ollama running (`llama3.1:8b`) for
  the prompt-injection exercise

## Files
- `main.py` — the vulnerable app (planted-issue list in the header)
- `static/index.html` — frontend with an XSS sink
- `test_main.py` — pytest suite (non-LLM paths)
