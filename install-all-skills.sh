#!/usr/bin/env bash
# Purpose: Install MIT skills from skills/ to ~/.cursor/skills/ (no plugins)
# Last modified: 2026-06-10 | Completeness: 100

set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
CURSOR_SKILLS="${HOME}/.cursor/skills"

SKILLS=(
  governed-builds
  hierarchical-agent-orchestration
  hierarchical-atomic-design-system
  ui-motion
  multimodal-passwordless-auth
  multimodal-docs-suite
  governed-delivery-generator
)

mkdir -p "$CURSOR_SKILLS"

for name in "${SKILLS[@]}"; do
  src="$ROOT/$name"
  dest="$CURSOR_SKILLS/$name"
  if [[ ! -d "$src" ]]; then
    echo "skip (missing): $src" >&2
    continue
  fi
  rm -rf "$dest"
  cp -R "$src" "$dest"
  echo "installed: $dest"
done

echo ""
echo "Done. ${#SKILLS[@]} skills → $CURSOR_SKILLS"
echo "Reload Cursor IDE, then @-invoke (e.g. @governed-builds)."
echo "Premium plugins (rules, hooks, scaffolds): ../plugins/ — proprietary."
