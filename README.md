# Teknoled-G Agent Skills

Portable, MIT-licensed skills for governed AI-assisted software delivery.

This repository is organised around a simple contract:

- `skills/` — portable `SKILL.md` capabilities. This is the public agent-facing surface.
- `agents/` — reusable agent-role definitions that compose skills.
- `tools/` — executable local/API helpers exposed to agents.
- `mcp/` — MCP server manifests and integration guidance.
- `rules/` — always-on policy and project governance.
- `hooks/` — lifecycle enforcement and audit hooks.
- `bundles/` — curated combinations of skills, agents, tools, rules, hooks and MCP.
- `catalog/` — machine-readable registry and taxonomy.
- `docs/` — architecture, authoring and contribution standards.

## Skills

| Domain | Skill | Purpose |
|---|---|---|
| Governance | [`governed-builds`](./skills/governed-builds/) | B0–B6 build, verify and release gates |
| Governance | [`governed-delivery-generator`](./skills/governed-delivery-generator/) | Bootstrap the governed delivery stack |
| Orchestration | [`hierarchical-agent-orchestration`](./skills/hierarchical-agent-orchestration/) | Director-led multi-agent delivery |
| Design Engineering | [`hierarchical-atomic-design-system`](./skills/hierarchical-atomic-design-system/) | Tokenised hierarchical UI systems |
| Documentation | [`multimodal-docs-suite`](./skills/multimodal-docs-suite/) | Governed multimodal specs and app manuals |
| Security & Identity | [`multimodal-passwordless-auth`](./skills/multimodal-passwordless-auth/) | Passwordless auth architecture and wiring |
| Design Engineering | [`ui-motion`](./skills/ui-motion/) | Accessible motion and interaction patterns |

## Install

Install every skill into Cursor:

```bash
./install-all-skills.sh
```

Or install one skill:

```bash
cp -R skills/governed-builds ~/.cursor/skills/governed-builds
```

The skills remain plain folders containing `SKILL.md`, so they can also be adapted to other agents that support the Agent Skills convention.

## Architecture

The public OSS layer is methodology, contracts and portable instructions. CursorPluginKits commercial plugins may add scaffolds, rules, hooks, CLIs, CI, MCP integrations and managed enforcement around the same methodology.

See [`docs/SKILLS-ARCHITECTURE.md`](./docs/SKILLS-ARCHITECTURE.md) and [`catalog/skills.json`](./catalog/skills.json).

## Distribution model

```text
Teknoled-G methodology
        │
        ▼
Agent Skills (MIT)
        │
        ├── Cursor
        ├── Claude / Agent Skills compatible runtimes
        ├── Codex / compatible adapters
        └── other coding agents
        │
        ▼
CursorPluginKits plugins
(rules · hooks · tools · MCP · CI · enforcement)
```

CursorPluginKits: https://cursorpluginkits.com/

Built by Teknoled-G Limited.
