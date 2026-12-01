You are fixing one security finding in this FastAPI bookstore app. Work only on this finding.

Finding (Semgrep, SAST): `formatted-sql-query` and `sqlalchemy-execute-raw-query` at main.py line 102.
`GET /books` builds its SQL with an f-string, so `q` is pasted into the query (SQL injection).

Fix it with a parameterized query (a `?` placeholder and a parameter tuple). Keep the current
behaviour: a case-insensitive substring match on the title, so the `%` wildcards belong in the
parameter value, not in the SQL text. Do not change any other endpoint.

Then add tests to a new file `test_security.py` (do not edit test_main.py):
- a normal search still works,
- the classic payload `' OR '1'='1` returns no books instead of all of them,
- a title containing a single quote does not cause a server error.

You cannot run shell commands; I will run the tests and the scanner myself.
