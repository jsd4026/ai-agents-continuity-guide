#!/bin/sh
# Keep-working Stop hook (AI Agents Continuity Guide, rule R13.4).
# When the agent tries to end its turn, this checks the plan file. If a step is marked ready and the
# standing orders don't say "Status: PAUSED", it tells the agent to continue instead of stopping.
# It honours stop_hook_active, so it never forces more than one continuation in a row (no infinite loop).
# Optional settings (defaults suit a new project set up from the templates):
#   KEEP_WORKING_PLAN    plan file            (default RUNBOOK.md)
#   KEEP_WORKING_READY   grep -E pattern for a ready step (default: a table cell reading NEXT)
#   KEEP_WORKING_ORDERS  standing-orders file (default STANDING_ORDERS.md)
PLAN="${KEEP_WORKING_PLAN:-RUNBOOK.md}"
READY="${KEEP_WORKING_READY:-\|[[:space:]]*NEXT([[:space:]]|\||$)}"
ORDERS="${KEEP_WORKING_ORDERS:-STANDING_ORDERS.md}"
input=$(cat)
if command -v jq >/dev/null 2>&1; then
  active=$(printf '%s' "$input" | jq -r '.stop_hook_active // false' 2>/dev/null)
  [ "$active" = "true" ] && exit 0
else
  # Fallback without jq: tolerate any spacing around the colon.
  printf '%s' "$input" | grep -Eq '"stop_hook_active"[[:space:]]*:[[:space:]]*true' && exit 0
fi
cd "${CLAUDE_PROJECT_DIR:-.}" 2>/dev/null || exit 0
[ -f "$PLAN" ] || exit 0
if [ -f "$ORDERS" ] && grep -qi 'Status: *PAUSED' "$ORDERS"; then exit 0; fi
if grep -Eq "$READY" "$PLAN"; then
  printf '{"decision":"block","reason":"Keep working (R13): %s has a step ready to start. Start it now, or mark it waiting with the reason. End your reply with Running / Next / Needed from you."}\n' "$(printf '%s' "$PLAN" | tr -d '"\\')"
fi
exit 0
