# Frontend conventions (React + TypeScript + Vite)

Typical stack here: React 19, Vite, TypeScript, antd 5, Tailwind 4, @tanstack/react-query, zustand, react-hook-form, react-router 7. Detect from package.json first.

## State
- Server state lives in react-query. Never copy query data into zustand or useState.
- zustand only for true client state (auth session meta, UI prefs, wizard drafts).
- Derived values are computed during render (or `useMemo` if expensive), never synced via `useEffect`.
- `useEffect` is for syncing with external systems only. If you're setting state from props in an effect, it's wrong.

## Data fetching
- Query keys from a factory (`trxKeys.list(filters)`), include every variable the query depends on.
- After a mutation: `invalidateQueries` on the affected keys (or `setQueryData` for optimistic updates with rollback).
- Handle all three states in UI: loading (skeleton, not spinner-flash), error (actionable message + retry), empty (explain + next action).
- API layer in `services/`: typed request/response interfaces, one place for base URL, auth header, and 401 handling.

## Forms (react-hook-form + antd)
- Use `Controller` for antd inputs; validate with schema or RHF rules mirroring backend validation.
- Never trust client validation — backend must re-validate.
- Disable submit while pending; prevent double submit on money actions (approve, refund, disburse).
- Show server-side field errors on the matching field.

## Money & numbers in UI
- Never do float arithmetic on money. Use `currency.js` or integer minor units; format with `Intl.NumberFormat('id-ID', {style:'currency', currency:'IDR'})`.
- Display amounts with `font-variant-numeric: tabular-nums` in tables.
- Dates: backend gives UTC/ISO → format in user timezone (WIB) explicitly; label the timezone on reports.

## TypeScript
- No `any` in new code; use `unknown` + narrowing at boundaries. Model API enums as union types.
- Keep `tsc -b` clean — it runs in `build`.

## Styling (antd + Tailwind)
- Theme tokens via antd `ConfigProvider` (colorPrimary, borderRadius, fontFamily); Tailwind for layout/spacing. Don't fight antd internals with `!important`.
- No raw hex in components — use tokens/CSS vars.
- See the `ui` skill for design/motion/a11y rules.

## Security
- Auth tokens in cookies: prefer httpOnly set by backend; if JS-readable (js-cookie), XSS = account takeover, so never `dangerouslySetInnerHTML` with API data.
- Route guards are UX only; backend RBAC is the real check.
- Don't ship secrets in `VITE_*` env vars — they are public.

## Perf
- Paginate/virtualize big tables server-side. Debounce search inputs. Lazy-load routes (`React.lazy`).
- Check bundle impact of chart libs; avoid importing two chart libraries for one page.
