#!/bin/bash
# Links the files in this repo to the places where coding agents look for them.
# A file that is already there is renamed to a backup, never deleted.
#
# Usage: scripts/install.sh [--dry-run] <projects-folder>
set -euo pipefail

usage="Usage: scripts/install.sh [--dry-run] <projects-folder>"
dry_run=0
if [ "${1:-}" = "--dry-run" ]; then
  dry_run=1
  shift
fi
if [ $# -ne 1 ] || [ ! -d "$1" ]; then
  echo "$usage" >&2
  exit 1
fi

repo="$(cd "$(dirname "$0")/.." && pwd)"
projects="$(cd "$1" && pwd)"

run() {
  if [ "$dry_run" -eq 1 ]; then echo "  would run: $*"; else "$@"; fi
}

link() {
  local source="$1" target="$2"
  if [ -L "$target" ] && [ "$(readlink "$target")" = "$source" ]; then
    echo "Already linked: $target"
    return
  fi
  echo "Linking: $target"
  run mkdir -p "$(dirname "$target")"
  if [ -e "$target" ] || [ -L "$target" ]; then
    run mv "$target" "$target.backup-$(date +%Y%m%d%H%M%S)"
  fi
  run ln -s "$source" "$target"
}

link "$repo/AGENTS.md" "$projects/AGENTS.md"
link "$repo/statusline-command.sh" "$HOME/.claude/statusline-command.sh"

echo
echo "For Claude Code, $projects/CLAUDE.md should contain these two lines:"
echo "  @AGENTS.md"
echo "  @AGENTS.local.md"
echo "The second one loads your private rules, if you have any."
