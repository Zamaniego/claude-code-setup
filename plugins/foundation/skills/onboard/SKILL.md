---
name: onboard
description: Run an interview to set up or upgrade a project's .claude foundation. Use when starting a new client or project, scaffolding CLAUDE.md and .claude settings/rules, or when the user says onboard, setup project, init structure, "configura el proyecto", or "arma la carpeta .claude".
argument-hint: "[project path]"
---

# Onboard a project — interview-driven .claude setup

Set up a state-of-the-art `.claude/` for THIS project by interviewing the user, then generating the files. The full file templates are in @reference.md — read it before writing anything. Keep `CLAUDE.md` under 200 lines.

## Step 1 — Detect (pre-fill, don't ask what you can read)
```!
echo "Files:"; ls -1 package.json pnpm-lock.yaml yarn.lock requirements.txt pyproject.toml go.mod Cargo.toml Gemfile 2>/dev/null
echo "Branch:"; git rev-parse --abbrev-ref HEAD 2>/dev/null
echo "Test script:"; [ -f package.json ] && (command -v jq >/dev/null 2>&1 && jq -r '.scripts | keys | join(", ")' package.json 2>/dev/null)
```

## Step 2 — Interview
Ask in small batches. Use the **AskUserQuestion** tool when available; otherwise ask conversationally. Pre-fill every answer you can from Step 1 and let the user confirm or correct:

1. Project **name**, one-line **goal**, **domain**, and **client**.
2. **Stack** + **package manager** (confirm what was detected).
3. **Commands**: install / dev / lint / test / build / deploy.
4. **Deploy target**, **database**, **auth**, **payments**.
5. **Monetization** + **feature gating**.
6. **Hard rules** — what must Claude NEVER do? Icon library / UI conventions. **Main branch** name.
7. **Secrets / sensitive paths** to protect, and which **MCP servers** to wire (Supabase, Stripe, Playwright, GitHub, ...).

## Step 3 — Generate
Using the templates in @reference.md, fill every `{{PLACEHOLDER}}` from the answers and create:

- `CLAUDE.md` (repo root) — under 200 lines, facts only.
- `.claude/settings.json` — permissions tuned to the project's commands.
- `.claude/rules/security.md`, `api.md`, `database.md` — keep the `paths:` scoping.
- `.mcp.json` — ONLY the servers chosen; secrets as `${ENV_VARS}`, never literals.
- `AGENTS.md` — cross-tool stub pointing to `CLAUDE.md`.
- `CLAUDE.local.md` — machine-only notes (ports, local creds).
- Append the foundation block to `.gitignore` (in @reference.md).

## Step 4 — Verify and hand off
- `wc -l CLAUDE.md` — confirm it is under 200 lines; trim if over.
- Print a tree of what you created + a 5-line summary.
- Tell the user: enable the terse style with `/config` if they want it, and run `/refine` after a few sessions so the setup keeps improving.

**Never** write real secrets into committed files. When unsure about a value, leave the `{{PLACEHOLDER}}` and tell the user what to fill.
