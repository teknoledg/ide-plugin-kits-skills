<!--
Copyright (c) Timothy R. McGuckin 2026. All Rights Reserved.
Copyright (c) Teknoled-G Limited, 2026 #16749208. All Rights Reserved.
-->

# Reference — TheUnchained `docs/` pattern catalog

Derived from `theunchained.blockchain.com/docs/` (2026-06). Use as the canonical style when this skill’s templates are not enough.

## Doc series map

| # | File | Primary modalities |
|---|------|-------------------|
| — | `README.md` | Map table, bash quick links, landscape Mermaid |
| 01 | `01-product-overview.md` | Pillars table, personas, plans, principles list |
| 02 | `02-architecture.md` | Stack table, LR/TB Mermaid, ASCII tree, sequenceDiagram, persistence table |
| 03 | `03-routes-and-navigation.md` | Route catalog table, code excerpt, journey Mermaid |
| 04 | `04-onchain-score.md` | Trait tables, formulas (fenced text), presets table, code imports |
| 05 | `05-trading-integrations.md` | Connector flow, storage keys, engine diagram |
| 06 | `06-ai-engine-and-providers.md` | Provider table, proxy diagram, BYOK notes |
| 07 | `07-auth-and-tenants.md` | Tenant table, session keys, mock vs live |
| 08 | `08-stripe-billing.md` | Plan table, checkout flow Mermaid |
| 09 | `09-api-reference.md` | Endpoint H3s, JSON samples, field tables |
| 10 | `10-environment-variables.md` | Vite vs Node tables, load order, semantics snippet |
| 11 | `11-development-guide.md` | Setup bash, scripts table, verify checklist |
| 12 | `12-deployment.md` | Platform steps, env, DNS, Stripe URLs |
| 13 | `13-tips-and-troubleshooting.md` | Symptom/fix tables |
| 14 | `14-source-tree.md` | Nested file · purpose tables |
| + | `DEPLOY-RENDER.md` | Numbered quick start + “what runs” table |

## Opening patterns

**Hub:**

```markdown
# [Product] — Complete Documentation

**Production:** [//github.com/t1mm0/ide-plugin-kits://…](//github.com/t1mm0/ide-plugin-kits://…)
**Brand:** [legal line]

This documentation covers the entire application: …

---
```

**Numbered chapter:**

```markdown
# N. [Topic]

**Module:** `src/lib/….js`
**UI:** `src/pages/….jsx`
**Route:** `/path` (authenticated)

---
```

**API chapter:**

```markdown
# 9. API reference

Base URL (production): **//github.com/t1mm0/ide-plugin-kits://…**
Local dev: **http://localhost:PORT** (or via Vite proxy `/api`)

All [domain] routes are implemented in `server/index.js`.

---
```

## Table conventions

| Doc type | Typical columns |
|----------|-----------------|
| Routes | Path · Page component · Auth · Description |
| Env (Vite) | Variable · Default · Description |
| Env (Node) | Variable · Default · Description |
| API body | Field · Type · Default · Description |
| Scripts | Script · Command · Purpose |
| Source tree | File · Purpose **or** File · Route |
| Legacy redirects | Old path · New path |
| Product pillars | Pillar · User-facing name · One-line description |

## Diagram conventions

**Landscape (hub / architecture):**

```mermaid
flowchart TB
  subgraph public [Logged out]
    Home["/ — Marketing"]
  end
  subgraph authed [Logged in — RequireAuth]
    Dash["/dashboard"]
  end
  subgraph server [Node server]
    API["/api/…"]
  end
```

**System integration (architecture):**

```mermaid
flowchart LR
  Browser[Browser SPA]
  Express[Express server]
  Browser -->|"/api/* same origin"| Express
```

**Auth (architecture):**

```mermaid
sequenceDiagram
  participant U as User
  participant P as Panel
  participant S as auth-session.js
  U->>P: magic link / OTP
  P->>S: signIn(...)
```

**Feature data flow:**

```mermaid
flowchart TD
  Sliders[User sliders]
  Lib[feature-lib.js]
  UI[FeaturePage]
  Sliders --> UI --> Lib
```

**Build pipeline (deploy/architecture):**

```mermaid
flowchart LR
  A[npm ci] --> B[vite build]
  B --> C[server install]
  C --> D[node server/index.js]
```

## Code block conventions

- **Route/auth:** short JSX excerpt from `App.jsx`
- **Config:** `vite.config.js` proxy object
- **API base:** `apiUrl()` from `src/lib/api-base.js`
- **Domain:** import line + `setProfile({ ...PRESET })`
- **Env semantics:** 3–6 line `import.meta.env` check with comment
- **API:** full JSON request/response with `mock: true/false` variants

Prefix with bold lines when helpful:

```markdown
**Module:** `src/lib/onchain-score.js`
```

## Formula / algorithm blocks

Use fenced text (no language tag) for scoring or pipeline math:

```text
adventure×0.35 + conviction×0.25 + …
→ clamped 0–100
```

## Section endings

```markdown
## Related

- [Architecture](./02-architecture.md)
- [API reference](./09-api-reference.md)
```

Hub footer:

```markdown
*Last updated: YYYY-MM-DD — matches current `src/` and `server/` layout.*
```

## Deploy quick doc pattern

`DEPLOY-<platform>.md`:

1. Production URL + links to full guides
2. Numbered quick start (7–10 steps)
3. “What runs” table (Build · Start · Health)
4. Stripe redirect URL list
5. Env files table (local vs dashboard)
6. Optional split-API note

## Contrasts with `multimodal-documentation`

| This skill (app suite) | BDNA multimodal skill |
|------------------------|----------------------|
| Numbered `01–14` series | Often single master spec |
| Bullet/numbered lists OK in dev/deploy | Avoid lists; procedure tables |
| JSON API samples | SQL appendices |
| `src/` route + file tables | ER diagrams + tenancy DDL |
| Practical reference manual tone | Executive north-star + scoring grids |

Use **both** when a product needs app manuals plus brand/platform specs.

## Source repo exemplars

When writing for TheUnchained, read before editing:

- `docs/README.md` — hub pattern
- `docs/02-architecture.md` — diagrams + persistence
- `docs/03-routes-and-navigation.md` — route SSOT
- `docs/09-api-reference.md` — REST shape
- `docs/DEPLOY-RENDER.md` — quick deploy
