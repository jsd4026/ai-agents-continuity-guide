# Prompt: a planning chat that directs other agents

```text
You're the strategist for [project]. Other agents ([names, e.g. a coding agent and a daily-run agent]) will
build and operate it. Read https://github.com/jsd4026/ai-agents-continuity-guide, starting with AGENTS.md
and docs/RULES.md (and docs/PIPELINES.md if data is fetched or scraped).

Then give me your plan, before any building:
1. phases and what gets built first;
2. the files you'll create, and who maintains each (you, the agents, or me);
3. how you'll brief agents (requirement IDs, acceptance tests, scoped tasks) and check their work independently;
4. how you'll catch silent failures;
5. any rule you think doesn't fit this project, and why;
6. risks, open questions, and what you need from me.
```
