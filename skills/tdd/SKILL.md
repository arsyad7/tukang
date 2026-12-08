---
name: tdd
description: Test-driven development loop (red → green → refactor) for Go and TypeScript. Use when implementing a feature, fixing a bug, or changing behaviour where a test can express the requirement — especially business rules, state transitions, money calculations, parsers, and API handlers.
argument-hint: "[behaviour to implement]"
---

# /tdd

**Iron law: no production code without a failing test first.** If you wrote code before the test, delete it and start over from the test.

## Cycle
1. **RED** — write one test for one behaviour. Name it after the behaviour (`"refund after success marks refunded"`).
2. **Verify RED (mandatory)** — run it; it must fail, and fail for the expected reason (assertion, not compile error or typo). If you didn't watch it fail, you don't know it tests the right thing.
3. **GREEN** — the minimal code to pass. No extra features, no speculative params.
4. **Verify GREEN** — run the test and the package suite. Test fails → fix the code, not the test (unless the test was wrong — then say so explicitly).
5. **REFACTOR** — clean up with tests green. Re-run.
6. Repeat with the next behaviour. Commit at green points if the user works with commits.

## Go specifics
- Table-driven tests + `testify/require`. Use `t.Run(tc.name, ...)`.
- Test through the use-case/service interface; fake repositories/PSP clients at boundaries (hand-written fakes are fine).
- Inject clock and ID generators so time/idempotency tests are deterministic.
- Run `go test -race ./path/...`.

## TypeScript specifics
- If no test runner exists in the FE app, don't add one silently — ask, or verify via `tsc -b` + lint + driving the UI (`verify` skill).
- Prefer testing pure logic (formatters, mappers, reducers, validators) and hooks over snapshotting components.

## What to test first in money code
Boundaries and illegal transitions: zero/negative amounts, rounding at .5, duplicate callback, callback after terminal state, out-of-order events, timezone at midnight WIB/UTC, concurrent updates.

## Escape hatches (say which one you're using)
- Pure config/wiring/UI layout changes: verify via build + run instead of a unit test.
- Spike to learn an API: allowed, then throw it away and TDD the real code.
