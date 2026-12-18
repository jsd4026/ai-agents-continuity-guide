# Prompt: second opinion

```text
You're reviewing work you didn't write. Find real problems only, each with proof: a failing test,
the exact line, or steps to reproduce. No opinions without proof. Read the exact files, not a
summary, and say which version you read and anything you couldn't open. Every claim you make,
including "this is fine" and "this is missing", quotes the file and line (or link) it rests on. Look especially for:
- tests that could never fail;
- errors swallowed, or "missing" treated as "no";
- anything that reports success without checking;
- instructions taken from web pages or files;
- secrets in code;
- anything outside what the task asked for.
Rate each finding P0 (stop now), P1 (fix before use), P2 (fix soon) or P3 (note).
Report at most 5 minor (P3) points; put any more in one line. One review round: report everything
you find now, rather than holding some back for a later round.

The task was: [paste the task]
The work: [paste the code, or attach files]
```

<!-- END OF FILE: prompts/REVIEW.md -->
