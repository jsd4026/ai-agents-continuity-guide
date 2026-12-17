# Aligning an existing project

Most projects already have some of this, under other names. Aligning means **mapping what exists onto the method and filling the gaps.** It never means throwing work away.

## Principles

- **Keep every existing decision.** Move it into `DECISIONS.md` as an Active row, with its original source and date. Where two sources disagree, add both rows, mark the conflict, and ask the owner. Don't pick one.
- **Keep history, but freeze it.** Old chat logs, diaries and status files stay where they are. They're read only for a specific fact (R1.8).
- **Don't rename what works.** If the project already has a `docs/requirements.md` that does the job of `SPEC.md`, point the always-on note at it rather than duplicating it.
- **One plan.** If there are several plans (a backlog, a todo file, a plan in chat), merge them into one runbook and retire the others with a pointer.
- **Smallest useful change first.** Usually that's the always-on note, the decision register and the start ritual.

## Steps

1. **Inventory:** list the project's equivalents of each durable file, the always-on note, the agent settings (permissions, deny rules, hooks) and the test setup.
2. **Score:** run [checklists/SETUP_CHECKLIST.md](../checklists/SETUP_CHECKLIST.md) and record the evidence.
3. **Map:** make a table of method file | existing file | action (keep / point to / create / merge).
4. **Propose:** a numbered change list, highest value first, with the rule ID for each. Owner approves.
5. **Apply:** make the approved changes and record each one in the register as a decision row ("Adopted AI Agents Continuity Guide v5, rule R2.1").
6. **Confirm:** re-run the checklist and record the results in the runbook.
7. **Prove one check:** pick the highest-risk existing test and show it can fail (plant and control). Many existing tests can't; that's normal, and finding them is the point.

## Common situations

| You find... | Do this |
|---|---|
| A long `CLAUDE.md` with history mixed in | Move the history to a frozen file; keep the note under ~200 lines of current rules and pointers. |
| Decisions only in old chats | Ask the agent to extract them into register rows with the chat date as source; the owner confirms. |
| Tests that always pass | List them; add a plant and control to the high-risk ones first (R3.1). |
| The agent marks its own work done | Add an independent review step (R4.1) and an evidence column (R3.8). |
| Questions arrive all day | Start the daily batch (R10.3) with defaults. |
| The agent reads web pages | Add the containment rules (R7) and a sandbox before anything else. |
