---
name: verify
description: Run and check the real app or pipeline from a fresh copy before every commit (rule R3.9). Use before committing, and whenever asked to show that a change works.
---

# Verify (R3.9)

Follow these steps before every commit and attach the output to the commit or the runbook row.

1. **Fresh copy:** work from a clean checkout of the committed change, so nothing left over from earlier work hides a problem: `git worktree add .verify-tmp HEAD` (inside the project, so the sandbox allows it; add `.verify-tmp/` to `.gitignore`). Remove it afterwards with `git worktree remove .verify-tmp`.
2. **Test data only:** never real customer data, real accounts or live keys.
3. **Run the real thing:** [how to start this project's app or run its pipeline: the exact command].
4. **Exercise the changed part:** [how to reach the feature, page, command or source that changed].
5. **Try one failing case:** bad input, a missing file, a blocked source. It must fail clearly, not report success.
6. **Run the fast check:** `sh scripts/check.sh`, through the normal command tool so it runs inside the sandbox. It must pass before you commit.
7. **Show the proof:** paste the command output, counts or a screenshot of the app's own window. Say plainly what you could not check.

<!-- Install: replace the [bracketed] lines with this project's exact commands, then run this once and record the result. -->
