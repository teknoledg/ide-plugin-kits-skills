---
name: governed-delivery-generator
description: >-
  Bootstraps the full governed delivery stack — orchestration, atomic design system,
  multimodal passwordless auth, optional docs, and build gates. Use when starting a
  new project or running install-stack with design-system + auth + ship gates.
disable-model-invocation: false
---

# Governed delivery generator

One command bootstraps the consultancy plugin stack into a target repo.

## Stack install

```bash
cd plugins/governed-delivery-generator-plugin
node scripts/install-stack.mjs --target /path/to/next-app \
  --brand "My App" \
  --auth-provider mock \
  --auth-layout overlay
```

## Phase order

| Phase | Plugin | Skill |
|-------|--------|-------|
| Plan | agent-orchestration | `@hierarchical-agent-orchestration` |
| UI foundation | design-system | `@hierarchical-atomic-design-system` + scaffold |
| Motion | ui-motion | `@ui-motion` |
| Auth shell | multimodal-passwordless-auth | `@multimodal-passwordless-auth` |
| Docs (optional) | multimodal-docs | `@multimodal-docs-suite` |
| Ship | governed-builds | `@governed-builds` |

## Flags

| Flag | Default |
|------|---------|
| `--no-auth` | auth on |
| `--no-design-system` | design-system on |
| `--no-motion` | ui-motion on |
| `--with-docs` | docs off |
| `--no-builds` | builds on |
| `--no-orchestration` | orchestration on |
| `--brand` | My App |
| `--auth-provider` | mock |
| `--auth-layout` | overlay |
| `--force` | skip exists |

## After install

1. Add CSS imports to `globals.css` (design-system + auth bridge + auth-flow)
2. Overlay layout: wrap root layout with `<AuthGateOverlay>`
3. Fill `.cursor/build-charter.md` and `.cursor/agent-charter.md`
4. Run governed build gates before merge

## UI + auth connection

Design-system installs first with `--bridge-auth-tokens`. Auth installs with `--bridge-design-tokens`. Auth UI inherits `--ds-*` semantic tokens.

## Premium plugin (proprietary)

> **MIT skill** — stack knowledge. **[governed-delivery-generator-plugin](../../plugins/governed-delivery-generator-plugin/)** executes `install-stack.mjs` and wires the full consultancy delivery bundle.

See [PREMIUM.md](./PREMIUM.md) · [plugins/docs/governed-delivery-generator](../../plugins/docs/governed-delivery-generator/README.md)
