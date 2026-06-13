<!--
Purpose: Public open-source skills hub — MIT gate methodology (top-of-funnel)
Last modified: 2026-06-12 | Author: Auto | Completeness: 100
-->

# Gate methodology — MIT Cursor skills

**Free, MIT-licensed** agent skills for governed agentic delivery in Cursor.

| Layer | What you get |
|-------|----------------|
| **Methodology (this repo)** | G0–G5 planning gates + B0–B6 ship gates — `SKILL.md` + reference docs |
| **Overview** | [Gate methodology on cursorpluginkits.com](https://cursorpluginkits.com/gate-methodology.html) |
| **Enforcement (optional)** | [Cursor Plugin Kits storefront](https://cursorpluginkits.com/plugins.html) — rules, hooks, CI |
| **Adoption (consultancy)** | [Teknoled-G AI integration](https://cursorpluginkits.com/consulting.html) |

Cursor’s native governance covers marketplace plumbing. These skills cover **accountability** — PASS/WAIVED rows, director ownership, verify-before-ship.

---

## Skills index

| Skill folder | `@` invoke | Storefront plugin |
|--------------|------------|-------------------|
| [governed-builds](./governed-builds/) | `@governed-builds` | [Governed Builds £149](https://cursorpluginkits.com/plugins.html#governed-builds) |
| [hierarchical-agent-orchestration](./hierarchical-agent-orchestration/) | `@hierarchical-agent-orchestration` | [Agent Orchestration £199](https://cursorpluginkits.com/plugins.html#agent-orchestration) |
| [hierarchical-atomic-design-system](./hierarchical-atomic-design-system/) | `@hierarchical-atomic-design-system` | [Design System £79](https://cursorpluginkits.com/plugins.html#design-system) |
| [ui-motion](./ui-motion/) | `@ui-motion` | [UI Motion £49](https://cursorpluginkits.com/plugins.html#ui-motion) |
| [multimodal-passwordless-auth](./multimodal-passwordless-auth/) | `@multimodal-passwordless-auth` | [Passwordless Auth £99](https://cursorpluginkits.com/plugins.html#passwordless-auth) |
| [multimodal-docs-suite](./multimodal-docs-suite/) | `@multimodal-docs-suite` | [Multimodal Docs £69](https://cursorpluginkits.com/plugins.html#multimodal-docs) |
| [governed-delivery-generator](./governed-delivery-generator/) | `@governed-delivery-generator` | [Enterprise Stack £399/yr](https://cursorpluginkits.com/plugins.html#enterprise-stack) |

**Built by [Teknoled-G Limited](https://cursorpluginkits.com/consulting.html)** (Co. #16749208) — AI integration consultancy.

---

## Quick install

```bash
git clone --depth 1 https://github.com/teknoledg/ide-plugin-kits-skills.git
cp -r ide-plugin-kits-skills/governed-builds ~/.cursor/skills/governed-builds
```

Or use `./install-all-skills.sh` in this repo.

Reload Cursor → invoke with `@governed-builds` (etc.).

---

## Skills vs plugins

| Layer | `skills/` (OSS) | Plugins (storefront) |
|-------|-----------------|----------------------|
| Gate methodology | Yes | Same source, synced |
| Cursor rules | — | Always-on |
| Shell hooks | — | Yes |
| App scaffolds + CI | — | Yes |
| Team Marketplace kit | — | Yes |

Every skill README links to the matching plugin on [cursorpluginkits.com](https://cursorpluginkits.com/).

---

## Sync policy (monorepo maintainers)

Plugin `skill/` folders are the authoring source. Re-export with `sync-from-plugins.sh` in the full kit repo.

*Last updated: 2026-06-12*
