---
name: ship
description: Finishes a branch or change safely — verifies, checks docs and migrations, writes the commit/PR description, then offers exactly three options (merge locally, push and open PR, keep as-is) and cleans up worktrees. Use when work is done and the user says ship, finish, wrap up, commit, open a PR, or merge.
argument-hint: "[--pr|--merge|--keep]"
disable-model-invocation: true
---

# /ship

## 1. Pre-flight (all must pass or be explicitly waived by the user)
- `verify` for every touched root — fresh evidence, compared to baseline.
- `review` has no open Act-on items (run it if it hasn't been run on the final diff).
- Docs: swagger regenerated if handlers changed; README/env table updated if config changed; CHANGELOG if the repo keeps one.
- Migrations: reversible or documented; deploy order across services written down.
- Shared package changes: consumers bumped or a follow-up noted.
- No secrets, debug logs, `fmt.Println`, `console.log`, focused/skipped tests, or local-only files (CSV, SQL dumps, .env) in the diff — check `git diff --stat` and `git status` for untracked files.

## 2. Prepare
- Detect base branch (repo default or the branch's upstream; ask if ambiguous, e.g. `develop` vs `main`).
- Commit message(s): conventional style (`feat(api): ...`, `fix(consumer): ...`), body explains why. Follow the repo's existing commit style if different.
- PR description: Summary · Why · Changes per service · Deploy order/migrations · How verified (paste evidence) · Risks/rollback · Links (spec, findings IDs).

## 3. Offer exactly these options
1. **Merge locally** into <base> (after re-running tests on the merged result).
2. **Push and open a PR** (`gh pr create` or show the description to paste if `gh` isn't available / remote isn't GitHub).
3. **Keep as-is** (leave branch/worktree, summarize state).

Do nothing outward-facing (push, PR, merge) until the user picks. Discarding work requires typed confirmation.

## 4. After
- Clean up worktree if merged. Update `docs/adlc/*/state.md` if in an ADLC run. Suggest `learn` if anything non-obvious was discovered.
