---
name: commit
description: Stage, review and create a clean Conventional Commit. Use when the user says commit, "haz commit", or after a logical unit of work is done.
allowed-tools: Bash
---

# Commit — Conventional Commits

1. **Understand** — `git status` then `git diff` (and `git diff --staged`). Know what changed and why.
2. **Group** — one logical change per commit. If unrelated changes are mixed, stage and commit them separately.
3. **Message** — `type(scope): summary`
   - types: `feat`, `fix`, `refactor`, `perf`, `docs`, `test`, `chore`, `build`, `ci`
   - imperative mood, subject under 72 chars
   - add a body explaining WHY when the change is non-obvious
4. **Safety** — never stage secrets or local-only files; respect `.gitignore`. If a secret was about to be committed, stop and warn.
5. **Push** — only when asked. Never force-push to the main branch.
