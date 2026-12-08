# <Product> — Test Cases

- Version: 0.1 · Status: Draft | Approved (<date>) · Sources: FSD, flows, tech spec

## Summary
| Priority | Count | Unit | Integration | API | E2E | Manual |
|---|---|---|---|---|---|---|

## Cases
| ID | FR / flow | Title | Level | Priority | Preconditions | Steps | Test data | Expected result |
|---|---|---|---|---|---|---|---|---|
| TC-001 | FR-01 | Create order with valid data | API | P0 | Logged in as Customer | POST /orders ... | amount=150000 | 201, status=pending, row in orders |

## Coverage matrix
| FR | Test cases |
|---|---|

## Out of scope for testing
