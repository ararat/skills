---
name: handoff
description: Compact the current conversation into a handoff document for another agent to pick up.
argument-hint: "What will the next session be used for?"
disable-model-invocation: true
---

Write a handoff document summarising the current conversation so a fresh agent can continue. Save to the OS temp directory — not the workspace.

- Include a "suggested skills" section naming the skills the next agent should invoke.
- Don't duplicate what's already in artifacts (PRDs, plans, ADRs, issues, commits, diffs) — reference by path or URL.
- Redact secrets and PII — API keys, passwords, anything personal.
- If the user passed arguments, treat them as the next session's focus and tailor the doc.
