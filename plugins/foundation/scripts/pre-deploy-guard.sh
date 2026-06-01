#!/usr/bin/env bash
# PreToolUse(Bash): if the command is a real deploy, run tests first and block on failure.
# Conservative: only triggers on explicit deploy commands. Always allows if no test script.
set -uo pipefail
input=$(cat)

cmd=""
command -v jq >/dev/null 2>&1 && cmd=$(printf '%s' "$input" | jq -r '.tool_input.command // ""')

# Only guard recognised deploy commands
if ! printf '%s' "$cmd" | grep -Eiq '(^|[^a-z])(vercel( |$)|netlify deploy|npm run deploy|pnpm( run)? deploy|yarn deploy|eas (build|submit)|fly deploy|wrangler deploy|gcloud (app|run) deploy)|git push.*(prod|production|main)'; then
  exit 0
fi

proj="${CLAUDE_PROJECT_DIR:-$PWD}"
cd "$proj" 2>/dev/null || exit 0

# Pick a test command if one exists; otherwise allow (nothing to verify).
testcmd=""
if [ -f package.json ] && command -v jq >/dev/null 2>&1; then
  jq -e '.scripts.test' package.json >/dev/null 2>&1 && testcmd="npm test --silent"
fi
[ -z "$testcmd" ] && exit 0

log="${TMPDIR:-/tmp}/foundation_predeploy.log"
if eval "$testcmd" >"$log" 2>&1; then
  exit 0
fi

reason="Pre-deploy guard: tests are FAILING, deploy blocked. See $log . Fix the cause; do not disable the guard."
if command -v jq >/dev/null 2>&1; then
  jq -n --arg r "$reason" \
    '{hookSpecificOutput: {hookEventName: "PreToolUse", permissionDecision: "deny", permissionDecisionReason: $r}}'
  exit 0
else
  printf '%s\n' "$reason" >&2
  exit 2
fi
