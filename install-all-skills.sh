#!/usr/bin/env bash
# Purpose: Install MIT skills from skills/ to ~/.cursor/skills/ (no plugins)
# Last modified: 2026-09-09 | Completeness: 100

set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
SKILL_ROOT="$ROOT/skills"
CURSOR_SKILLS="${HOME}/.cursor/skills"

SKILLS=(
  governed-builds
  governed-delivery-generator
  hierarchical-agent-orchestration
  hierarchical-atomic-design-system
  multimodal-docs-suite
  multimodal-passwordless-auth
  ui-motion
)

mkdir -p "$CURSOR_SKILLS"

installed=0
for name in "${SKILLS[@]}"; do
  src="$SKILL_ROOT/$name"
  dest="$CURSOR_SKILLS/$name"
  if [[ ! -f "$src/SKILL.md" ]]; then
    echo "skip (missing SKILL.md): $src" >&2
    continue
  fi
  rm -rf "$dest"
  cp -R "$src" "$dest"
  echo "installed: $dest"
  installed=$((installed + 1))
done

echo ""
echo "Done. $installed skills → $CURSOR_SKILLS"
echo "Reload Cursor IDE, then invoke the relevant skill."
echo "Public methodology: ./skills/"
echo "Commercial enforcement: https://cursorpluginkits.com/"
