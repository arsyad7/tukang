# Kasir UMKM — FSD (excerpt) · Status: Approved

## Roles
| Action \ Role | Owner | Kasir |
|---|---|---|
| Create sale | ✓ | ✓ |
| Cancel sale | ✓ | ✗ |
| View daily report | ✓ | ✗ |

## Sale states
`completed` → `cancelled` (Owner only). `cancelled` is terminal.

#### FR-01 Create sale
- Inputs: items[] (product_id, qty ≥ 1 integer), payment_method ∈ {cash, qris}, cash_received (required when cash, ≥ total).
- Behaviour: total = Σ snapshot price × qty; stock decremented per item; stock may go negative (flag `stock_negative=true`). Returns sale id, total, change (cash).
- Errors: empty items → 422 "Minimal 1 item"; unknown/inactive product → 422; cash_received < total → 422 "Uang kurang".

#### FR-02 Cancel sale
- Owner only; reason required (min 5 chars). Restores stock for each item. Already-cancelled → 409.

#### FR-03 Daily report
- Owner only. For a date (WIB 00:00–23:59): omzet (completed sales only), number of sales, top 5 items by qty, products with negative stock.
