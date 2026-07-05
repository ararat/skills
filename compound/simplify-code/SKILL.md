---
name: simplify-code
description: Simplify recently changed code for clarity, reuse, and efficiency while preserving exact behaviour. Use for tidy/refactor passes before review; use diagnosing-bugs for bugs.
---

# Simplify Code

Behaviour-preserving simplification. Readable and explicit beats compact — **fewer lines is not the goal**.

## 1. Scope

User-named scope is authoritative — don't widen it. Otherwise: the branch diff against its base (`git diff origin/main...`); no base → `git diff HEAD`; nothing → ask, don't guess.

## 2. Three parallel review passes

Run as parallel sub-agents where available, else serially, each over the full scope:

- **Reuse** — duplicated functionality, reimplemented stdlib/runtime primitives, existing utilities ignored.
- **Quality** — redundant state, parameter sprawl, copy-paste, leaky abstractions, stringly-typed code, dead code, over-nesting. Includes the balance guard: flag *over*-simplification that would hurt clarity.
- **Efficiency** — unnecessary work, missed concurrency, hot-path bloat, no-op updates, leaks.

## 3. Fix

Aggregate; fix each finding directly. False positive → note and skip, no arguing. Before each fix, confirm behaviour is preserved: same output for every input, same errors, same side effects and ordering — can't clear that bar, skip it. **Never simplify away a safety check**: validation at trust boundaries, error handling preventing data loss, authz/escaping/sanitisation, accessibility. Code missing one isn't simpler, it's unfinished.

## 4. Verify

Typecheck + lint over the project; tests scoped to changed paths (widen when shared code changed; no scoping mechanism → full suite). Never relax assertions or skip tests to get green — fix the regression or revert that specific change. No checks configured → say so explicitly.

## 5. Summarise by dimension

"Applied 6 — reuse 2, quality 3, efficiency 1; skipped 2 false positives; typecheck + lint clean, 11 scoped tests pass." Never headline net-lines-removed — many good fixes add lines.
