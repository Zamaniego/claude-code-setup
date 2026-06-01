#!/usr/bin/env bash
# PreToolUse(Bash): hard-block destructive commands. Deterministic guardrail.
set -uo pipefail
input=$(cat)

cmd=""
if command -v jq >/dev/null 2>&1; then
  cmd=$(printf '%s' "$input" | jq -r '.tool_input.command // ""')
fi

deny() {
  reason="$1"
  if command -v jq >/dev/null 2>&1; then
    jq -n --arg r "$reason" \
      '{hookSpecificOutput: {hookEventName: "PreToolUse", permissionDecision: "deny", permissionDecisionReason: $r}}'
    exit 0
  else
    printf '%s\n' "$reason" >&2
    exit 2
  fi
}

case "$cmd" in
  *"rm -rf /"*|*"rm -rf ~"*|*"rm -rf ."*|*":(){:|:&};:"*|*"mkfs"*|*"dd if="*"of=/dev/"*)
    deny "Blocked a destructive command (foundation hook). If intentional, run it yourself outside Claude." ;;
esac

# Block force-push to protected branches
if printf '%s' "$cmd" | grep -Eq 'git +push' \
   && printf '%s' "$cmd" | grep -Eq '(--force([^-]|$)|--force-with-lease|[[:space:]]-f([[:space:]]|$))' \
   && printf '%s' "$cmd" | grep -Eq '\b(main|master|production|prod|release)\b'; then
  deny "Blocked force-push to a protected branch. Use a feature branch and open a PR."
fi

exit 0
