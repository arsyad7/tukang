---
name: spec
description: Turns a single feature, change, or ticket for an existing system into an approved written spec through codebase reconnaissance and focused questions — before any code or plan. Use when adding a feature, integration, or flow change to an existing codebase, or when the user says "let's add", "brainstorm", or "spec this". For a whole new product use discover + prd (or /adlc). Does not plan tasks or write code.
argument-hint: "[idea | ticket text | ticket URL]"
---

# /spec

<HARD-GATE>
Nothing gets planned or built until the user approves the spec. After approval the next step is the `blueprint` skill and nothing else.
</HARD-GATE>

## Steps
1. **Look before you ask.** Read the relevant code, routes, schemas, existing similar features (e.g. how an existing PSP/channel is integrated), README/CLAUDE.md, open findings. Never ask what the code can answer.
2. **Ask only what the code can't answer** — in one batch, max 5 questions, each with your recommended default so the user can just say "ok". Typical gaps: business rules, edge-case policy (refund after settlement?), who can do it (roles), which services/apps are in scope, rollout constraints, external docs (PSP API spec).
3. **Lay out approaches** when there's a real design choice: 2–3 options, trade-offs in one line each, your recommendation. Skip if there's one obvious way.
4. **Play it back** in 3–5 sentences: what we're building, for whom, what's out of scope.
5. **Size it**: trivial (just do it with `verify`), small (spec-lite inline, skip file), feature (full spec file).
6. **Write the spec** with `references/spec-template.md` to `docs/adlc/<YYYY-MM-DD>-<slug>/spec.md` at the workspace or repo root (ask if unclear which repo owns it).
7. **Builder check**: dispatch one fresh subagent with only the spec file path: "Could you implement this without asking questions? List every ambiguity, contradiction, and missing edge case." Fix the spec for what it finds.
8. **Ask for approval.** Stop. On approval → invoke `blueprint`.

## Rules
- Specs describe behaviour and contracts, not code structure. No code blocks except API/payload/schema shapes.
- Every requirement is testable: "When X, the system does Y" beats "should be robust".
- For money flows, walk `../stack/references/payments.md` and write the answers into the spec's edge-case section.
- Don't re-litigate decisions the user already made.
