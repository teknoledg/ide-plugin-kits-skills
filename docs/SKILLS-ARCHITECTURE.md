# Skills Architecture

## Purpose

This repository is the canonical public distribution surface for Teknoled-G agent capabilities that can be expressed as portable skills. The hierarchy deliberately separates **knowledge and methodology** from **execution and enforcement**.

## Capability hierarchy

```text
repository
├── skills/        portable instructions and methodology
├── agents/        delegated roles that compose skills
├── tools/         executable helpers
├── mcp/           external capability interfaces
├── rules/         persistent policy
├── hooks/         lifecycle enforcement and audit
├── bundles/       installable combinations
├── catalog/       machine-readable discovery metadata
└── docs/          standards and architecture
```

### Skill

A skill teaches an agent how to perform a bounded capability. Every production skill must contain `SKILL.md` with at minimum `name` and `description` frontmatter. Supporting references, examples, templates and scripts stay inside the skill folder when they are intrinsic to that capability.

### Agent

An agent is a role with authority, scope and handoff rules. Agents should compose skills rather than duplicate skill instructions.

### Tool

A tool performs deterministic work: CLI, script, API adapter or local executable. Skills may describe when to use a tool, but implementation belongs under `tools/` or a commercial plugin.

### MCP

MCP exposes external systems or capabilities. Server manifests and non-secret configuration guidance belong under `mcp/`. Secrets never belong in this repository.

### Rule

Rules are always-on constraints, policy or project conventions. They are separate from skills so methodology remains portable.

### Hook

Hooks enforce policy before/after agent or tool events and can write evidence or receipts. Hooks are an enforcement layer, not the methodology itself.

### Bundle

A bundle declares a coherent installable product made from skills plus optional agents/tools/rules/hooks/MCP. Bundles should reference canonical components; they must not fork them.

## Skill folder contract

```text
skills/<slug>/
├── SKILL.md              required
├── README.md             optional human landing page
├── references/           optional deep reference material
├── examples/             optional worked examples
├── templates/            optional copyable templates
├── scripts/              optional deterministic helpers
├── assets/               optional non-secret static assets
├── PREMIUM.md            optional commercial extension pointer
└── LICENSE               optional per-skill licence notice
```

Existing skills may keep flat supporting Markdown files while they are migrated. New skills should prefer the structured subfolders above once a skill has more than two support files.

## Taxonomy

Folders under `skills/` remain flat for agent discovery. Classification lives in `catalog/skills.json`.

Canonical domains:

- `governance`
- `orchestration`
- `design-engineering`
- `documentation`
- `security-identity`
- `privacy-data`
- `delivery-devops`
- `product-operations`
- `research-intelligence`
- `memory-context`

A skill may have one primary domain and multiple tags.

## Naming

Use stable lower-kebab-case capability names. Prefer capability names over product names. Product names belong in `commercialExtension` metadata where appropriate.

Good: `hierarchical-agent-orchestration`, `governed-builds`, `ui-motion`.

Avoid creating separate skills for tiny prompt variations. Split only when a capability has its own activation criteria, procedure, acceptance criteria and reusable value.

## Quality gate for a public skill

A skill is `stable` only when it has:

1. Clear activation criteria in the description.
2. Explicit scope and non-goals.
3. A deterministic or auditable workflow where possible.
4. Verification / acceptance criteria.
5. Safe handling of secrets, writes and destructive actions.
6. No references to unavailable private paths as required dependencies.
7. No `TBD`, placeholder instructions or fake commands.
8. A valid licence posture.

Use `experimental` or `candidate` in the catalog until those conditions are met.

## Open-core boundary

Public skills contain the transferable method. Commercial CursorPluginKits components can add executable enforcement such as rules, hooks, scaffolds, CI, CLIs, dashboards, hosted services and managed MCP integrations. Public skills must remain useful without the commercial layer.

## Current migration

The seven existing root-level skills are moved under `skills/` without changing their contents. Their existing supporting files travel with them. The installer and root README are updated to use the canonical path.

The next extraction pass should review the CursorPluginKits monorepo/site for reusable capabilities that currently exist only as plugins, rules, hooks or internal methods. Candidates should be added to the catalog first, then promoted to a real skill only after their `SKILL.md` contract is complete.
