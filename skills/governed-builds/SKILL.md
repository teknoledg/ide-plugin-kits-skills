---
name: governed-builds
description: >-
  Runs governed build and ship workflows with hard-stop gates (B0–B6), verify
  command SSOT, lint/test/build sequencing, CI alignment, and build status
  reports. Use when implementing features, fixing CI, running npm run verify,
  preparing merge-ready PRs, or when the user asks for governed builds or
  verified shipping.
disable-model-invocation: false
---

<!-- Copyright (c) Timothy R. McGuckin 2026. All Rights Reserved. -->
<!-- Copyright (c) Teknoled-G Limited, 2026 #16749208. All Rights Reserved. -->
# Governed builds

No work is **merge-ready** or **shipped** until build gates pass or the user waives in chat. Pair with `@hierarchical-agent-orchestration` for multi-agent delivery; this skill owns **compile → test → verify → release checks** only.

## When to apply

- Before claiming a task done
- After implementation, before docs or deploy
- CI failures, `npm run verify`, smoke tests
- User asks: governed build, verify clean, merge-ready, ship gate

## Build charter (project SSOT)

Read `.cursor/build-charter.md` first. It defines:

| Field | Example |
|-------|---------|
| `verifyCommand` | `npm run verify` |
| `buildCommand` | `npm run build` |
| `testCommand` | `npm run test` |
| `lintCommand` | `npm run lint` or — |
| `nodeVersion` | `20` |
| `packageManager` | `npm` |

If missing, create from [build-charter.template.md](../template/.cursor/build-charter.template.md) in the plugin.

## Gates B0–B6 (hard stops)

| Gate | Name | PASS when |
|------|------|-----------|
| B0 | Build charter | `.cursor/build-charter.md` exists with verify command |
| B1 | Dependencies | `npm ci` or install succeeds; lockfile committed if required |
| B2 | Lint | Lint command exit 0 on touched scope (or charter says skip) |
| B3 | Test | Test/smoke command exit 0 |
| B4 | Build | Production build exit 0 |
| B5 | Verify | Full `verifyCommand` exit 0 |
| B6 | Release | Env templates match code; no secrets staged; deploy doc OK |

Record gates in `logs/governed-builds/status/LATEST.md`. Details: [gates.md](gates.md).

## Standard workflow

```text
Read charter → B1 install → B2 lint → B3 test → B4 build → B5 verify → Update LATEST → User summary
```

| Step | Input | Action | Verify |
|------|-------|--------|--------|
| 1 | build-charter.md | Read commands | B0 PASS |
| 2 | Repo | Run install if deps changed | B1 PASS |
| 3 | Changed files | Lint | B2 PASS |
| 4 | — | Test/smoke | B3 PASS |
| 5 | — | Build | B4 PASS |
| 6 | — | Full verify | B5 PASS |
| 7 | Deploy scope | Release checklist | B6 PASS |

Workflows: [verify-workflows.md](verify-workflows.md) · CI: [ci-integration.md](ci-integration.md)

## Status report

After each gate batch:

```bash
node scripts/governed-builds/write-build-status.mjs --gateB5=PASS --note "verify clean"
```

Or update `logs/governed-builds/status/LATEST.md` per plugin schema.

## Forbidden without explicit user request

- `git commit`, `git push`, `git push --force`
- `npm publish`, production deploy
- `--no-verify`, skipping hooks
- Committing `.env` or secrets

## Waivers

User may `waive B3` in chat. Note `WAIVED` + date in LATEST.

## Integration with other plugins

| Plugin | Role |
|-----|------|
| agent-orchestration-plugin | Director + subagents; G3 often equals B5 |
| multimodal-docs-plugin | Docs after B5 |
| design-system-plugin | UI before verify |

## Quality checklist

- [ ] B5 verify run in this session (not assumed)
- [ ] Exit code captured in LATEST or summary
- [ ] Failures scoped to minimal fix files
- [ ] `logs/ai-build.log` one-line audit for B5 PASS/FAIL
- [ ] No ship claim on B4 alone (build ≠ full verify)

## Additional resources

- [gates.md](gates.md)
- [verify-workflows.md](verify-workflows.md)
- [ci-integration.md](ci-integration.md)

## Premium plugin (proprietary)

> **This folder is MIT-licensed** agent instructions. The full **[governed-builds-plugin](../../plugins/governed-builds-plugin/)** adds Cursor rules, shell hooks, build charter, status CLI, and optional CI workflow.

See [PREMIUM.md](./PREMIUM.md) · Docs: [plugins/docs/governed-builds](../../plugins/docs/governed-builds/README.md)
