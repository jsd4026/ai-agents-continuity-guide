#!/bin/sh
# Keep-working Stop hook (AI Agents Continuity Guide, rule R13.4).
# When the agent tries to end its turn, this checks RUNBOOK.md. If a step is marked NEXT and
# STANDING_ORDERS.md doesn't say "Status: PAUSED", it tells the agent to continue instead of stopping.
# It honours stop_hook_active, so it never forces more than one continuation in a row (no infinite loop).
input=$(cat)
if command -v jq >/dev/null 2>&1; then
  active=$(printf '%s' "$input" | jq -r '.stop_hook_active // false' 2>/dev/null)
  [ "$active" = "true" ] && exit 0
else
  # Fallback without jq: tolerate any spacing around the colon.
  printf '%s' "$input" | grep -Eq '"stop_hook_active"[[:space:]]*:[[:space:]]*true' && exit 0
fi
cd "${CLAUDE_PROJECT_DIR:-.}" 2>/dev/null || exit 0
[ -f RUNBOOK.md ] || exit 0
if [ -f STANDING_ORDERS.md ] && grep -qi 'Status: *PAUSED' STANDING_ORDERS.md; then exit 0; fi
if grep -Eq '\|[[:space:]]*NEXT([[:space:]]|\||$)' RUNBOOK.md; then
  printf '%s\n' '{"decision":"block","reason":"Keep working (R13): RUNBOOK.md has a step marked NEXT. Start it now, or mark it WAIT with the reason. End your reply with Running / Next / Needed from you."}'
fi
exit 0
