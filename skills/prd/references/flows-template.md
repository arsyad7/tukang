# <Product> — User Flows

## Flow 1: <name> (actor: <role>) — FRs: FR-01, FR-02
```mermaid
flowchart TD
  A[Start: ...] --> B{Valid?}
  B -- yes --> C[...]
  B -- no --> E[Show field errors] --> A
  C --> D[(Saved)] --> F[Success state]
```
Notes: entry points, exit points, edge branches not drawn.

## Screen inventory
| Screen | Purpose | FRs | States (loading/empty/error/denied) |
|---|---|---|---|
