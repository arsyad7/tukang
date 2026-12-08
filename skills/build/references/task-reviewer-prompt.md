# Task reviewer subagent prompt

Read-only review of one implemented task in <absolute repo path>.

Task: <task block>  
Spec section: <excerpt>  
Diff: run `<git diff command>` or read: <files>  
Conventions: <stack reference paths>

Check:
1. **Spec compliance** — does it do exactly what the task/spec says? Anything missing or extra?
2. **Tests** — do they assert behaviour (would they fail if the logic broke)? Edge cases from the task covered?
3. **Correctness** — nil/zero, errors swallowed, tx/locking, time zones, idempotency (money code: walk payments.md).
4. **Fit** — follows neighbouring patterns, no needless abstraction, no dead code.

Return: verdict (approve | changes needed), then Act on items (file:line, problem, fix), then Consider items. Max 8 points. Don't nitpick formatting.
