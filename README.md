<div align="center">

<img src="./assets/banner.jpg" alt="zenkit — Minimalist AI agent plugin for high-craft web UI" width="100%" />

<br />
<br />

**Minimalist AI agent plugin for high-craft web interfaces.**  
*Mobile-first*, calm aesthetics, English codebase without narrative comments, **KISS**, and **SOLID**.

<p>
  <a href="./LICENSE"><img src="https://img.shields.io/badge/license-MIT-1d1d1f?style=flat-square" alt="MIT License" /></a>
  <img src="https://img.shields.io/badge/Plugin-Antigravity%20%7C%20Claude%20Code-0071e3?style=flat-square" alt="Antigravity & Claude Code Plugin" />
  <img src="https://img.shields.io/badge/Layout-720px%20%7C%201080px-6e6e73?style=flat-square" alt="Fixed containers 720px / 1080px" />
  <img src="https://img.shields.io/badge/A11y-WCAG%20AA-1d1d1f?style=flat-square" alt="WCAG AA" />
  <img src="https://img.shields.io/badge/Web%20Vitals-LCP%20%7C%20INP%20%7C%20CLS-6e6e73?style=flat-square" alt="Core Web Vitals" />
</p>

</div>

## Install

**Skills only** (works across compatible AI agents):

```bash
npx skills add rgdlr/zenkit
```

**Full plugin** (skills + `AGENTS.md` rules, auto-detects installed agents):

```bash
curl -fsSL https://raw.githubusercontent.com/rgdlr/zenkit/main/install.sh | bash
```

<details>
<summary>More install options (project-only, specific agent, Claude Code)</summary>

Project-only install (auto-detects agents):

```bash
curl -fsSL https://raw.githubusercontent.com/rgdlr/zenkit/main/install.sh | bash -s -- --project
```

Target a specific agent (`antigravity`, `claude`, `opencode`, `codex`, `pi`, `cursor`):

```bash
curl -fsSL https://raw.githubusercontent.com/rgdlr/zenkit/main/install.sh | bash -s -- --agent opencode
```

Claude Code native marketplace:

```text
/plugin marketplace add rgdlr/zenkit
/plugin install zenkit@zenkit-marketplace
```

</details>

## Principles

`zenkit` pairs always-on code hygiene rules with on-demand modular skills so every interface stays structurally consistent while adapting its visual identity to each project.

| Pillar | Focus |
| :--- | :--- |
| **Craft & Structure** | Fixed centered containers (`720px` / `1080px`), mobile-first ergonomics (`min-height: 100dvh`), clean typography, `1px` hairlines, and no unnecessary boxed cards. |
| **Code Hygiene** | English-only codebase, zero explanatory comments, semantic HTML, **KISS**, and **SOLID** without premature abstractions. |
| **Verifiable Quality** | Complete metadata, **WCAG AA** accessibility, **Core Web Vitals** (`LCP`, `INP`, `CLS`), static security audit, and final QA verification. |

## Workflow

`zenkit` applies skills proportionally to the scope of work:

```mermaid
flowchart LR
    A["zenkit-ui<br/>Layout & tokens"] --> B["zenkit-ux<br/>Flow & states"]
    B --> C["zenkit-metadata<br/>SEO & Open Graph"]
    C --> D["zenkit-accessibility<br/>WCAG AA & keyboard"]
    D --> E["zenkit-performance<br/>Core Web Vitals"]
    E --> F["zenkit-audit<br/>Security & sinks"]
    F --> G["zenkit-verify<br/>Build & final QA"]
```

- **Targeted UI or component edits**: `zenkit-ui` → `zenkit-ux` → `zenkit-accessibility`.
- **New pages or production readiness**: full pipeline from `zenkit-ui` through `zenkit-verify`.
- **Landing pages**: start with `zenkit-landing`, then follow the full pipeline.

## What's Included

| Component | Responsibility | Reference |
| :--- | :--- | :--- |
| **Global Rules** | Code hygiene (English, zero narrative comments, semantics, KISS/SOLID) and proportional workflow order. | [`rules/AGENTS.md`](./rules/AGENTS.md) |
| **`zenkit-ui`** | Uniform shell, fixed widths (`720px`/`1080px`), mobile-first ergonomics, subpages/menus, and adaptable design tokens. | [`SKILL.md`](./skills/zenkit-ui/SKILL.md) · [`tokens`](./skills/zenkit-ui/references/tokens-and-patterns.md) |
| **`zenkit-landing`** | Recognizable dev-tool & npm package landing pages with canonical sections, adaptable `--accent`, and starter template. | [`SKILL.md`](./skills/zenkit-landing/SKILL.md) · [`blueprint`](./skills/zenkit-landing/references/section-blueprint.md) · [`template`](./skills/zenkit-landing/resources/landing-template.html) |
| **`zenkit-ux`** | Instant feedback, calm states, perceived speed, double-submit prevention, and touch responsiveness. | [`SKILL.md`](./skills/zenkit-ux/SKILL.md) |
| **`zenkit-metadata`** | `<html lang>`, viewport, per-route SEO, Open Graph, Twitter/X Cards, JSON-LD, and `1200×630` social previews. | [`SKILL.md`](./skills/zenkit-metadata/SKILL.md) |
| **`zenkit-accessibility`** | Native HTML first, skip links, accessible forms, minimal ARIA, keyboard focus management, and `prefers-reduced-motion`. | [`SKILL.md`](./skills/zenkit-accessibility/SKILL.md) |
| **`zenkit-performance`** | `LCP <= 2.5s`, `INP <= 200ms`, `CLS <= 0.1`, code splitting, responsive media, fonts, and caching. | [`SKILL.md`](./skills/zenkit-performance/SKILL.md) |
| **`zenkit-audit`** | XSS prevention, CSP/security headers, CORS, safe external links, dependency audit, and zero-dependency static scanner. | [`SKILL.md`](./skills/zenkit-audit/SKILL.md) · [`quick-audit.sh`](./skills/zenkit-audit/scripts/quick-audit.sh) |
| **`zenkit-verify`** | Final QA gate: clean build, zero console errors, responsive check (`375px` / `1280px`), light/dark themes, and interactive states. | [`SKILL.md`](./skills/zenkit-verify/SKILL.md) |

<br />
<br />

<div align="center">
  <sub>Released under the <a href="./LICENSE">MIT License</a> · <a href="https://github.com/rgdlr/zenkit">rgdlr/zenkit</a></sub>
</div>
