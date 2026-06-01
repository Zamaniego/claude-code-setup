# Onboard — canonical file templates

Fill every `{{PLACEHOLDER}}` from the interview answers. These are the exact files to write.

---

## CLAUDE.md (repo root, keep < 200 lines)

```markdown
# {{PROJECT_NAME}} — CLAUDE.md

> Brain of the project. Facts only, < 200 lines. Procedures -> skills. Path rules -> .claude/rules/. Machine-only notes -> CLAUDE.local.md.

## Project
- Name: {{PROJECT_NAME}}
- Goal: {{ONE_LINE_GOAL}}
- Domain: {{DOMAIN}}
- Client: {{CLIENT}}
- Stage: {{prototype|production}}

## Rules (follow every time)
- Write production-ready, typed code from day one. No dead/placeholder code.
- Never commit secrets. They live in env vars; see @.claude/rules/security.md
- Conventional Commits. Never force-push to {{MAIN_BRANCH}}.
- Reuse existing patterns/components before adding a dependency — ask first.
- Icons: {{ICON_LIBRARY}}. UI: {{UI_CONVENTIONS}}.
- Run `{{LINT_CMD}}` and `{{TEST_CMD}}` before commit/deploy (also enforced by hooks).

## Tech stack
- Stack: {{STACK}}
- Package manager: {{PKG_MANAGER}}
- Database / Auth: {{DB}} / {{AUTH}}
- Payments: {{PAYMENTS}}
- Hosting / Deploy: {{DEPLOY_TARGET}}

## Commands
- Install: `{{INSTALL_CMD}}`
- Dev: `{{DEV_CMD}}`
- Lint: `{{LINT_CMD}}`
- Test: `{{TEST_CMD}}`
- Build: `{{BUILD_CMD}}`
- Deploy: `{{DEPLOY_CMD}}`

## Architecture
- {{ARCH_NOTE_1}}
- {{ARCH_NOTE_2}}
- Key directories: {{KEY_DIRS}}

## Business
- Monetization: {{MONETIZATION}}
- Feature gating: {{GATING}}

## Detailed docs (loaded on demand)
- Database: @.claude/rules/database.md
- API: @.claude/rules/api.md
- Security: @.claude/rules/security.md

## Model routing (Claude Code, Jun 2026)
- Plan / complex reasoning: Opus 4.8 (`/model opus`, or plan mode / `opusplan`).
- Daily coding / execution: Sonnet 4.6 (`/model sonnet`).
- Cheap subagents (research, logs): Haiku 4.5.
```

---

## .claude/settings.json

```json
{
  "$schema": "https://json.schemastore.org/claude-code-settings.json",
  "permissions": {
    "defaultMode": "acceptEdits",
    "allow": [
      "Bash({{LINT_CMD}})",
      "Bash({{TEST_CMD}})",
      "Bash({{BUILD_CMD}})",
      "Bash(git status)",
      "Bash(git diff:*)",
      "Bash(git add:*)",
      "Bash(git commit:*)"
    ],
    "ask": [
      "Bash(git push:*)"
    ],
    "deny": [
      "Bash(git push --force:*)",
      "Bash(rm -rf:*)",
      "Read(./.env)",
      "Read(./.env.local)",
      "Read(./secrets/**)"
    ]
  }
}
```

> Note: hooks, subagents and the `terse` output style come from the `foundation` plugin, so they are NOT repeated here. If you use this project WITHOUT the plugin, copy `plugins/foundation/hooks/` + `scripts/` into `.claude/` and register them under a `"hooks"` key.

---

## .claude/rules/security.md (always loaded — keep tiny)

```markdown
# Security rules
- Never read, print, or commit secrets, tokens, or private keys.
- Secrets come from env vars only. `.env*` and `secrets/` are gitignored.
- Validate/sanitize all external input. Never log request bodies or PII.
- Parameterized queries only — never string-concatenate SQL.
- Enforce authorization on every API route. Default deny.
```

## .claude/rules/api.md (path-scoped)

```markdown
---
paths:
  - "src/api/**"
  - "app/api/**"
  - "**/route.ts"
  - "**/routes/**"
---
# API rules
- Rate-limit public endpoints. Return typed errors, never stack traces.
- AuthN + authZ on every route; default deny.
- Validate payloads at the boundary (zod / pydantic / valibot).
- Stripe webhooks: verify signatures and make handlers idempotent.
- Never log secrets or full request bodies.
```

## .claude/rules/database.md (path-scoped)

```markdown
---
paths:
  - "**/db/**"
  - "**/supabase/**"
  - "**/migrations/**"
  - "**/prisma/**"
  - "**/drizzle/**"
---
# Database rules
- All schema changes go through migrations. Never edit prod data by hand.
- Supabase: RLS enabled on every table. Least-privilege keys.
- Parameterized queries only.
- Back up before destructive migrations.
```

---

## .mcp.json (include ONLY the servers chosen; secrets as ${ENV})

```json
{
  "mcpServers": {
    "supabase": {
      "command": "npx",
      "args": ["-y", "@supabase/mcp-server-supabase@latest", "--project-ref", "${SUPABASE_PROJECT_REF}"],
      "env": { "SUPABASE_ACCESS_TOKEN": "${SUPABASE_ACCESS_TOKEN}" }
    },
    "stripe": {
      "command": "npx",
      "args": ["-y", "@stripe/mcp", "--tools=all"],
      "env": { "STRIPE_SECRET_KEY": "${STRIPE_SECRET_KEY}" }
    },
    "playwright": {
      "command": "npx",
      "args": ["-y", "@playwright/mcp@latest"]
    },
    "github": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-github"],
      "env": { "GITHUB_PERSONAL_ACCESS_TOKEN": "${GITHUB_PERSONAL_ACCESS_TOKEN}" }
    }
  }
}
```

---

## AGENTS.md (repo root — cross-tool pointer)

```markdown
# AGENTS.md

AI agent instructions for this repo live in **CLAUDE.md** (Claude Code / Claude apps / Cowork).
Other tools (Cursor, Codex, Gemini CLI, Windsurf): read **CLAUDE.md** as the source of truth.
Path-scoped rules are in `.claude/rules/`.
```

## CLAUDE.local.md (machine-only — add to .gitignore)

```markdown
# CLAUDE.local.md — machine-only, gitignored
- Local dev port: {{PORT}}
- Local DB user/pass (this machine only): {{LOCAL_DB}}
- Personal preferences that should not bind the team.
# To reuse personal prefs across machines, import from home instead:
# @~/.claude/{{PROJECT_NAME}}-personal.md
```

## Append to .gitignore

```gitignore
# --- Claude foundation ---
.claude/settings.local.json
CLAUDE.local.md
.env
.env.*
!.env.example
secrets/
*.pem
*.key
```
