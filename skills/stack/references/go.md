# Go backend conventions

## Layering (typical service: `handler → ucase → services → repositories`)
- Handlers: parse + validate input, call one use case, map result/error to HTTP. No business logic, no DB.
- Use cases / services: business rules, orchestration, transactions. Depend on interfaces, not concrete repos.
- Repositories: persistence only. Return domain structs + typed/sentinel errors, never `*gorm.DB` leaks upward.
- Shared internal Go module: changes there affect every service — check all consumers (`grep -r` the import path) and remember services pin a version in `go.mod`.

## Errors
- Wrap with context: `fmt.Errorf("create va: %w", err)`. Compare with `errors.Is/As`, never string matching.
- Never swallow: `_ = x()` on a call that can fail needs a comment explaining why.
- No `panic` in request paths. Recover middleware is a safety net, not control flow.
- Don't log AND return the same error at every layer — log once at the boundary.
- Distinguish "not found" (`gorm.ErrRecordNotFound`) from real failures.

## gorm pitfalls
- `Updates(struct)` skips zero values (`0`, `false`, `""`) — use `map[string]any` or `Select(...)` when zero is meaningful (e.g. `amount = 0`, `is_active = false`).
- `Save` writes all columns — avoid on partially loaded structs.
- Multi-step writes go in `db.Transaction(func(tx *gorm.DB) error {...})`; every call inside must use `tx`, not the outer db.
- Concurrent updates to the same row (callbacks, approvals, balance): lock with `clause.Locking{Strength: "UPDATE"}` or use a conditional update (`WHERE status = 'pending'`) and check `RowsAffected`.
- N+1: loops calling the repo per item → `Preload` / `IN` query.
- Raw SQL: always parameterized (`?`), never `fmt.Sprintf` with user input.
- Uniqueness that matters for correctness (order id per merchant, idempotency key, external id) must be a DB unique constraint, not only an app check.

## Time
- Store UTC (`timestamptz` or UTC `datetime`). Convert to `Asia/Jakarta` only at presentation/report edges.
- Third-party timestamps without offset: determine their zone explicitly (`time.ParseInLocation`), never default to UTC by accident.
- Cut-offs (settlement day, expiry) computed in the business timezone, stored in UTC.
- Use an injectable clock in logic that depends on `time.Now()` so it is testable.

## Concurrency
- Every goroutine has an owner and an exit path (ctx cancel / done channel). Use `errgroup` for fan-out.
- Pass `ctx` through every layer; respect cancellation on HTTP, DB and SQS calls.
- Shared maps need a mutex or `sync.Map`. Run tests with `-race`.

## Outbound HTTP
- Always set timeouts (client + per-request ctx). No `http.DefaultClient` in prod paths.
- Retries only for idempotent requests, with backoff + jitter. Non-idempotent (create VA, charge, disburse) → no blind retry; if retry, regenerate request ids/signatures per attempt and reconcile by query first.
- Log every attempt (request id, status, latency), not just the final one; redact secrets.

## Queues (SQS / workers / consumers)
- At-least-once delivery: consumers MUST be idempotent (dedupe by message/business key).
- Delete the message only after successful processing; let failures return to the queue → DLQ after N receives.
- Visibility timeout > worst-case processing time.
- Poison messages: log with payload id, don't crash-loop.

## Config & secrets
- Secrets from env/secret manager, never committed, never logged (including in error strings and request dumps).
- Fail fast on missing required config at startup.

## API
- Validate at the edge (e.g. ozzo-validation). Return consistent error envelopes; don't leak internal errors/SQL to clients.
- Swagger/swag annotations must match actual routes, params, and response shapes — regenerate after changing handlers.

## Testing
- Table-driven tests with `testify` (`require` for preconditions, `assert` for checks).
- Test behaviour through the use-case interface; mock only at boundaries (repo, PSP client, queue).
- Name the case after the behaviour: `"callback after success is ignored"`.
- Commands: `go build ./...`, `go vet ./...`, `go test -race ./...` (or the Makefile `test` target).
