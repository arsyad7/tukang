---
name: blueprint
description: Writes a phased implementation plan from an approved spec or clear request — small verifiable tasks with exact files, interfaces, tests, and verification commands, ready for subagents. Use after a spec is approved, or when asked to plan, break down, or sequence work across Go services, shared packages, migrations, and frontends. Does not implement.
argument-hint: "[spec path | feature]"
---

# /blueprint

Plans for an executor with zero context and zero taste. Inline every decision: exact file paths, function names, signatures, error values, test names, commands.

## Step 0 — Triage
- Trivially small (1–2 files, obvious change): don't write a plan. Say so and suggest doing it directly with `tdd` + `verify`.
- No approved spec for a feature-sized change: run the `spec` skill first.

## Steps
1. Read the spec (or `04-tech-spec.md` + `05-test-cases.md` in an ADLC run — every P0/P1 test case at unit/integration/API level must be assigned to a task) and the code it touches. Confirm current state (don't plan against imagined code).
2. **Redesign holistically, don't bolt on**: "If we were building this from scratch knowing the spec, what would we build?" Then choose the smallest path there.
3. **Order across boundaries**: shared module (internal shared Go library) → DB migration → producer service → consumer services → API docs → frontend. Note version bumps (`go get` the shared module) and deploy order for backward compatibility.
4. **Decompose** into tasks using `references/plan-template.md`. Prefer 8–10 small tasks over 3–4 large ones. Split any task with > 5 test cases, > 3 functions, or > 3 files.
5. Mark tasks that can run in parallel (no shared files, no dependency).
6. Choose model hint per task: `mechanical` (rename, wiring, boilerplate) vs `judgment` (state machines, concurrency, money logic, architecture).
7. Save to the spec's folder as `plan.md` (or `docs/adlc/<date>-<slug>/plan.md`).

## Self-review before presenting
- Every spec requirement and acceptance criterion maps to ≥ 1 task (list the mapping at the end).
- Names/types are consistent across tasks (`clearLayers()` in Task 3 vs `clearFullLayers()` in Task 7 is a bug).
- Each step is one action with a checkable result. Each task ends with a verification command.
- Edge cases from the spec have explicit test tasks.
- Proportion: no task is 10× bigger than the others.

Present a short summary (task list + parallel groups + risks) and ask for approval. Stop. On approval → `build`.
