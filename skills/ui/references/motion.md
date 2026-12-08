# Motion rules

## Decide whether to animate
| Frequency / trigger | Animate? |
|---|---|
| 100+ times/day (table row hover, tab switches in a tool) | No, or near-instant (≤ 100ms opacity) |
| Keyboard-initiated actions | No |
| Occasional (modal, drawer, dropdown, toast) | Yes, short |
| Rare / delight (onboarding, success of a big action) | Yes, can be expressive |
Every animation must answer: "why does this animate?" (orientation, feedback, continuity). "Because it looks nice" isn't enough in tools.

## Timing
- UI animations ≤ 300ms. Press 100–160ms · tooltip 125–200ms · dropdown/popover 150–250ms · modal/drawer 200–500ms.
- Exit faster than enter (~75%).

## Easing
- Never `ease-in` for UI (feels sluggish at the start).
- Enter / most UI: `--ease-out: cubic-bezier(0.23, 1, 0.32, 1)`.
- Moving on screen: `--ease-in-out: cubic-bezier(0.77, 0, 0.175, 1)`.
- Drawer/sheet: `cubic-bezier(0.32, 0.72, 0, 1)`.

## Properties
- Animate only `transform` and `opacity` (GPU-friendly). No width/height/top/left animations; use transform or FLIP.
- Never animate from `scale(0)`; start at `scale(0.95)` + `opacity: 0`.
- Popovers/dropdowns scale from their trigger: `transform-origin: var(--transform-origin)` (Radix) or the anchor side; modals scale from center.
- Interruptible: prefer CSS transitions over keyframes for state toggles so reversing mid-way is smooth.

## Reduced motion
`@media (prefers-reduced-motion: reduce)`: replace movement with opacity, shorten durations — gentler, not necessarily zero.

## antd notes
- antd ships its own motion; tune globally via theme tokens (`motionDurationMid`, `motionEaseOut`) rather than overriding per component.
- Disable motion in dense tables/lists where it adds nothing.

## Review output for motion
Use the required table: Where | Before | After (exact duration + curve + property) | Why.
