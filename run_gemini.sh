#!/usr/bin/env bash
# Runs each remediation prompt in docs/gemini/ through Gemini CLI, one fix per commit.
# Needs GEMINI_API_KEY in the environment. Output of every run is saved next to its prompt.
set -euo pipefail
cd "$(dirname "$0")"
: "${GEMINI_API_KEY:?Set GEMINI_API_KEY first}"
for prompt in docs/gemini/0*.md; do
  name="$(basename "$prompt" .md)"
  echo "=== Gemini CLI: $name"
  gemini --approval-mode auto_edit -p "$(cat "$prompt")" 2>&1 | tee "docs/gemini/$name.output.txt"
  git add -A
  git commit -q -m "Gemini CLI fix: $name" || echo "(no changes for $name)"
done
echo "=== Done. All fixes are committed."
