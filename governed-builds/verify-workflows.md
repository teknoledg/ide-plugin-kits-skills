<!--
Copyright (c) Timothy R. McGuckin 2026. All Rights Reserved.
Copyright (c) Teknoled-G Limited, 2026 #16749208. All Rights Reserved.
-->

# Verify workflows

## Node / npm (default)

```bash
npm ci
npm run lint          # if in charter
npm run test
npm run build
npm run verify        # composite — charter SSOT
```

## Skip build in verify (dev iteration)

When charter allows:

```bash
npm run test -- --skip-build
# project-specific: node scripts/verify.mjs --skip-build
```

## Python

```bash
pip install -r requirements.txt
pytest
# charter verifyCommand: make verify
```

## Monorepo

Run verify from **package root** in charter. Subpackages: document in build-charter.

## Agent procedure

| Step | Command | On fail |
|------|---------|---------|
| 1 | `cd` charter root | Stop |
| 2 | Install per B1 | Fix lockfile/deps |
| 3 | Lint B2 | Fix touched files only |
| 4 | Test B3 | Fix tests |
| 5 | Build B4 | Fix compile |
| 6 | Verify B5 | Parse stderr; minimal diff |

## User summary template

```text
**Build status** — B5: PASS | verify: npm run verify (0) | Next: [docs/deploy/none]
```
