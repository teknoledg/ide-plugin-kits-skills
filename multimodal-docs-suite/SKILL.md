---
name: multimodal-docs-suite
description: >-
  Writes final polished multimodal documentation in two governed modes—platform
  specs (BDNA-style tables, diagrams, SQL, no bullet lists) and application manuals
  (numbered doc series, Mermaid, API/env/route catalogs, src/ cross-refs). Use for
  docs/, README, specs, runbooks, architecture maps, or blended doc suites like
  TheUnchained plus enterprise platform docs.
disable-model-invocation: false
---

<!-- Copyright (c) Timothy R. McGuckin 2026. All Rights Reserved. -->
<!-- Copyright (c) Teknoled-G Limited, 2026 #16749208. All Rights Reserved. -->
# Multimodal documentation suite

Deliver **shipped, reader-ready** docs—not outlines, `TBD`, or placeholder diagrams. This skill **blends** [platform spec mode](reference-platform.md) (multimodal-documentation) and [app manual mode](reference-app.md) (application-docs-multimodal).

## Choose mode first

| Mode | When | List style | Typical layout |
|------|------|------------|----------------|
| **Platform spec** | BrandDNA, tenancy, SQL, governance, master specs | No `-` / `1.` in reader docs — tables + paragraphs | Executive grid → Mermaid → procedure table → SQL appendix |
| **App manual** | React/Vite apps, APIs, deploy, routes, `src/` manuals | Numbered deploy checklists OK; prefer tables elsewhere | `docs/README.md` hub → `01`–`14` series → code + Mermaid |

When unsure: **app manual** for product repos with `src/`; **platform spec** for data model / compliance / brand platform docs. A single repo may use **both** (platform in `docs/architecture/`, app in numbered series).

## Required header (all modes)

```html
<!--
Purpose: [one line]
Last modified: YYYY-MM-DD | Author: [name/role] | Completeness: 0-100
-->
```

## Shared rules (both modes)

| Rule | Requirement |
|------|-------------|
| Quality | Final polished form only |
| Modalities | ≥2 per major H2: hierarchy, grid, flow, procedure table, code |
| Diagrams | Mermaid + 1–2 sentence caption after every block |
| Mobile-first | Tables ≤6 columns on primary grids; short H2/H3 |
| Accuracy | Real paths, env vars, routes; `—` for unknown + one-line why |
| Cross-links | Relative, one hop; prose inline links |

## Platform spec mode (summary)

> **North star:** Readers sketch the system from diagrams and grids alone, then execute from procedure tables without numbered lists.

Section order: thesis → hierarchy (tree/ER/Mermaid) → comparison grid → flow → **procedure table** (Step · Input · Action · Verify) → code/SQL excerpt → SQL appendix for full DDL.

**Do not** use bullet or numbered lists in published reader docs. See [reference-platform.md](reference-platform.md) and [examples.md](examples.md).

## App manual mode (summary)

1. Inventory repo (`package.json`, routes config, `server/`, env templates).
2. Write `docs/README.md` hub (map table, quick bash, landscape Mermaid).
3. Write numbered files `01`–`14` per [reference-app.md](reference-app.md#doc-series-map).
4. Footer: `Last updated: YYYY-MM-DD — matches current src/ layout.`

Modalities: tables, Mermaid (`flowchart`, `sequenceDiagram`), ASCII trees, JSON API samples. See [templates.md](templates.md).

## Workflow (blended suite)

```text
Pick mode → Plan map (hub or master spec) → Draft sections with ≥2 modalities → SQL/API appendix if needed → Quality checklist
```

| Step | Input | Action | Verify |
|------|-------|--------|--------|
| 1 | User ask + repo | Select platform vs app manual | Mode recorded in doc header or hub |
| 2 | Codebase | Inventory routes, APIs, env | Tables match reality |
| 3 | Outline | Write hub or executive summary | Map table complete |
| 4 | Topics | One file per concern; cross-link | No TBD placeholders |
| 5 | Review | Run checklist below | Completeness score set |

## Procedure table template

| Step | Input | Action | Verify |
|------|-------|--------|--------|
| 1 | … | … | … |

## Quality checklist

| Check | Platform | App manual |
|-------|----------|------------|
| No bullet/numbered lists in body | Required | Deploy quick docs only |
| `docs/README.md` hub | Optional | Required |
| Numbered `01`–`14` series | Optional | Required for full suite |
| SQL appendix ordered | When DDL | When DDL |
| API JSON matches server | When API | Required for `09-api-reference` |
| Mermaid captions | Yes | Yes |

## Cursor activation

| Mechanism | Behavior |
|-----------|----------|
| Description match | Auto-invoke on docs/specs tasks |
| Project rule | `.cursor/rules/multimodal-docs-suite.mdc` on `docs/**` |
| Manual | `@multimodal-docs-suite` |

## Additional resources

| File | Content |
|------|---------|
| [reference-app.md](reference-app.md) | TheUnchained-style series map + patterns |
| [reference-platform.md](reference-platform.md) | BDNA-style modality rules (full) |
| [templates.md](templates.md) | Copy-paste app manual templates |
| [examples.md](examples.md) | Platform spec minimal section |

## Premium plugin (proprietary)

> **MIT skill** — documentation workflows. **[multimodal-docs-plugin](../../plugins/multimodal-docs-plugin/)** adds project rules and docs scaffold wiring.

See [PREMIUM.md](./PREMIUM.md) · [plugins/docs/multimodal-docs](../../plugins/docs/multimodal-docs/README.md)
