#!/usr/bin/env bash
# SessionStart: surface git context so Claude knows where you left off.
# stdout is added to the session context. Always exits 0 (non-blocking).
set -uo pipefail

branch=$(git rev-parse --abbrev-ref HEAD 2>/dev/null || echo "no-git")
last=$(git log -1 --pretty='%h %s' 2>/dev/null || echo "no commits yet")
dirty=$(git status --porcelain 2>/dev/null | wc -l | tr -d ' ')

ctx="Branch: ${branch} | Last commit: ${last} | Uncommitted files: ${dirty}"

if command -v jq >/dev/null 2>&1; then
  jq -n --arg c "$ctx" \
    '{hookSpecificOutput: {hookEventName: "SessionStart", additionalContext: $c}}'
else
  printf '%s\n' "$ctx"
fi
exit 0
