# Quickstart: a new project in under an hour

You can do these steps yourself or ask your agent to do them (see [prompts/NEW_PROJECT.md](../prompts/NEW_PROJECT.md)).

## 1. Copy the templates (5 minutes)

Copy everything in [templates/](../templates/) into your project's root folder:

```text
your-project/
  CLAUDE.md            (or AGENTS.md: the always-on note your agent loads)
  CONTEXT_BRIEF.md
  DECISIONS.md
  SPEC.md
  RUNBOOK.md
  OPEN_QUESTIONS.md
  tasks/todo.md
  tasks/lessons.md
  .claude/settings.json  (Claude Code only: deny rules and the reload hook)
```

> **Which always-on note?** Claude Code loads `CLAUDE.md`. Many other agents (Codex, Cursor, Grok Build and others) read `AGENTS.md`. If you use several, keep one file and have the other point to it.

## 2. Fill the context brief (15 minutes)

Write what's true **now**: the goal, the people, the non-negotiable constraints, where files live, and how you want to work. No history. Short beats complete. Add to it later.

## 3. Write your first decisions (5 minutes)

Add one row to `DECISIONS.md` for each thing you've already decided (tools, platforms, what you won't build). Give each an ID (`D-001`, `D-002`, ...).

## 4. Write the first requirement with a pass/fail test (10 minutes)

In `SPEC.md`, write one requirement the way the template shows: an ID, a one-line rule, and an acceptance test someone could mark PASS or FAIL without arguing. Add the "Out of scope" list.

## 5. Put the first three steps in the runbook (5 minutes)

Each step gets an ID, an owner, what "done" means, and an empty evidence column.

## 6. Set up the agent's guard rails (10 minutes)

- **Deny rules** for destructive commands: deleting folders, force-pushing, rewriting history, erasing disks. Deny rules apply in every permission mode.
- **The reload hook,** so the start ritual's files come back after compaction (Claude Code: `SessionStart` with matcher `compact`, already in the template).
- **A sandbox** if your agent will read web pages or untrusted files ([R7](RULES.md#r7-containing-ai-agents)).

## 7. Run the first check that must fail (5 minutes)

Pick one test. Break the code on purpose (the plant) and confirm the test FAILS; undo the break (the control) and confirm it PASSES. Write both results in the runbook's evidence column. You've now seen the method work end to end.

## 8. Confirm

Ask your agent to score the project against [checklists/SETUP_CHECKLIST.md](../checklists/SETUP_CHECKLIST.md). Fix any FAIL, then start building.

## Your daily rhythm

| When | Owner | Lead agent |
|---|---|---|
| Start of session | Nothing | Start ritual (R2.1): read, summarise, next three steps |
| During work | Answer the daily question batch | Build to scoped briefs, prove checks can fail, review, record evidence |
| End of day | Read the 3-line report | Report: done / need / next; update the files |
| After any miss | Read the postmortem | Write a blameless postmortem (R8.1), add lessons |
