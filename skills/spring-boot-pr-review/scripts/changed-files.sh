#!/usr/bin/env bash
# List files changed versus a base branch, grouped by Spring layer.
# Usage: changed-files.sh [base-branch]   (default: main)
set -euo pipefail

BASE="${1:-main}"

if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  echo "Not inside a git repository." >&2
  exit 1
fi

FILES="$(git diff --name-only "${BASE}...HEAD")"
if [ -z "$FILES" ]; then
  echo "No changes versus ${BASE}."
  exit 0
fi

group() {
  local title="$1" pattern="$2"
  local matches
  matches="$(printf '%s\n' "$FILES" | grep -E "$pattern" || true)"
  if [ -n "$matches" ]; then
    echo "## ${title}"
    printf '%s\n' "$matches"
    echo
  fi
}

group "Controllers"   '(Controller|Resource|Api)\.java$'
group "Services"      'Service(Impl)?\.java$'
group "Repositories"  '(Repository|Dao)\.java$'
group "Config"        '(Config|Configuration|Properties)\.java$|application.*\.(yml|yaml|properties)$'
group "Migrations"    'db/migration|\.sql$|changelog'
group "Tests"         '/src/test/'

echo "## All changed files"
printf '%s\n' "$FILES"
