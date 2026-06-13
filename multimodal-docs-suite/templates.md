<!--
Copyright (c) Timothy R. McGuckin 2026. All Rights Reserved.
Copyright (c) Teknoled-G Limited, 2026 #16749208. All Rights Reserved.
-->

# Templates — application docs multimodal

Copy sections into new files; replace bracketed placeholders; delete unused chapters from the series map in `docs/README.md`.

## Hub README

```markdown
<!--
Purpose: Documentation index and at-a-glance system map
Last modified: YYYY-MM-DD | Author: Cursor AI | Completeness: 85
-->

# [Product] — Complete Documentation

**Production:** [//github.com/t1mm0/ide-plugin-kits://example.com](//github.com/t1mm0/ide-plugin-kits://example.com)
**Brand:** [legal line if any]

This documentation covers the entire application: product concepts, architecture, routes, libraries, APIs, environment variables, deployment, and troubleshooting.

---

## Documentation map

| # | Document | What you will learn |
|---|----------|---------------------|
| 1 | [Product overview](./01-product-overview.md) | Vision, core concepts, audience |
| 2 | [Architecture](./02-architecture.md) | Stack, diagrams, data flow, storage |
| 3 | [Routes & navigation](./03-routes-and-navigation.md) | Every URL, auth gates, redirects |
| … | … | … |

**Also see:** [DEPLOY-PLATFORM.md](./DEPLOY-PLATFORM.md) (quick checklist)

---

## Quick links

```bash
npm install && npm run dev          # http://localhost:5173
cd server && npm run dev            # http://localhost:4242
npm run verify                      # build + smoke tests
```

---

## At a glance

```mermaid
flowchart TB
  subgraph public [Logged out]
    Home["/ — Landing"]
  end
  subgraph authed [Logged in]
    Dash["/dashboard"]
  end
  subgraph server [Backend]
    API["/api/*"]
  end
  Home --> Dash
  Dash --> API
```

[One sentence: what the diagram shows.]

---

*Last updated: YYYY-MM-DD — matches current `src/` and `server/` layout.*
```

## Product overview (01)

```markdown
<!--
Purpose: Product vision, pillars, and scope boundaries
Last modified: YYYY-MM-DD | Author: Cursor AI | Completeness: 80
-->

# 1. Product overview

## What is [Product]?

[2–4 sentences: what it is, what it is not, who operates it.]

**Legal/branding line:** [if any]

---

## Core product pillars

| Pillar | User-facing name | One-line description |
|--------|------------------|----------------------|
| … | … | … |

---

## Who is it for?

[Short subsection or table per audience segment.]

---

## Logged-out vs logged-in experience

| Mode | Navigation | Primary goal |
|------|------------|--------------|
| Guest | … | … |
| Signed in | … | … |

---

## Plans / monetization

| Plan ID | Name | Price | Trial |
|---------|------|-------|-------|
| … | … | … | … |

See [Billing](./08-stripe-billing.md).

---

## Design principles

1. …
2. …

---

## What this app does *not* do (today)

- …

---

## Related reading

- [Architecture](./02-architecture.md)
- [Routes](./03-routes-and-navigation.md)
```

## Architecture (02)

```markdown
# 2. Architecture

## Technology stack

| Layer | Technology | Location |
|-------|------------|----------|
| UI | … | `src/` |
| API | … | `server/` |

---

## High-level system diagram

```mermaid
flowchart LR
  Browser[Browser SPA]
  API[Backend]
  Browser --> API
```

---

## Repository layout (logical)

```text
repo/
├── src/
├── server/
└── docs/
```

---

## Runtime modes

### Development

[Describe processes and ports.]

### Production

[Describe single-service or split deploy.]

---

## [Feature] data flow

```mermaid
flowchart TD
  A[Input] --> B[lib/module.js] --> C[Page]
```

---

## Related

- [Source tree](./14-source-tree.md)
- [API reference](./09-api-reference.md)
```

## Routes (03)

```markdown
# 3. Routes & navigation

**Source of truth:** `src/config/routes.js`

Production base URL: **//github.com/t1mm0/ide-plugin-kits://…**

---

## Active routes

| Path | Page component | Auth | Description |
|------|----------------|------|-------------|
| `/` | `HomePage` | … | … |

---

## Legacy redirects

| Old path | New path |
|----------|----------|
| … | … |

---

## User journey — [name]

```mermaid
flowchart LR
  A[Visit] --> B[Sign up] --> C[Dashboard]
```
```

## API endpoint block (09)

```markdown
### `POST /api/[resource]/[action]`

**Headers:** `Content-Type: application/json`

**Body:**

```json
{
  "field": "value"
}
```

| Field | Type | Default | Description |
|-------|------|---------|-------------|
| `field` | string | — | … |

**Response 200 (live):**

```json
{
  "ok": true
}
```

**Response 200 (mock):**

```json
{
  "mock": true,
  "message": "…"
}
```

**Errors:** `500` `{ "error": "..." }`
```

## Procedure table (full guides)

| Step | Input | Action | Verify |
|------|-------|--------|--------|
| 1 | … | … | … |
| 2 | … | … | … |

## Environment variables (10)

```markdown
# 10. Environment variables

Templates: `.env.example`, `.env.production.example`

---

## Frontend (Vite — baked in at build)

| Variable | Default | Description |
|----------|---------|-------------|
| `VITE_*` | … | … |

### How mock flags work

```js
mock: import.meta.env.VITE_*_MOCK !== "0"
```

Only the string `"0"` disables mock mode.

---

## Backend (Node)

| Variable | Default | Description |
|----------|---------|-------------|
| … | … | … |
```

## Deploy quick (DEPLOY-*.md)

```markdown
# Deploy to [Platform]

**Production URL:** [//github.com/t1mm0/ide-plugin-kits://…](//github.com/t1mm0/ide-plugin-kits://…)

**Full documentation:** [docs/README.md](./README.md) · [Deployment guide](./12-deployment.md)

## Quick start

1. …
2. …

## What runs

| Piece | Command |
|--------|---------|
| Build | `…` |
| Start | `…` |
| Health | `GET /api/health` |
```
