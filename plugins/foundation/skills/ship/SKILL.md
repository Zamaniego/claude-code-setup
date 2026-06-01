---
name: ship
description: Build, lint, test and deploy in one guarded flow. Use when the user says ship, deploy, release, or "sube a producción". Stops on the first red step.
argument-hint: "[environment]"
allowed-tools: Bash
---

# Ship — guarded release

Use the project's real commands from `CLAUDE.md`. Run in order; STOP and report on the first failure.

1. **Clean tree** — `git status --porcelain`. If there are uncommitted changes, list them and ask whether to continue.
2. **Lint** — run the project lint command.
3. **Test** — run the project test command. If red, stop. (The pre-deploy hook will also block deploys with failing tests.)
4. **Build** — run the build command.
5. **Deploy** — run the deploy command for environment `$1` (default: `staging`). Never deploy straight to production without explicit confirmation.
6. **Report** — print the deploy URL, the deployed commit (`git rev-parse --short HEAD`), and a one-line summary.

Never bypass the pre-deploy guard. If it blocks, fix the cause; do not disable the hook.
