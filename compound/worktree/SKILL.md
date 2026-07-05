---
name: worktree
description: Set up an isolated git worktree — a fresh branch for new work, or attach to an existing branch/PR/commit. Use when starting isolated or parallel work; detects existing isolation first.
---

# Worktree

Isolate work without disturbing the main checkout. Order: **detect existing isolation → create**. Two modes: **new work** (fresh branch from trunk) or **isolate an existing ref** (branch, PR, commit).

## 0. Detect

Compare resolved absolute paths of `git rev-parse --absolute-git-dir` and `(cd "$(git rev-parse --git-common-dir)" && pwd -P)` — resolve both first; git mixes relative/absolute forms and a raw string compare lies. Equal → normal checkout, continue. Different → check `git rev-parse --show-superproject-working-tree`: non-empty = submodule (treat as normal); empty = **already in a worktree** — report path + branch and work in place (never nest a worktree inside a worktree).

## 1. Create

From the repo root (`cd "$(git rev-parse --show-toplevel)"` — the paths below are root-relative):

1. Ensure `.worktrees/` is gitignored: `git check-ignore -q .worktrees/` (trailing slash matters); add the line if not.
2. Best-effort `git fetch origin <base>` — non-fatal; fall back to the local ref.
3. **New work**: meaningful branch name from the work (`feat/login`, never opaque), then `git worktree add -b <branch> .worktrees/<branch> origin/<base>`.
   **Existing ref**: `git worktree add .worktrees/<slug> <ref>`. **PR**: fetch onto a local branch — `git fetch origin pull/<n>/head:pr-<n>` then attach — never a detached `FETCH_HEAD` (orphans the fix commits).
4. `cd` in.

**One branch, one worktree** — a hard git rule. Ref already checked out elsewhere (usually: it's the current branch of the primary checkout) → don't force a second worktree; report where it lives and work there, or create a *detached* worktree at the same commit only if a clean tree is essential.

Creation fails on permissions? Stop and ask — the user chose isolation to avoid touching the current checkout; don't silently continue there.

## When (and when not)

Create one for reviewing a PR while keeping the checkout free, or for parallel features. Don't create one for single-task work a branch handles — and never when Step 0 shows you're already isolated. Cleanup: `git worktree list` / `git worktree remove .worktrees/<branch>` (cd out first).
