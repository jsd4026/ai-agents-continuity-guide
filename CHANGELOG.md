# Changelog

## v5.1.4: 2026-12-17
Keep working, made dependable for long runs.
- **The owner's keep-going order is enforced:** "keep working until X" is recorded in STANDING_ORDERS.md with a `Keep going until:` line and a `Budget:` line. The hook keeps the session going until then, and stop or pause always wins.
- **Stronger hook:** up to 5 continuations in a row by default (previously 1); the owner's message resets the count (new `UserPromptSubmit` reset); a high runaway backstop under an order; a RUNNING status for steps waiting on background jobs.
- **"Run it unattended" recipe** for Claude Code (with `/loop`) in TOOLS.md.

## v5.1.3: 2026-12-17
Fits large existing projects better. New projects set up from the templates behave exactly as before.
- **One order of authority:** the owner's own words, then the decision register, then the local RULES.md, then the guide. Previously two places named different authorities.
- **Install download goes outside the project** (a new temporary folder), so a project's own scans and commits never see it.
- **Keep-working hook:** optional settings for the plan file, the ready-status pattern and the standing-orders file, for projects with their own names. Setup must test that the hook fires on the real plan.

## v5.1.2: 2026-12-17
Changes from an independent review:
- **Chat tools:** an honest reliability limit and a step-by-step chat-only path (TOOLS.md).
- **Hosted agents:** the exact scheduled-task prompt for keep-working.
- **Keep-working hook:** reads `stop_hook_active` with jq when available, with a spacing-tolerant fallback; a 10-second timeout.
- **Fake copies:** install only from the official repository, at a release tag (AGENTS.md, SETUP prompt, SECURITY.md).
- **Pipelines:** lineage on every output record.
- **Repository files:** CONTRIBUTING, SECURITY, CODE_OF_CONDUCT, CITATION.cff.

## v5.1.1: 2026-12-17
- **Exact text:** AGENTS.md Step 0 makes the AI get the guide word for word (clone the tag, or fetch the raw files), never a web-page summary, and check that each file is complete (end-of-file markers; 16 rules) before installing.
- **Test tiers (R3.7):** fast checks after every change round; the full test set before each commit to security-critical code; the full suite nightly, before merging. Fits projects with long suites.
- **Fits existing projects:** records are added through the project's own process (generated files are regenerated, never hand-edited); settings and hooks are merged, never replaced.
- **Clarified:** the start ritual accepts a project's own equivalent records; the keep-working hook's limits are stated.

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

<!-- END OF FILE: CHANGELOG.md -->
