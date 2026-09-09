# Premium plugin — governed-delivery-generator

The OSS skill describes **what** to install and in **which order**. The premium plugin **runs** the stack:

| Premium add-on | Benefit |
|----------------|---------|
| `install-stack.mjs` | One command bootstraps all sibling plugins |
| `governed-delivery.mdc` rule | UI-before-auth, ship gates |
| `/bootstrap-project` command | Agent-driven greenfield setup |
| Token bridge wiring | Auto `--bridge-auth-tokens` + `--bridge-design-tokens` |

```bash
cd plugins/governed-delivery-generator-plugin
node scripts/install-stack.mjs --target /path/to/next-app --brand "My App"
```

Proprietary: [COPYRIGHT](../../COPYRIGHT)
