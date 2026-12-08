---
name: learn
description: Captures lessons from the current session — user corrections, repeated nudges, reverted changes, surprising bugs, confirmed non-obvious decisions — and proposes durable updates to CLAUDE.md, project docs, these skills' references, or (better) automated checks. Use at the end of a task or ADLC run, after a painful bug, or when the user says remember this, learn from this, or update the rules.
argument-hint: "[topic]"
disable-model-invocation: true
---

# /learn

Turn what happened into structure so it doesn't happen again.

## 1. Mine signals from this session
- Explicit corrections ("no, we do X"), silent edits by the user to your output, repeated nudges, reverts, bugs whose root cause was non-obvious, decisions the user confirmed that a newcomer wouldn't guess.

## 2. For each lesson, choose the strongest home
1. **A check** (best): test, lint rule, DB constraint, CI step, type, script. "A check beats a sentence."
2. **Project rule**: the repo's `CLAUDE.md` (project-specific conventions, commands, gotchas).
3. **Suite rule**: a reference file in these skills (`../stack/references/*.md`, `../ui/references/*.md`, relative to this skill; the suite repo is the source of truth) when it applies across projects.
4. **Memory** for user preferences about how to work.
Skip lessons that are already encoded or that the code itself makes obvious.

## 3. Propose, then stop
Show a table: Lesson | Evidence (what happened) | Where it goes | Exact text/diff. Never invent a reason — if the "why" is inferred, mark it `(inferred)` and ask. Apply only what the user approves.

## Rules
- Short, imperative, specific rules with the why in one clause.
- Prune: if a new rule supersedes an old one, replace it — don't append contradictions.
