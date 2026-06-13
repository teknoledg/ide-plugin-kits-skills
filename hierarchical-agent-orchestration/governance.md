<!--
Copyright (c) Timothy R. McGuckin 2026. All Rights Reserved.
Copyright (c) Teknoled-G Limited, 2026 #16749208. All Rights Reserved.
-->

# Governance gates

Gates are **hard stops**. The director records each gate in `logs/agent-orchestration/status/LATEST.md` and does not advance until the row is `PASS` or user waives in chat.

## Gate table

| Gate | Name | PASS criteria | Owner team |
|------|------|---------------|------------|
| G0 | Charter | `.cursor/agent-charter.md` filled; scope + non-goals + target completeness | Director |
| G1 | Architecture | `docs/02-architecture.md` (or ADR) has stack table + ≥1 Mermaid + related paths | Architecture |
| G2 | Implementation | Requested files exist; `read_lints` clean on touched paths; no scope creep | Implementation |
| G3 | Verification | `npm run verify` (or charter command) exit 0 | Verification |
| G4 | Documentation | `docs/README.md` map matches routes; changed docs have headers; completeness ≥ charter | Documentation |
| G5 | Release readiness | Deploy doc updated; env template matches code; no secrets staged | Director |

## Waivers

User may waive a gate in chat (`waive G4`). Director must note `WAIVED by user` and date in LATEST.

## Forbidden without explicit user request

- `git commit`, `git push`, `git push --force`
- Editing `.env`, credentials, API keys in repo
- `npm publish`, production deploy
- Disabling git hooks (`--no-verify`)

## Completeness scoring

| Score | Meaning |
|-------|---------|
| 0–40 | Scaffold / partial |
| 41–70 | Functional, gaps documented |
| 71–90 | Production-ready minus polish |
| 91–100 | Verified + docs aligned |

Charter sets **minimum ship score** (default 75).

## Conflict resolution

If two subagents touch the same file: **stop**, director assigns single owner, rerun one team.

## Audit trail

Every gate transition → one line in `logs/ai-build.log`:

```text
[ISO8601] Director — Gate G3 PASS: npm run verify clean.
```
