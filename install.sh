#!/usr/bin/env bash
set -e

SKILL_DIR="$HOME/.claude/skills/touch-memory"
REPO="https://github.com/zhoushoujianwork/skill-touch-memory.git"

if [ -d "$SKILL_DIR/.git" ]; then
  echo "Updating touch-memory skill..."
  git -C "$SKILL_DIR" pull --ff-only
else
  echo "Installing touch-memory skill..."
  mkdir -p "$HOME/.claude/skills"
  git clone --depth=1 "$REPO" "$SKILL_DIR"
fi

echo "Done. Say '记住 X' or 'touch memory' in any Claude Code session to trigger."
