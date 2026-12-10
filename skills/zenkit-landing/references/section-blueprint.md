# Landing Section Blueprint

Keep every landing page scannable in under 15 seconds. Omit any optional section that adds filler rather than clarity.

## Section Budgets & Criteria

### 1. Header (Required)
- Single row, `56px` height, `.glass-surface`.
- Left: project wordmark (or small `24px` icon + name).
- Right: optional version pill (e.g. `v1.2.0`) + max 2–3 links (`Docs`, `GitHub`, `npm`).

### 2. Hero (Required)
- Centered or left-aligned inside `--container-sm` (`720px`).
- **Badge**: 2–4 words max (e.g. `Zero-dependency CLI`, `2.1 kB gzipped`).
- **`<h1>`**: 3–7 words stating what it does, not vague slogans.
- **Subtitle**: 1–2 short lines (max ~140 chars) explaining the concrete benefit.
- **Install Bar**: Monospace command (`npm install <pkg>`) with a `44px` copy button and `aria-live="polite"` confirmation (`Copied`).
- **Primary CTA**: 1 primary pill button (`Get Started` / `Read Docs`) + optional subtle secondary link (`View on GitHub`).

### 3. Preview (Optional)
- Use when a visual, terminal output, or 5–10 line code snippet proves value immediately.
- Wrap in `.preview-frame` (`border-radius: var(--radius-md)`, `1px solid var(--hairline-strong)`, `background: var(--surface)`).
- Never use fake window traffic-light dots unless showing a genuine macOS app/terminal capture.

### 4. Features (Optional)
- Omit for single-purpose micro-utilities where Hero + Quick Start say everything.
- Grid: `1` column on mobile, `2` or `3` columns on desktop (`>= 768px`), separated by whitespace—no boxed cards.
- Max `6` items; each item has a short title (`2–4` words) and `1–2` lines of copy.

### 5. Quick Start (Optional)
- 2–3 numbered steps (`01`, `02`, `03`) showing install, configuration/import, and usage.
- Keep code snippets under `12` lines each.

### 6. Comparison / Benchmarks (Optional)
- Use only with verifiable, factual numbers (bundle size, dependencies, latency).
- Semantic `<table>` with `1px solid var(--hairline)` row dividers and `overflow-x: auto` wrapper for mobile.

### 7. FAQ (Optional)
- Max `5` questions answering real adoption blockers (license, framework support, bundle size, TypeScript).
- Use native `<details>` and `<summary>` separated by `1px solid var(--hairline)`.

### 8. Final CTA & Footer (Required)
- Compact closing prompt + install bar or primary CTA.
- Footer: single row on desktop (stacks cleanly on mobile) with license, author, and repo/npm links.
