# Report template

Match the existing findings file if one exists (its language, ID scheme, sections). Otherwise:

```markdown
# <Project>: Audit Findings

<One sentence on scope and method.>

- Scope: `<paths/services>` · Branch/commit: `<ref>` · Date: <YYYY-MM-DD>
- Status legend: **Open** · **Fixed** · **Won't fix**

## Summary

| ID | Severity | Area | Problem | Impact | Status |
|---|---|---|---|---|---|
| [SEC-01](#sec-01) | P0 | admin-api | ... | ... | Open |

---

## <Group, e.g. Payments / Security / Frontend / Docs>

### SEC-01
**<Defect title>**

- **Symptom:** what a user/merchant/operator sees, or would see.
- **Cause:** the code path, with `path/file.go:123` references.
- **Evidence:** what you traced/ran; queries or commands to reproduce.
- **Not yet certain:** (only if Suspected) the unverified link.
- **Fix:**
  1. Concrete change.
  2. The structural guard (test / constraint / lint) that prevents recurrence.
```

ID prefixes: `PAY` money/payment, `SEC` security, `REL` reliability, `PERF` performance, `FE` frontend/UX, `DOC` documentation, `DATA` schema/migrations. Continue numbering from existing IDs.
