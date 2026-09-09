---
name: hierarchical-atomic-design-system
description: Builds and governs scalable UIs via hierarchical atomic design — layered tokens, primitives, molecules, organisms, templates, and thin pages. Use when building, refactoring, extending, or reviewing any software product UI, design systems, component libraries, theme tokens, or when preventing one-off screen styling.
disable-model-invocation: false
---

<!-- Copyright (c) Timothy R. McGuckin 2026. All Rights Reserved. -->
<!-- Copyright (c) Teknoled-G Limited, 2026 #16749208. All Rights Reserved. -->
# Hierarchical Atomic Design System Builder

## Purpose

Use this skill whenever building, refactoring, extending, or reviewing any software product that requires a scalable user interface.

The skill ensures that every build implements a hierarchical atomic design system using inherited style tokens, component composition, reusable primitives, and governed UI patterns.

The output must not be a collection of one-off screens.

The output must be a system.

---

## Core Principle

Every interface must be built from reusable design primitives.

Never build pages first.

Build the system first.

```text
Design Tokens
↓
Atomic Components
↓
Molecules
↓
Organisms
↓
Templates
↓
Pages
↓
Product Workflows
```

---

## Mandatory Architecture

Every project must include the following structure unless the existing framework requires an equivalent alternative.

```text
/src
│
├── design-system/
│   ├── tokens/
│   │   ├── base.tokens.ts
│   │   ├── semantic.tokens.ts
│   │   ├── component.tokens.ts
│   │   └── theme.tokens.ts
│   │
│   ├── primitives/
│   │   ├── Box.tsx
│   │   ├── Stack.tsx
│   │   ├── Grid.tsx
│   │   ├── Text.tsx
│   │   ├── Button.tsx
│   │   ├── Input.tsx
│   │   └── Surface.tsx
│   │
│   ├── components/
│   │   ├── atoms/
│   │   ├── molecules/
│   │   ├── organisms/
│   │   └── templates/
│   │
│   ├── patterns/
│   │   ├── EmptyState.tsx
│   │   ├── ErrorState.tsx
│   │   ├── LoadingState.tsx
│   │   ├── ConfirmDialog.tsx
│   │   └── DataTable.tsx
│   │
│   ├── themes/
│   │   ├── default.theme.ts
│   │   ├── dark.theme.ts
│   │   └── brand.theme.ts
│   │
│   └── index.ts
```

**Existing projects:** Before adding files, audit the repo for an equivalent structure (e.g. `src/design-system/`, CSS custom properties, Tailwind theme extensions, or component libraries). Extend what exists; map TS-token examples in [reference.md](reference.md) to the project's token format.

---

## Token Inheritance Model

Tokens must be layered.

No component should hard-code raw colours, font sizes, spacing values, radii, shadows, or animation timings.

```text
Base Tokens
↓
Semantic Tokens
↓
Component Tokens
↓
Theme Overrides
↓
Runtime Context
```

### Base Tokens

Base tokens define raw design values.

They are not used directly in product components unless building the design system itself.

See [reference.md — Base Tokens](reference.md#base-tokens).

### Semantic Tokens

Semantic tokens describe product meaning.

Product UI must prefer semantic tokens over base tokens.

See [reference.md — Semantic Tokens](reference.md#semantic-tokens).

### Component Tokens

Component tokens map semantic meaning to actual component behaviour.

See [reference.md — Component Tokens](reference.md#component-tokens).

---

## Required Component Hierarchy

### Atoms

Atoms are the smallest functional UI elements.

Examples:

```text
Button
Input
Text
Icon
Badge
Avatar
Checkbox
Radio
Select
Tooltip
Surface
```

Atoms must be:

* tokenized
* accessible
* reusable
* prop-driven
* theme-aware

### Molecules

Molecules combine atoms into small reusable interface units.

Examples:

```text
SearchField
FormRow
UserBadge
StatusPill
EvidenceCard
RuleConfidenceBadge
```

### Organisms

Organisms combine molecules into meaningful product sections.

Examples:

```text
Header
Sidebar
EvidencePanel
RulebookEditor
ApprovalTimeline
PricingTable
TenantSwitcher
```

### Templates

Templates define layout and structural patterns.

Examples:

```text
DashboardLayout
AuthLayout
WorkspaceLayout
SettingsLayout
EditorLayout
ReportLayout
```

### Pages

Pages should contain minimal styling.

Pages orchestrate templates, organisms, data, routing, and state.

Pages should not define unique visual systems.

---

## Build Rule

Before creating a new visual component, Cursor must check:

```text
1. Does a primitive already exist?
2. Does an atom already exist?
3. Does a molecule already exist?
4. Can an organism be extended?
5. Is this a real reusable pattern?
6. Does it require new tokens?
7. Does it belong in the design system?
```

Only create new components when reuse is not appropriate.

---

## Anti-Patterns

Do not create one-off screen styling.

Do not hard-code colours.

Do not hard-code spacing.

Do not use arbitrary Tailwind values unless explicitly approved.

Do not create duplicate buttons.

Do not create multiple card styles without tokenized variants.

Do not place business logic inside visual primitives.

Do not create inaccessible controls.

Do not use raw hex values in components.

Do not bypass the design system because a screen is “quick”.

Do not make every component global.

Do not create giant components that mix layout, data fetching, business logic, and styling.

---

## Required Styling Behaviour

All styling must support:

```text
Theme inheritance
Brand overrides
Dark mode
Responsive scaling
Accessibility states
Focus states
Hover states
Disabled states
Loading states
Error states
Density modes
```

**Mobile first:** Design and implement for narrow viewports first; scale up for desktop wide screens.

---

## Minimum Token Categories

Every project must define tokens for:

```text
Colour
Typography
Spacing
Radius
Shadow
Border
Motion
Opacity
Z-index
Breakpoints
Layout
Density
State
```

---

## Required UI States

Every interactive component must define:

```text
Default
Hover
Focus
Active
Disabled
Loading
Error
Success
Warning
Selected
Readonly
```

---

## Accessibility Requirements

Every component must support:

```text
Keyboard navigation
Visible focus state
ARIA where needed
Semantic HTML
Sufficient contrast
Reduced motion
Screen reader labels
Error messaging
Form labelling
```

---

## Cursor Behaviour

When asked to generate or modify UI, Cursor must:

1. Inspect the existing design system.
2. Identify reusable primitives.
3. Extend tokens instead of hard-coding values.
4. Build at the lowest reusable level.
5. Keep page files thin.
6. Add or update component documentation.
7. Add examples where appropriate.
8. Avoid visual drift.
9. Preserve brand hierarchy.
10. Explain any new token or component introduced.

---

## Required Output When Building UI

Every UI implementation should include:

```text
Component files
Token updates
Theme updates if required
Usage examples
Accessibility notes
State coverage
Responsive behaviour
Relevant tests
```

---

## Documentation Requirement

Every design-system component must include:

```text
Purpose
Variants
Props
States
Accessibility notes
Usage examples
Do / Do Not guidance
Token dependencies
```

See [reference.md — Example Component Contract](reference.md#example-component-contract) and [Example Implementation Standard](reference.md#example-implementation-standard).

---

## Design System Governance

Any change to a primitive, token, or theme must be treated as a system-wide change.

Before changing a token, Cursor must consider:

```text
What components inherit this?
What pages will change?
Is this a base token or semantic token?
Should this be a new semantic alias?
Does this affect dark mode?
Does this affect accessibility?
Does this introduce visual drift?
```

---

## Review Checklist

A build is not complete unless:

```text
No raw hex values in components
No arbitrary spacing in product UI
No duplicate primitives
Tokens are inherited correctly
Components are accessible
States are covered
Responsive behaviour is defined
Pages are thin
Design system exports are updated
Documentation is updated
```

---

## Final Instruction

Build the interface as a governed design system, not as a set of screens.

Every screen must prove the system.

Every component must inherit from tokens.

Every token must have a purpose.

Every exception must be documented.

---

## Additional resources

Token and component code examples: [reference.md](reference.md)

## Premium plugin (proprietary)

> **MIT skill** — architecture contract. **[design-system-plugin](../../plugins/design-system-plugin/)** drops scaffolds, rules, and token bridges into your app.

See [PREMIUM.md](./PREMIUM.md) · [plugins/docs/design-system](../../plugins/docs/design-system/README.md)
