#!/usr/bin/env bash
# PostToolUse(Edit|Write|MultiEdit): best-effort auto-format the file just touched.
# Always exits 0 (never blocks). Silently no-ops if no formatter is installed.
set -uo pipefail
input=$(cat)

path=""
command -v jq >/dev/null 2>&1 && path=$(printf '%s' "$input" | jq -r '.tool_input.file_path // ""')
[ -z "$path" ] && exit 0
[ -f "$path" ] || exit 0

case "$path" in
  *.js|*.jsx|*.ts|*.tsx|*.json|*.jsonc|*.css|*.scss|*.html|*.md|*.mdx|*.yaml|*.yml)
    command -v npx >/dev/null 2>&1 && npx --no-install prettier --write "$path" >/dev/null 2>&1 || true ;;
  *.py)
    command -v ruff  >/dev/null 2>&1 && ruff format "$path" >/dev/null 2>&1 || true
    command -v black >/dev/null 2>&1 && black -q "$path"   >/dev/null 2>&1 || true ;;
  *.go)
    command -v gofmt >/dev/null 2>&1 && gofmt -w "$path" >/dev/null 2>&1 || true ;;
  *.rs)
    command -v rustfmt >/dev/null 2>&1 && rustfmt "$path" >/dev/null 2>&1 || true ;;
esac
exit 0
