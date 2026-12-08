---
name: docs
description: Writes and syncs engineering documentation against the actual code — service READMEs, Swagger/OpenAPI annotations, integrator API docs (signatures, callbacks, status codes), ADRs, runbooks, env-var tables, and changelogs — and detects doc drift. Use when asked to document, update docs, write a README/ADR/runbook/changelog, fix swagger, or check whether docs match the code.
argument-hint: "[readme|api|adr|runbook|changelog|drift] [path]"
---

# /docs

Docs are claims about the code. Every claim you write must be checked against the code you read in this session.

Mode from `$ARGUMENTS` (infer if missing):

| Mode | Output |
|---|---|
| `readme` | Service/app README: what it is, how it fits the system, run locally, env vars table (from code, not memory), commands, folder map, gotchas |
| `api` | Swag annotations / OpenAPI matching real routes, params, bodies, responses, errors, auth; regenerate (`make swagger`/`swag init`) and check the diff |
| `adr` | `docs/adr/NNNN-<slug>.md` — context, decision, alternatives, consequences |
| `runbook` | Operational how-to for an incident/flow: symptoms, checks (queries/logs/dashboards), actions, rollback, escalation |
| `changelog` | Entries from merged diffs/commits grouped Added/Changed/Fixed/Security, written for the reader (merchant vs internal) |
| `drift` | Report of mismatches between docs and code, with file:line on both sides; fix only if asked |

Templates: `references/templates.md`.

## Method
1. Find the truth sources: router registration, handler structs/validators, config loading (`os.Getenv`, config structs, `.env.example`), Makefile, Dockerfile, migrations, FE routes.
2. Read existing docs; keep their language, tone, and structure unless asked to restructure.
3. Write the minimum that a new teammate or an integrator needs. Prefer tables and runnable commands over prose.
4. Mark anything you couldn't confirm as `TODO(verify): ...` instead of guessing.
5. Verify: regenerate generated docs; run any command you documented if it's safe; check links/anchors.

## Rules
- Never put real secrets, credentials, or customer data in docs — use placeholders.
- Integrator docs (merchants): include exact signature algorithm, header names, example payloads, every status/error code, retry/idempotency semantics, and timezone of every timestamp.
- Write in plain words; no AI-ish filler ("seamlessly", "robust", "leverage").
