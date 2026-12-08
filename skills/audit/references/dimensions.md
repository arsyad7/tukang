# Audit dimensions and checklists

## security
- AuthN on every non-public route; token validation (expiry, signature, audience); session fixation.
- AuthZ / RBAC enforced server-side on each handler; tenant/merchant scoping taken from auth context, not request body (IDOR).
- Maker-checker for approvals; privilege escalation via role edit endpoints.
- Injection: raw SQL with string formatting, command exec, template injection, path traversal in file handlers.
- Secrets: hardcoded keys, credentials in repo files/SQL dumps/.env committed, secrets in logs or error responses.
- Webhook/callback signature verification (constant-time), replay protection.
- CORS (`*` with credentials), CSRF on cookie-auth endpoints, security headers, rate limiting on login/OTP/create endpoints.
- SSRF on any URL taken from input (callback URLs!). Validate scheme/host, block internal ranges.
- FE: `dangerouslySetInnerHTML`, tokens in localStorage/JS-readable cookies, secrets in `VITE_*`.
- Dependency risk: very old or known-vulnerable modules (`go list -m -u all`, `yarn npm audit` if available).

## money (data correctness) — use ../stack/references/payments.md in full
- Amounts, idempotency, state machine, callbacks, notifications, time, settlement/reconciliation, access.
- Cross-service contracts: field set in service A that service B relies on (e.g. a FK the worker needs) — trace producer → consumer.

## reliability
- Errors swallowed / logged-and-ignored on critical paths; panics in request paths.
- Outbound calls without timeout; retry policies on non-idempotent calls.
- Queue consumers: idempotency, delete-after-success, DLQ, visibility timeout.
- Transactions: multi-write without tx, tx using outer db handle, missing row locks on contended rows.
- Goroutine leaks, unbounded channels/maps, missing ctx propagation.
- Startup: missing config fails late; health checks that don't check dependencies.
- Migrations: destructive without backfill, missing indexes for new query patterns, non-reversible.

## perf
- N+1 queries, missing indexes on filter/sort columns (check migrations vs query WHERE clauses), `SELECT *` on wide tables in lists.
- Unpaginated list endpoints and exports loading everything in memory.
- Hot-path allocations / JSON re-encoding / regex compile per request.
- FE: unvirtualized large tables, refetch storms (missing staleTime), giant bundles, effects causing render loops.

## ux (frontend)
- Every async view: loading, error (actionable), empty states.
- Pages wired to endpoints that no longer exist / hardcoded mock data (faker) left in prod paths.
- Forms: double-submit on money actions, server errors not shown, validation mismatch with backend.
- Number/date formatting (IDR, WIB label), tabular numbers in tables.
- Accessibility: labels, focus states, keyboard nav for modals/menus, contrast. See ../ui/references/principles.md.
- Flows that exist in BE but have no UI (forcing Postman usage).

## docs
- Swagger/OpenAPI vs actual routes, params, response shapes, `@host`/base path.
- README setup steps that no longer work; env vars referenced in code but undocumented.
- Integrator-facing docs (signature algorithm, callback payloads, status codes) vs implementation.
