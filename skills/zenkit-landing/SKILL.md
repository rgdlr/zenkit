---
name: zenkit-landing
description: >-
  Structure minimalist, recognizable landing pages for developer tools and npm
  packages using the zenkit canonical section order and starter template, then
  apply the full zenkit skill pipeline. Use ONLY when asked to build or
  redesign a landing page from scratch, or when explicitly invoked.
---

# zenkit-landing

Provide the structural blueprint and signature visual identity for developer-tool and npm-package landing pages, delegating layout craft, UX, metadata, accessibility, performance, security, and verification to the rest of the `zenkit` skills.

## Signature Structure

1. **Fixed Container**: Use `--container-sm` (`720px`) by default (or `--container-lg` `1080px` for wide showcases), matching `zenkit-ui`.
2. **Adaptable Accent**: Keep surfaces (`--bg`, `--surface`, `--ink`, `--ink-secondary`, `--hairline`) consistent across projects; customize `--accent` per tool or package.
3. **Hairline Rhythm**: Separate sections with `1px solid var(--hairline)` and generous vertical spacing instead of alternating background bands or boxed cards.
4. **Signature Elements**: Project icon + wordmark in the header (with a single primary link and an adaptive menu button—sheet on mobile, compact dropdown on desktop), hero install bar with copy feedback, and a `16px`-radius preview frame (`1px solid var(--hairline-strong)`).

## Canonical Section Order

Include only the sections relevant to the tool or package; keep this exact order:

1. **Header** *(required)*: Sticky frosted-glass bar with project icon/logo, wordmark, primary repo/docs link, and one menu button opening a responsive menu (sheet on mobile, dropdown on desktop).
2. **Hero** *(required)*: Version/status badge, `<h1>`, one-sentence pitch, copyable install bar, and one primary CTA (plus optional secondary link with icon).
3. **Preview** *(optional)*: Terminal output, code snippet, or UI capture inside `.preview-frame`.
4. **Features** *(optional)*: Borderless 2–3 column grid (max 6 items).
5. **Quick Start** *(optional)*: 2–3 numbered steps (`01`, `02`, `03` in `tabular-nums`) with short snippets.
6. **Comparison / Benchmarks** *(optional)*: Clean `1px`-hairline table with `tabular-nums`.
7. **FAQ** *(optional)*: Native `<details>`/`<summary>` items separated by `1px` hairlines.
8. **Final CTA & Footer** *(required)*: Concise closing CTA and minimal footer links.

## Workflow

1. Read [section-blueprint.md](./references/section-blueprint.md) for section copy budgets and omission criteria.
2. Start from [landing-template.html](./resources/landing-template.html) (or port its structure and tokens to the target framework).
3. Apply the full `zenkit` pipeline (`zenkit-ui` → `zenkit-ux` → `zenkit-metadata` → `zenkit-accessibility` → `zenkit-performance` → `zenkit-audit` → `zenkit-verify`).
