---
name: zenkit-commits
description: >-
  Write clean, atomic, informative Git commit messages following Conventional
  Commits and repository conventions. Use when staging changes, drafting commit
  messages, or reviewing commit history.
---

# zenkit-commits

Keep commit history clean, scannable, and useful for future debugging and changelogs.

## Principles

1. **Follow Repo Convention**: Check recent history (`git log -n 10 --oneline`) and match the project's established style; default to Conventional Commits (`<type>(<scope>): <summary>` or `<type>: <summary>`).
2. **Concise Imperative Subject**: Use imperative mood (`add`, `fix`, `remove`, not `added`/`fixes`), lowercase summary, no trailing period, and aim for `<= 72` characters (ideally `~50`). Omit `(<scope>)` when it adds no clarity.
3. **Common Types**: `feat`, `fix`, `refactor`, `docs`, `perf`, `test`, `style`, `build`, `ci`, `chore` (append `!` before `:` for breaking changes).
4. **Body Only When Needed (KISS)**: Skip the body for self-explanatory commits. Add a brief body explaining *why* (not *what*) only when the motivation, trade-off, or breaking change isn't obvious from the diff.
5. **Granular & Clean Diffs**: Keep commits small and atomic—one logical change per commit. Split unrelated refactors, features, or fixes into separate commits, and never stage secrets, `.env` files, or build noise.

## Workflow

1. Run `git status` and inspect `git diff` (and `git diff --cached`) to verify what is actually changing.
2. Check `git log -n 10 --oneline` for local conventions.
3. Split unrelated changes if needed, then draft a concise, accurate commit message grounded in the diff.
