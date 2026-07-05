---
name: navigate
description: Ask which skill or flow fits your situation. A router over the skills in this repo.
disable-model-invocation: true
---

# Navigate

You don't remember every skill, so ask. Most work travels one **main flow**; two on-ramps merge onto it; the rest is standalone.

## Main flow: idea → ship

1. `/grill-with-docs` — sharpen the idea by interview (stateful: writes `CONTEXT.md` + ADRs). No codebase? `/grill-me`.
2. **Needs a runnable answer?** Detour: `/handoff` out → fresh session → `/prototype` → `/handoff` the learning back.
3. **Multi-session build?**
   - Yes → `/to-prd` → `/to-issues` → fresh session per issue → `/implement` (pass PRD + one issue).
   - No → `/implement` in the same context.

   `/implement` drives `/tdd` internally, closes with `/code-review`, then `/commit-pr`. After anything hard-won lands, `/compound-learnings` captures it.

   Or run the whole thing hands-off: `/pipeline`.

**Context hygiene:** keep steps 1–3 in one unbroken window; each `/implement` starts fresh. If a session degrades before `/to-issues`, `/handoff` and continue in a new thread.

## On-ramps

- **Issues piling up** → `/triage` (only for issues you didn't create — `/to-issues` output is already agent-ready).
- **Something's broken** → `/diagnosing-bugs`. Its post-mortem hands off to `/improve-codebase-architecture` when the finding is "no good seam".

## Codebase health

- `/improve-codebase-architecture` — survey for deepening opportunities; a pick becomes an idea for the main flow.
- `/simplify-code` — behaviour-preserving tidy pass on a branch before review.

## Vocabulary underneath

- `/domain-modeling` — the project's domain language (`CONTEXT.md`, ADRs).
- `/codebase-design` — deep-module vocabulary (module, interface, depth, seam, adapter, leverage, locality).

## Crossing sessions

- `/handoff` — compact the conversation to a file; open a fresh session against it. Forks.
- `/claude-handoff` — same, but launches a background agent seeded with the summary.
- Built-in `/compact` — continues in place; use only at intentional phase breaks.

## Standalone

`/grill-me` (stateless interview) · `/brainstorm` (divergent WHAT-exploration before grilling) · `/prototype` · `/research` (background reading agent) · `/wayfinder` (map work too big for one session) · `/worktree` · `/resolve-pr-feedback` · `/teach` · `/writing-great-skills`.

## Precondition

`/setup-skills` — run once per repo to configure the issue tracker, triage labels, and doc layout the flow assumes.
