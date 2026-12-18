# Changelog

## v6.0.3: 2026-12-18
Works as well for Grok Build, Grokbot, Codex and Cursor as for Claude Code, after two independent reviews (one by Grok).
- **A fast check that works in every tool (R3.13, C46):** a git pre-commit check (`templates/.githooks/pre-commit`) refuses any commit while `scripts/check.sh` fails, whichever AI or person commits. On your own computer it also closes most of the gap left when the Claude Code check hook became cloud-only in 6.0.2. Skipping it with `--no-verify` is denied.
- **Real sections for other tools (TOOLS.md):** Codex, Cursor and Grok Build (deny-rule equivalents, sandbox or a separate non-admin account, keep-working by scheduled runs); hosted agents such as Grokbot (least access, records after every run, pausing). `templates/AGENTS.md` now lists the never-run commands for tools without deny rules.
- **The minimal solo path (docs/SOLO_PATH.md):** a lighter setup for simple personal tools that keeps every safety rule and drops the team ceremony.
- **Standards map (docs/STANDARDS_MAP.md):** how the rules line up with NIST SSDF and the OWASP Top 10 for LLM applications.
- **Reviews must quote their evidence (R4.1, prompts/REVIEW.md):** every claim cites the exact file and line; a review that cites text that isn't there is rerun.
- **Stronger isolation** for unattended or high-risk work (R7.3), and **what a finished setup looks like** (YOUR_JOB.md).

## v6.0.2: 2026-12-18
Brought into line with Anthropic's December 2026 Claude Code guidance, after an independent line-by-line audit.
- **Keep working, rethought (R13):** each runbook step's "Done means" check decides when the AI stops; the AI is no longer pushed to continue after every reply. The keep-working hook now acts only under the owner's `Keep going until:` order (default backstop 100 in a row, was 500), and long runs need a real spending limit. Parallel work is proposed and waits for the owner's go-ahead.
- **Lighter start (R2.1):** each session reads the brief, the Active decisions, the next runbook steps and the standing orders; RULES.md, the spec, lessons and questions are read when the task needs them. The always-on note template is rewritten: shorter, a reason for every rule, no capitals emphasis.
- **Clear goals with a check (R4.3)** replace "one small named task at a time".
- **Fast-check hook fixed:** it now prints a line on normal output when it fails (without it, test output containing "No such file" could let the AI stop), and runs only in cloud sessions by default, because hooks run outside the sandbox. On your own computer the AI runs the check inside the sandbox through the verify skill; `CHECK_LOCAL=1` opts the hook in.
- **New CI layer (R3.12, C45):** templates for a GitHub Actions check on every pull request and a CODEOWNERS file, plus the owner's branch-protection steps.
- **Settings:** the sandbox fails closed (`failIfUnavailable`); new deny rules for `git * --hard*` and `gh api *merge*`; the compaction reminder matches the lighter start. TOOLS.md adds secret-file read rules, a `/permissions` check, `/context`, path-scoped rules and spending limits.

## v6.0.1: 2026-12-18
Fixes from a real test install of v6.0.0 and a check of the Claude Code facts against Anthropic's documentation.
- **Keep-working hook fixed:** on a fresh install it never fired, because a comment in the STANDING_ORDERS template contained the words "Status: PAUSED". The comment is reworded, and the hook now reads only a line that starts with `Status:`. Projects installed from v5.1.4 to v6.0.0 should re-copy both files (`templates/STANDING_ORDERS.md` comment line and `templates/.claude/hooks/keep_working.sh`).
- **New templates:** `scripts/check.sh`, the fast-check Stop hook `check_before_stop.sh` (exits only 0 or 2, at most 3 tries in a row), and the verify skill. The settings template now runs the check hook and turns the sandbox on.
- **Deny rules** use the spacing Anthropic recommends; force push and `mkfs` keep the wider match on purpose.
- **Clearer instructions:** the local RULES.md's end line and links; locking tests by name so new tests can still be added, and that edit locks don't cover shell writes; Claude Code's limit of 8 Stop-hook pushes in a row; which cloud sessions load project rules; WSL2 on Windows; auto mode and old allow rules; a hook test on every install.
- Templates no longer say "v5"; the install decision row uses D-001.

## v6.0.0: 2026-12-18
The same content as v5.2.0, renamed so the guide's version matches the owner's Continuity Rules v6 document. Nothing else changed. Projects on v5.2.0 don't need to do anything.

## v5.2.0: 2026-12-18
Must-hold rules enforced by the setup, not by memory, after Anthropic's December 2026 Claude Code guidance and lessons from long multi-agent builds.
- **Shorter always-on note (R1.6, R1.11):** 200 lines is the ceiling, not the target. Each rule gives its reason. No capitals emphasis. Procedures move to skills or scripts, and old fixes to lessons. Re-check it when the model changes.
- **Verify procedure (R3.9)** followed before every commit, and a **fast check run by a Stop hook (R3.10)**: exit 2 sends the AI back; any other code is ignored; 10-minute hook limit; retries capped at 3.
- **Tests, hooks and settings locked (R3.11)** against edits once committed.
- **Review limits (R4.1):** at most 5 minor points, one review round plus one verification round, and the author never approves its own change.
- **At most 3 parallel sessions by default (R4.6);** cloud threads and some subagents don't load deny rules or hooks. **Look back (R4.8)** every few weeks.
- **Loop cap as a hard trigger (R5.3):** a third chained exception, more than three rulings on one change in a day, or three blocked merges.
- **Sandbox every agent's commands (R7.3),** and **deny rules for what can't be undone (R7.5).** The settings template now also blocks `checkout --`, `restore`, `clean`, `stash drop`, merging pull requests and reading secret files.
- New checklist items C39-C44; the review prompt caps minor points; plain-English rule summaries updated to match; new source in SOURCES.md.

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
