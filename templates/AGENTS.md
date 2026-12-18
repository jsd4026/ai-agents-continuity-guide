# AGENTS.md

This project's always-on note is CLAUDE.md. Read it first: it holds the start records to read, the "Done means" rule and pointers to every record. Order of authority: the owner's own words, then DECISIONS.md, then RULES.md.

Tools without Claude Code's deny rules also follow these, because each one can lose work or leak secrets in a way that can't be undone:
- Don't run `git reset --hard`, `git checkout --`, `git restore`, `git clean`, `git stash drop`, `git rebase`, a force push, or `git commit --no-verify`, and don't merge pull requests.
- Don't read `.env` files, `~/.ssh`, cloud credential folders, or any other file the project keeps out of git.
- Don't delete folders with `rm -rf`; ask the owner.
- Before every commit, `scripts/check.sh` must pass; the pre-commit check enforces it.
