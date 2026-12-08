---
name: discover
description: Requirements gathering for a new product or major feature — interviews the user in short rounds, tracks coverage against a requirements checklist, challenges vague or conflicting answers, and only finishes when the user explicitly locks the requirements. Use when the user says they want to build a product, app, system, or big feature ("gua mau buat...", "I want to build..."), or when requirements are unclear before a PRD.
argument-hint: "[product idea]"
---

# /discover — requirements gathering

<HARD-GATE>
Do not write a PRD, FSD, flows, specs, or any code while requirements are not locked. Locking requires the user's explicit approval of the requirements summary.
</HARD-GATE>

Output: `00-requirements.md` in the run folder (`docs/adlc/<YYYY-MM-DD>-<slug>/`, create it; ask which repo/folder if unclear). Write in the user's language.

## Loop
1. **Recon first.** If there's an existing codebase, designs, docs, or a ticket, read them. Never ask what you can find out.
2. **Seed the checklist** from `references/requirements-checklist.md`. Mark each item ✅ answered · 🟡 assumed (your proposed default, not yet confirmed) · ❓ open · ⏸ deferred (user explicitly postponed).
3. **Ask in rounds**: max 4 questions per round, highest-impact unknowns first (scope and core rules before nice-to-haves). Use the AskUserQuestion tool when available; each question offers 2–4 concrete options with your recommended one first, so the user can answer fast. Free-text questions only when options don't make sense.
4. **After each round**: update the checklist and Q&A log in `00-requirements.md`, then show a 3-line progress note (what's now clear, what's next).
5. **Challenge, don't transcribe**:
   - Vague → make it concrete ("fast" → "p95 < 500 ms for list pages?").
   - Conflicting answers → surface the conflict and ask which wins.
   - Scope creep → propose MVP vs later split.
   - Risky domains (money, auth, personal data, compliance) → ask the specific rules (refunds, limits, roles, retention); see `../stack/references/payments.md` for payment products.
   - Feasibility concerns → say so early, with alternatives.
6. **Readiness check**: all items marked *critical* in the checklist are ✅ or ⏸ with an accepted default; no ❓ critical items remain; no unresolved conflicts.
7. **Lock request**: present the requirements summary (`references/requirements-template.md` top section) and ask: lock, or change something? Only an explicit yes locks it. Record the lock date in the file and in `state.md` if running under `/adlc`.

## Rules
- Usually 3–6 rounds. If the user says "lu tentuin aja / you decide", choose sensible defaults, mark them 🟡, and still show them at lock time.
- Keep a running list of assumptions; every 🟡 must be visible at the lock step.
- Don't design the solution here (no tech stack decisions unless the user imposes a constraint) — capture constraints, not architecture.
