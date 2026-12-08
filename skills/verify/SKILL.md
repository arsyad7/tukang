---
name: verify
description: Gate before claiming work is done, fixed, or passing — identifies and runs the real build/test/lint/app checks for the touched code and reports fresh evidence. Use before saying anything is complete, fixed, or working, before committing or opening a PR, and whenever asked to verify, test, or prove a change works.
argument-hint: "[path or change description]"
---

# /verify

**Iron law: no completion claims without fresh verification evidence.** "Should work", "looks right", and old output are not evidence.

## Gate
1. **Identify** what proves the claim: which roots changed, which commands (`../stack/references/commands.md`), which behaviour must be observed.
2. **Run** each command in full, from the right module root. Don't truncate output in a way that hides failures.
3. **Read** the output and the exit code. Count passes/failures. "no test files" for changed logic = not verified.
4. **Observe behaviour** when the change is behavioural and tests don't cover it end to end:
   - API: start the service locally if possible, curl the endpoint, check status + body + DB side effect.
   - Queue/consumer: send a sample message (local SQS/script), check the resulting state.
   - FE: run the app (use the `run` skill if available), drive the flow, check network calls and final UI state. Wait on observable end states, not fixed sleeps. A screenshot against a stale build isn't evidence.
   - Verify side effects, not just pixels/status codes.
5. **Regression proof** for bug fixes: revert fix → test fails → restore → passes.
6. **Only then** make the claim — and make exactly the claim the evidence supports.

## Report
```
Verified:
- go build ./... ✓ · go vet ./... ✓ · go test -race ./internal/... ✓ (48 passed)
- POST /v1/transactions/create → 200, row status=pending, VA number returned
Not verified:
- PSP sandbox call (no credentials locally)
```
Anything you couldn't run goes under **Not verified** with the reason. Never fold it into "all good".
