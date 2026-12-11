---
name: zenkit-readme
description: >-
  Write and refine clear, scannable, minimalist README files for tools,
  packages, and applications. Use when creating, updating, or reviewing a
  README.md.
---

# zenkit-readme

Write compact, minimalist, corporate-grade READMEs where primary ideas stand out immediately and a developer can install and run the project in under 30 seconds.

## Principles

1. **Executive Clarity**: Open with the project name and a sharp 1–2 line value proposition—highlight core outcomes and cut marketing fluff.
2. **Fast Path to Value**: Put installation and a minimal, runnable Quick Start example near the top.
3. **Compact & Progressive (KISS)**: Keep the main view ultra-lean. Place secondary details not needed at first glance inside `<details>` blocks, and use short tables or lists instead of prose.
4. **Prune Excess & Offload to `docs/`**: Critically audit every section for bloat. If the project requires extensive guides, architecture deep dives, or secondary references, create a `docs/` folder and link to it from the README.
5. **Purposeful Visuals**: Include a clean banner, screenshot, or compact Mermaid diagram only when it genuinely clarifies the product or workflow.
6. **Verified Accuracy**: Check `package.json`, manifests, CLI `--help`, and entry points so every command, flag, API, and link matches the actual codebase.
7. **Clean Closing**: End with license and essential links. Match the project's language (English by default for public repositories).

## Workflow

1. Inspect the repository manifest, entry points, and existing docs to verify real commands and behavior.
2. Keep only essential top-level sections (`Summary` → `Install` → `Quick Start` → `Key Reference` → `License`), tucking secondary options into `<details>` and heavy docs into `docs/`.
3. Critically prune any redundant line, then verify all file paths, links, and snippets exist.
