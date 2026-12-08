# <Feature name> — Spec

- Status: Draft | Approved (<date>)
- Owner: <user> · Repos/services in scope: <list>
- Related: <ticket, findings IDs, PSP docs links>

## Problem
<Who has what problem today. 2–4 sentences.>

## Goals
- <Outcome, measurable where possible>

## Non-goals
- <Explicitly out of scope>

## User flows
1. <Actor> does <action> → system <response> → <end state>

## Behaviour & rules
- R1. When <condition>, the system <does>. 
- R2. ...

## Contracts
- API: `METHOD /path` request/response shape, errors, auth/role.
- Events/queue payloads, callbacks (inbound/outbound), DB changes (tables/columns/constraints/migrations).
- FE: pages/components affected.

## Edge cases & failure modes
| Case | Expected behaviour |
|---|---|
| Duplicate request / callback | ... |
| Callback after terminal state | ... |
| Partial failure mid-flow | ... |
| Timezone / cut-off boundary | ... |

## Security & access
<Roles, maker-checker, data scoping, secrets.>

## Rollout
<Feature flag, migration order across services, backfill, backwards compatibility, monitoring/alerts.>

## Acceptance criteria
- [ ] AC1 <observable, testable>

## Open questions
- <none, or listed with owner>
