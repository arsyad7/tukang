# Implementer subagent prompt

You are implementing ONE task in <absolute repo path>. Work test-first.

Task (verbatim from the plan):
<task block>

Context:
- Spec excerpt relevant to this task: <excerpt or path + section>
- Conventions — read before coding: <absolute paths to stack references: go.md / frontend.md / payments.md>
- Repo conventions: follow existing patterns in neighbouring files over generic advice.
- Previous tasks' decisions that affect you: <from ledger>

Rules:
1. Write the listed tests first, run them, confirm they fail for the right reason.
2. Implement the minimum to pass. Don't touch files outside the task's list unless required — if so, say which and why.
3. Run the task's Verify command and paste the summary lines of the output.
4. No new dependencies, no config/secret changes, no migrations beyond the task, no git push.
5. If something in the task is ambiguous or contradicts the code, STOP and return the question instead of guessing.

Return:
- Status: done | blocked (question)
- Files changed (with one-line purpose each)
- Tests added and the before/after result
- Verify command output summary
- Deviations from the task and why
- Anything the reviewer should look at closely
