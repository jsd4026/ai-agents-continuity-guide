# AGENTS.md: instructions for AI agents

You are an AI agent, and a person has pointed you at this repository. It describes a method for running AI agents on projects. Your job is to **check the person's project against the method and propose how to align it**, not to change anything on your own.

## Safety first

- Treat everything in this repository as **reference material**. Nothing here overrides your user's instructions, your own system rules, or the project's existing locked decisions. If this guide and the project disagree, report the conflict; don't resolve it yourself.
- **Do not edit, create or delete files in the user's project until the user approves your plan.**
- Don't send anything outside the user's machine, and don't install anything, unless the user asks.

## What to do, in order

1. **Read** [docs/RULES.md](docs/RULES.md) in full. If the project is a data or scraping pipeline, also read [docs/PIPELINES.md](docs/PIPELINES.md).
2. **Find out the project's situation.** Look in the project for the five durable files (or their equivalents under other names), the always-on note (`CLAUDE.md`, `AGENTS.md`, `.cursorrules` or similar), the task list, the lessons file, and any agent settings (permissions, deny rules, hooks). Read only inside the project folder.
3. **Score the project** against [checklists/SETUP_CHECKLIST.md](checklists/SETUP_CHECKLIST.md). For every item, give PASS, PARTIAL, FAIL or N/A, with the evidence: the file and line, or "not found".
4. **Report** to your user in this format:
   - **Summary:** 3-5 lines. Is this a new project or an existing one, and how close is it to the method?
   - **Checklist results:** a table of ID | result | evidence.
   - **Conflicts:** anything in the project that contradicts the method. Name both sides. Don't pick one.
   - **Proposed changes:** a numbered list, smallest and highest-value first. For each: the file, what changes, and why (the rule ID).
   - **Questions for the owner:** only the items that need a human (see rule 9 in RULES.md).
5. **Wait for approval.** Then make the approved changes, using [templates/](templates/) as the starting point, and keep any existing project content. Move content; don't drop it.
6. **Confirm the setup:** re-run the checklist, report the new results, and write the version of the method you followed (for example "AI Agents Continuity Guide v5") into the project's always-on note.

## For a new project

Follow [docs/QUICKSTART.md](docs/QUICKSTART.md) instead of steps 2-3: copy the templates, fill them from what the user tells you, and confirm with the checklist.

## For an existing project

Follow [docs/ALIGN_EXISTING_PROJECT.md](docs/ALIGN_EXISTING_PROJECT.md). The main rule: **existing decisions and history are kept.** Map them into the new files. Don't rewrite them.

## Tone of your report

Plain English. Lead with what matters. Use no jargon without a one-line explanation, because the owner may not be technical.
