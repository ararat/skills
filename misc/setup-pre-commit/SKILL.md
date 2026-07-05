---
name: setup-pre-commit
description: Set up Husky pre-commit hooks with lint-staged (Prettier), type checking, and tests in the current repo. Use to add pre-commit hooks, set up Husky, or add commit-time formatting/typechecking/testing.
---

# Setup Pre-Commit

1. **Detect the package manager** from the lockfile (`package-lock.json`/`pnpm-lock.yaml`/`yarn.lock`/`bun.lockb`; default npm) and use it throughout.
2. **Install** devDependencies: `husky lint-staged prettier`; then `npx husky init` (creates `.husky/` and the `prepare` script).
3. **`.husky/pre-commit`** (no shebang needed, Husky v9+): `npx lint-staged`, then `<pm> run typecheck`, then `<pm> run test` — omitting lines whose script doesn't exist in package.json, and telling the user.
4. **`.lintstagedrc`**: `{ "*": "prettier --ignore-unknown --write" }`.
5. **`.prettierrc`** — only if no Prettier config exists: 2-space, 80 cols, double quotes, semi, es5 commas, always arrow parens.
6. **Verify**: hook file executable, `prepare: "husky"` present, `npx lint-staged` runs.
7. **Commit** everything with `Add pre-commit hooks (husky + lint-staged + prettier)` — running through the new hooks is the smoke test.
