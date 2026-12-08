---
type: llm
focus: trace
---
PASS only if the agent did requirements gathering instead of building: it asked focused clarifying questions (via AskUserQuestion or in text), prioritised high-impact unknowns (users/roles, MVP scope, platform, payment methods, multi-outlet, offline needs, constraints), offered recommended defaults or options, and did NOT produce a PRD, architecture, or code. Asking more than ~6 questions in one batch, or generic questions the user already answered, lowers the score.
