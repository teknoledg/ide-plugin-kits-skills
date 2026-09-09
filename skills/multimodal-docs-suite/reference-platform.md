---
name: multimodal-documentation
description: Writes final polished application and architecture documentation (not scaffolds or drafts) for visual and behavioral learners using sophisticated markdown styling, descriptive paragraphs, full diagrams, and grids—not bullet or numbered lists. Includes hierarchy diagrams, flowcharts, comparison grids, procedure tables, code snippets, and full SQL attachments. Use when creating or rewriting docs/, specs, README, API guides, runbooks, in-app help copy, or any BDNA/BrandDNA documentation; or when the user asks for visual, diagram-heavy, hands-on, or multimodal docs.
disable-model-invocation: false
---

<!-- Copyright (c) Timothy R. McGuckin 2026. All Rights Reserved. -->
<!-- Copyright (c) Teknoled-G Limited, 2026 #16749208. All Rights Reserved. -->
# Multimodal documentation (visual + behavioral)

Write docs so readers can **see structure** (visual) and **do the work** (behavioral). **Deliver final polished form** — complete sentences, filled tables, runnable SQL appendices, captioned diagrams, and cross-links. **Do not** output scaffolds, outlines, `TBD`/`TODO` placeholders, “draft” sections, or “fill in later” stubs unless the user explicitly asks for a skeleton only.

Apply **sophisticated styling** (typography, callouts, table craft, diagram discipline) so the doc reads like a shipped spec, not a dump of notes. **Avoid lists in documentation output** — no bullet lists (`-`, `*`) and no numbered lists (`1.`). Prefer **descriptive paragraphs**, **full diagrams**, and **grids (tables)** instead. Every major topic uses at least two modalities; never rely on prose alone or list dumps.

## Auto-invocation (when this skill runs)

| Mechanism | Automatic? |
|-----------|------------|
| **`disable-model-invocation: false`** (this skill) | Yes — Cursor can attach this skill when the task matches the description (docs, specs, README, app documentation). |
| **Project rule** `.cursor/rules/multimodal-documentation.mdc` | Yes — when editing `docs/**`, root `README.md`, or `.cursor/skills/**/SKILL.md`, the agent must follow this skill. |
| **Manual** `@multimodal-documentation` | Always works; use when auto-invocation did not trigger. |
| **Personal copy** `~/.cursor/skills/...` | Same skill in other repos; rule above applies only in this project unless you copy the rule. |

For guaranteed use in this repo on application documentation, rely on the **project rule** plus description matching. You do not need to @-mention every time.

## When to apply

- New or updated `.md` specs, architecture maps, API guides, runbooks, **in-app / settings help text** destined for `docs/`
- **Application documentation:** feature specs, route maps, data-model docs, env/deploy guides tied to `src/`
- User mentions: diagrams, flows, grids, SQL DDL, learning styles, “show me how”, polished docs
- Long explanations → split into diagram + table + steps + code

## Document header (required for project docs)

Start markdown files with an HTML comment block:

```html
<!--
Purpose: [one line]
Last modified: YYYY-MM-DD | Author: [name/role] | Completeness: 0-100
-->
```

## Section recipe (repeat per topic)

Use this order so visual learners orient first; behavioral learners act second.

1. **One-line thesis** — what this section proves or enables
2. **Hierarchy** — tree, ER, or layered diagram (pick one)
3. **Comparison grid** — states, options, or “today vs goal”
4. **Flow** — sequence the reader will follow in practice
5. **Procedure** — flow plus a **step grid** (table: Step · Input · Action · Verify) or a short descriptive paragraph sequence — never a numbered list
6. **Code** — snippet for the idea; full attachment for implementation
7. **Cross-links** — related docs only (one level deep); weave links into prose, not link lists

Copy progress when the doc is long:

```markdown
## [Topic name]

> **See:** [diagram below] · **Compare:** [grid] · **Do:** [procedure table] · **Build:** [SQL appendix]
```

## Avoid lists (documentation output)

In files you write for readers (`docs/`, README, specs), **do not use** markdown bullet or numbered lists.

| Instead of | Use |
|------------|-----|
| Bullet list of features, components, rules | Comparison **grid** or **descriptive paragraph** (2–4 sentences per idea) |
| Numbered how-to steps | **Flow** (text or Mermaid) + **procedure table** (see below) |
| List of links at section end | **Prose** with inline links: “See [Learning lifecycle](./LEARNING_LIFECYCLE.md) for thresholds.” |
| Nested sub-bullets | Split into another H3 with paragraph + diagram or a second table |

**Procedure table** (default for behavioral “how”):

| Step | Input | Action | Verify |
|------|-------|--------|--------|
| 1 | … | … | … |
| 2 | … | … | … |

**Prerequisites** and **checks** belong in a short paragraph or a two-column table (`Requirement` · `Detail`), not checklists.

Exception: none in published docs unless the user explicitly asks for a list format.

## Sophisticated styling

Treat documentation as **designed reading**, not a transcript. Style choices support scanability on mobile and depth on desktop.

### Typography and hierarchy

- **One H1** per file; **H2** = major topics; **H3** = flows, steps, appendices
- Open each H2 with a **one-line thesis** (plain sentence, no heading)
- Use `---` between major parts (e.g. after executive summary) for visual breathing room
- **Bold** only for defined terms, priorities (P0), and column headers in prose — not whole sentences
- *Italics* for product names in narrative or emphasis on “today vs goal” contrast, sparingly

### Callouts and rhythm

| Pattern | Use |
|---------|-----|
| `> **North star:** …` | Non-negotiable principle at doc top |
| `> **See:** … · **Do:** …` | Section wayfinding (multimodal map) |
| `> **Verify:** …` | Single-line behavioral checkpoint after the procedure table |
| Bullet / numbered lists | **Do not use** in reader-facing docs — use paragraph, diagram, or grid |
| Dense enumerations | **Table** or **flowchart subgraph** with labeled nodes |

### Tables (grids)

- **Header row always**; align semantics left, scales center (`P0`, `S`, `3`)
- **≤6 columns** on primary tables (mobile-first); split wide catalogs into multiple tables
- Use consistent column order across docs: `Priority · Effort · Complexity · Status` when scoring
- Include a **legend** subsection before the first scored table in a file
- Empty cells: `—` not blank

### Code and SQL presentation

- Fence with language tag; **one concept per block**
- SQL: uppercase keywords (`CREATE TABLE`), lowercase identifiers; section comments `-- Purpose: …`
- TypeScript/API snippets: leading `// When:` / `// Result:` lines (behavioral cue)
- Never nest fences; close all blocks before the next heading

### Diagram polish (Mermaid)

- **Subgraphs** for layers (`subgraph platform [BDNA platform]`)
- Node labels: `Role<br/>host or path` on two lines when space allows
- **classDef** only when highlighting P0 path or failure branch (max 2 classes per diagram)
- Caption **immediately after** closing fence (1–2 sentences: what to trace with your eye)
- Split busy diagrams; prefer two clear diagrams over one cluttered graph

### Voice and consistency

- **Active voice**; procedures in imperative (“Submit URL”, not “The URL should be submitted”)
- Same term everywhere (`BDNAPackage` not mixed with “package record”)
- Cross-links: relative paths, descriptive link text (`[Learning lifecycle](./LEARNING_LIFECYCLE.md)`)
- No `§` in user-facing copy; no emoji in specs unless user requests

### Application-doc alignment

When documenting **features that exist in `src/`**, link to real routes, env vars, and `src/lib/*` modules by path in prose. Mirror **actual** behavior in flows; mark **planned** rows in tables as `Planned` or `Today: —`. Keep README executive; put depth in `docs/` using this skill’s full skeleton.

## Modality toolkit

### 1. Hierarchical (visual)

**ASCII tree** — entity ownership, folder layout, enum layers:

```text
Tenant → Brand → Evidence → BDNAPackage
              ↓
        FieldProvenance / Locks
```

**Mermaid `flowchart TB`** — system landscape, subdomains, actors:

```mermaid
flowchart TB
  subgraph layer [Layer name]
    A[Component A]
    B[Component B]
  end
  A --> B
```

**Mermaid `erDiagram`** — data model relationships (name entities in CAPS):

```mermaid
erDiagram
  PARENT ||--o{ CHILD : relates
```

**Mermaid `flowchart LR`** — small pipelines only; prefer TB for wide maps.

Rules:
- Label nodes with role + hostname/path when relevant (`app.bdna.one<br/>Scout UI`)
- One diagram per concern; split if >15 nodes
- Follow diagram with a **1–2 sentence** caption (what to notice)

### 2. Flows (visual + behavioral)

**Mermaid sequence** — request/response or human-in-the-loop:

```mermaid
sequenceDiagram
  actor User
  participant App
  User->>App: action
  App-->>User: result
```

**Text flow** — continuous learning, cron, or state machine (compact):

```text
Trigger → Step A → Step B → Human gate → Persist
```

**Procedure table** — same flow as executable work, expressed as a grid (never `1.` / `-` lists):

| Step | Input | Action | Verify |
|------|-------|--------|--------|
| 1 | … | … | … |

Add a **descriptive paragraph** before the table when context is needed. For failure branches, use a second small table (`If` · `Then`) or a Mermaid flowchart branch — not a bullet list.

Always pair a text/sequence flow with a procedure table when the reader must perform work.

### 3. Grids (visual)

Use markdown tables for:

| Use case | Column ideas |
|----------|----------------|
| Priority / roadmap | Priority, Effort, Complexity, Status, Owner |
| Today vs goal | Layer, End-state, Today, Gap |
| States / enums | Code, Meaning, Next allowed |
| API surface | Method, Path, Auth, Idempotent |

Include a **scoring legend** row or subsection when scales are non-obvious (P0–P3, S/M/L/XL, 1–5).

### 4. Code snippets (behavioral — “see the pattern”)

- **Short** (≤25 lines): inline fenced block with language tag
- Show **one concept per block** (types, env var, single function, curl)
- Prefix with **When to use** and **Expected result** in one line each

```typescript
// When: validating promotion threshold
// Result: { action: 'queue_review' | 'noop' }
export function evaluateSectionPromotion(delta: number) { ... }
```

### 5. Full SQL attachments (behavioral — “copy and run”)

Structure:

1. **Inline excerpt** in the section (CREATE TYPE, one table, one index) — teaches shape
2. **Appendix** `## SQL appendix — [topic]` with complete, ordered, runnable DDL

Ordering in appendix:

```sql
-- 1. Extensions
-- 2. ENUMs
-- 3. Tables (dependency order)
-- 4. Indexes
-- 5. Constraints / FKs last if deferred
```

Rules:
- Use `IF NOT EXISTS` / idempotent patterns only when doc says “local dev”
- Comment each block: `-- Purpose: evidence_objects (L0)`
- Never split a single migration story across unrelated sections
- Link appendix from body: `Full DDL: [SQL appendix — tenancy](#sql-appendix--tenancy)`

### 6. Behavioral anchors

Add for every non-trivial feature (paragraph or table only — no lists):

| Anchor | Form |
|--------|------|
| Prerequisites | One short **paragraph** or `Requirement` · `Detail` **table** |
| Verification | `> **Verify:** …` callout or one sentence in prose after the procedure table |
| Before / after | Single-row **grid** or two code fences with caption paragraphs |
| Decision branch | **Table** (`Condition` · `Follow`) or Mermaid branch — not bullets |

## Final form (non-negotiable)

| Avoid | Do instead |
|-------|------------|
| Outline-only H2s with bullets or numbers underneath | Full section with thesis + modalities (paragraph / diagram / grid) |
| `[TODO]`, `TBD`, `…`, `lorem`, empty table rows | Real values, `—` only when truly unknown — then one-line note why |
| “Diagram here” / placeholder mermaid | Complete mermaid + caption |
| Partial SQL (“see above”) | Inline excerpt + full ordered appendix |
| “We should document X” meta prose | Document X in final form now |
| Multiple revision passes offered as default | One submission at publishable quality |

If information is missing, **state the gap once** in a callout, document what *is* known in full form, and do not fake data. Still no scaffold-only output.

## Mixing rules (non-negotiable)

| Rule | Requirement |
|------|-------------|
| Output quality | **Final polished** — not scaffold or draft |
| No lists | No `-` / `*` / `1.` lists in reader docs — paragraph, diagram, or grid |
| Minimum modalities per H2 | ≥2 of: hierarchy, grid, flow, procedure table, code |
| No wall of text | >8 sentences without a diagram, table, or new paragraph break → refactor |
| Diagram caption | Every mermaid block has prose within 3 lines after it |
| Flow ↔ procedure | Every flowchart or text flow has a matching **procedure table** or procedural paragraph |
| SQL depth | Concept in body; completeness in appendix |
| Mobile-first headings | Short H2/H3; tables ≤6 columns on narrow docs |

## Default doc skeleton

```markdown
<!--
Purpose: ...
Last modified: ... | Author: ... | Completeness: ...
-->

# Title

## Executive summary
| Key | Value |
|-----|-------|

## System landscape
```mermaid
flowchart TB
  ...
```

## Component catalog
| Component | Priority | Effort | Role |
|-----------|----------|--------|------|

## Flow — [name]
```text
...
```

### Procedure
| Step | Input | Action | Verify |
|------|-------|--------|--------|
| 1 | … | … | … |

## Implementation notes
```language
// snippet
```

## SQL appendix — [name]
```sql
-- full ordered DDL
```

## Related

See [doc](./doc.md) for …
```

## Mermaid pitfalls

- Avoid spaces in node IDs; use `camelCase` or underscores
- Quote edge labels with special chars: `A -->|"O(1)"| B`
- Do not use `§` in user-facing text
- Prefer `subgraph id [Label]` syntax for layers

## Quality checklist

Before finishing:

- [ ] Visual learner can sketch the system from diagrams + grids alone
- [ ] Behavioral learner can execute without asking “what’s next?”
- [ ] Flows have matching procedure table or procedural paragraph (no numbered lists)
- [ ] No bullet or numbered lists in reader-facing output
- [ ] SQL appendix is ordered and runnable as one story
- [ ] Header comment present; completeness score updated
- [ ] Cross-links are relative paths, one hop
- [ ] Sophisticated styling applied (callouts, legends, captions, restrained bold)
- [ ] **Final form** — no scaffold, outline-only, or placeholder sections

## Additional resources

- Templates and a filled example: [examples.md](examples.md)
- BDNA repo reference style: `docs/GOAL_STATE_ARCHITECTURE.md`, `docs/000-MASTER_SPECIFICATION.md`
