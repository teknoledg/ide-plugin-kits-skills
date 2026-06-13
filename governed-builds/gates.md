<!--
Copyright (c) Timothy R. McGuckin 2026. All Rights Reserved.
Copyright (c) Teknoled-G Limited, 2026 #16749208. All Rights Reserved.
-->

# Build gates B0–B6

## Gate table

| Gate | Owner | PASS evidence |
|------|-------|----------------|
| B0 | Human / agent | `build-charter.md` complete |
| B1 | shell | Install log exit 0 |
| B2 | shell / linter | Lint exit 0 or charter `lintCommand: —` |
| B3 | shell | Test command exit 0 |
| B4 | shell | Build command exit 0 |
| B5 | shell | Verify command exit 0 |
| B6 | Director | Release row in LATEST; no secrets in `git status` |

## Failure handling

| Situation | Action |
|-----------|--------|
| B3 fail | Fix tests first; do not waive B5 |
| B4 fail | Fix compile/bundle; re-run B4 before B5 |
| B5 fail | Read last 40 lines; assign minimal file scope |
| Flaky test | Note in LATEST; user decides waive |

## Audit line (`logs/ai-build.log`)

```text
[ISO8601] Governed Builds — Gate B5 PASS: npm run verify exit 0.
```

## LATEST.md gate rows

```markdown
| B5 Verify | PASS | npm run verify @ 2026-06-04T12:00:00Z |
```
