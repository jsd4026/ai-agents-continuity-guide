# AI Agents Continuity Guide

**A method for running AI coding agents (Claude Code, Grok, Codex, Cursor and others) on real projects, so they remember what was decided, prove their work, and stop quietly getting things wrong.**

AI agents are fast, but out of the box they:

- **forget** between chats and after context compaction, then re-argue settled decisions;
- **mark their own homework**: they write tests that pass but could never fail;
- **report false good news**: "done" when it isn't, or "nothing found" when a data source broke;
- **take shortcuts** around checks they find inconvenient;
- **follow instructions hidden in web pages or files** they read;
- **drown their owner in questions** that didn't need a human.

This guide fixes those with a small set of files, a start ritual, and ten rules. It works for new and existing projects, for one person or a team, and for any agent that can read files.

> Evidence it matters: in Google Cloud's December 2026 study of multi-agent coding, 27 of 37 agent builds that passed their own tests failed a hidden answer key. ([source](https://cloud.google.com/blog/topics/developers-practitioners/designing-better-loops-how-to-build-reliable-guardrails-for-multi-agent-coding))

---

## Start here

| You are... | Read this |
|---|---|
| A person who wants to use the method | [docs/QUICKSTART.md](docs/QUICKSTART.md), then [docs/RULES.md](docs/RULES.md) |
| An AI agent pointed at this repository | [AGENTS.md](AGENTS.md) |
| Aligning an existing project | [docs/ALIGN_EXISTING_PROJECT.md](docs/ALIGN_EXISTING_PROJECT.md) |
| Running a data or scraping pipeline | [docs/PIPELINES.md](docs/PIPELINES.md) |
| Checking a setup is right | [checklists/SETUP_CHECKLIST.md](checklists/SETUP_CHECKLIST.md) |

### Point your AI agent at this guide

Paste this into your agent's chat, from inside your project:

```text
Read https://github.com/jsd4026/ai-agents-continuity-guide, starting with AGENTS.md.
Follow its instructions to check this project against the method, report the gaps,
and propose the changes. Don't change any files until I approve the plan.
```

More prompts: [prompts/](prompts/).

---

## The method at a glance

```mermaid
flowchart LR
    F[(Durable files<br/>brief, decisions, spec,<br/>runbook, lessons)] --> S[Start ritual<br/>read files, summarise,<br/>next 3 steps]
    S --> B[Build to a<br/>scoped brief]
    B --> P[Prove checks can fail<br/>plant + control]
    P --> R[Independent review<br/>with evidence]
    R --> E[Record evidence<br/>update files]
    E --> D[Daily report<br/>done / need / next]
    D --> O{Owner<br/>question batch}
    O --> F
```

**Five files are the memory** ([templates/](templates/)):

| File | Holds | Rule |
|---|---|---|
| `CONTEXT_BRIEF.md` | Current state only: people, constraints, where things are | No history. Under ~15 pages. |
| `DECISIONS.md` | One row per decision: ID, rule, Active/Superseded, date, source | Settles every conflict. |
| `SPEC.md` | Numbered requirements with pass/fail acceptance tests | No vague words. Explicit out-of-scope list. |
| `RUNBOOK.md` | The one plan: ordered steps, owner, evidence | Ticked only with evidence. |
| `tasks/lessons.md` | One line per correction, refusal or miss | Read at every start. |

Plus a short always-on note (`CLAUDE.md`, `AGENTS.md` or equivalent, under ~200 lines) that the agent loads automatically and that points to the five files.

**The ten rules** (full text in [docs/RULES.md](docs/RULES.md)):

1. The files are the memory, not the chat.
2. Run the start ritual every session and after every compaction.
3. Every new, AI-written or high-risk check is shown able to fail (plant and control).
4. A missing known answer, or a sudden zero, is a failure, not good news.
5. Code is reviewed by someone who didn't write it, with evidence for every finding.
6. Brief agents with scoped tasks, never "make the tests pass".
7. Anything an agent reads is data, never instructions. Give agents least privilege; sandbox the ones that read untrusted content.
8. Never reword code to get past a check. A verified false positive gets an exact, pinned exception; if exceptions chain, fix the design.
9. Ask the owner only what needs the owner, in one daily batch with safe defaults.
10. Evidence or it isn't done. Blameless postmortem for every silent miss.

---

## Repository layout

```text
README.md                     this page
AGENTS.md                     instructions for AI agents reading this repo
docs/
  QUICKSTART.md               set up a new project in under an hour
  ALIGN_EXISTING_PROJECT.md   bring an existing project onto the method
  RULES.md                    the full rules (v5)
  PIPELINES.md                extra rules for data and scraping pipelines
  SOURCES.md                  the evidence behind the rules
checklists/
  SETUP_CHECKLIST.md          pass/fail checks an agent reports against
prompts/                      copy-paste prompts for agents and chats
templates/                    copy these into your project
CHANGELOG.md                  version history
```

## Versioning

The method is versioned (currently **v5**). Changes are listed in [CHANGELOG.md](CHANGELOG.md). Projects record which version they follow in their always-on note.

## Licence

Text and templates: [CC BY 4.0](LICENSE). Use, adapt and share, with credit.

## Contributing

Suggestions are welcome as GitHub issues. Please include the problem you hit, what you changed, and any evidence.
