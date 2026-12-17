# Setup checklist

An agent scores a project against these items. Give each one **PASS / PARTIAL / FAIL / N/A**, with evidence: the file and line, or "not found". Copy the table into your report.

## Files (R1)

| ID | Check |
|---|---|
| C1 | An always-on note exists (`CLAUDE.md`, `AGENTS.md` or equivalent), under ~200 lines, naming the method version and pointing to the files below. |
| C2 | A context brief exists, holds current state only (no history), and is under ~15 pages. |
| C3 | A decision register exists, one row per decision, with ID, rule, Active/Superseded status, date and source. |
| C4 | A spec exists: numbered requirements, each with a pass/fail test, plus non-negotiable constraints and an out-of-scope list. |
| C5 | There is exactly one runbook or plan, with step IDs, owners and an evidence column. No competing plan elsewhere. |
| C6 | A lessons file exists and has been written to since the last correction or miss. |
| C7 | Old history is frozen and marked "not read by default". |

## Start and continuity (R2)

| ID | Check |
|---|---|
| C8 | The always-on note tells the agent to run the start ritual (read, summarise, next three steps, open items). |
| C9 | A reload hook or equivalent brings the files back after context compaction. |
| C10 | The owner's standing rulings live in files or memory that load automatically, not only in chat. |
| C11 | Recent finished steps have evidence recorded beside them. |

## Correctness and review (R3, R4)

| ID | Check |
|---|---|
| C12 | At least the high-risk checks have a recorded plant (must FAIL) and control (must PASS). |
| C13 | A known-answer set exists for the main outputs, or N/A with a reason. |
| C14 | Empty or zero results are treated as alarms where they could hide a failure. |
| C15 | Code is reviewed by an agent or person other than its writer, and findings cite evidence. |
| C16 | Builder briefs name the task, its requirement IDs and tests, and the files it may touch. No "make it pass" goals. |

## Safety and containment (R5, R6, R7)

| ID | Check |
|---|---|
| C17 | Deny rules or equivalent block destructive commands (mass delete, force-push, history rewrite, disk erase). |
| C18 | Scanner and check exceptions are exact-line, with reasons. No whole-file exemptions without the owner's approval. |
| C19 | Agents that read web pages or untrusted files run with least privilege, ideally sandboxed, and treat that content as data. |
| C20 | Agents are told to stay inside the project folder and stop only processes they started. |
| C21 | Secrets are kept out of code, chat, logs and URLs. |

## Owner and operations (R8, R10, R11)

| ID | Check |
|---|---|
| C22 | Owner questions are batched (daily), each with options, a paste-in answer and a safe default. |
| C23 | A postmortem template or practice exists for silent misses and failures. |
| C24 | Dependencies are pinned, and their sources recorded. |

## Pipelines only (PIPELINES.md)

| ID | Check |
|---|---|
| C25 | Every run checks freshness, volume against a baseline, field fill rates, a structure fingerprint, and block pages. |
| C26 | Every run includes at least one known-match control per source; the full golden set runs weekly and on code changes. |
| C27 | Unclassifiable records go to a review list; missed runs are reported as MISSED. |
| C28 | Personal data in raw captures has a recorded storage, access and deletion rule. |

**Aligned** means no FAIL on C1-C24 (and C25-C28 for pipelines), with every PARTIAL in the runbook with an owner.
