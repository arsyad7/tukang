---
name: techspec
description: Writes the technical specification from an approved PRD/FSD — architecture, stack choice (greenfield) or fit into the existing codebase, data model, API and event contracts, sequence diagrams, security, NFR strategy, observability, rollout, ADRs, and FR-to-component traceability. Use after product docs are approved, or when asked for a tech spec, TSD, system design, or architecture doc.
argument-hint: "[run folder]"
---

# /techspec — technical specification

Input: approved `01-prd.md`, `02-fsd.md`, `03-user-flows.md`. Output: `04-tech-spec.md` (`references/techspec-template.md`), plus ADRs for significant decisions.

## Steps
1. **Existing codebase?** Read it: stack, layering, conventions, shared modules, deploy setup (`../stack/SKILL.md` and its references). The design must fit what exists unless there's a stated reason to diverge.
2. **Greenfield?** Propose a stack only from the constraints in the requirements (team skills, hosting, scale, budget). Give 2 options max with a recommendation; don't introduce tech the user's team doesn't know without flagging it.
3. **Design holistically**: "If we built this from scratch knowing the FSD, what would we build?" Then the smallest path there.
4. Fill the template. Every FR maps to the component(s)/endpoint(s) that implement it — no orphan FRs.
5. Money, auth, or personal data → walk `../stack/references/payments.md` / security rules and record the answers in the Security and Data sections.
6. **Review**: dispatch one fresh read-only subagent as Architect: "Can this be built and operated as written? Find missing contracts, unhandled failure modes, scalability or security gaps, and FRs not covered." Fix what it finds.
7. Present summary + key decisions + risks. Approval happens together with `testcases` when running under `/adlc`.

## Rules
- Contracts are exact: field names, types, required/optional, error codes, idempotency, auth.
- Diagrams are mermaid (`sequenceDiagram` for flows across components, `erDiagram` for data).
- No implementation code beyond signatures and schemas.
