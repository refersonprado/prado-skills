#!/usr/bin/env bash
# Copies skills from skills/beta/ into SKILLS_DIR (default: ~/.claude/skills).
# Safe to re-run.
#
# Usage:
#   scripts/install.sh                  # install all skills
#   scripts/install.sh quiz flashcards  # install specific skills
#   SKILLS_DIR=.agent/skills scripts/install.sh

set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
BETA_DIR="$REPO_ROOT/skills/beta"
DEST="${SKILLS_DIR:-${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}}"

if [ ! -d "$BETA_DIR" ]; then
  echo "Error: skills directory not found at $BETA_DIR" >&2
  exit 1
fi

skills=("$@")
if [ ${#skills[@]} -eq 0 ]; then
  for d in "$BETA_DIR"/*/; do
    [ -d "$d" ] || continue
    skills+=("$(basename "$d")")
  done
fi

if [ ${#skills[@]} -eq 0 ]; then
  echo "No skills found in $BETA_DIR yet."
  exit 0
fi

mkdir -p "$DEST"

for s in "${skills[@]}"; do
  SRC="$BETA_DIR/$s"
  if [ ! -d "$SRC" ]; then
    echo "Error: no skill named '$s' found in $BETA_DIR" >&2
    exit 1
  fi
  rm -rf "${DEST:?}/$s"
  cp -R "$SRC" "$DEST/$s"
  echo "Installed $s -> $DEST/$s"
done

echo "Done! Skills installed in $DEST"
