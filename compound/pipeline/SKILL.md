---
name: pipeline
description: Run the full engineering pipeline hands-off, from plan to green PR to captured learnings.
disable-model-invocation: true
argument-hint: "[feature description]"
---

# Pipeline

Execute every step **in order**; never jump ahead to coding. Each gate must pass before the next step.

1. `/grill-with-docs` on the feature description, then `/to-prd`.
   **Gate:** a PRD exists on the tracker. No PRD → no step 2.
2. `/to-issues` on the PRD.
   **Gate:** issues published in dependency order.
3. For each unblocked issue, in order: `/implement` (which drives `/tdd` and runs typechecks/tests).
   **Gate:** files actually changed and the issue's acceptance criteria all check.
4. `/simplify-code` on the branch diff — before review, so review covers the simplified code. Skip when docs-only or under ~10 changed lines. Leave its changes uncommitted; step 6 commits.
5. `/code-review` against the branch base, passing the PRD as the spec. Apply eligible findings; file the rest on the tracker so nothing is lost.
6. `/commit-pr`.
   **No remote configured?** Shipping is local-only: make every commit, skip pushes and PR creation — a missing remote is a terminal state, never a retry loop.
7. If CI exists, watch it (`gh pr checks --watch`); up to 3 fix iterations on red, then stop and report.
8. `/compound-learnings` — capture anything hard-won from the run.

Report at the end: PRD link, issues closed, PR URL (or local branch), CI status, learnings filed.
