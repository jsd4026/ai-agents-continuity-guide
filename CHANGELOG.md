# Changelog

## v5: 2026-12-17
- Added correctness rules: plant and control for new, AI-written and high-risk checks; the verifier is not the writer; known-answer sets; zero is suspicious; a can't-decide outcome; the real-path rule.
- Added review and agent rules: evidence-based review findings; scoped tasks; model choice; rule-slip versus quality-failure handling; no collisions.
- Added: no shortcuts around checks (exact exceptions, loop cap); safety on shared machines; containing AI agents (untrusted content, least privilege, sandbox); incidents, dependencies and secrets; security trade-offs; cost.
- Changed: owner questions come in one daily batch with safe defaults; one-time approvals for refused, irreversible and money actions.
- Added pipelines guidance (docs/PIPELINES.md).
- Checked against published practice (see docs/SOURCES.md).

## v4: 2026-12-02
- Rules for Claude Code sessions that run on their own: one runbook, rulings that load automatically, a reload hook after compaction, a handover checklist, owner-question limits, refusal handling.

## v1-v3: Oct-Nov 2026
- The four durable files, the launch ritual, same-response updates, handoff and non-negotiable constraints.
