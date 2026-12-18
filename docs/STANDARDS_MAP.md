# How the rules map to recognised standards

For owners and teams who need to show which recognised practices their AI-assisted work follows. This is a guide for orientation, not a certification: meeting a standard also depends on how the project actually runs, and a qualified reviewer should confirm any compliance claim.

## NIST Secure Software Development Framework (SP 800-218)
Source: [NIST SP 800-218](https://csrc.nist.gov/pubs/sp/800/218/final). The SSDF groups its practices into four areas.

| SSDF area | What it asks for (in short) | Rules here |
|---|---|---|
| PO: Prepare the organisation | Define security requirements, roles, tooling and criteria for checks | R1 (records, decision register), R4.4 (model choice by risk), R9 (security trade-offs need the owner), R16 (one lead, one set of records) |
| PS: Protect the software | Protect code from unauthorised change; keep a verifiable record of releases | R3.11 (locked tests, hooks, settings), R3.12 (branch protection, code owners), R7.5 (deny rules), R8.4 (pinned dependencies), R8.6 (known-good copy) |
| PW: Produce well-secured software | Secure design, review, testing, safe configuration, vetted third-party code | R3 (proof, checks shown able to fail, known answers, verify procedure, CI), R4 (independent review), R4.7 (third-party and AI code untrusted until reviewed), R5 (no working around checks), R7.3 (sandbox) |
| RV: Respond to vulnerabilities | Find, analyse and fix problems, and their causes | R8 (blame-free notes, fix the cause), R4.8 (look-back for repeated problems), R3.4 (zero results treated as alarms) |

## OWASP Top 10 for Large Language Model Applications (2025)
Source: [OWASP Top 10 for LLM Applications](https://genai.owasp.org/llm-top-10/). Only the items that apply to an AI agent building or running a project are listed.

| OWASP item | Rules here |
|---|---|
| LLM01 Prompt injection | R7.1-R7.2 (text from pages, files and tools is information, never instructions), R11 (only the owner's own words approve), R7.3 (sandbox) |
| LLM02 Sensitive information disclosure | R8.5 (secrets out of code, chat, logs and links), R7.5 (deny rules on reading secret files), PIPELINES P4 (personal data rules) |
| LLM03 Supply chain | R4.7 (third-party code untrusted until reviewed), R8.4 (pinned dependencies with sources) |
| LLM05 Improper output handling | R3 (AI output is checked and proven before use), R4 (independent review) |
| LLM06 Excessive agency | R6 (stay inside the project), R7.3 (sandbox, least access), R7.5 (deny rules for what can't be undone), R11 (approval for big or irreversible actions) |
| LLM09 Misinformation | R3.3-R3.5 (known answers, zero treated as an alarm, "can't decide" routed to review), R14 (only real-proven counts) |
| LLM10 Unbounded consumption | R12 (budget), R13.4 (spending limit on long runs), R5.3 (loop cap) |

## Delivery health (DORA)
Source: [DORA research](https://dora.dev/). R8.7 tracks change-fail rate, rework and review wait; projects that ship often can also track how often changes ship and how long recovery takes.

<!-- END OF FILE: docs/STANDARDS_MAP.md -->
