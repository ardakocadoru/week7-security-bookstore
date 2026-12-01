#!/usr/bin/env bash
# Runs each remediation prompt in docs/gemini/ through Gemini CLI, one fix per commit.
# Needs GEMINI_API_KEY in the environment. Output of every run is saved next to its prompt.
set -euo pipefail
cd "$(dirname "$0")"
: "${GEMINI_API_KEY:?Set GEMINI_API_KEY first}"
model="${GEMINI_MODEL:-gemini-3.5-flash-lite}"  # the default model was returning 503 (overloaded)
# Optional argument: a prompt number such as 06, to run only that prompt.
for prompt in docs/gemini/${1:-0}*.md; do
  name="$(basename "$prompt" .md)"
  echo "=== Gemini CLI ($model): $name"
  # This folder is new to Gemini CLI, so trust it explicitly for these headless runs.
  GEMINI_CLI_TRUST_WORKSPACE=true gemini -m "$model" --approval-mode auto_edit -p "$(cat "$prompt")" 2>&1 | tee "docs/gemini/$name.output.txt"
  git add -A
  git commit -q -m "Gemini CLI fix: $name" || echo "(no changes for $name)"
done
echo "=== Done. All fixes are committed."
