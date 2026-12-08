---
name: debug
description: Systematic root-cause debugging for bugs, failing tests, wrong data, flaky behaviour, or production incidents across Go services, queues, databases, and React frontends. Use when encountering any bug, test failure, unexpected behaviour, or a findings-report ID to investigate, before proposing any fix.
argument-hint: "[symptom | finding ID | failing test]"
---

# /debug

**Iron law: no fixes without root-cause investigation first.** A fix you can't explain is a guess.

Input: `$ARGUMENTS` — symptom, error, failing test, or finding ID (look it up in the findings file).

## Phase 1 — Root cause
1. **Read the actual error** fully: message, stack, status code, log line, PSP response code (look codes up in the provider's docs — e.g. SNAP codes encode HTTP status + service + case).
2. **Reproduce** reliably. Smallest reproduction: a test, a curl, a SQL state, a UI click path. If you can't reproduce, gather more evidence before theorizing.
3. **Check recent changes**: `git log -p --since=... -- <paths>`, dependency bumps (`go.mod` shared package version!), config/env changes.
4. **Suspect state before code**: what's in the DB row, queue message, cache, cookie, env? Query it.
5. **Trace the data flow across boundaries**: API → DB → queue → consumer → callback → notification → FE. Log/inspect at each hop to find the first hop where reality diverges from expectation.

## Phase 2 — Pattern analysis
- Find a working example of the same thing (another channel/PSP/endpoint that works) and diff the paths.
- If the bug exists in one place, grep for the same pattern elsewhere — report all instances.

## Phase 3 — Hypothesis
- State one hypothesis: "X happens because Y, evidenced by Z."
- Test it minimally (one variable at a time). Wrong → discard and return to Phase 1 with what you learned; don't stack changes.

## Phase 4 — Fix
1. Write a failing test that reproduces the bug (see the `tdd` skill). Watch it fail for the right reason.
2. Make the single smallest fix at the root cause, not at the symptom.
3. Run the test (passes) and the surrounding suite. Regression proof: revert fix → test fails → restore → passes.
4. Add the structural guard if the class of bug can recur (constraint, type, lint, assertion).

## Stop rules
- **3 failed fix attempts → stop and question the architecture.** Report what you learned; propose redesign options to the user.
- Can't reproduce and can't get more evidence → say so, list what's missing (logs, access, data), don't guess-fix.
- Production data or external systems: read-only unless the user explicitly approves a write.

## Output
```
Root cause: <one paragraph, with file:line>
Evidence: <what proved it>
Fix: <what changed> · Test: <name> (fails before, passes after)
Same pattern elsewhere: <locations or "none found">
```
Conventions: `../stack/references/go.md`, `frontend.md`, `payments.md` as relevant.
