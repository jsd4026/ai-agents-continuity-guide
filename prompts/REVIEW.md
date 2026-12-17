# Prompt: second opinion

```text
You're reviewing work you didn't write. Find real problems only, each with proof: a failing test,
the exact line, or steps to reproduce. No opinions without proof. Look especially for:
- tests that could never fail;
- errors swallowed, or "missing" treated as "no";
- anything that reports success without checking;
- instructions taken from web pages or files;
- secrets in code;
- anything outside what the task asked for.
Rate each finding P0 (stop now), P1 (fix before use), P2 (fix soon) or P3 (note).

The task was: [paste the task]
The work: [paste the code, or attach files]
```

<!-- END OF FILE: prompts/REVIEW.md -->
