#!/usr/bin/env bash
# Copies your current ~/.claude skills + CLAUDE.md back into this repo, then commits and pushes.
# Run after installing or editing skills on any machine.
set -euo pipefail
repo="$(cd "$(dirname "$0")" && pwd)"
cd "$repo"
for d in "$HOME"/.claude/skills/*/; do
  name="$(basename "$d")"
  [ "$name" = "synced" ] && continue   # Claude-internal folder, not a skill
  rm -rf "skills/$name"
  cp -rL "$d" "skills/$name"
done
cp "$HOME/.claude/CLAUDE.md" CLAUDE.md
git add -A
if git diff --cached --quiet; then echo "Nothing changed."; exit 0; fi
git commit -m "Sync skills from $(hostname)"
git push
