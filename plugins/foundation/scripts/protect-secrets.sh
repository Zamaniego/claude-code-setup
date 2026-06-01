#!/usr/bin/env bash
# PreToolUse(Read): block reading secret files. Allows *.example / *.sample / *.template.
set -uo pipefail
input=$(cat)

path=""
command -v jq >/dev/null 2>&1 && path=$(printf '%s' "$input" | jq -r '.tool_input.file_path // .tool_input.path // ""')
[ -z "$path" ] && exit 0

# Always allow documentation/sample files
case "$path" in
  *.example|*.sample|*.template|*.dist) exit 0 ;;
esac

case "$path" in
  *.env|*.env.local|*.env.*.local|*.env.production|*.env.development|*/secrets/*|*id_rsa*|*.pem|*.key|*.p12|*.keystore)
    reason="Blocked reading a secret file ($path). Secrets belong in env vars; see .claude/rules/security.md"
    if command -v jq >/dev/null 2>&1; then
      jq -n --arg r "$reason" \
        '{hookSpecificOutput: {hookEventName: "PreToolUse", permissionDecision: "deny", permissionDecisionReason: $r}}'
      exit 0
    else
      printf '%s\n' "$reason" >&2
      exit 2
    fi
    ;;
esac
exit 0
