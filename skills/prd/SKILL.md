---
name: prd
description: Produces the product document set from locked requirements — PRD (why/what), FSD (detailed functional behaviour with numbered FR-IDs), and user flows (mermaid diagrams with happy and edge paths plus a screen inventory) — then runs a consistency review and asks for approval. Use after requirements are locked, or when asked for a PRD, FSD, functional spec, or user flow.
argument-hint: "[run folder | requirements path]"
---

# /prd — PRD, FSD, user flows

Input: locked `00-requirements.md` (if not locked → run `discover` first). Output in the same run folder, in the user's language:

| File | Audience | Template |
|---|---|---|
| `01-prd.md` | stakeholders: why, what, success | `references/prd-template.md` |
| `02-fsd.md` | builders & QA: exact behaviour | `references/fsd-template.md` |
| `03-user-flows.md` | everyone: how users move through it | `references/flows-template.md` |

## Steps
1. Write the PRD from the requirements. Every feature maps to user stories (US-xx).
2. Write the FSD: every behaviour is a numbered **FR-xx** with trigger, inputs + validation, rules, outputs, states, permissions, errors, notifications. Every business rule (BR-xx) appears in at least one FR. No "TBD" — unresolved items go to Open questions and block approval.
3. Write user flows: one mermaid `flowchart` per main flow, covering happy path, validation errors, permission denial, empty states, and failure/retry branches. End with a screen inventory (screen → purpose → FRs → key states).
4. **Consistency review**: dispatch one fresh read-only subagent with the four file paths: "Find contradictions between documents, requirements with no FR, FRs with no flow, flows with screens not in the inventory, ambiguous rules a developer or tester would have to guess." Fix what it finds.
5. Present: 5-line summary per document, the traceability counts (US → FR → flows), open questions. Ask for approval. Stop.

## Rules
- PRD says why/what; FSD says exactly how it behaves; neither says how it's built (that's `techspec`).
- Testable language: "When X, the system Y within Z" — no "should be user-friendly".
- Keep IDs stable across revisions; deprecate instead of renumbering.
