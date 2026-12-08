# Payment-domain correctness checklist

Use for any code path that touches money, PSP/bank integrations, callbacks, settlement, reconciliation, fees, refunds, or approvals. Each item is a question to answer with file:line evidence.

## 1. Amounts
- [ ] Money stored and computed as integer minor units or fixed decimal (`decimal`/`numeric`), never `float64`/JS number arithmetic.
- [ ] Rounding rule for fees/MDR/tax is explicit and consistent across services (same function or same rule).
- [ ] Amount charged is read from the server-side record, never trusted from the client or callback alone; callback amount is compared to the stored amount.
- [ ] Currency stored alongside amount.

## 2. Idempotency
- [ ] Create endpoints accept/derive an idempotency key (e.g. merchant + orderId) enforced by a DB unique constraint.
- [ ] Outbound non-idempotent PSP calls (create VA/QR, charge, disburse, refund) are not blindly retried with the same external id; retry policy is explicit per call.
- [ ] Callback/webhook processing is idempotent: the same notification twice produces one state change and one merchant notification.
- [ ] Queue consumers dedupe by business key.

## 3. State machine
- [ ] Allowed transitions are explicit (table/function), including terminal states.
- [ ] Post-terminal events are handled deliberately: refund/partial refund after `success`, late `paid` after `expired`, chargeback.
- [ ] Out-of-order callbacks (pending arrives after success) cannot regress state.
- [ ] Concurrent updates guarded (row lock or conditional `UPDATE ... WHERE status = ?` + RowsAffected check).

## 4. Callbacks / webhooks (inbound)
- [ ] Signature verified before any processing, using constant-time compare; failures logged without secrets.
- [ ] Replay protection (timestamp window and/or event id dedupe).
- [ ] Respond 2xx fast after durable enqueue; heavy work async.
- [ ] Unknown status codes logged and alerted, not silently mapped to success/failure.
- [ ] Raw payload persisted for audit/reconciliation.

## 5. Outbound merchant notifications
- [ ] Signed payloads; retry with backoff; dedupe id so merchants can be idempotent.
- [ ] Every state the merchant cares about (success, expired, failed, refunded) notifies.

## 6. Time
- [ ] PSP timestamps parsed in the PSP's documented timezone.
- [ ] Settlement cut-off and expiry computed in business timezone (WIB), stored UTC.
- [ ] `paid_at` is the payer's payment time from the PSP, not callback receipt time (or both stored, clearly named).

## 7. Settlement & reconciliation
- [ ] Every successful transaction is linkable to channel/PSP and fee config needed for settlement (no nullable FK that's never filled).
- [ ] Reconciliation matches on stable keys (PSP ref + amount + date), reports unmatched both ways.
- [ ] Settlement batch transitions are maker-checker and auditable; amounts recomputed server-side at approval.

## 8. Security & access
- [ ] RBAC enforced on backend for approvals, credential changes, pricing, payouts — not just hidden in UI.
- [ ] Maker ≠ checker enforced.
- [ ] PSP credentials encrypted at rest, never logged, masked in UI/API responses.
- [ ] No card/PAN/CVV or full account numbers in logs.
- [ ] Merchant isolation: every query scoped by merchant id from the auth context, never from request body.

## 9. Observability
- [ ] Every third-party attempt logged (request id, latency, status, redacted body).
- [ ] Correlation id flows API → queue → consumer → notification.
- [ ] Alerts on stuck `pending` beyond expiry, callback signature failures, DLQ growth.
