<!--
Copyright (c) Timothy R. McGuckin 2026. All Rights Reserved.
Copyright (c) Teknoled-G Limited, 2026 #16749208. All Rights Reserved.
-->

# Status reports

## Locations

| Path | Purpose |
|------|---------|
| `logs/agent-orchestration/status/LATEST.md` | Current snapshot (overwrite each update) |
| `logs/agent-orchestration/status/YYYY-MM-DDTHH-mm-phase.md` | Archive per phase |
| `.cursor/agent-charter.md` | Scope SSOT |
| `logs/ai-build.log` | Session audit trail |

## LATEST.md schema

```markdown
<!--
Purpose: Agent orchestration status snapshot
Last modified: ISO8601 | Author: Director | Completeness: N/A
-->

# Agent status — [PROJECT_NAME]

**Updated:** [ISO8601]
**Phase:** discovery | architecture | implementation | verification | documentation | release
**Director model:** [optional]

## Gate summary

| Gate | Status | Evidence |
|------|--------|----------|
| G0 Charter | PASS/FAIL/WAIVED | … |
| G1 Architecture | … | … |
| G2 Implementation | … | … |
| G3 Verification | … | … |
| G4 Documentation | … | … |
| G5 Release | … | … |

## Active teams

| Team | State | Subagent | Notes |
|------|-------|----------|-------|
| Discovery | done/running/blocked | — | … |

## Blockers

[Paragraph or table Condition · Mitigation · Owner]

## Completed this interval

[Descriptive paragraph of what changed — no bullet lists required but tables OK]

## Next actions

| Priority | Action | Owner |
|----------|--------|-------|
| P0 | … | Director / team |

## URLs

| Environment | URL |
|-------------|-----|
| Local dev | http://localhost:5173 |
| API | http://localhost:4242 |

## Metrics (optional)

| Metric | Value |
|--------|-------|
| Files changed (session) | N |
| Verify last run | pass/fail @ time |
```

## User-visible summary (each report)

Post after updating LATEST:

```text
**Status [time]** — Phase: X | Gates: G2✓ G3✗ | Blocker: … | Next: … | Dev: http://…
```

## Interval reporting

| Mode | Command / behavior |
|------|-------------------|
| Fixed | `/loop 30m Read LATEST + charter; run one safe director step; update LATEST; summarize` |
| Phase-end | Director writes LATEST after each subagent batch |
| Hook | `subagentStop` → append one line to `logs/agent-orchestration/events.jsonl` |

## Archive naming

`2026-06-04T14-30-implementation.md` — copy LATEST content before overwriting.

## Script

If `scripts/agent-orchestration/write-status.mjs` exists:

```bash
node scripts/agent-orchestration/write-status.mjs --phase implementation --gate G2=PASS
```

Otherwise director writes markdown directly.
