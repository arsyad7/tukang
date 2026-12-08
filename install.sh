#!/usr/bin/env bash
# Symlink tukang skills into your Claude Code skills dir so they work as short
# commands (/audit, /adlc, ...) in every project. Edits in this repo apply live.
#
#   ./install.sh              install (link all skills)
#   ./install.sh --uninstall  remove links created by this script
#
# Target: $CLAUDE_CONFIG_DIR/skills, or ~/.claude/skills when unset.
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET="${CLAUDE_CONFIG_DIR:-$HOME/.claude}/skills"
mode="${1:-install}"

mkdir -p "$TARGET"

for dir in "$REPO"/skills/*/; do
  name="$(basename "$dir")"
  link="$TARGET/$name"
  src="${dir%/}"

  if [[ "$mode" == "--uninstall" ]]; then
    if [[ -L "$link" && "$(readlink "$link")" == "$src" ]]; then
      rm "$link" && echo "removed  $name"
    fi
    continue
  fi

  if [[ -L "$link" ]]; then
    if [[ "$(readlink "$link")" == "$src" ]]; then
      echo "ok       $name"; continue
    fi
    echo "skip     $name (symlink to $(readlink "$link") already exists)"; continue
  fi
  if [[ -e "$link" ]]; then
    echo "skip     $name ($link exists and is not a symlink; move it away first)"; continue
  fi
  ln -s "$src" "$link" && echo "linked   $name"
done

echo "target: $TARGET"
