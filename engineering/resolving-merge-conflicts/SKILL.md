---
name: resolving-merge-conflicts
description: Use when you need to resolve an in-progress git merge or rebase conflict.
---

1. **See the state**: git history and the conflicting files.
2. **Find the primary sources** per conflict — commit messages, PRs, original issues. Understand why each side changed and its intent.
3. **Resolve each hunk.** Preserve both intents where possible; where incompatible, pick the one matching the merge's stated goal and note the trade-off. Never invent behaviour. Always resolve; never `--abort`.
4. **Run the project's checks** — typecheck, tests, format. Fix what the merge broke.
5. **Finish**: stage, commit; if rebasing, continue until all commits are rebased.
