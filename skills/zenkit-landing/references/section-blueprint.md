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
- Optional subtle radial `--accent` flare (`opacity: 0.06–0.08`, `pointer-events: none`) behind the hero.
- Sharp `<h1>` + 1-line lead + optional 1-line requirements/runtime strip (e.g. `Node.js 18+ · macOS / Linux`).
- Copyable `.install-bar` (when installed via terminal), 1 primary CTA, and secondary links (`Docs`, `GitHub`, `npm`—always pairing `GitHub` and `npm` with `16px` inline SVG icons).

### Visual / UI Showcase (Optional)
- If the tool has a UI/TUI, prefer a real optimized screenshot (`webp`/`png` with explicit `width`/`height` and `fetchpriority="high"` when LCP) inside `.preview-frame` (`border-radius: var(--radius-md)`, `1px solid var(--hairline-strong)`).
- Otherwise show real terminal output or a concise code snippet; include a `Copy` button only for copyable code/commands.

### Capabilities / Quick Start / CLI & Config / Benchmarks (Optional)
- **Capabilities**: `2–3` column borderless grid (`4–6` items max), optionally pairing each title with an `18px–20px` inline SVG icon (`--accent` or `--ink-secondary`).
- **Works With Strip**: Optional compact row of supported runtimes/frameworks using crisp `16px–20px` inline SVGs—never external icon-font bundles.
- **Quick Start & Requirements**: Prerequisites (only when non-trivial) + `2–3` numbered steps (`01`, `02`, `03` in `tabular-nums`).
- **CLI Reference / Configuration**: For CLIs, a compact `1px`-hairline table (`Command / Flag`, `Description`, optional `Default`, `5–10` rows max). Add a minimal config block only if configuration is required (omit for zero-config tools).
- **Benchmarks**: Semantic `<table>` in `.table-wrap` with `1px` row dividers and `tabular-nums` (only when verifiable differences exist).

### FAQ & Footer
- **FAQ**: Max `4–5` real adoption questions using native `<details>`/`<summary>` with `+` / `−` indicators.
- **Footer (Required)**: Uniform two-tier layout:
  - Top row: brand + version (linked to Releases/Changelog) on the left; essential links (`Docs`, `GitHub`, `npm`, `Issues`) on the right.
  - Bottom row: license + author separated cleanly with `1px` hairline or subtle spacing.
