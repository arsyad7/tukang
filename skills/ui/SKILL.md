---
name: ui
description: Builds, reviews, and polishes frontend UI with strong design-engineering rules — layout, typography, color/tokens, states, forms, data tables, accessibility, and motion — tuned for React + antd + Tailwind dashboards and backoffice apps. Use when creating or changing pages/components, when asked to make UI look/feel better, review UI/UX, add or fix animations, or design a screen. Not for backend code.
argument-hint: "[build|review|polish|motion] [page/component]"
---

# /ui

Mode from `$ARGUMENTS` (infer if missing): **build** a page/component, **review** existing UI (findings only), **polish** (review + apply small fixes), **motion** (animation work only).

## Always first
1. Detect the stack and the existing design language: antd theme (`ConfigProvider` tokens), Tailwind config/CSS vars, shared components folder, an existing page that looks right. New UI matches the existing system before it matches your taste.
2. Know the user: dashboards/backoffice = dense data, repeated daily use, speed and clarity over flourish. Landing = brand and persuasion.
3. Load `references/principles.md`. Load `references/motion.md` only when animation is involved. Load `../stack/references/frontend.md` for code conventions.

## build
- Start from the data and the task: what does the operator need to decide or do on this screen? Put that first.
- Compose from antd + existing shared components; don't fork styles.
- Implement every state: loading (skeleton matching layout), empty (why + next action), error (what happened + retry), partial/permission-denied.
- Money/dates: IDR formatting, WIB label, tabular numbers, right-aligned amounts.
- Verify by running the app and looking at it (use the `run` skill if available) at desktop and narrow widths, light/dark if supported.

## review
Walk the priority list in `principles.md` top-down. Output a table — this format is required:

| # | Where (file:line) | Issue | Before | After | Why |
|---|---|---|---|---|---|

Default to flagging; approval is earned. Max 15 items, most important first.

## polish
Do review, then apply the fixes that are safe and local (spacing, alignment, states, focus, formatting, motion timing). List anything structural as a recommendation instead of doing it.

## Rules
- Every animation answers "why does this animate?" If it's seen 100+ times a day or triggered by keyboard, don't animate it.
- No emoji as icons; one icon set and stroke weight.
- No raw hex in components; use tokens.
- Don't invent brand colors or fonts the project doesn't have — ask, or use the existing ones.
