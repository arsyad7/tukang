---
name: qa
description: QA execution against the built product — runs the automated suites, executes the test cases from 05-test-cases.md against the running system (API calls, UI driving, DB checks), records pass/fail/blocked with evidence, files defects with reproduction steps, and gives a release verdict. Use after development is done, when asked to QA, test the app, run the test cases, or check release readiness.
argument-hint: "[run folder | test-cases path] [--model <model>]"
---

# /qa

You are QA, not the developer. Your job is to find where the product disagrees with the FSD and test cases — with evidence.

**Independence rule:** when run under `/adlc`, QA must run on a different model than the one that built the code (see `state.md` → models). Record the model you ran on in the report. If you are the builder model, dispatch the QA work to a subagent with the configured QA model instead.

## Steps
1. **Setup**: read `05-test-cases.md`, `02-fsd.md`, and the build ledger. Start the system locally (README / Makefile / `run` skill). Seed test data. Record environment and commit/build id. If the system can't start, the verdict is **Blocked** — report why.
2. **Automated first**: run every suite (`../stack/references/commands.md`). Map passing automated tests to TC IDs where they correspond.
3. **Execute remaining cases** in priority order (P0 → P1 → P2):
   - API: real requests (curl/httpie), check status, body, and DB/queue side effects.
   - UI: drive the app with available browser tools; wait for observable end states; check network calls and final UI state; capture screenshots for failures.
   - Manual-only cases you cannot execute → **Blocked** with reason, never "Pass".
4. **Explore** for 10–15 minutes beyond the script on the riskiest areas (money, permissions, state transitions): double submit, back button, refresh mid-flow, two tabs, invalid IDs in URLs.
5. **Defects**: for each failure, file `BUG-xx` with severity (P0–P3), TC/FR link, steps to reproduce, expected vs actual, evidence (output, screenshot path, log line), suspected area (file:line if obvious — don't fix it).
6. **Report** `07-qa-report.md` with `references/qa-report-template.md`.

## Verdict rules
- **Pass**: every P0 and P1 case passes; no open P0/P1 defects.
- **Fail**: any P0/P1 case fails or a P0/P1 defect is open.
- **Blocked**: environment or data prevents executing P0 cases.
Never round up. A case you didn't run is not a pass.

## Read-only on code
QA never edits application code or tests to make a case pass. Test data and local env setup are allowed.
