---
name: commit-pr
description: Commit, push, and open a pull request. Use when asked to ship or open a PR, or for description-only flows like writing or rewriting a PR body.
---

# Commit & PR

**Modes:** *description-only* (user wants just a PR body → step 4 only, print it) · *description update* (rewrite an existing PR's body → steps 4–5 via `gh pr edit`) · *full* (steps 1–5).

## 1. Resolve branch state

Default branch: `git rev-parse --abbrev-ref origin/HEAD` (strip `origin/`; fall back to `gh repo view`, then `main`). Detached HEAD or sitting on the default branch with work → create a feature branch named from the change content, without asking (invoking this skill is the confirmation). On the default with no work → report and stop. Note any open PR (`gh pr view`).

## 2. Conventions

Match repo style: project instructions > recent commits > conventional commits. When ambiguous between `fix:` and `feat:`, prefer `fix:` — remedying broken/missing behaviour is a fix; reserve `feat:` for new capabilities.

## 3. Commit and push

Group changed files into logical commits (2–3 max, file-level grouping only); ambiguous → one commit. **Never `git add -A` or `git add .`** — they sweep in `.env`, build artifacts, and junk; stage named paths. Push with `-u` when no upstream exists.

## 4. PR description

From the full diff against the merge-base, not the last commit: **What** (one paragraph), **Why** (the problem/issue link), **How to verify** (concrete steps), **Anything reviewers should look hard at**. Rewriting an existing body → preserve any human-authored sections.

## 5. Open or update

New: `gh pr create --title T --body-file F`. Existing: `gh pr edit N --body-file F` after showing the user the new body. End by printing the PR URL.
