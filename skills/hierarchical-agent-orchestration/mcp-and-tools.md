<!--
Copyright (c) Timothy R. McGuckin 2026. All Rights Reserved.
Copyright (c) Teknoled-G Limited, 2026 #16749208. All Rights Reserved.
-->

# MCP and tools matrix

## Before any MCP call

1. List `~/.cursor/mcps/*/SERVER_METADATA.json` or use session catalog.
2. Read tool **schema** JSON under `mcps/<server>/tools/`.
3. Use `serverName` from metadata (not folder id) for Automations only.

## Team → MCP mapping

| Team | MCP (if connected) | Fallback |
|------|-------------------|----------|
| Billing / Stripe | `plugin-stripe-stripe` | Read `server/` + docs manually |
| Issue tracking | Linear MCP | `gh issue` |
| Incidents | PagerDuty MCP | Status report only |
| Errors | Sentry MCP | Local logs |
| Repo/PR | — | `gh` via shell subagent |

## Tool policies

| Tool | Policy |
|------|--------|
| Task | Max 3 parallel subagents unless user approves more |
| Shell destructive | Denied by hook unless charter allows |
| Write / StrReplace | Implementation teams only; not readonly explore |
| WebFetch | Discovery only when repo docs insufficient |

## Verification without MCP

```bash
npm run verify
npm run test
gh pr checks  # ci-investigator subagent
```

## Auth failures

One `mcp_auth` per server per session, then retry once. Record failure in LATEST blockers.

## Project mcp.json template

```json
{
  "mcpServers": {
    "stripe": {
      "command": "npx",
      "args": ["-y", "@stripe/mcp", "--tools=all"],
      "env": {
        "STRIPE_SECRET_KEY": "${env:STRIPE_SECRET_KEY}"
      }
    }
  }
}
```

Keep secrets in env, never in repo. Document required vars in `docs/10-environment-variables.md`.
