#!/usr/bin/env bash
# Runs every scanner the same way, so "before" and "after" are comparable.
# Usage: ./scan.sh before|after
set -uo pipefail
out="scans/${1:?usage: ./scan.sh before|after}"
mkdir -p "$out"

# SAST + secrets with Semgrep. `--config auto` refuses to run with metrics off, so the
# registry rulesets are named explicitly and nothing is sent to Semgrep's telemetry.
semgrep scan --metrics off --exclude .venv --exclude .venv-tools \
  --config p/default --config p/secrets --config p/python --config p/javascript \
  --config p/owasp-top-ten --config semgrep-rules/local.yml \
  --text --output "$out/semgrep.txt" --json-output "$out/semgrep.json" -q

# Secrets with a second, independent scanner.
gitleaks dir . --no-banner --redact --report-format json \
  --report-path "$out/gitleaks.json" >/dev/null 2>&1

# SCA: known vulnerabilities in the pinned dependencies.
.venv-tools/bin/pip-audit -r requirements.txt --progress-spinner off > "$out/pip-audit.txt" 2>&1

python3 - "$out" <<'PY'
import json, sys
out = sys.argv[1]
results = json.load(open(f"{out}/semgrep.json"))["results"]
print(f"Semgrep: {len(results)} finding(s)")
for r in results:
    print(f"  {r['path']}:{r['start']['line']}  {r['check_id'].split('.')[-1]}  [{r['extra']['severity']}]")
print(f"gitleaks: {len(json.load(open(f'{out}/gitleaks.json')))} leak(s)")
audit = open(f"{out}/pip-audit.txt").read()
vulns = [l for l in audit.splitlines() if l.split()[2:3] and l.split()[2].startswith(("PYSEC", "GHSA", "CVE"))]
print(f"pip-audit: {len(vulns)} known vulnerabilit{'y' if len(vulns) == 1 else 'ies'}"
      + (f" in {len({l.split()[0] for l in vulns})} package(s)" if vulns else ""))
PY
