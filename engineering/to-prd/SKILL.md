---
name: to-prd
description: Turn the current conversation into a PRD and publish it to the project issue tracker — no interview, just synthesis.
disable-model-invocation: true
---

Synthesise the current conversation and codebase understanding into a PRD. Do NOT interview the user. Tracker config: `docs/agents/issue-tracker.md` (run `/setup-skills` if missing).

## Process

1. Explore the repo if you haven't. Use `CONTEXT.md` vocabulary throughout; respect ADRs in the area.
2. Sketch the seams the feature will be tested at. Prefer existing seams; propose new ones at the highest point possible — the ideal count is one. Confirm the seams with the user.
3. Write the PRD (template below) and publish it to the tracker with the `ready-for-agent` label.

<prd-template>

## Problem Statement
The problem, from the user's perspective.

## Solution
The solution, from the user's perspective.

## User Stories
A LONG, numbered, exhaustive list: `As an <actor>, I want <feature>, so that <benefit>`.

## Implementation Decisions
Modules built/modified, their interfaces, architectural decisions, schema changes, API contracts. No file paths or code snippets — they go stale. Exception: a prototype-produced snippet that encodes a decision more precisely than prose (state machine, schema, type shape) — trimmed to the decision-rich parts, provenance noted.

## Testing Decisions
What makes a good test (external behaviour only), which modules get tested, prior art in the codebase.

## Out of Scope

## Further Notes

</prd-template>
