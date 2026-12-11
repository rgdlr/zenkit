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

1. **Fixed Container & Generous Space (Strict)**: Use `--container-sm` (`720px`) by default (or `--container-lg` `1080px` for wide showcases) strictly across tool landing pages to keep a consistent layout signature. Give sections generous vertical breathing room (`64px–96px`) and avoid cramped stacks.
2. **Adaptable Accent**: Keep surfaces (`--bg`, `--surface`, `--ink`, `--ink-secondary`, `--hairline`) consistent across projects; customize `--accent` per product.
3. **Header & Adaptive Menu**: Sticky frosted-glass bar with project icon + wordmark on the left, primary link + menu button on the right (sheet on mobile, compact dropdown on desktop).
4. **Hairline Rhythm**: Separate sections with `1px solid var(--hairline)` instead of alternating background bands or boxed cards.
5. **Restrained Craft**:
   - Start the hero directly with `<h1>` (no decorative pill badges above the headline); a subtle radial `--accent` flare (`~6–8%` opacity) behind the hero is allowed for depth.
   - Write sharp, concise copy with strong verbs and concrete outcomes—cut filler headings, redundant text, and emojis.
   - Add `Copy` buttons and code blocks only for commands or snippets users genuinely copy.
   - Whenever **GitHub** or **npm** links are present in the **Header** or **Hero**, pair them with their inline SVG icons (`16px`, `aria-hidden="true"`).

## Canonical Section Order

Keep common sections in this consistent order across landings, omitting optional blocks that do not apply to the project:

1. **Header** *(required)*: Icon + wordmark, primary link (`GitHub` with icon or `Docs`), and adaptive menu.
2. **Hero** *(required)*: Sharp `<h1>`, 1-line value proposition, optional 1-line requirements or compatibility strip, optional copyable install bar, 1 primary CTA, and secondary links (e.g. `Docs`, `GitHub`/`npm` with icons).
3. **Visual / UI Showcase** *(optional)*: Real UI/TUI screenshot (optimized with explicit `width`/`height`), live demo, or terminal/code snippet in a `16px`-radius `.preview-frame`.
4. **Capabilities** *(optional)*: Borderless 2–3 column grid (`4–6` concise items, optionally paired with `18px–20px` inline SVG icons).
5. **Quick Start & Requirements** *(optional)*: Prerequisites (only if non-trivial) and `2–3` numbered steps (`01`, `02`, `03` in `tabular-nums`).
6. **CLI Reference / Configuration** *(optional)*: Compact `--help`-style command/flag table (`5–10` rows max) for CLIs, and/or minimal config snippet only when configuration is required (skip if zero-config).
7. **Comparison / Benchmarks** *(optional)*: `1px`-hairline table with `tabular-nums` only when verifiable differences exist.
8. **FAQ** *(optional)*: Native `<details>`/`<summary>` items (`4–5` max) separated by `1px` hairlines.
9. **Footer** *(required)*: Uniform two-tier footer—top row with brand + version (linked to Releases/Changelog) and key links (`Docs`, `GitHub`, `npm`, `Issues`); bottom row with license and author.

## Workflow

1. Read [section-blueprint.md](./references/section-blueprint.md) for copy budgets and spacing rhythm.
2. Start from [landing-template.html](./resources/landing-template.html) (or port its tokens and structure to the target framework).
3. Apply the full `zenkit` pipeline (`zenkit-ui` → `zenkit-ux` → `zenkit-metadata` → `zenkit-accessibility` → `zenkit-performance` → `zenkit-audit` → `zenkit-verify`).
