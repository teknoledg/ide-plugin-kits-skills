# Premium plugin — ui-motion

| Premium add-on | Benefit |
|----------------|---------|
| `ui-motion.mdc` rule | Motion discipline on `src/**` |
| `/setup-motion` command | Guided scaffold |
| `src/motion/` kit | tokens, presets, `usePrefersReducedMotion` |
| `ui-motion.css` | Utility classes under `[data-ui-motion]` |
| `motion-design-system-bridge.css` | `--motion-*` → `--ds-*` |

```bash
cd plugins/ui-motion-plugin
node scripts/install.mjs --project /path/to/app --scaffold --bridge-design-tokens
```

Proprietary: [COPYRIGHT](../../COPYRIGHT)
