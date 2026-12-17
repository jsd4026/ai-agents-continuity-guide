# Changelog

## v5.1: 2026-12-17
- **One version for everyone:** each rule is in plain words (why, and you vs your AI), with a fold-out "For experts" section. Same strength for all readers.
- **Install once:** AGENTS.md is now an install procedure. The AI reads the guide once, installs a local RULES.md (the authority from then on) and the records, and doesn't read the guide again unless the owner asks for an update check. Pin a version tag.
- **New rules:** R13 Keep working (a side question never stops the work; Stop hook; scheduled resumption; chat-tool fallback); R14 Only real-proven counts; R15 The paperwork is part of done; R16 Several AIs, one set of records, one boss.
- **Expanded:** R6.6 one heavy job per machine; R8.6 known-good baseline and revert; R10.5 legal questions and banned marketing claims; R11.3 only the owner's words approve, relayed verbatim.
- **New pages:** YOUR_JOB (the owner's one page), TOOLS (setup per tool, with fallbacks), EXAMPLE_DAILY_SCRAPER, GLOSSARY.
- **New templates:** STANDING_ORDERS.md and the keep-working Stop hook. Checklist expanded to C1-C38 with plain questions.
- **Prompts:** SETUP (replaces ALIGN_PROJECT and NEW_PROJECT), RESUME, REVIEW, CHECK_FOR_UPDATE.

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
