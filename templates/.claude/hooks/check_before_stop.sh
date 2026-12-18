#!/bin/sh
# Fast-check Stop hook (AI Agents Continuity Guide, rule R3.10).
# When the agent tries to end its turn, runs scripts/check.sh. If it fails, exits 2 with the failure
# text on stderr: Claude Code sends that back to the agent to fix. Any other non-zero exit would be
# ignored as a broken hook, so this script exits only 0 or 2.
# Retries are capped at CHECK_MAX in a row (default 3); after that it lets the agent stop, and the
# failure must be reported and the checks re-run before merge. The owner's next message resets the
# count (run with the argument "reset" from a UserPromptSubmit hook).
#
# Where it runs: hooks run OUTSIDE the sandbox, so on your own computer the project's tests would
# have full access to it. Following Anthropic's guidance, this hook therefore runs the checks only in
# cloud sessions (CLAUDE_CODE_REMOTE=true). On your own computer the AI runs scripts/check.sh itself,
# inside the sandbox, as part of the verify skill, and CI runs it again on every pull request.
# To run it locally anyway (you accept that the tests run unsandboxed), put CHECK_LOCAL=1 in front of
# this hook's command in .claude/settings.json: "CHECK_LOCAL=1 sh \"$CLAUDE_PROJECT_DIR/...\"".
CHECK="${CHECK_SCRIPT:-scripts/check.sh}"
MAX="${CHECK_MAX:-3}"
input=$(cat)
sid=$(printf '%s' "$input" | sed -n 's/.*"session_id"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' | tr -cd 'A-Za-z0-9_-')
COUNT_FILE="${TMPDIR:-/tmp}/check_before_stop_${sid:-default}"
if [ "$1" = "reset" ]; then rm -f "$COUNT_FILE"; exit 0; fi
[ "$CLAUDE_CODE_REMOTE" = "true" ] || [ "$CHECK_LOCAL" = "1" ] || exit 0
if ! cd "${CLAUDE_PROJECT_DIR:-.}" 2>/dev/null; then
  out="check hook: cannot open the project folder"; rc=2
elif [ ! -f "$CHECK" ]; then
  out="check hook: $CHECK is missing. Restore it or fix CHECK_SCRIPT."; rc=2
else
  # A check that runs past the hook's 600 s timeout would be cancelled silently, so cap it at 300 s
  # where the timeout command exists. Keep the real checks under ~2 minutes.
  if command -v timeout >/dev/null 2>&1; then out=$(timeout 300 sh "$CHECK" 2>&1 </dev/null); rc=$?
  else out=$(sh "$CHECK" 2>&1 </dev/null); rc=$?; fi
  [ "$rc" -eq 124 ] && out="$out
check hook: the fast check ran past 300 seconds and was stopped."
fi
if [ "$rc" -eq 0 ]; then rm -f "$COUNT_FILE"; exit 0; fi
count=$(cat "$COUNT_FILE" 2>/dev/null); case "$count" in ''|*[!0-9]*) count=0 ;; esac
if [ "$count" -ge "$MAX" ]; then
  rm -f "$COUNT_FILE"
  # Cap reached: let the agent stop, but tell the owner the check is still failing (R3.10).
  printf '{"systemMessage":"Fast check still failing after %s tries. Not fixed: report it, and re-run the checks before merge."}\n' "$MAX"
  exit 0
fi
echo $((count + 1)) > "$COUNT_FILE" 2>/dev/null
printf 'Fast check failed (attempt %s of %s). Fix it, or if you cannot, stop and report it as failing:\n%s\n' "$((count + 1))" "$MAX" "$(printf '%s' "$out" | tail -n 40)" >&2
# Keep this line: if stdout is empty and the test output on stderr happens to contain "No such file",
# Claude Code treats the hook itself as missing and lets the agent stop.
echo "check hook: fast check failed"
exit 2
