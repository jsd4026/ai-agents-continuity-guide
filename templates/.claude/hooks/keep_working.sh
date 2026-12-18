#!/bin/sh
# Keep-working hook (AI Agents Continuity Guide, rule R13.4).
#
# As a Stop hook: when the agent tries to end its turn while the plan has a step marked ready, it tells
# the agent to continue instead of stopping.
#   - Default: it does nothing (KEEP_WORKING_MAX=0). Anthropic's guidance is that pushing a model to
#     "keep going" causes over-work; in normal use the plan's "Done means" check decides when it stops.
#   - Owner's standing order: if STANDING_ORDERS.md has a line "Keep going until: YYYY-MM-DD HH:MM"
#     (local time) that is still in the future, it keeps the agent going until then, up to
#     KEEP_WORKING_HARD_MAX continuations in a row (default 100) as a runaway backstop. This is for
#     unattended runs the owner asked for; pair it with a real spending limit (TOOLS.md).
#   - Never pushes when STANDING_ORDERS.md says "Status: PAUSED", or when no step is marked ready.
#     While waiting on a long background job, mark that step RUNNING (not NEXT) so it isn't pushed.
# As a UserPromptSubmit hook, run with the argument "reset": the owner's message resets the count.
#
# Optional settings (defaults suit a new project set up from the templates):
#   KEEP_WORKING_PLAN      plan file                (default RUNBOOK.md)
#   KEEP_WORKING_READY     grep -E pattern for a ready step (default: a table cell reading NEXT)
#   KEEP_WORKING_ORDERS    standing-orders file     (default STANDING_ORDERS.md)
#   KEEP_WORKING_MAX       continuations in a row without an order (default 0: none)
#   KEEP_WORKING_HARD_MAX  ceiling under a "Keep going until" order (default 100)
PLAN="${KEEP_WORKING_PLAN:-RUNBOOK.md}"
READY="${KEEP_WORKING_READY:-\|[[:space:]]*NEXT([[:space:]]|\||$)}"
ORDERS="${KEEP_WORKING_ORDERS:-STANDING_ORDERS.md}"
MAX="${KEEP_WORKING_MAX:-0}"
HARD_MAX="${KEEP_WORKING_HARD_MAX:-100}"

input=$(cat)
if command -v jq >/dev/null 2>&1; then
  sid=$(printf '%s' "$input" | jq -r '.session_id // "default"' 2>/dev/null)
else
  sid=$(printf '%s' "$input" | sed -n 's/.*"session_id"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p')
fi
sid=$(printf '%s' "${sid:-default}" | tr -cd 'A-Za-z0-9_-')
COUNT_FILE="${TMPDIR:-/tmp}/keep_working_${sid:-default}"

if [ "$1" = "reset" ]; then rm -f "$COUNT_FILE"; exit 0; fi

cd "${CLAUDE_PROJECT_DIR:-.}" 2>/dev/null || exit 0
[ -f "$PLAN" ] || exit 0
if [ -f "$ORDERS" ] && grep -Eqi '^[[:space:]]*Status:[[:space:]]*PAUSED' "$ORDERS"; then exit 0; fi
grep -Eq "$READY" "$PLAN" || exit 0

limit="$MAX"; why="default limit"
if [ -f "$ORDERS" ]; then
  until=$(grep -i '^[[:space:]]*Keep going until:' "$ORDERS" | head -n 1 | sed 's/^[^:]*:[[:space:]]*//' | cut -c1-16)
  now=$(date '+%Y-%m-%d %H:%M')
  case "$until" in
    [0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]\ [0-9][0-9]:[0-9][0-9])
      if awk -v a="$now" -v b="$until" 'BEGIN { exit !(a < b) }'; then
        limit="$HARD_MAX"; why="owner's order: keep going until $until"
      fi ;;
  esac
fi

count=$(cat "$COUNT_FILE" 2>/dev/null); case "$count" in ''|*[!0-9]*) count=0 ;; esac
[ "$count" -ge "$limit" ] && exit 0
echo $((count + 1)) > "$COUNT_FILE"
name=$(printf '%s' "$PLAN" | tr -d '"\\')
printf '{"decision":"block","reason":"Keep working (R13, %s): %s has a step ready. Check the budget in STANDING_ORDERS, then start the step, or mark it WAIT (needs the owner) or RUNNING (background job) with the reason."}\n' "$why" "$name"
exit 0
