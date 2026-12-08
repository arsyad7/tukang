# <Feature> — Implementation Plan

- Spec: `./spec.md` · Status: Draft | Approved (<date>)
- Goal: <one sentence>
- Architecture: <2–4 sentences: where the logic lives, data flow across services>
- Stack/roots: <go modules / FE apps touched>
- Deploy order: <e.g. shared-lib tag → db migration → api → queue consumer → web app>

## Tasks

### T1 — <imperative title>  `[judgment|mechanical]` `[parallel group A | after T0]`
- **Files:** `path/a.go` (modify), `path/a_test.go` (create)
- **Interfaces:** `func (s *Svc) Refund(ctx context.Context, in RefundInput) (Trx, error)`; errors: `ErrAlreadyRefunded`
- **Tests first:** `TestRefund/"refund after success marks refunded"`, `.../"second refund rejected"`
- **Steps:**
  1. Write the tests above; run → fail.
  2. Implement ...
  3. Run → pass.
- **Verify:** `cd service && go test -race ./internal/services/...`
- **Done when:** <observable result>

### T2 — ...

## Spec coverage
| Requirement / AC | Tasks |
|---|---|
| R1 | T1, T3 |

## Risks & mitigations
- <risk> → <mitigation>
