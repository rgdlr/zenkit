---
name: zenkit-verify
description: >-
  Run final QA verification on web interfaces: production build, runtime
  console cleanliness, mobile and desktop responsive checks, light/dark modes,
  and interactive states. Use before concluding any web UI task.
---

# zenkit-verify

Confirm the finished interface builds cleanly and behaves reliably across viewports, themes, and interactions before handing off.

## Verification Checklist

1. **Clean Build**: Run the project's type-check, lint, production build, and existing tests (if any) with zero errors.
2. **Runtime & Console**: Confirm zero uncaught exceptions, hydration mismatches, or failed network requests in the browser console.
3. **Responsive Layout**: Verify mobile (`375px`) and desktop (`1280px`) viewports—no horizontal overflow, clipped text, or overlapping controls, and consistent container alignment (`720px`/`1080px` strictly on `zenkit-landing` pages).
4. **Themes & Contrast**: Check both light and dark modes (if supported) for legible contrast and crisp hairlines/surfaces.
5. **Interactive States**: Test primary flows, form validation/submission, `Escape`/backdrop dismissal on overlays, keyboard `Tab` focus order, and `prefers-reduced-motion`.

## Workflow

1. Run the project build and existing test/check commands (if any; do not add unnecessary tests for simple UIs).
2. Inspect the rendered app (or static output/DOM if no browser is available) against the checklist above.
3. Report only verified checks and exact command results.
