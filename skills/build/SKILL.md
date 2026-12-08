---
name: build
description: Executes an approved implementation plan task by task using fresh subagents with test-first development, per-task review, and a ledger, then a final verification. Use when a plan.md exists and the user says build, implement, execute the plan, or continue the build.
argument-hint: "[plan path] [--inline]"
---

# /build

Fresh subagent per task + task review + final review. Don't pause to ask "should I continue?" between tasks — keep going until done or genuinely blocked.

## Setup
1. Load the plan (`$ARGUMENTS` or the latest `docs/adlc/*/plan.md`). It must be approved; if not, stop and ask.
2. Isolation: if the repo is git and the user is on the default branch, create a branch (or a worktree if they use them) before any edit. Ensure worktree dirs are gitignored.
3. Baseline: run the verification commands once before changes so pre-existing failures aren't blamed on you. Record them.
4. Create/open `ledger.md` next to the plan (`references/ledger-template.md`).

## Per task (respect dependency order; dispatch a parallel group in one message only when tasks share no files)
1. **Dispatch implementer** subagent with `references/implementer-prompt.md` filled in. Model: if a `state.md` model roster exists (ADLC run), use `models.build` for every implementer. Otherwise `mechanical` tasks → a cheaper model (e.g. sonnet/haiku), `judgment` tasks → the most capable model. Always set the model explicitly and record it in the ledger.
2. **Answer its questions** from the spec/plan; if the spec doesn't answer, ask the user — don't guess money/permission rules.
3. **Task review**: dispatch a reviewer subagent (`references/task-reviewer-prompt.md`) on a **different model than the implementer** (`models.review` in an ADLC run) with the task, the diff, and the spec section. Checks: spec compliance + quality + tests really assert behaviour.
4. **Fix loop**: send Act-on items back to an implementer. Max 2 loops; then stop and escalate to the user with the disagreement.
5. **Verify yourself**: run the task's Verify command; read the output.
6. **Ledger**: record task, status, files, test evidence, decisions, deviations from plan.
7. Commit at task boundaries if the user works with commits (conventional message).

`--inline`: do tasks yourself in this session with the same loop (use for small plans or when subagents are unavailable).

## Finish
1. Run full verification for every touched root (`verify` skill). Compare to baseline.
2. Run the `review` skill on the full diff.
3. Update docs affected (swagger, README, env vars) — `docs` skill.
4. Report: tasks done, evidence, deviations, follow-ups. Hand off to `ship`.

## Stop and ask when
- A task reveals the plan is wrong (stop the line; propose a plan change, don't improvise a redesign).
- Tests fail in ways unrelated to the task.
- Anything needs prod data, credentials, deploys, or destructive DB operations.
