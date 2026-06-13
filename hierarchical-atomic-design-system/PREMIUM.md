# Premium plugin — design-system

| Premium add-on | Benefit |
|----------------|---------|
| Project rule | Enforces tokens on `src/**` edits |
| `/scaffold-design-system` | Slash command |
| `src/design-system/` scaffold | Tokens, primitives, atoms, CSS `--ds-*` |
| `auth-token-bridge.css` | Auth UI inherits design tokens |

```bash
cd plugins/design-system-plugin
npm run install:scaffold -- /path/to/app --bridge-auth-tokens
```

Proprietary: [COPYRIGHT](../../COPYRIGHT)
