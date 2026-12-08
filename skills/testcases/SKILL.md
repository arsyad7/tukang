---
name: testcases
description: Derives a traceable test case suite from the FSD, user flows, and tech spec — functional, negative, edge, permission, security, and non-functional cases with IDs, priorities, levels (unit/integration/API/E2E/manual), and a coverage matrix — used both to drive TDD during build and to run QA afterwards. Use after the tech spec, or when asked for test cases, a test plan, or QA scenarios.
argument-hint: "[run folder]"
---

# /testcases

Input: `02-fsd.md`, `03-user-flows.md`, `04-tech-spec.md`. Output: `05-test-cases.md` (`references/testcases-template.md`).

## Steps
1. For every FR: at least one happy-path case, plus negative cases for each validation rule, each error/edge case listed in the FSD, and each permission boundary (allowed role ✓, denied role ✗).
2. For every state machine: each allowed transition, and the important illegal ones (event after terminal state, out-of-order, duplicate).
3. For every user flow: one E2E case following the flow end to end.
4. Cross-cutting: security (authZ/IDOR, injection, secrets in responses), idempotency/concurrency where relevant, NFR checks with numbers (e.g. list endpoint p95 < 500 ms with 10k rows).
5. Assign **priority** — P0 (core flow, money, security; release blocker), P1 (important, must pass), P2 (nice to have) — and **level**: unit / integration / API / E2E / manual. Prefer the lowest level that proves the behaviour.
6. Build the coverage matrix FR → TC. Any FR without a TC is a defect in this document.
7. Self-check: each case has concrete data and an observable expected result (status code, field value, DB row, UI text) — "works correctly" is not an expected result.

## Rules
- Test cases describe behaviour, not implementation. They must stay valid if the code is refactored.
- Keep IDs stable (TC-001...) — QA reports and the ledger reference them.
