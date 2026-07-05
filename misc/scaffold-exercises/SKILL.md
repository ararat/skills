---
name: scaffold-exercises
description: Create course exercise directory structures — sections, problems, solutions, explainers — that pass the course linter. Use to scaffold exercises, create exercise stubs, or set up a new course section. (Assumes ai-hero-cli course tooling.)
---

# Scaffold Exercises

Create structures that pass `pnpm ai-hero-cli internal lint`, then commit.

**Naming**: sections `exercises/XX-section-name/`; exercises `XX.YY-exercise-name/` inside them; dash-case throughout. Each exercise needs at least one of `problem/` (student workspace with TODOs), `solution/`, `explainer/` (no TODOs — the stub default).

**Per subfolder**: a non-empty `readme.md` (title + one-line description suffices) with no broken links; a `main.ts` (>1 line) only if the subfolder has code — readme-only stubs are fine.

**Workflow**: parse the plan → `mkdir -p` each path → stub readmes → `pnpm ai-hero-cli internal lint` → fix and iterate until green → commit. Lint also rejects `.gitkeep`, `speaker-notes.md`, and `pnpm run exercise` commands in readmes.

**Moving/renumbering**: always `git mv` (preserves history), update the numeric prefix, re-lint.
