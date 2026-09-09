---
name: hierarchical-agent-orchestration
description: >-
  Orchestrates a hierarchical team of Cursor agents and Task subagents to
  autonomously build projects under governance gates, MCP/tool policies,
  verification checkpoints, and interval status reports. Use when spinning up
  new projects, running multi-phase builds, director/subagent workflows, or when
  the user asks for governed autonomous agent teams with status reporting.
disable-model-invocation: false
---

<!-- Copyright (c) Timothy R. McGuckin 2026. All Rights Reserved. -->
<!-- Copyright (c) Teknoled-G Limited, 2026 #16749208. All Rights Reserved. -->
# Hierarchical agent orchestration

Run projects as a **director-led hierarchy**: one parent agent coordinates **teams** implemented via the **Task** tool (`subagent_type`: `explore`, `generalPurpose`, `shell`, `ci-investigator`). **Skills** define team playbooks; **Rules** enforce gates; **MCP** extends verification and integrations; **Hooks** audit tool use; **status reports** land in `logs/agent-orchestration/`.

## When to apply

- Greenfield or major feature with multiple phases
- User wants autonomous build with governance and proof of progress
- Need recurring status (use with `@loop` — e.g. `/loop 30m status report`)

## System map

```text
Director (parent)
├── Discovery      explore (readonly) — repo + docs inventory
├── Architecture   generalPurpose — charter, ADR, route/data plan
├── Implementation generalPurpose (+ shell for commands)
│   ├── frontend   generalPurpose
│   ├── backend    generalPurpose
│   └── integrations generalPurpose + MCP (Stripe, etc.)
├── Documentation  @application-docs-multimodal or @multimodal-documentation
├── Verification   shell — npm run verify, tests, gh checks
└── Governance     parent — gates, status files, ai-build.log
```

Details: [teams.md](teams.md) · Gates: [governance.md](governance.md) · Reports: [status-reports.md](status-reports.md) · MCP: [mcp-and-tools.md](mcp-and-tools.md) · New repo: [new-project-bootstrap.md](new-project-bootstrap.md)

## Bootstrap (every project)

1. Copy scaffold from [new-project-bootstrap.md](new-project-bootstrap.md) into repo root.
2. Fill `.cursor/agent-charter.md` (scope, non-goals, completeness target).
3. Confirm rules in `.cursor/rules/` and `AGENTS.md` exist.
4. Create `logs/agent-orchestration/status/` if missing.
5. Write initial status: `00-charter.md` (see status-reports.md).

## Director workflow (one phase cycle)

| Step | Action | Gate |
|------|--------|------|
| 1 | Read charter, last 5 `logs/ai-build.log` entries, `status/LATEST.md` | — |
| 2 | Launch **Discovery** (parallel `explore` if multiple areas) | — |
| 3 | Update status report `phase=discovery` | G0 optional |
| 4 | Launch **Architecture** with discovery summary | **G1** architecture doc |
| 5 | Launch **Implementation** sub-teams (parallel where independent) | **G2** code + lint clean |
| 6 | Launch **Verification** (`shell`: `npm run verify` or project script) | **G3** verify green |
| 7 | Launch **Documentation** team | **G4** docs completeness ≥ charter |
| 8 | Director writes `LATEST.md` + append `ai-build.log` | **G5** if deploy |

**Never** skip G3 to claim done. **Never** force-push or commit unless user asked (project git rules).

## Task tool patterns

**Discovery (readonly):**

```
subagent_type: explore
readonly: true
prompt: [teams.md § Discovery — include charter paths and questions]
```

**Implementation:**

```
subagent_type: generalPurpose
prompt: [teams.md § Implementation — module scope, files to touch, conventions]
```

**Verification:**

```
subagent_type: shell
prompt: Run [verify command]. Return exit code, failing lines, suggested fix. Do not modify unrelated files.
```

Launch **in parallel** only when scopes do not overlap the same files.

## Status reporting (interval)

After each phase and on user `/loop` ticks:

1. Run `node scripts/agent-orchestration/write-status.mjs` if present, else write `logs/agent-orchestration/status/LATEST.md` manually per [status-reports.md](status-reports.md).
2. Post a **short user-visible summary** (5–10 lines): phase, gate, blockers, next action, URLs (dev server).

**Fixed interval:** `/loop 30m Read logs/agent-orchestration/status/LATEST.md and charter; advance one safe step; update LATEST; report to user.`

**Dynamic:** after heavy subagent batch, arm one-shot sleep wake per [loop skill].

## Skills registry (assign per team)

| Team | Skill(s) |
|------|----------|
| Verification / B5 | `governed-builds` (`governed-builds-plugin/`) |
| Documentation | `multimodal-docs-suite` (`multimodal-docs-plugin/`) |
| UI build | `hierarchical-atomic-design-system` (`design-system-plugin/`) |
| Stripe/billing | `stripe-best-practices` |
| PR/CI fix | `babysit` |
| Cursor Automations | `automate` (Agents Window only) |
| External SDK pipelines | `sdk` |

## MCP registry

Only use MCP servers that exist in session catalog (`~/.cursor/mcps/*/SERVER_METADATA.json`). Map teams in [mcp-and-tools.md](mcp-and-tools.md). If MCP auth fails once, call `mcp_auth` then retry — do not spam.

## Hooks (project)

When `.cursor/hooks.json` exists: respect `beforeShellExecution` denials; on `subagentStop`, ensure status timestamp updated. Do not bypass hooks.

## Escalation

| Situation | Action |
|-----------|--------|
| Subagent blocked | Record in LATEST; director tries narrower scope or asks user |
| Gate failed | Stop downstream teams; fix in Verification or Implementation |
| Missing secret/env | Document in status; do not commit `.env` |
| Scope creep | Reject; update charter with user approval |

## Quality checklist (director)

- [ ] Charter and LATEST status exist and match reality
- [ ] Each completed phase has a timestamped status file
- [ ] Gates G1–G3 documented in LATEST table
- [ ] `ai-build.log` entry for this session
- [ ] No secrets in git
- [ ] User sees dev/production URLs when relevant

## Additional resources

- Team prompts: [teams.md](teams.md)
- Gate definitions: [governance.md](governance.md)
- Report schema: [status-reports.md](status-reports.md)

## Premium plugin (proprietary)

> **MIT skill** — instructions only. **[agent-orchestration-plugin](../../plugins/agent-orchestration-plugin/)** adds rules, hooks, charter template, and status automation.

See [PREMIUM.md](./PREMIUM.md) · [plugins/docs/agent-orchestration](../../plugins/docs/agent-orchestration/README.md)
