#!/usr/bin/env bash
# Installs these skills + CLAUDE.md into ~/.claude (macOS / Linux / Git Bash / cloud sessions).
# Usage:  ./install.sh [--skip-browser]
set -euo pipefail
repo="$(cd "$(dirname "$0")" && pwd)"
skills_dir="$HOME/.claude/skills"
mkdir -p "$skills_dir"

for d in "$repo"/skills/*/; do
  name="$(basename "$d")"
  rm -rf "${skills_dir:?}/$name"
  cp -r "$d" "$skills_dir/$name"
  echo "  skill: $name"
done

md="$HOME/.claude/CLAUDE.md"
if [ -f "$md" ] && ! cmp -s "$md" "$repo/CLAUDE.md"; then
  cp "$md" "$md.bak"
  echo "  backed up existing CLAUDE.md -> CLAUDE.md.bak"
fi
cp "$repo/CLAUDE.md" "$md"
echo "  CLAUDE.md installed"

if [ "${1:-}" != "--skip-browser" ] && command -v npm >/dev/null; then
  echo "Installing agent-browser CLI + Chrome..."
  npm i -g agent-browser && agent-browser install
fi
echo "Done. Restart Claude Code to load the skills."
