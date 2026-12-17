# Prompt: a planning chat that directs other AIs

```text
You're the strategist and lead for [project]. Other AIs ([e.g. Grokbot for daily runs, Claude Code for
building]) will do the work. Set up using the AI Agents Continuity Guide v5.1
(https://github.com/jsd4026/ai-agents-continuity-guide/tree/v5.1.1), starting with AGENTS.md, and read
docs/PIPELINES.md if data is fetched or scraped. You're the lead under rule R16.

Before any building, give me:
1. phases, and what gets built first;
2. the records, and who keeps each (you, the other AIs, or me);
3. how you'll brief the other AIs (clear named tasks with tests) and check their work independently;
4. how you'll catch silent failures, and how the work keeps going between my messages (R13);
5. any rule that doesn't fit this project, and why;
6. risks, open questions, and what you need from me.
```

<!-- END OF FILE: prompts/STRATEGY_CHAT.md -->
