# {{PROJECT_NAME}} — CLAUDE.md

> Brain of the project. Facts only, keep under 200 lines. Procedures go to skills. Path-specific rules go to .claude/rules/. Machine-only notes go to CLAUDE.local.md.

## Project
- Name: {{PROJECT_NAME}}
- Goal: {{ONE_LINE_GOAL}}
- Domain: {{DOMAIN}}
- Client: {{CLIENT}}
- Stage: {{prototype|production}}

## Rules (follow every time)
- Write production-ready, typed code from day one. No dead or placeholder code.
- Never commit secrets. They live in env vars; see @.claude/rules/security.md
- Conventional Commits. Never force-push to {{MAIN_BRANCH}}.
- Reuse existing patterns/components before adding a dependency — ask first.
- Icons: {{ICON_LIBRARY}}. UI conventions: {{UI_CONVENTIONS}}.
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
