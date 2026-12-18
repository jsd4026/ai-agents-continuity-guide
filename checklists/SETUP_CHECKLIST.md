# Setup checklist (v6)

Your AI scores the project against this list: **PASS / PARTIAL / FAIL / N/A**, with evidence (the file and line, or "not found"). Each item has a plain question; the rule ID points to the expert detail in [RULES.md](../docs/RULES.md).

**Aligned** means no FAIL on C1-C34 and C39-C46 (C35-C38 too for data or scraping tools), and every PARTIAL is in the runbook with an owner. On the [solo path](../docs/SOLO_PATH.md), the items it lightens may be PARTIAL or N/A, with the reason in DECISIONS.md.

## Records and memory
| ID | Plain question | Rule |
|---|---|---|
| C1 | Is there an always-on note the AI reads automatically, short (200 lines at most, with a reason for each rule), with the start ritual and the keep-working rule? | R1.6, R2.1, R13 |
| C2 | Is there a local RULES.md, installed from a named guide version, with project changes marked and recorded as decisions? | R1.7, R2.7 |
| C3 | Is there a context brief with today's state only (no history)? | R1.1 |
| C4 | Is there a decision list with ID, rule, Active/Superseded, date and source? | R1.2 |
| C5 | Does every requirement have a pass/fail test, and is there an out-of-scope list? | R1.3 |
| C6 | Is there exactly ONE plan (runbook), with an owner, a status and a proof column for each step? | R1.4 |
| C7 | Is there a lessons file that's actually being used? | R1.5 |
| C8 | Are your standing orders (budget, deadline, "keep going until") in a file? | R1.8 |
| C9 | Does the AI get the records back after a memory reset (a hook, or the fallback written into the note)? | R2.2 |
| C10 | Does the project record the guide version it was set up from, and say the guide isn't read again unless you ask? | R2.7 |

## Proof and checking
| ID | Plain question | Rule |
|---|---|---|
| C11 | Do finished steps have proof written beside them? | R3.8 |
| C12 | Have the important tests been shown to FAIL when something is deliberately broken (plant and control)? | R3.1 |
| C13 | Are tests for AI-written code written or checked by someone other than the writer? | R3.2 |
| C14 | Is there a set of known right answers for the main outputs (or N/A, with a reason)? | R3.3 |
| C15 | Are "zero" or empty results treated as alarms where they could hide a failure? | R3.4 |
| C16 | Is each item tracked as code-complete, dev-verified and real-proven, with only real-proven counting for release? | R14 |
| C17 | Are records updated in the same change as the work, and are out-of-date documents treated as a real problem? | R15 |
| C39 | Is there a written verify procedure (run the real thing from a fresh copy, try a failing case, show the output), followed before every commit? | R3.9 |
| C40 | Is there a fast check (under ~2 minutes) that the AI runs before every commit (inside the sandbox on your own computer), that runs automatically on every commit (pre-commit check), in cloud sessions and in CI? | R3.10, R3.12, R3.13 |
| C41 | Are committed tests, hooks, settings and the check script protected against edits? | R3.11 |
| C46 | Does a pre-commit check refuse any commit while the fast check fails, whichever AI or person commits? | R3.13 |

## Review and agents
| ID | Plain question | Rule |
|---|---|---|
| C18 | Is work reviewed by a different AI or person, with proof for each problem found? | R4.1 |
| C19 | Are AI tasks briefed as clear, named tasks (never "make it pass")? | R4.2, R4.3 |
| C20 | Is it written down which AI model does which kind of job? | R4.4 |
| C21 | If several AIs work together: is there one lead and one set of records, with only your words counting as approval? | R16, R11.3 |
| C42 | Are reviews capped (at most 5 minor points, one review round plus one verification round), and does the loop cap stop chained exceptions? | R4.1, R5.3 |
| C43 | Is the number of parallel sessions capped (3 by default, or a recorded number), and is there a look-back every few weeks? | R4.6, R4.8 |

## Keep working
| ID | Plain question | Rule |
|---|---|---|
| C22 | Does every plan step have a "Done means" check the AI works to? | R13.1, R4.3 |
| C23 | When you order a long unattended run, is it enforced (a Stop hook, a loop or a scheduled task) with a real spending limit, and is the fallback written where the tool can't? | R13.4-R13.7 |
| C24 | Does each stretch of work end with what's running, what's next and what's needed from you? | R13.3 |
| C45 | If the code is on GitHub or similar: do the checks run there on every change, is the main branch protected, and do changes to tests and settings need your review? | R3.12 |

## Safety
| ID | Plain question | Rule |
|---|---|---|
| C25 | Are dangerous commands blocked by deny rules (mass delete, force-push, history rewrite, discarding work, merging, disk erase, reading secret files)? | R7.4, R7.5, R8.6 |
| C44 | Is the AI's command sandbox on where the tool offers one (or a separate account or VM where it doesn't), and is the always-on note short, with a reason for each rule? | R7.3, R1.6 |
| C26 | Are check exceptions exact single lines, never whole files without your approval? | R5.2 |
| C27 | Is the AI told to stay inside the project and stop only what it started? | R6.1, R6.5 |
| C28 | Are AIs that read web pages or outside files told to treat them as information, never orders, with least access and a sandbox where possible? | R7 |
| C29 | Are passwords and keys kept out of code, chat, logs and links? | R8.5 |
| C30 | Is there a known-good copy (a tag or backup) and a way to undo each change? | R8.6 |
| C31 | Do security-weakening changes need your informed yes, clearly labelled? | R9 |

## Owner and operations
| ID | Plain question | Rule |
|---|---|---|
| C32 | Do questions come to you in one daily list, each with a ready answer and a safe default? | R10.3 |
| C33 | Are legal questions logged for you, never answered by the AI as fact, and are marketing claims checked against a banned list? | R10.5 |
| C34 | Is there a postmortem habit for misses, and are dependencies pinned with their sources recorded? | R8.1, R8.4 |

## Data and scraping tools only
| ID | Plain question | Rule |
|---|---|---|
| C35 | Does every run check freshness, volume, field fill, page layout and block pages, per source? | PIPELINES P1 |
| C36 | Does every run include a known-match control per source, plus a weekly golden set? | P2 |
| C37 | Do unclassifiable records go to review, and are missed runs reported as MISSED? | P3 |
| C38 | Is there a rule for where captured personal data is stored, who sees it, and when it's deleted? | P4 |

<!-- END OF FILE: checklists/SETUP_CHECKLIST.md -->
