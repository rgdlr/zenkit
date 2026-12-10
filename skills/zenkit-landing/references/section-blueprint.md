# Landing Section Blueprint

Keep every landing page scannable in under 15 seconds. Omit any optional section that adds filler rather than clarity.

## Section Budgets & Criteria

### 1. Header (Required)
- Single row, `56px` height, `.glass-surface`, identical across mobile and desktop.
- Left: project favicon/icon (`20px–24px`) + wordmark.
- Right: primary link (e.g. `GitHub` with `16px` icon) + one `44×44px` menu button opening a single adaptive menu (full-width sheet on mobile `< 768px`, compact `220px` dropdown on desktop `>= 768px`, with `Escape`/outside-click dismissal and focus restoration).

### 2. Hero (Required)
- Aligned inside `--container-sm` (`720px`) or `--container-lg` (`1080px`).
- **Badge**: `2–4` words in `tabular-nums` (e.g. `v1.0.0 · Zero dependencies`).
- **`<h1>`**: `3–7` words stating what the tool does.
- **Subtitle**: `1–2` short lines (max ~140 chars) explaining the concrete benefit.
- **Install Bar**: Monospace command (`npm install <pkg>`) with a `40px+` copy button and `aria-live="polite"` confirmation.
- **Primary CTA**: 1 primary pill button + optional secondary link (e.g. `View on GitHub` with `16px` icon).

### 3. Preview (Optional)
- Use when a visual, terminal output, or `5–10` line code snippet proves value immediately.
- Wrap in `.preview-frame` (`border-radius: var(--radius-md)`, `1px solid var(--hairline-strong)`, `background: var(--surface)`), optionally with a `.preview-header` label + copy button.

### 4. Features (Optional)
- Omit for single-purpose micro-utilities where Hero + Quick Start say everything.
- Grid: `1` column on mobile, `2` or `3` columns on desktop (`>= 768px`), separated by whitespace—no boxed cards.
- Max `6` items; each item has a short title (`2–4` words) and `1–2` lines of copy.

### 5. Quick Start (Optional)
- `2–3` numbered steps (`01`, `02`, `03` in `tabular-nums`) showing install, configuration/import, and usage.
- Keep code snippets under `12` lines each.

### 6. Comparison / Benchmarks (Optional)
- Use only with verifiable, factual numbers (bundle size, dependencies, latency).
- Semantic `<table>` inside `.table-wrap` (`overflow-x: auto`) with `1px solid var(--hairline)` row dividers and `tabular-nums`.

### 7. FAQ (Optional)
- Max `5` questions answering real adoption blockers (license, runtime support, bundle size, TypeScript).
- Use native `<details>` and `<summary>` separated by `1px solid var(--hairline)`.

### 8. Final CTA & Footer (Required)
- Compact closing prompt + primary CTA.
- Footer: single row on desktop (stacks cleanly on mobile) with license, author, and repo/npm links.
