<!--
Copyright (c) Timothy R. McGuckin 2026. All Rights Reserved.
Copyright (c) Teknoled-G Limited, 2026 #16749208. All Rights Reserved.
-->

# Multimodal documentation — examples

## Final form vs scaffold (do not ship the second)

**Scaffold (reject):** outline with bullets, checkboxes, or `TODO`.

**Final (ship):** use the minimal section example below — paragraphs, diagram, grid, procedure table, SQL.

## Minimal section (all modalities compressed)

```markdown
## Evidence ingest

Evidence is immutable input at L0; packages never overwrite raw captures. The learning pipeline reads evidence once at ingest and never mutates stored captures when drafting packages.

```text
Brand → Evidence → LearningEvent
```

| Layer | Stores | Mutable? |
|-------|--------|------------|
| L0 | `evidence_objects` | Append-only |
| L3 | `bdna_packages.draft` | Yes until L4 |

```text
Upload URL → hash → store row → emit learning_event
```

| Step | Input | Action | Verify |
|------|-------|--------|--------|
| 1 | `brand_id`, `source_uri` | Fetch URL, hash body, `INSERT evidence_objects` | Row exists for `content_hash` |

```sql
INSERT INTO evidence_objects (brand_id, source_type, source_uri, content_hash)
VALUES ($1, 'owned_url', $2, $3)
RETURNING id;
```

Full DDL: [SQL appendix — evidence](#sql-appendix--evidence).
```

## Executive + landscape (from BDNA-style arch docs)

```markdown
## Executive summary

| Layer | End-state | Today |
|-------|-----------|--------|
| Product | Scout + portal | Monolith ~70% |

## System landscape

```mermaid
flowchart TB
  subgraph users [Actors]
    BRAND[Brand customer]
  end
  subgraph platform [Platform]
    APP[app.example.com]
    API[api.example.com]
  end
  BRAND --> APP
  APP --> API
```

Prospects and customers hit **app** for UI; integrations hit **api** only.
```

## Flow + behavioral procedure (table, not numbered list)

```markdown
## Flow — Primer completion

```text
Wizard start → owned URLs → synthesis → human lock → T1 tier
```

The primer wizard collects owned URLs, waits for crawl completion, then requires human lock on required fields before the brand advances to T1.

| Step | Input | Action | Verify |
|------|-------|--------|--------|
| 1 | Brand slug | Open `/brand/[slug]/primer` | Wizard loads |
| 2 | ≥1 owned URL | Submit; wait for `status=complete` | Crawl finished |
| 3 | Draft fields | Review; lock required keys | Locks persisted |
| 4 | — | — | `brand.learning_tier = T1_primer_learned` |
```

## SQL: inline + appendix

**Body (teaches shape):**

```sql
CREATE TYPE learning_layer AS ENUM (
  'L0_evidence', 'L1_field', 'L3_package_draft', 'L4_approved'
);
```

**Appendix (full story):**

```markdown
## SQL appendix — learning core

```sql
CREATE EXTENSION IF NOT EXISTS "pgcrypto";

CREATE TYPE learning_layer AS ENUM (...);

CREATE TABLE evidence_objects (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  brand_id UUID NOT NULL REFERENCES brands(id) ON DELETE CASCADE,
  ...
);
```
```

## Decision branch (grid, not bullets)

```markdown
### Which flow?

| Condition | Follow |
|-----------|--------|
| First-time brand, no primer | [Primer flow](#flow--primer-completion) |
| Primer done, adding competitors | [Scout flow](./PRODUCT_JOURNEY.md) |
```
