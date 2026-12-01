You are fixing one security finding in this FastAPI bookstore app. Work only on this finding.

Finding (Semgrep, secrets): `hardcoded-credential-assignment` at main.py lines 33-34.
`API_KEY` and `SECRET_TOKEN` are string literals in the source, so they are in git history and
in every clone.

Fix it:
- Read them from environment variables instead: `BOOKSTORE_API_KEY` and `BOOKSTORE_ADMIN_TOKEN`,
  using `os.environ.get(...)` with no default secret value (use None when unset).
- Add a `.env.example` file that lists both variable names with obviously fake placeholder
  values, and add a short "Configuration" section to README.md saying how to set them.
- Do not put any real-looking secret anywhere.

Add a test to `test_security.py` (create it if missing, keep existing tests there) that checks
main.py no longer contains the old literal values. You cannot run shell commands; I will run
the tests and the scanner myself.
