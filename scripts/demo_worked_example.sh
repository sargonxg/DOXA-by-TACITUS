#!/usr/bin/env bash
# Offline doctor messaging + exact commands to open the worked example.
# Does not start a server, download models, or call a network provider.
# Usage: bash scripts/demo_worked_example.sh
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

echo "=== DOXA demo_worked_example ==="
echo "repository: $ROOT"
echo

# --- venv-aware doctor messaging ---
if [[ -n "${VIRTUAL_ENV:-}" ]]; then
  echo "venv: active ($VIRTUAL_ENV)"
  PYTHON="${VIRTUAL_ENV}/bin/python"
  DOXA_BIN="${VIRTUAL_ENV}/bin/doxa"
elif [[ -x "$ROOT/.venv/bin/python" ]]; then
  echo "venv: found at $ROOT/.venv (not activated in this shell)"
  echo "hint: run  . .venv/bin/activate  then re-run this script, or continue with .venv/bin/…"
  PYTHON="$ROOT/.venv/bin/python"
  DOXA_BIN="$ROOT/.venv/bin/doxa"
else
  echo "venv: none detected"
  echo "hint: python3 -m venv .venv && . .venv/bin/activate && python -m pip install -e '.[dev]'"
  PYTHON="$(command -v python3 || command -v python)"
  DOXA_BIN="$(command -v doxa || true)"
fi

if [[ -x "$DOXA_BIN" ]]; then
  DOCTOR_CMD=("$DOXA_BIN" doctor --json --data-dir ./doxa-data)
elif "$PYTHON" -c "import doxa" 2>/dev/null; then
  DOCTOR_CMD=("$PYTHON" -m doxa doctor --json --data-dir ./doxa-data)
else
  echo
  echo "doctor: DOXA is not importable in the selected Python."
  echo "Install first (editable or wheel), then re-run:"
  echo "  . .venv/bin/activate"
  echo "  python -m pip install -e '.[dev]'"
  echo "  bash scripts/demo_worked_example.sh"
  echo
  echo "Exact commands once installed (no model download required for the worked example):"
  echo "  doxa doctor --json --data-dir ./doxa-data"
  echo "  doxa --data-dir ./doxa-data"
  echo "  open http://127.0.0.1:8000  →  select **Open worked example**"
  echo
  echo "docs: docs/ADVANTAGE.md · docs/TOUR.md"
  exit 1
fi

echo
echo "Running configuration check (doctor; no server start, no model inference)…"
set +e
"${DOCTOR_CMD[@]}"
DOCTOR_STATUS=$?
set -e
echo
if [[ "$DOCTOR_STATUS" -eq 0 ]]; then
  echo "doctor: ok"
else
  echo "doctor: reported issues (exit $DOCTOR_STATUS). Worked-example UI can still open once the browser build is present; fix checks before analyzing your own files."
fi

echo
echo "=== exact commands to open the worked example ==="
echo "# 1) Prefer an activated venv"
echo ". .venv/bin/activate   # if not already active"
echo
echo "# 2) Configuration check (offline readiness; --laptop is optional and probes local Ollama only)"
echo "doxa doctor --json --data-dir ./doxa-data"
echo
echo "# 3) Start the local workbench (source checkout needs a built frontend)"
echo "doxa --data-dir ./doxa-data"
echo
echo "# 4) In the browser"
echo "open http://127.0.0.1:8000"
echo "# then select: Open worked example"
echo
echo "No network model call is required to inspect the worked scorecard."
echo "docs: docs/ADVANTAGE.md · docs/TOUR.md · README.md#quickstart-3-commands"
echo
echo "=== success receipt ==="
echo "ok=true"
echo "advantage=criterion-linked framing with exact passages and exportable evidence"
echo "doctor_exit=$DOCTOR_STATUS"
echo "worked_example_url=http://127.0.0.1:8000"
exit 0
