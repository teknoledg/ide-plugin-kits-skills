---
name: multimodal-passwordless-auth
description: >-
  Installs and wires multimodal passwordless auth for Next.js — magic link, email
  OTP, passkey, and GitHub OAuth; mock or API providers; routes or overlay layout. Use when setting
  up sign-in, AuthGate, session cookies, customer portal, or combining with design-system token bridge.
disable-model-invocation: false
---

# Multimodal passwordless auth

Portable **passwordless + lost-key** auth for Next.js App Router projects.

## When to apply

- New app needs sign-in before features
- Replacing email/password with magic link, OTP, or passkey
- Wiring same-origin `/api/auth/*` or external auth API
- Pairing with `@hierarchical-atomic-design-system` via token bridge

## Install

```bash
cd plugins/multimodal-passwordless-auth-plugin
node scripts/install.mjs --all /path/to/next-app --scaffold \
  --provider mock \
  --layout routes \
  --brand "Your App" \
  --methods magic_link,email_otp,passkey,github \
  --bridge-design-tokens
```

**Customer portal (Cursor Plugin Kits):** use `--provider same-origin-api`, `--brand "Cursor Plugin Kits"`, and `--methods magic_link,email_otp,passkey,github`. See [`Biz_Ops/docs/CUSTOMER-PORTAL-AUTH.md`](../../../Biz_Ops/docs/CUSTOMER-PORTAL-AUTH.md).

## Providers

| Provider | Session | Use when |
|----------|---------|----------|
| `mock` | sessionStorage | Local demo, no backend |
| `same-origin-api` | HttpOnly cookies via `/api/auth/session` | Next.js API routes in app |
| `api-proxy` | Same-origin proxy to upstream API | SaaS product on custom domain |
| `external-api` | `NEXT_PUBLIC_AUTH_API_BASE` prefix | Separate auth host |

## Layouts

| Layout | Delivers |
|--------|----------|
| `routes` | `/auth/sign-in`, `/auth/lost-key`, `/dashboard`, AuthGate pages |
| `overlay` | `AuthGateOverlay` + public route allowlist — for existing app shells |

## Design system bridge

When design-system scaffold is installed first, use `--bridge-design-tokens` and import:

```css
@import '../styles/design-system.css';
@import '../styles/auth-token-bridge.css';
@import '../styles/auth-flow.css';
```

## Production API routes

Implement under `app/api/auth/*`:

- `GET /api/auth/session`
- `POST /api/auth/magic-link`, `/email-otp/send`, `/email-otp/verify`
- `POST /api/auth/passkey/login/options`, `/verify`
- `POST /api/auth/logout`
- `GET /api/auth/github/start` → `GET /api/auth/github/callback` (GitHub OAuth — link repo invites)

**GitHub env:** `GITHUB_CLIENT_ID`, `GITHUB_CLIENT_SECRET`, `GITHUB_OAUTH_CALLBACK_URL`

## Generator stack

Part of **governed-delivery-generator**: install design-system first, then auth, then governed-builds.

## Premium plugin (proprietary)

> **MIT skill** — auth patterns. **[multimodal-passwordless-auth-plugin](../../plugins/multimodal-passwordless-auth-plugin/)** copies production-ready components, routes, and config into your Next.js app.

See [PREMIUM.md](./PREMIUM.md) · [plugins/docs/multimodal-passwordless-auth](../../plugins/docs/multimodal-passwordless-auth/README.md)
