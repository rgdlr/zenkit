---
name: zenkit-ux
description: >-
  Optimize user flow, interaction feedback, perceived speed, and frictionless
  states. Use when designing interactions, states, forms, or client-side
  responsiveness.
---

# zenkit-ux

Make every interaction feel immediate, predictable, and effortless.

## Principles

1. **Instant Feedback & Heavy Tasks**: Acknowledge actions immediately with subtle state changes or quiet progress indicators—never leave the user guessing. For heavy or long-running actions, show clear loading feedback and offload intensive client-side work to Web Workers when needed to keep the UI responsive.
2. **Calm States (Loading, Empty, Error)**: Design explicit, understated, and actionable loading, empty, and error states (e.g., calm skeletons or inline progress, helpful empty-state guidance, and inline retry or next steps instead of alarmist banners).
3. **Perceived Speed**: Prefer calm skeletons over blocking spinners, and apply optimistic updates or intent-based prefetching when applicable to async or multi-view flows.
4. **Frictionless Input**: Validate inline on blur/submit (not prematurely), preserve user input on errors, prevent double submits (`disabled`/pending state), and support `Escape`/backdrop dismissal on overlays.
5. **Touch & Context**: Keep scroll position, filter state, and focus stable across updates; set `overscroll-behavior: contain` on modals/sheets and never hide essential actions behind `:hover`.

## Anti-Patterns

- Blocking the whole screen with spinners for minor background actions.
- Showing validation errors before the user finishes typing.
- Allowing duplicate form submissions while a request is in flight.
- Destructive actions without confirmation or undo.

## Workflow

1. Map primary user flows along with loading, empty, and error states.
2. Verify immediate feedback, double-submit protection, and preserved input/context on errors.
