You are fixing one security finding in this FastAPI bookstore app. Work only on this finding.

Finding (SCA, pip-audit): requirements.txt pins `requests==2.25.1`. pip-audit reports 13 known
vulnerabilities in 3 packages: requests 2.25.1 itself (for example PYSEC-2023-74, fixed in 2.31.0;
the newest advisory is fixed in 2.33.0) and the old urllib3 1.26.20 and idna 2.10 it pulls in.

Fix it: pin `requests==2.34.2` (the current release) and replace the old NOTE comment at the
top of requirements.txt with a one-line comment saying why requests is pinned. Do not pin
urllib3 or idna directly; a current requests release resolves current versions of both.
Check main.py still uses only the requests API that exists in 2.34 (it calls requests.post
with json= and timeout=), and change nothing else.

You cannot run shell commands; I will reinstall, re-run pip-audit and the tests myself.
