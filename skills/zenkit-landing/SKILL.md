---
name: zenkit-landing
description: >-
  Structure minimalist, recognizable landing pages for developer tools, npm
  packages, and web products using the zenkit visual signature and starter
  template, then apply the full zenkit skill pipeline. Use ONLY when asked to
  build or redesign a landing page from scratch, or when explicitly invoked.
---

# zenkit-landing

Create cohesive, immediately recognizable landing pages across diverse projects—sharing one calm visual signature while adapting `--accent` and section composition to each product.

## Signature Identity

1. **Fixed Container & Generous Space**: Use `--container-sm` (`720px`) by default (or `--container-lg` `1080px` for wide showcases). Give sections generous vertical breathing room (`64px–96px`) and avoid cramped stacks.
2. **Adaptable Accent**: Keep surfaces (`--bg`, `--surface`, `--ink`, `--ink-secondary`, `--hairline`) consistent across projects; customize `--accent` per product.
3. **Header & Adaptive Menu**: Sticky frosted-glass bar with project icon + wordmark on the left, primary link + menu button on the right (sheet on mobile, compact dropdown on desktop).
4. **Hairline Rhythm**: Separate sections with `1px solid var(--hairline)` instead of alternating background bands or boxed cards.
5. **Restrained Craft**:
   - Start the hero directly with `<h1>` (no decorative pill badges above the headline) and put version/license metadata in the footer.
   - Write sharp, concise copy with strong verbs and concrete outcomes—cut filler headings, redundant text, and emojis.
   - Add `Copy` buttons and code blocks only for commands or snippets users genuinely copy.

## Dynamic Composition

Treat these sections as modular building blocks, not a rigid checklist. Pick, reorder, omit, or add custom sections (e.g. Architecture, Live Demo, Showcase, Changelog) to fit the project:

- **Header** *(required)*: Icon + wordmark, primary link, and adaptive menu.
- **Hero** *(required)*: Sharp `<h1>`, 1-line value proposition, optional copyable install bar, and 1 primary CTA.
- **Visual / Code Showcase**: Terminal demo, architecture strip, or UI preview in a `16px`-radius `.preview-frame`.
- **Capabilities**: Borderless 2–3 column grid (`4–6` concise items, optionally paired with a `18px–20px` inline SVG icon for scannability).
- **Purposeful Icons**: Use crisp inline SVG icons (`16px–20px`, `aria-hidden="true"` when paired with text) for technologies, platforms, capabilities, and actions (e.g. GitHub, npm, copy, lock, terminal)—never external icon-font bundles.
- **Quick Start**: `2–3` numbered steps (`01`, `02`, `03` in `tabular-nums`).
- **Comparison / Benchmarks**: `1px`-hairline table with `tabular-nums`.
- **FAQ**: Native `<details>`/`<summary>` items separated by `1px` hairlines.
- **Closing & Footer** *(required)*: Brief final CTA, version, license, and essential links.

## Workflow

1. Read [section-blueprint.md](./references/section-blueprint.md) for copy budgets and spacing rhythm.
2. Start from [landing-template.html](./resources/landing-template.html) (or port its tokens and structure to the target framework).
3. Apply the full `zenkit` pipeline (`zenkit-ui` → `zenkit-ux` → `zenkit-metadata` → `zenkit-accessibility` → `zenkit-performance` → `zenkit-audit` → `zenkit-verify`).
