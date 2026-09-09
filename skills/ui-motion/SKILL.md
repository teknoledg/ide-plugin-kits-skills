---
name: ui-motion
description: >-
  Adds consistent UI microanimations and object transitions — page enter, stagger,
  card lift, button press; reduced-motion safe. Use when polishing UX, adding motion
  classes, or wiring timing tokens with the design-system paint layer.
disable-model-invocation: false
---

# UI Motion

The **timing and movement** layer — sits beside Atomic Design (structure) and Design System (paint).

## Install

```bash
cd plugins/ui-motion-plugin
node scripts/install.mjs --project /path/to/app --scaffold --bridge-design-tokens
```

## App shell

Add to root layout:

```tsx
<html data-ui-motion>
  <body>...</body>
</html>
```

```css
@import '../styles/design-system.css';           /* optional */
@import '../styles/motion-design-system-bridge.css'; /* optional */
@import '../styles/ui-motion.css';
```

## CSS utility classes

| Class | Use |
|-------|-----|
| `ui-motion-page-enter` | Route/page mount |
| `ui-motion-stagger-grid` | Card grids |
| `ui-motion-stagger-list` | Feed rows |
| `ui-motion-object-interactive` | Hover lift tiles |
| `ui-motion-object-row` | List row polish |
| `ui-motion-chip` | Filter chips |
| `ui-motion-slide-content` | Carousel / tab swap |

## TypeScript

```tsx
import { buildTransition, motionClasses, usePrefersReducedMotion } from '@/motion';

const reduced = usePrefersReducedMotion();
style={{ transition: buildTransition('lift', reduced) }}
```

## Rules

1. **Always** honor `prefers-reduced-motion` — use provided CSS + hooks.
2. **Never** animate layout-critical properties without fallbacks.
3. **Prefer** CSS classes for page/stagger; TS `buildTransition` for inline/component styles.
4. **Token order:** motion reads `--motion-*`; bridge to `--ds-*` when design-system installed.

## Stack position

```text
Atomic Design → structure
Design System → paint & spacing
UI Motion     → timing & movement
Passwordless Auth → optional overlay (inherits tokens)
```

## Premium plugin (proprietary)

> **MIT skill** — motion patterns. **[ui-motion-plugin](../../plugins/ui-motion-plugin/)** installs CSS utilities, TS helpers, rules, and design-token bridge.

See [PREMIUM.md](./PREMIUM.md) · [plugins/docs/ui-motion](../../plugins/docs/ui-motion/README.md)
