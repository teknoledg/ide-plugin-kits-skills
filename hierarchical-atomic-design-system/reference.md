<!--
Purpose: Token examples and component implementation standards for hierarchical-atomic-design-system skill
Last modified: 2026-06-04 | Author: AI Agent | Completeness: 95
-->
<!-- Copyright (c) Timothy R. McGuckin 2026. All Rights Reserved. -->
<!-- Copyright (c) Teknoled-G Limited, 2026 #16749208. All Rights Reserved. -->
# Hierarchical Atomic Design System — Reference

## Base Tokens

```ts
export const baseTokens = {
  color: {
    neutral: {
      0: "#ffffff",
      50: "#f8f8f8",
      100: "#eeeeee",
      900: "#111111",
      1000: "#000000",
    },
    blue: {
      500: "#3b82f6",
      700: "#1d4ed8",
    },
    red: {
      500: "#ef4444",
    },
  },

  space: {
    0: "0px",
    1: "4px",
    2: "8px",
    3: "12px",
    4: "16px",
    6: "24px",
    8: "32px",
    12: "48px",
  },

  radius: {
    none: "0px",
    sm: "4px",
    md: "8px",
    lg: "16px",
    xl: "24px",
    full: "999px",
  },

  font: {
    family: {
      sans: "Inter, system-ui, sans-serif",
      mono: "IBM Plex Mono, monospace",
    },
    size: {
      xs: "12px",
      sm: "14px",
      md: "16px",
      lg: "20px",
      xl: "28px",
      xxl: "40px",
    },
    weight: {
      regular: 400,
      medium: 500,
      semibold: 600,
      bold: 700,
    },
  },
};
```

---

## Semantic Tokens

```ts
export const semanticTokens = {
  surface: {
    page: "color.neutral.0",
    card: "color.neutral.50",
    elevated: "color.neutral.0",
    inverse: "color.neutral.1000",
  },

  text: {
    primary: "color.neutral.1000",
    secondary: "color.neutral.900",
    inverse: "color.neutral.0",
    danger: "color.red.500",
  },

  action: {
    primary: "color.blue.500",
    primaryHover: "color.blue.700",
    danger: "color.red.500",
  },

  border: {
    subtle: "color.neutral.100",
    strong: "color.neutral.900",
  },
};
```

---

## Component Tokens

```ts
export const buttonTokens = {
  primary: {
    background: "action.primary",
    backgroundHover: "action.primaryHover",
    text: "text.inverse",
    radius: "radius.md",
    paddingX: "space.4",
    paddingY: "space.2",
  },

  secondary: {
    background: "surface.card",
    text: "text.primary",
    border: "border.subtle",
    radius: "radius.md",
    paddingX: "space.4",
    paddingY: "space.2",
  },
};
```

---

## Example Component Contract

```ts
export type ButtonVariant = "primary" | "secondary" | "ghost" | "danger";
export type ButtonSize = "sm" | "md" | "lg";

export interface ButtonProps {
  variant?: ButtonVariant;
  size?: ButtonSize;
  isLoading?: boolean;
  isDisabled?: boolean;
  leftIcon?: React.ReactNode;
  rightIcon?: React.ReactNode;
  children: React.ReactNode;
  onClick?: () => void;
}
```

---

## Example Implementation Standard

```tsx
import React from "react";
import { cn } from "@/lib/cn";

type ButtonVariant = "primary" | "secondary" | "ghost" | "danger";
type ButtonSize = "sm" | "md" | "lg";

interface ButtonProps extends React.ButtonHTMLAttributes<HTMLButtonElement> {
  variant?: ButtonVariant;
  size?: ButtonSize;
  isLoading?: boolean;
}

const variantClasses: Record<ButtonVariant, string> = {
  primary:
    "bg-action-primary text-text-inverse hover:bg-action-primary-hover",
  secondary:
    "bg-surface-card text-text-primary border border-border-subtle hover:bg-surface-elevated",
  ghost:
    "bg-transparent text-text-primary hover:bg-surface-card",
  danger:
    "bg-action-danger text-text-inverse hover:opacity-90",
};

const sizeClasses: Record<ButtonSize, string> = {
  sm: "h-8 px-3 text-sm",
  md: "h-10 px-4 text-md",
  lg: "h-12 px-6 text-lg",
};

export function Button({
  variant = "primary",
  size = "md",
  isLoading = false,
  disabled,
  className,
  children,
  ...props
}: ButtonProps) {
  return (
    <button
      className={cn(
        "inline-flex items-center justify-center rounded-token-md font-medium transition focus-visible:outline focus-visible:outline-2 focus-visible:outline-offset-2 disabled:cursor-not-allowed disabled:opacity-50",
        variantClasses[variant],
        sizeClasses[size],
        className
      )}
      disabled={disabled || isLoading}
      aria-busy={isLoading}
      {...props}
    >
      {isLoading ? "Loading…" : children}
    </button>
  );
}
```
