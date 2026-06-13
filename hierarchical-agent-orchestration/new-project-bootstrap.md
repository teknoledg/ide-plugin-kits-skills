<!--
Copyright (c) Timothy R. McGuckin 2026. All Rights Reserved.
Copyright (c) Teknoled-G Limited, 2026 #16749208. All Rights Reserved.
-->

# New project bootstrap

## Install (any Cursor user)

From `agent-orchestration-plugin` package:

```bash
node scripts/install.mjs --global              # once per machine (~/.cursor)
node scripts/install.mjs --project /path/to/app
```

Or: `npm run install:all` · See package `INSTALL.md`.

## Files created by installer

```text
~/.cursor/skills/hierarchical-agent-orchestration/
~/.cursor/rules/agent-*.mdc
~/.cursor/hooks.json + hooks/

[path/to/app]/.cursor/agent-charter.md
[path/to/app]/.cursor/agent-orchestration.manifest.json
[path/to/app]/AGENTS.md
[path/to/app]/logs/agent-orchestration/status/
[path/to/app]/scripts/agent-orchestration/write-status.mjs
```

## agent-charter.md template

```markdown
# Agent charter — [PROJECT_NAME]

**Version:** 1.0
**Minimum completeness to ship:** 75

## Goal

[One paragraph]

## In scope

[Table or paragraph]

## Out of scope

[Explicit non-goals]

## Verify command

`npm run verify`

## Status interval

30m (or: phase-end only)

## Teams enabled

Discovery, Architecture, Implementation (frontend, backend), Documentation, Verification
```

## Enable global skill

In Cursor: ensure `~/.cursor/skills/hierarchical-agent-orchestration/` exists. Director sessions `@hierarchical-agent-orchestration`.

## First run

1. Director fills charter.
2. `explore` Discovery → status `00-charter.md` archived, LATEST updated.
3. User sets `/loop 30m` if interval reporting wanted.

## Reference implementation

Standalone package: `agent-orchestration-plugin/` in the TheUnchained monorepo.

```bash
cd agent-orchestration-plugin
./bin/install.sh /path/to/target-app
```
