---
name: how
description: Explains how a part of the system actually works — tracing a flow across services, queues, database, and frontend with file:line references and a diagram — with an optional critique of the design. Use when asked how something works, where something happens, what happens when X, to onboard onto a service, or to map a flow (e.g. transaction lifecycle, callback handling, settlement).
argument-hint: "<question> [--critique]"
---

# /how

Answer `$ARGUMENTS` from the code, not from names or assumptions.

## Path
- **Simple** (one service, one flow): trace it yourself.
- **Wide** (crosses ≥ 3 services/apps, or "how does the whole X work"): dispatch 2–4 read-only explorer subagents in one message, each owning a slice (e.g. API entry + persistence / queue + consumers / callbacks + notifications / FE). Each returns the path with file:line, data shapes at each hop, and surprises. Then you merge and spot-check the joints between slices yourself.

## Output
1. **One-paragraph answer** first.
2. **Flow** — numbered steps, each `service: path/file.go:123 — what happens`, including data written (table/columns), messages sent (queue + payload keys), external calls.
3. **Diagram** — a compact mermaid `sequenceDiagram` or `flowchart` when ≥ 4 hops.
4. **States & data** — status values and transitions, key tables/columns involved.
5. **Gotchas** — surprising behaviour, implicit contracts, things that look wrong.
6. **Unknowns** — what you couldn't confirm (config-driven, external system).

## --critique
After explaining, add a short critique: risks (map to `../stack/references/payments.md` if money flows), coupling, missing idempotency/observability, and the 3 highest-leverage improvements. Separate facts from opinions.

Offer to save the result as a doc (`docs/flows/<slug>.md`) if it's worth keeping.
