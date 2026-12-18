# Your job as the owner (one page)

You don't need to understand the technical parts. Your AI sets them up and explains them. Your job is short:

| # | Your job | When | How long |
|---|---|---|---|
| 1 | **Say what you want**, in plain words: what it's for, who uses it, what must never happen | At the start, and when it changes | 15 minutes |
| 2 | **Approve the plan** the AI proposes | At setup, and at big changes | 5 minutes |
| 3 | **Answer the daily question list** (`OPEN_QUESTIONS.md`). Each question has a ready answer to paste back. | Once a day | 5-10 minutes |
| 4 | **Look for proof.** Every "done" step should have a proof line beside it. No proof means not done. Ask "show me the proof". | When the AI reports | 2 minutes |
| 5 | **Do the real-world check** when asked: try it on the real device, website or data (R14) | When the AI schedules one | Usually under an hour |
| 6 | **Set your standing orders**: budget, deadline, "keep going until X", anything off-limits. Say it plainly, for example "keep working until Friday 8 a.m. or 90% of my credits". | At the start; update any time | 5 minutes |
| 7 | **Keep a backup** you can go back to. Your AI sets it up; you confirm where it is. | At setup | 5 minutes |

## Things only you should ever do

- Type passwords, payment details and one-time codes.
- Approve spending money, publishing, deleting, or anything that can't be undone.
- Decide legal questions, and anything labelled **WEAKENS SECURITY**.

## Warning signs, and what to paste

| You notice... | Paste this |
|---|---|
| It stopped before a step was done | `Continue the runbook step until its "Done means" check passes, then tell me what's next.` (or [prompts/RESUME.md](../prompts/RESUME.md)) |
| It says "done" with no proof | `Show me the proof for that step: the test result, and that the test fails when the thing is broken.` |
| It's re-arguing something you settled | `Check DECISIONS.md. That's decided. Follow the register.` |
| It asks lots of small questions | `Decide those yourself within the spec and log them. Put only owner questions in the daily list.` |
| It seems confused or forgetful | `Read the start records named in the always-on note and tell me where things stand.` |
| Your daily tool says "nothing found" | `Prove the run worked: show today's known-match control and the per-site checks.` |

## What a finished setup looks like
After install, ask the AI to show you these. If any is missing, setup isn't finished.
- **The records exist:** the always-on note, `CONTEXT_BRIEF.md`, `DECISIONS.md` with a row saying which guide version was installed, and `RUNBOOK.md`.
- **A runbook row looks like this:** `| R-01 | Add the price export | REQ-03 | AI | - | check.sh passes; export matches known_prices.csv | NEXT | |`. Every step has a "Done means" check.
- **Proof the checks can fail:** a line like "Broke the price rounding on purpose: check.sh FAILED (1 failure). Restored it: PASSED." with the date.
- **The pre-commit check is on:** the AI tried to commit with a broken test and the commit was refused.
- **The safety settings are listed:** the blocked commands, and the sandbox or separate account it uses, in plain words.
- **What it needs from you:** a short list, each item with a ready answer.

<!-- END OF FILE: docs/YOUR_JOB.md -->
