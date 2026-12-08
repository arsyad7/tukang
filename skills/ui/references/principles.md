# UI principles (priority order — check top-down)

## 1. Accessibility (critical)
- Text contrast ≥ 4.5:1 (≥ 3:1 large text, icons, input borders).
- Every input has a visible label (placeholder is not a label). Errors are text, not only red color.
- Full keyboard path: tab order matches visual order; visible focus ring (`:focus-visible`); Esc closes modals/drawers; focus returns to the trigger.
- Hit targets ≥ 40×40px (44px touch). Icon-only buttons have `aria-label`.
- Respect `prefers-reduced-motion`.

## 2. States & feedback
- Loading = skeleton shaped like the content (avoid spinner flashes < 300ms; delay showing spinners).
- Empty = explain + primary action. Error = what happened + what to do + retry.
- Buttons show pending state and are disabled during submit; money actions require confirmation with the amount and recipient restated.
- Optimistic UI only where rollback is safe (never for money movements).

## 3. Layout & hierarchy
- One primary action per view; secondary actions visually quieter.
- Consistent spacing scale (4/8px based). Align to a grid; same-level elements share edges.
- Nested radius: outer radius = inner radius + padding.
- Page structure for dashboards: title + context (filters, date range with timezone) → KPIs → main table/chart → details.
- Avoid layout shift: reserve space for async content, images have dimensions, numbers use tabular figures.

## 4. Typography
- Max 2 font families; establish 4–6 sizes and stick to them. Body 14–16px in dashboards.
- Line length 60–80ch for prose. Line-height 1.4–1.6 body, tighter for headings.
- `font-variant-numeric: tabular-nums` for amounts, counters, times; right-align numeric table columns.

## 5. Color & tokens
- Semantic tokens (primary, success, warning, danger, muted, surface, border), defined once (antd theme + CSS vars), used everywhere.
- Status colors consistent across the app: e.g. success = paid/settled, warning = pending, danger = failed/expired, neutral = refunded/cancelled — and always paired with a text label.
- Dark mode, if present, is designed (adjusted surfaces/borders), not inverted.

## 6. Data-heavy UI (tables, filters, charts)
- Server-side pagination/sort/filter for large sets; keep filter state in the URL.
- Sticky header, sensible column widths, truncation with tooltip, copy buttons for IDs (transaction id, VA number).
- Search debounced; show result counts; "clear filters".
- Charts: one chart library; label axes and units; avoid dual axes; color-blind safe palettes.

## 7. Forms
- Group related fields, single column for most forms. Validate on blur, re-validate on change after first error.
- Server errors mapped to fields. Preserve input on failure.
- Masked/formatted inputs for money and phone, but submit raw values.

## 8. Interaction details
- Never `transition: all` — list properties.
- Pressed state: `scale(0.97)`; never scale below 0.95.
- Hover effects only under `@media (hover: hover) and (pointer: fine)`.
- Tooltips: delay the first, show subsequent ones instantly while one is open.

## 9. Content
- Labels say what happens ("Approve settlement", not "Submit"). Numbers with units. Dates with timezone on reports.
- Consistent language (don't mix ID/EN in one screen unless i18n says so).
