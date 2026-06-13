<!--
Copyright (c) Timothy R. McGuckin 2026. All Rights Reserved.
Copyright (c) Teknoled-G Limited, 2026 #16749208. All Rights Reserved.
-->

# CI integration

Align local **B5** with CI so governed builds match the pipeline.

## Checklist

| Item | Action |
|------|--------|
| Same command | CI runs charter `verifyCommand` or strict subset |
| Node version | Match `build-charter` `nodeVersion` |
| Env | CI uses secrets store; never commit keys |
| PR gate | Required check = verify job |

## GitHub Actions (template)

See plugin `template/scaffold/.github/workflows/governed-verify.yml`.

## ci-investigator subagent

When user gives a failed check URL:

```
subagent_type: ci-investigator
```

Map CI failure to B2–B5 and fix locally before push.

## gh CLI

```bash
gh pr checks
gh run view --log
```

## No green CI claim without evidence

Capture check name + conclusion in LATEST or user summary.
