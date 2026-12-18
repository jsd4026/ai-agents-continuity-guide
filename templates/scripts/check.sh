#!/bin/sh
# Fast check (AI Agents Continuity Guide, rule R3.10). Runs from a fresh copy in under ~2 minutes.
# Exit 0 only when every check passes. On any failure, print what failed and exit non-zero.
# Install: replace the example lines below with this project's real fast checks, then plant a
# failure once to prove this script catches it (R3.1), and record the result.
cd "$(dirname "$0")/.." || exit 1
fail=0; ran=0
run() { ran=$((ran + 1)); echo "--- $*"; if ! "$@"; then echo "FAILED: $*" >&2; fail=1; fi; }

# --- This project's fast checks (edit these lines) ---
# run python3 -m pytest -q tests
# run npm test --silent
# run sh -n scripts/*.sh
CHECKS_CONFIGURED=no   # set to yes once the lines above are real
# --- end ---

if [ "$CHECKS_CONFIGURED" != yes ]; then
  echo "check.sh has no real checks yet: add this project's fast checks and set CHECKS_CONFIGURED=yes." >&2
  exit 1
fi
[ "$ran" -gt 0 ] || { echo "check.sh ran no checks: add at least one 'run' line." >&2; exit 1; }
[ "$fail" -eq 0 ] || { echo "Fast check failed; see FAILED lines above." >&2; exit 1; }
echo "Fast check passed."
