# Doc templates

## Service README
```markdown
# <service>
<One sentence: what it does and who calls it.>

## Where it fits
<producer/consumer relations: e.g. api → SQS → callback-consumer → notification-consumer>

## Run locally
<prereqs> · `make install` · `cp .env.example .env` · `make start`

## Configuration
| Var | Required | Default | Purpose |
|---|---|---|---|

## Commands
| Command | What it does |
|---|---|

## Layout
| Path | Contents |
|---|---|

## Gotchas
- <non-obvious things that bit someone>
```

## ADR
```markdown
# NNNN. <Decision title>
- Status: Proposed | Accepted | Superseded by NNNN · Date: YYYY-MM-DD
## Context
## Decision
## Alternatives considered
| Option | Pros | Cons |
## Consequences
```

## Runbook
```markdown
# Runbook: <situation, e.g. "Transactions stuck in pending">
## Symptoms
## Quick checks (in order)
1. <query / log search / dashboard> — what "bad" looks like
## Actions
## Rollback / safety
## Escalation
```

## Integrator API endpoint
```markdown
### POST /v1/<path>
Auth: <headers + signature recipe>  ·  Idempotency: <key + behaviour on duplicate>
Request: <table of fields: name, type, required, notes>  + JSON example
Response: <fields> + example
Errors: | HTTP | code | meaning | what to do |
Callbacks triggered: <link>
```
