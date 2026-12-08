# <Product> — Technical Specification

- Version: 0.1 · Status: Draft | Approved (<date>) · FSD: `./02-fsd.md`

## 1. Context & constraints
## 2. Architecture
Component diagram (mermaid), responsibilities, sync vs async boundaries.
## 3. Stack & key libraries
| Concern | Choice | Why |
## 4. Data model
`erDiagram`, then per table: columns, types, constraints (unique/FK), indexes, retention. Migrations plan.
## 5. API contracts
Per endpoint: method/path, auth & role, request, response, errors, idempotency, rate limit, FRs.
## 6. Events / queues / webhooks
Producer, consumer, payload, delivery semantics, retry/DLQ, idempotency key.
## 7. Key flows
`sequenceDiagram` for each critical flow (incl. failure paths).
## 8. State machines
Entity, states, transitions, guards, who triggers.
## 9. Security
AuthN/Z, data scoping, secrets, input validation, audit log, threat notes.
## 10. Non-functional strategy
Performance targets & approach, scaling, caching, availability, backups.
## 11. Observability
Logs (correlation id), metrics, alerts, dashboards.
## 12. Rollout
Environments, feature flags, migration order, backward compatibility, rollback.
## 13. Decisions (ADRs)
| ADR | Decision | Alternatives |
## 14. Traceability
| FR | Components / endpoints / tables |
## 15. Risks & open questions
