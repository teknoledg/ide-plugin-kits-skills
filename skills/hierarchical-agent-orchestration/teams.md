<!--
Copyright (c) Timothy R. McGuckin 2026. All Rights Reserved.
Copyright (c) Teknoled-G Limited, 2026 #16749208. All Rights Reserved.
-->

# Agent teams — roles and Task prompts

Copy the **prompt** block into Task tool `prompt`. Replace `[BRACKET]` placeholders. Always include **return format** so the director can merge results.

---

## Director (parent — not a Task)

**Responsibilities:** charter, gate transitions, parallelization, status files, user summaries, `ai-build.log`.

**Does not:** large file edits when a subagent can own a module.

---

## Discovery team

| Field | Value |
|-------|-------|
| `subagent_type` | `explore` |
| `readonly` | `true` |
| Thoroughness | `very thorough` for greenfield; `medium` for targeted fix |

**Prompt template:**

```text
Discovery for [PROJECT_NAME].

Read: README.md, docs/README.md, .cursor/agent-charter.md, package.json, src/config/routes.js (or equivalent), server/ if present.

Return ONLY:
1. Stack summary (table: Layer · Tech · Path)
2. Existing features vs charter gaps
3. Risk list (auth, secrets, deploy)
4. Recommended next team (Architecture | Implementation) and file scopes
5. Paths that must not be edited without approval

Do not modify files.
```

---

## Architecture team

| Field | Value |
|-------|-------|
| `subagent_type` | `generalPurpose` |

**Prompt template:**

```text
Architecture phase for [PROJECT_NAME].

Inputs: [paste Discovery summary]

Produce or update:
- docs/02-architecture.md (or project ADR path)
- Mermaid system diagram + data-flow for [FEATURE]
- Table: component · responsibility · path

Align with charter non-goals. Mark Planned vs Today in tables.

Return: list of files changed, gate G1 evidence (diagram + table present), open questions.
```

---

## Implementation — frontend

| Field | Value |
|-------|-------|
| `subagent_type` | `generalPurpose` |

**Prompt template:**

```text
Implement [FEATURE] frontend only.

Scope: src/pages/, src/components/, src/styles*.css — mobile-first, then desktop.
Conventions: match existing components; page header comment (purpose, date, author, completeness 0-100).
Out of scope: server/, docs/ unless asked.

Return: files changed, manual test URL (http://localhost:PORT/route), known gaps.
```

---

## Implementation — backend

| Field | Value |
|-------|-------|
| `subagent_type` | `generalPurpose` |

**Prompt template:**

```text
Implement [FEATURE] backend only.

Scope: server/, API routes in server/index.js or equivalent.
Do not expose secrets. Match existing error JSON shape.

Return: endpoints added/changed, example curl, env vars required.
```

---

## Implementation — integrations (MCP)

| Field | Value |
|-------|-------|
| `subagent_type` | `generalPurpose` |

**Prompt template:**

```text
Integrate [SERVICE] per stripe-best-practices (or MCP docs).

Scope: [paths]. Use MCP tools only after reading tool schema.
Mock mode must still work when keys missing.

Return: config vars, webhook notes, mock vs live behavior.
```

---

## Documentation team

| Field | Value |
|-------|-------|
| Parent applies skill | `@multimodal-docs-suite` |

**Prompt template:**

```text
Update docs/ to reflect current src/ and server/.

Follow multimodal-docs-suite (app manual mode): numbered series, README hub, Mermaid, tables, HTML comment headers.
Target completeness: [N] on changed files.

Return: docs touched, completeness scores, broken cross-links if any.
```

---

## Verification team

| Field | Value |
|-------|-------|
| `subagent_type` | `shell` |

**Prompt template:**

```text
Verification for [PROJECT_NAME].

Run: npm run verify (or: [CUSTOM_VERIFY_CMD]).
If fail: capture last 40 lines of error, identify file:line, propose minimal fix scope.

Do not fix unless exit code non-zero and fix is ≤3 files.

Return: exit code, pass/fail, command output summary, suggested owner team (frontend|backend|docs).
```

---

## CI investigator (optional)

| Field | Value |
|-------|-------|
| `subagent_type` | `ci-investigator` |

Use when user provides a failed PR check URL or name.

---

## Parallelization matrix

| Can run in parallel | Must be sequential |
|---------------------|-------------------|
| Discovery + none | Discovery → Architecture |
| Frontend + Backend (disjoint paths) | Architecture → Implementation |
| Documentation + Verification (after G2) | Implementation → Verification |
| Multiple explore (disjoint dirs) | Verification fail → Implementation fix |
