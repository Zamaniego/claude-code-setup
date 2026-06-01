---
name: refine
description: Review the current project and improve its .claude foundation from what was learned. Use after a few work sessions, when Claude repeats mistakes, when CLAUDE.md drifts from reality, or when the user says refine, improve setup, "mejora la estructura", or "auto-mejora".
---

# Refine — self-improvement loop

Improve the project's memory and rules from real signal. Be surgical. Never bloat. Always show a diff and get approval before writing.

## 1 — Gather signal
```!
echo "Recent commits:"; git log --oneline -20 2>/dev/null
echo "CLAUDE.md size:"; wc -l CLAUDE.md 2>/dev/null
echo "Rules:"; ls -1 .claude/rules/ 2>/dev/null
```
Also review, from THIS session: corrections the user repeated, rules Claude violated, failing/flaky tests, and any command or gotcha discovered.

## 2 — Propose changes (show them first)
- **Promote** durable facts learned this session into `CLAUDE.md` or `.claude/rules/` — one specific line each ("use 2-space indent", not "format well").
- **Demote** any procedure that crept into `CLAUDE.md` into a skill or a path-scoped rule.
- **Delete** stale or contradicted lines. For every kept line ask: "would removing this cause a mistake?" If not, cut it.
- **Harden** anything that must happen every time into a hook (tell the user — deterministic beats advisory).
- Keep `CLAUDE.md` under 200 lines; move detail into `@imports` / rules.

## 3 — Machine-only learnings
Per-machine notes (ports, local creds, personal prefs) go to `CLAUDE.local.md`, never to `CLAUDE.md`.

## 4 — Apply and record
After approval: write the changes, then print a short changelog of what moved/added/removed. Suggest committing the `.claude` updates (not the local files).

> Tip: Claude Code's auto-memory also records notes per project automatically. `/refine` is the deliberate, reviewed pass on top of that.
