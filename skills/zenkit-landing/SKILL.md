---
name: zenkit-landing
description: >-
  Build minimalist, recognizable landing pages for developer tools and npm
  packages following the zenkit signature aesthetic (adaptable accent color,
  fixed 720px/1080px shell, 1px hairline sections, and consistent section
  anatomy). Use ONLY when asked to build or redesign a landing page from
  scratch, or when explicitly invoked.
---

# zenkit-landing

Create cohesive, immediately recognizable landing pages for developer tools and npm packages—sharing one unmistakable structural signature while adapting `--accent` per project.

## Signature Identity

1. **Shared Surface System**: Keep `--bg`, `--surface`, `--ink`, `--ink-secondary`, `--hairline`, typography, and `720px` container rhythm consistent across all projects; customize only `--accent` (and optional brand mark) per tool/package.
2. **Hero Install Bar**: Pair a crisp `<h1>` and one-sentence pitch with a one-click copyable install command (`npm i <pkg>` / `npx <cli>`) and a single primary CTA.
3. **Hairline Rhythm**: Separate every section with `1px solid var(--hairline)` and generous vertical spacing (`64px`–`96px`) instead of alternating loud background bands or boxed cards.
4. **Signature Preview Frame**: Present terminal output, code snippets, or UI previews inside a single calm `16px`-radius frame (`1px solid var(--hairline-strong)`) with zero heavy drop shadows.

## Canonical Section Order

Include only the sections that fit the tool or package; never reorder sections or invent ad-hoc layouts:

1. **Header** *(required)*: Sticky frosted-glass bar (`wordmark`, optional version/status pill, max 2–3 links like Docs / GitHub / npm).
2. **Hero** *(required)*: Concise badge, `<h1>`, 1-line value proposition, copyable install bar, and 1 primary CTA.
3. **Preview** *(optional)*: Terminal demo, code example, or product screenshot in the signature frame.
4. **Features** *(optional)*: Borderless 2–3 column grid (max 6 items; icon or index, short title, 1-line description).
5. **Quick Start** *(optional)*: 2–3 numbered steps with minimal, copyable code snippets.
6. **Comparison / Benchmarks** *(optional)*: Clean `1px`-hairline table for size, speed, or feature comparisons.
7. **FAQ** *(optional)*: Native `<details>`/`<summary>` list separated by `1px` hairlines (zero JS required).
8. **Final CTA & Footer** *(required)*: Short closing install/CTA, license, and essential links.

## Workflow

1. Read [section-blueprint.md](./references/section-blueprint.md) for copy limits, optional-section criteria, and responsive rules.
2. Start from [landing-template.html](./resources/landing-template.html) (or port its exact semantic structure and CSS tokens to the target framework).
3. Run the full `zenkit` pipeline (`zenkit-ui` → `zenkit-ux` → `zenkit-metadata` → `zenkit-accessibility` → `zenkit-performance` → `zenkit-audit` → `zenkit-verify`).
