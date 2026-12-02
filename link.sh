#!/usr/bin/env bash
# Lie chaque skill du dépôt dans ~/.agents/skills, puis dans ~/.claude/skills via ~/.agents.
set -euo pipefail
REPO="$(cd "$(dirname "$0")" && pwd)"
AGENTS="$HOME/.agents/skills"
CLAUDE="$HOME/.claude/skills"
mkdir -p "$AGENTS" "$CLAUDE"

for dir in "$REPO"/skills/*/; do
  name="$(basename "$dir")"
  [ -f "$dir/SKILL.md" ] || { echo "⚠️  $name : pas de SKILL.md, ignoré"; continue; }

  for target in "$AGENTS/$name" "$CLAUDE/$name"; do
    if [ -e "$target" ] && [ ! -L "$target" ]; then
      echo "⚠️  $target est un vrai dossier, ignoré"; continue 2
    fi
  done

  ln -sfn "${dir%/}" "$AGENTS/$name"                 # ~/.agents/skills → dépôt
  ln -sfn "../../.agents/skills/$name" "$CLAUDE/$name"  # ~/.claude/skills → ~/.agents/skills
  echo "✓ $name"
done
