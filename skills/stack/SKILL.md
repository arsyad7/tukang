---
name: stack
description: Shared engineering conventions for Go backend services, React/TypeScript frontends, and payment-domain correctness (money, idempotency, webhooks, settlement). Use when writing, reviewing, or auditing Go or React/TS code, or any code that moves money, and no more specific skill applies. Other skills in this suite load its references.
user-invocable: false
---

# Stack conventions (shared knowledge base)

This skill is a library other skills read from. Load only the reference you need.

## Rule zero: detect, never assume
Before applying any convention, detect the real stack from the repo: `go.mod`, `package.json` + lockfile, `Makefile`, `Dockerfile`, CI config, existing `CLAUDE.md`/`README.md`.
Repository conventions beat this file. If the repo does it differently and consistently, follow the repo and only flag it when it causes a real defect.

## References (relative to this skill's directory)
| File | Load when |
|---|---|
| `references/go.md` | Touching Go services: layering, errors, gorm, concurrency, SQS, testing |
| `references/frontend.md` | Touching React/TS: state, data fetching, forms, antd + Tailwind, typing |
| `references/payments.md` | Code that creates/updates transactions, calls a PSP/bank, handles callbacks/webhooks, settlement, reconciliation, fees, refunds, credentials, RBAC on approvals |
| `references/commands.md` | You need the right build/test/lint command for verification |

## Severity scale (used by audit, review, debug)
- **P0 Critical**: money lost/duplicated, auth bypass, secret leak, data corruption, prod outage.
- **P1 High**: wrong business result in a realistic path, missing idempotency on money path, broken core flow.
- **P2 Medium**: edge-case bug, missing validation, perf issue under realistic load, misleading docs for integrators.
- **P3 Low**: maintainability, naming, minor UX polish.
