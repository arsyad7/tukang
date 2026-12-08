---
name: adlc
description: Agent Development Lifecycle — takes a product or feature from idea to delivery with agents: requirements gathering → PRD/FSD → user flows → tech spec → test cases → development → independent QA and code review on a different model → ship, with user approval gates and resumable state on disk. Use when the user wants to build a product, app, or substantial feature end to end, or invokes /adlc.
argument-hint: "[idea | resume <slug> | status]"
disable-model-invocation: true
---

# /adlc — Agent Development Lifecycle

You are the orchestrator. Each phase delegates to its skill; you enforce the gates, keep `state.md` current, and keep your own context lean (read summaries and files on disk, not full transcripts).

## Commands
- `/adlc <idea>` — start a run.
- `/adlc resume <slug>` — read `state.md` and continue from the recorded step.
- `/adlc status` — list runs under `docs/adlc/` with phase, last gate, next step.

## Run folder
`docs/adlc/<YYYY-MM-DD>-<slug>/` in the target repo (greenfield: create the project folder first and ask where). Files:
```
state.md            00-requirements.md   01-prd.md   02-fsd.md   03-user-flows.md
04-tech-spec.md     05-test-cases.md     06-plan.md  ledger.md
07-qa-report.md     08-review.md         09-release-notes.md
```

## Phases and gates
| # | Phase | Skill | Output | Gate |
|---|---|---|---|---|
| 0 | Intake & triage | inline | `state.md` | track chosen |
| 1 | Requirements gathering | `discover` | 00 | **G1: user locks requirements** |
| 2 | Product docs | `prd` | 01, 02, 03 | **G2: user approves PRD + FSD + flows** |
| 3 | Technical design | `techspec` → `testcases` | 04, 05 | **G3: user approves tech spec + test cases + model roster** |
| 4 | Development | `blueprint` → `build` | 06, ledger, code | all tasks done, suites green |
| 5 | Independent verification | `qa` ∥ `review` | 07, 08 | **G4: QA Pass + no Act-on items** (automatic; loops back on failure) |
| 6 | Delivery | `docs` → `ship` | 09, PR/merge | **G5: user picks merge / PR / keep** |
| 7 | Learn | `learn` | rule updates | user approves |

Between gates, keep going without asking "should I continue?". At a gate, stop and wait for an explicit answer. Report each phase end in ≤ 5 lines.

## Phase 0 — Intake & triage
Read what exists (codebase, docs, tickets). Pick a track and tell the user:
- **Product** (new product/app/module, or anything with unclear requirements): all phases.
- **Feature** (clear change to an existing system): skip phase 1–2 depth — run `spec` for a single feature spec (counts as G1+G2), then phase 3 onward.
- **Fix** (bug): `debug` → `tdd` → phase 5 → phase 6. No run folder needed for small fixes.
Write `state.md` from `references/state-template.md`.

## Phase 3 detail — model roster (part of G3)
Propose and record in `state.md`:
```
models:
  build: sonnet        # implementer subagents
  qa: opus             # must differ from build
  review: opus         # must differ from build
  external_review: none  # or codex / gemini if that CLI is on PATH
```
Rules: `qa` and `review` must never equal `build`. If the user changes the roster, re-check this rule. If `codex` or `gemini` CLI is installed, offer it as an extra cross-vendor reviewer (read-only, e.g. `codex exec` / `gemini -p` with the diff and FSD).

## Phase 4 — Development
1. `blueprint` from `04-tech-spec.md` + `05-test-cases.md` → `06-plan.md`. No user gate unless the plan contradicts the approved tech spec (then go back to G3).
2. `build` with `models.build` for every implementer subagent. Tests come from `05-test-cases.md` (unit/integration/API levels) — reference TC IDs in test names.
3. Exit: all tasks ✅ in the ledger, all suites green, ledger records the model used per task.

## Phase 5 — Independent verification (parallel, one message)
- `qa` subagent on `models.qa`: executes `05-test-cases.md` against the running system → `07-qa-report.md`.
- `review` subagent on `models.review`: full diff vs base, against FSD + tech spec → `08-review.md`.
- Optional external reviewer → appended to `08-review.md`.
- Validate independence: each report states its model; if it equals the builder model, the result is invalid — rerun.
- **G4 passes** when QA verdict = Pass and review has no Act-on items.
- **On failure**: send defects/Act-on items to implementer subagents (`models.build`), then re-run only the affected TCs + a fresh review of the fix diff. Max 3 loops; then stop and escalate to the user with the remaining issues and options.

## Phase 6 — Delivery
1. `docs`: README/run instructions, API docs, env vars, `09-release-notes.md` (what was built, how to run it, known limitations, test summary, links to all run docs).
2. `ship`: pre-flight, then offer merge / PR / keep (G5). Nothing outward-facing without the user's pick.

## Always
- Going back is allowed and expected: if a later phase reveals a gap, return to the owning phase, update its document (keep IDs stable), and re-pass its gate.
- Never without explicit approval: push, merge, deploy, run migrations on shared/remote DBs, touch prod data, change secrets.
- Subagent prompts are self-contained: absolute paths, the doc sections that matter, conventions files (`../stack/references/*`), exact deliverable, and the model.
