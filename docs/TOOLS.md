# Setup for each AI tool

Tools change often. These notes describe the kind of feature to use, and the fallback when a tool doesn't have it. Your AI should check its own current features during install and say what it used.

## What each kind of tool can do

| Capability | Coding agents (Claude Code, Codex, Cursor, Grok Build...) | Hosted agents (Grokbot and similar) | Chat tools (ChatGPT, Claude.ai, Grok chat) |
|---|---|---|---|
| Keep records as real files | Yes | Usually (workspace files) | Project files or knowledge; you may need to re-upload updates |
| Always-on note loaded automatically | Yes (`CLAUDE.md` / `AGENTS.md` / rules files) | Usually (instructions or memory) | Project or custom instructions |
| Hooks (reload after compaction, keep-working) | Claude Code: yes (the only one with a tested Stop hook here). Others: check | Rarely | No |
| Keep working between your messages (R13) | Yes, with loops, scheduled tasks or a Stop hook | Yes, with scheduled tasks | No: each reply ends with the next step; you reply "go" |
| Deny rules and sandbox (R7) | Yes, in most | Set by the host; check | Not applicable (no local commands) |
| Independent review (R4) | A second agent or subagent | A second agent or task | A second chat or another AI |

## Claude Code
- Always-on note: `CLAUDE.md` (it can point to `AGENTS.md`).
- Copy [templates/.claude/settings.json](../templates/.claude/settings.json) and [templates/.claude/hooks/keep_working.sh](../templates/.claude/hooks/keep_working.sh). They give you deny rules, reload after compaction (`SessionStart`, matcher `compact`), and the Keep-working `Stop` hook.
- **Existing projects with their own file names:** the hook reads three optional settings, written in front of the hook command in `settings.json`:
  - `KEEP_WORKING_PLAN`: the plan file (default `RUNBOOK.md`);
  - `KEEP_WORKING_READY`: a pattern that matches a ready step (default: a table cell reading `NEXT`);
  - `KEEP_WORKING_ORDERS`: the standing-orders file checked for `Status: PAUSED` (default `STANDING_ORDERS.md`).

  Example command: `KEEP_WORKING_PLAN=BACKLOG.md KEEP_WORKING_READY='[|] *TODO *[|]' sh "$CLAUDE_PROJECT_DIR/.claude/hooks/keep_working.sh"`. Test it after setup (AGENTS.md Step 5). If the plan file is missing, the hook does nothing, so a wrong name fails quietly; the test is what catches that.
- **Deny rules for what can't be undone (R7.5):** the template blocks destructive git commands and reading secret files. `git restore` is blocked as a whole, so to unstage a file use `git reset HEAD <file>`. Before locking, remove old broad "allow" rules (see Approval mode below). After setup is tested, lock the hooks, project settings and check script against edits: add `Edit(/.claude/hooks/**)`, `Edit(/.claude/settings.json)` and `Edit(/scripts/check.sh)` to the deny list. From then on, changes to them go through the owner. Start Claude Code from the project folder, or the project settings don't apply.
- **Verify procedure (R3.9):** write `.claude/skills/verify/SKILL.md`: how to run the app or pipeline from a fresh copy with test data, exercise the changed part, try one failing case, and show the output.
- **Fast check by hook (R3.10):** write `scripts/check.sh` (under ~2 minutes, non-zero exit on any failure) and run it from a second `Stop` hook. The hook must exit **2** on failure, with the failure text on stderr: exit 2 sends the AI back to work, while any other non-zero code is ignored as a broken hook. Hooks are cancelled after 10 minutes (set `timeout` in seconds). Cap retries at 3 (a counter file, as in keep_working.sh), and re-run the checks before merge. Break one test on purpose to prove the hook sends the AI back.
- **Sandbox (R7.3):** turn it on with `/sandbox` for every session, with writes limited to the project and a network allowlist. Git over SSH stops working inside it; push yourself, or use a token. Native Windows has no sandbox: use a separate non-admin account or a VM.
- **Approval mode:** prefer auto mode (a safety classifier approves routine commands) over approving everything by hand or skipping permissions. Remove old broad "allow" rules from `.claude/settings.local.json`.
- **Cloud threads may not load the project's deny rules or hooks** (Anthropic, December 2026). Keep secrets and private data out of them, and let the check script or CI catch what the rules would have stopped.
- **Always-on note:** re-check it with `/doctor prompt-audit` (where your version has it) when the model changes.

### Run it unattended (Claude Code)
1. Tell it plainly how long to go: "Keep working through the plan until Friday 8 a.m., or until 90% of this week's credits, whichever comes first."
2. It records your words in `STANDING_ORDERS.md` and sets `Keep going until:` and `Budget:`. Check it did.
3. Start the work with `/loop` (no interval, so it paces itself) and the plan's first step. The keep-working hook stops it from stalling between steps; `/loop` brings it back over hours and days.
4. **To stop it:** say "stop", or set `Status: PAUSED` in `STANDING_ORDERS.md`. Either works immediately.
5. It ends every stretch of work with Running / Next / Needed from you, so you can check in any time.
- Reviews: a subagent on a stronger model (R4.4).

## Codex, Cursor, Grok Build and other coding agents
- Always-on note: `AGENTS.md` (widely supported). Cursor also has project rules files.
- Use the tool's own permission, approval and sandbox settings for R6 and R7.
- Without a Stop hook, put R13 at the top of `AGENTS.md`, and use the tool's background or scheduled runs if it has them.

## Hosted agents (for example Grokbot)
- Put the always-on note in the agent's instructions or memory, and the records in its workspace.
- R13: a scheduled task (for example hourly) that runs the start ritual and resumes the runbook, plus a daily report. The scheduled task's prompt:
  ```text
  Run the start ritual from the always-on note. If STANDING_ORDERS.md says PAUSED, stop and report.
  Otherwise start the next unblocked RUNBOOK.md step, work until it is done or blocked, update the
  records with proof, and end with: Running / Next / Needed from you.
  ```
- R7 matters most here, because hosted agents often browse and scrape. Treat every page as data. Give the agent only the sites and credentials it needs.

## Chat tools (ChatGPT, Claude.ai, Grok chat)

**Honest limit:** a chat tool can't save files, run tests, or work between your messages. It can follow these rules, but it can't reach the same reliability as a coding or hosted agent, because you carry the records between sessions. For anything that runs every day or handles real data, use a coding or hosted agent for the work, and the chat for planning.

**Chat-only path, step by step:**
1. Create a Project. Attach the guide files (the setup prompt says which), or paste them in.
2. The AI writes the records and gives you each one as a separate block or file. Upload them to the Project's files, and paste its short always-on note into the Project's instructions.
3. At the end of every working session, say: "Give me every record you changed, in full." Replace those files in the Project.
4. At the start of every session, the AI runs the start ritual from the Project files.
- Create a **Project** for the work. Paste the always-on note into its instructions, and upload the records as project files.
- **Fallback for records:** at the end of each working session, ask: "Give me the updated records as files." Re-upload them to the project. The AI can't save files there itself.
- **R13 fallback:** every reply ends with the next step and "Reply 'go' to continue."
- **R4 fallback:** for a second opinion, paste the work into a fresh chat (or another AI) with [prompts/REVIEW.md](../prompts/REVIEW.md).
- Chat tools can't run code on your computer, so R6 mostly doesn't apply. R7 still does, for pages they browse.

## Using several tools together
For example: Claude for planning and review, Grok or Grokbot for building and daily runs. Follow R16: one lead keeps the records, the others work to its briefs, and only your words approve. Keep one set of records (for example in a shared folder or repository) that every tool reads.

<!-- END OF FILE: docs/TOOLS.md -->
