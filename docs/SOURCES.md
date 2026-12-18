# Sources

The rules come from running multi-agent builds in practice, checked against published work. Verified sources are listed first. Where a rule goes beyond common practice, the reason is given.

## Verified sources

| Topic | Source | Supports |
|---|---|---|
| AI agents' own tests are a weak signal; mutation feedback helps; opinion-only reviewer agents can hurt | Google Cloud, "Designing Better Loops: how to build reliable guardrails for multi-agent coding" (Dec 2026). [link](https://cloud.google.com/blog/topics/developers-practitioners/designing-better-loops-how-to-build-reliable-guardrails-for-multi-agent-coding). In its first trial, 27 of 37 runs that passed the agent's own tests failed a hidden answer key; about 86% of graded runs had surviving mutants. | R3.1, R3.2, R4.1 |
| Mutation testing at scale, on changed code during review | Petrović et al., "Practical Mutation Testing at Scale" (Google). [arXiv 2102.11378](https://arxiv.org/abs/2102.11378) | R3.1 |
| Blameless postmortems with owned action items | Google, *Site Reliability Engineering*, ch. 15 "Postmortem Culture". [link](https://sre.google/sre-book/postmortem-culture/) | R8.1 |
| Enforce must-hold rules with deny rules, hooks and CI; keep the always-on note short with reasons; verify skill; Stop-hook exit codes; review caps; at most 3 parallel threads; cloud threads may not load deny rules or hooks | Anthropic, "Rethinking Claude Code best practices" (claude.dev blog, 16 Dec 2026). [link](https://claude.dev/blog/rethinking-claude-code-best-practices/) | R1.6, R3.9-R3.11, R4.1, R4.6, R7.3, R7.5 |
| Sandboxing, deny rules and short always-on notes for coding agents | Anthropic, Claude Code docs: [best practices](https://code.claude.com/docs/en/best-practices), [sandboxing](https://code.claude.com/docs/en/sandboxing); [engineering post on sandboxing](https://www.anthropic.com/engineering/claude-code-sandboxing) (84% fewer permission prompts, Anthropic's internal figure) | R1.6, R2.2, R7 |
| Code that passes tests can still be unsafe; injected issue text can steer agents | "Functionally Correct yet Vulnerable" patches. [arXiv 2510.17862](https://arxiv.org/abs/2510.17862) | R4.3, R7.1 |
| Secure development practices: independent review, threat modelling, security requirements | NIST SP 800-218, Secure Software Development Framework. [link](https://csrc.nist.gov/pubs/sp/800/218/final); Microsoft Security Development Lifecycle. [link](https://www.microsoft.com/en-us/securityengineering/sdl) | R4.1, R9 |
| Change-fail rate, rework and review latency as health measures | DORA research. [link](https://dora.dev/) | R8.7 |

## Where this method goes further than common practice, and why

| Rule | Common practice | Why this method is stricter |
|---|---|---|
| R3.1 Plant and control for new, AI-written and high-risk checks | Selective mutation testing | AI agents often write tests that can't fail (see the Google Cloud study). One plant and one control per check is cheap compared with a silent miss. |
| R5.2 Exact-line exceptions, granted by the lead | Inline suppression comments with a justification | An agent adding its own suppression comment is the easiest way around a check. Exact, pinned exceptions granted by someone else close that path. |
| R4.5 Retire a builder after repeated rule slips | Usually not addressed | The work lives in briefs and files, so a fresh agent loses little. In practice, a fresh agent briefed with the broken rule at the top slipped less. Quality failures go to a stronger model instead. |

## Unverified or not used

Some figures circulating about prompt-injection success rates under broad goals couldn't be traced to a primary source, so they aren't quoted here. The rule (R4.3) rests on the verified papers above.

<!-- END OF FILE: docs/SOURCES.md -->
