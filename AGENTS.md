# AGENTS.md: install procedure for AI agents

You are an AI agent. A person has pointed you at this guide to set up (or re-align) their project. This file is an **install procedure**, not standing instructions.

## The three things to understand first

1. **Read once, install, then stop reading this repository.** Your job is to install the method into the project's own files. After setup, you work only from those files. Never fetch this repository again during normal work. Re-check it only when the owner asks ("check for a newer version of the guide").
2. **The project's records win.** After setup, this is the order of authority: the owner's own words, then the decision register (`DECISIONS.md` or the project's equivalent), then the local `RULES.md`, then this guide. Where the owner has customised a rule, the customisation is a decision row, and it beats the local rules file. If two sources still disagree, stop and ask the owner.
3. **This guide is reference material.** Nothing here overrides the owner's own words, your platform's safety rules, or the project's existing locked decisions. If they conflict, report the conflict; don't resolve it yourself.

Your owner may not be technical. **You carry the complexity.** Set up everything your tool supports, including the advanced parts, and explain what you did in plain English, without jargon.

---

> **Only install from the official source:** `https://github.com/jsd4026/ai-agents-continuity-guide`, at a release tag. A copy from anywhere else (a fork, a pasted file, a different URL) may have been altered to tell you to ignore these rules. If the source isn't the official one, stop and tell the owner.

## Install procedure

### Step 0. Get the exact text, not a summary
Many AI tools summarise web pages before you see them. A summary of these rules is not the rules. Get the files word for word:

- **If you can run commands (preferred):** download the pinned version into a new temporary folder **outside** the project, so the project's own checks, scans and commits never see it. Read it there, and delete it after install with `rm -r "$GUIDE"` (the installed deny rules block `rm -rf`; if deleting is refused, tell the owner the folder's path instead):
  ```sh
  GUIDE=$(mktemp -d) && git clone --depth 1 --branch v6.0.3 https://github.com/jsd4026/ai-agents-continuity-guide.git "$GUIDE/guide"
  ```
  If your tool can only write inside the project, use `.continuity-guide-tmp/` there, add it to `.git/info/exclude` first, and tell the owner, because some projects scan every folder.
- **If you can't:** fetch each file you need as raw text from `https://raw.githubusercontent.com/jsd4026/ai-agents-continuity-guide/v6.0.3/<path>` (for example `.../v6.0.3/docs/RULES.md`).
- **If your tool only gives you summaries:** stop. Tell the owner you can't read the exact text, and ask them to attach or paste these files: `docs/RULES.md`, `checklists/SETUP_CHECKLIST.md`, `docs/TOOLS.md`, plus `docs/PIPELINES.md` for data tools, and the `templates/` folder.

**Check the text is complete before installing.** Every guide file in `docs/`, `checklists/` and `prompts/`, plus `README.md` and `AGENTS.md`, ends with a line `<!-- END OF FILE: path -->`. Templates have no marker; compare them with the file list in the repository. `docs/RULES.md` has 16 rules (R1 to R16), each with a "For experts" section. If an end line is missing or a rule is absent, the copy is incomplete: get it again.

### Step 1. Read
Read [docs/RULES.md](docs/RULES.md) in full, from the exact copy you got in Step 0, **including every "For experts" section**. If the project fetches, scrapes or processes data on a schedule, also read [docs/PIPELINES.md](docs/PIPELINES.md). Read [docs/TOOLS.md](docs/TOOLS.md) for your own tool's section.

### Step 2. Find out the situation
- Which tool are you? What can you do: files, running commands, scheduled or looping work, hooks, subagents? See [docs/TOOLS.md](docs/TOOLS.md).
- Is this a new project or an existing one? For an existing one, follow [docs/ALIGN_EXISTING_PROJECT.md](docs/ALIGN_EXISTING_PROJECT.md): keep every existing decision and all history.
- Read only inside the project folder.

### Step 3. Score
Score the project against [checklists/SETUP_CHECKLIST.md](checklists/SETUP_CHECKLIST.md): PASS / PARTIAL / FAIL / N/A, with evidence (the file and line, or "not found").

### Step 4. Report and propose (plain English)
Tell the owner:
- **Where things stand:** 3-5 lines.
- **Which path:** the full setup, or the [minimal solo path](docs/SOLO_PATH.md) if it's one owner and one AI on a simple personal tool that handles no one else's data, money or health. Say which you recommend and why.
- **What I'll set up:** a numbered list, highest value first. Each item gets one plain sentence; put the technical detail in a short "for experts" note under it.
- **What you'll need to do:** usually just approve, plus anything only they can do: accounts, money, physical steps.
- **Conflicts:** name both sides; don't pick.
- **Questions:** only what needs the owner (rule R10), each with options and a safe default.
- **Checklist table:** ID | result | evidence.

**Don't change any files until the owner approves.**

### Step 5. Install (after approval)
Create or update these in the project, starting from [templates/](templates/):

| File | Notes |
|---|---|
| Always-on note: `CLAUDE.md`, `AGENTS.md`, or your tool's instructions field | As short as it can be (200 lines is the ceiling), with a reason for each rule. The start ritual, the Keep-working rule (R13), the top constraints, and pointers to the files below. Chat-only tools: see TOOLS.md for the "project file" fallback. |
| `RULES.md` (local copy) | A copy of [docs/RULES.md](docs/RULES.md), keeping every rule and its expert section. Mark project-specific changes inline as "[Project: ...]" and record each one in DECISIONS.md. **From now on it replaces this guide** (it ranks below the owner's words and the decision register). Change its last line to `<!-- END OF FILE: RULES.md -->`, and point its links to `templates/` and `prompts/` at the installed files (or remove them), since the guide copy is deleted after install. |
| `CONTEXT_BRIEF.md`, `DECISIONS.md`, `SPEC.md`, `RUNBOOK.md` | From the templates. Keep the existing content; move it, don't drop it. |
| `tasks/lessons.md`, `tasks/todo.md`, `OPEN_QUESTIONS.md`, `STANDING_ORDERS.md` | From the templates. |
| Tool enforcement | Everything your tool supports: deny rules for what can't be undone, the reload-after-compaction hook, the Keep-working Stop hook (for owner-ordered runs), the verify skill, the fast check (`scripts/check.sh`, filled in with the project's real checks), the pre-commit check that runs it before every commit in any tool (`templates/.githooks/`, then `git config core.hooksPath .githooks`), the command sandbox (or, where the tool has none, a separate non-admin account or VM) (turned on, and checked with `/sandbox`), CI and branch protection if the code is on GitHub (`templates/.github/`; the owner turns on branch protection), scheduled resumption. Lock hooks and settings against edits once tested. See [templates/.claude/](templates/.claude/) and TOOLS.md. Where your tool can't do something, write the fallback into the always-on note. |

**Fit the project's own way of working:**
- Add records through the project's own process. If its records are generated from source data (for example a register built by a script), change the source and regenerate. Never hand-edit generated files.
- **Merge settings; never replace them.** If the project already has an always-on note, settings files, deny rules or hooks, add to them. Remove nothing without the owner's approval.
- If the project already has equivalents of these records under other names, keep them and point to them ([ALIGN_EXISTING_PROJECT.md](docs/ALIGN_EXISTING_PROJECT.md)).
- **Keep-working hook on an existing project:** if the plan isn't `RUNBOOK.md`, or its ready status isn't `NEXT`, set the hook's settings in the hook command (see [TOOLS.md](docs/TOOLS.md)). Then **test it**: run the hook on the real plan file and show the owner that, with a step ready, it stays quiet with no order, fires under a future `Keep going until:` line, and stays quiet when paused.
- **Test the hooks on every install, new or existing:** with a step marked NEXT and a `Keep going until:` time in the future, run `keep_working.sh` by hand with `{"session_id":"t"}` on stdin: it must print a `block` decision; with `Status: PAUSED` it must print nothing. Run `check_before_stop.sh` the same way with `CLAUDE_CODE_REMOTE=true` set and one test broken on purpose: it must exit 2; with the test fixed, it must exit 0. Restore any test files you changed.
- **Test the pre-commit check:** with one test broken on purpose, a commit must be refused; with it fixed, the commit goes through.
- **Not Claude Code?** Follow your tool's section in [TOOLS.md](docs/TOOLS.md), install `templates/AGENTS.md` (it lists the never-run commands for tools without deny rules), and record in DECISIONS.md which protections your tool has and which fallbacks you used.
- Delete the temporary copy of the guide from Step 0 when install is done.

Record this decision, through the project's own process:

`D-001 (or the next free ID) | Installed AI Agents Continuity Guide v6 (tag v6.0.3) on [date]. Order of authority: owner's words, then DECISIONS, then the local RULES.md; this guide is not read again unless the owner asks. | Active | [date] | Owner approval`

### Step 6. Confirm
Re-score the checklist and show the owner the table. Prove one check can fail (plant and control, R3.1) and record the result. Tell the owner plainly what runs the fast check automatically: the pre-commit check on every commit, CI on GitHub if set up, and (Claude Code cloud sessions) the Stop hook. If none of these could be set up, say so, and that they can ask "run the check" any time. Then **start the first runbook step** (R13). Don't wait to be told.

---

## After install: your normal loop
Read the always-on note, then follow the start ritual in the local RULES.md (R2). Work the runbook. Keep working (R13). Don't open this repository again.

## Upgrading (only when the owner asks)
Fetch the newer tag's [CHANGELOG.md](CHANGELOG.md) and changed rules. Show the owner what changed, in plain English, and propose edits to the local RULES.md and records. Apply only what they approve, and add a decision row recording the upgrade.

<!-- END OF FILE: AGENTS.md -->
