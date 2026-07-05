---
name: implement
description: Implement a piece of work from a PRD or set of issues.
disable-model-invocation: true
---

Implement the work described in the PRD or issues the user passed.

1. Use `/tdd` at pre-agreed seams — one red→green slice at a time.
2. Run typechecking regularly and single test files as you go; run the full suite once at the end.
3. When green, run `/code-review` on the diff and address findings.
4. Commit to the current branch (or `/commit-pr` if the user wants a PR).
5. If anything was hard-won — a gotcha, a non-obvious decision — offer `/compound-learnings`.

**Done when:** every acceptance criterion in the issue is checked, the full suite passes, and the review found nothing outstanding.
