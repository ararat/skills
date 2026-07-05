---
name: to-issues
description: Break a plan, spec, or PRD into independently-grabbable issues on the project tracker using tracer-bullet vertical slices.
disable-model-invocation: true
---

# To Issues

Tracker config: `docs/agents/issue-tracker.md` (run `/setup-skills` if missing).

## Process

1. **Gather context.** Work from the conversation; if the user passed an issue ref, fetch its full body and comments.
2. **Explore the codebase** if you haven't. Use the domain glossary in titles; respect ADRs. Note prefactoring opportunities: "make the change easy, then make the easy change."
3. **Draft vertical slices.** Each issue is a **tracer bullet** — a thin but COMPLETE path through every layer (schema, API, UI, tests), demoable on its own. Never a horizontal slice of one layer. Prefactoring slices go first.
4. **Quiz the user.** Present a numbered list — title, blocked-by, user stories covered. Ask: granularity right? dependencies correct? merge or split anything? Iterate until approved.
5. **Publish** in dependency order (blockers first, so "Blocked by" holds real ids), labelled `ready-for-agent`. Never close or modify the parent issue.

<issue-template>
## Parent
Reference to the parent issue (omit if none).

## What to build
End-to-end behaviour of this slice — not layer-by-layer implementation. No file paths or code snippets (stale fast); exception: a decision-rich prototype snippet, trimmed, provenance noted.

## Acceptance criteria
- [ ] Independently verifiable criterion

## Blocked by
- Reference, or "None — can start immediately"
</issue-template>
