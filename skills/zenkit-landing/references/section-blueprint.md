# Landing Section Blueprint

Keep every landing page scannable in under 10 seconds. Every word must earn its place; omit redundant explanations and adapt sections freely to the product.

## Spacing & Copy Budgets

- **Section padding**: `64px` mobile, `80px–96px` desktop.
- **Element gaps**: `24px–32px` between heading and content; `32px–40px` between grid items.
- **Headline (`<h1>`)**: `3–6` punchy words (`clamp(2.125rem, 5vw, 3rem)`). No decorative pill badge above it.
- **Lead copy**: `1` concise line (`10–16` words) stating concrete value.
- **Feature / step copy**: `2–3` word title + `6–12` word description.

## Modular Building Blocks

### Header (Required)
- `56px` sticky `.glass-surface` bar, identical on mobile and desktop.
- Left: project favicon/icon (`22px`) + wordmark.
- Right: primary link (e.g. `GitHub` with `16px` icon) + `44×44px` menu button opening an adaptive menu (sheet on mobile `< 768px`, compact `220px` dropdown on desktop `>= 768px`).

### Hero (Required)
- Sharp `<h1>` + 1-line lead + 1 primary CTA (plus optional secondary link).
- Include the copyable `.install-bar` only when the product is installed via a terminal command.

### Visual / Code Showcase (Optional)
- Show real output, an interactive/static UI preview, or a concise code snippet inside `.preview-frame` (`border-radius: var(--radius-md)`, `1px solid var(--hairline-strong)`).
- Include a `Copy` button only when the block contains copyable code or commands—never on diagrams or visual summaries.

### Capabilities / Quick Start / Benchmarks (Optional)
- **Capabilities**: `2–3` column borderless grid (`4–6` items max), optionally pairing each title with a `18px–20px` inline SVG icon (`--accent` or `--ink-secondary`).
- **Icons & Technologies**: Use lightweight inline SVGs (`16px–20px`) for technologies, platforms, and actions (GitHub, npm, terminal, security, speed) whenever they improve visual scanning.
- **Quick Start**: `2–3` numbered steps (`01`, `02`, `03` in `tabular-nums`).
- **Benchmarks**: Semantic `<table>` in `.table-wrap` with `1px` row dividers and `tabular-nums`.
- **Custom Sections**: Add project-specific sections (e.g. live playground, architecture overview, pricing) using the same `1px` hairlines and container width.

### FAQ & Footer
- **FAQ**: Max `4–5` real adoption questions using native `<details>`/`<summary>` with `+` / `−` indicators.
- **Footer**: Single row on desktop with version, license, author, and key links.
