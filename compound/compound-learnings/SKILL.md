---
name: compound-learnings
description: Capture a just-solved problem or durable project vocabulary as searchable documentation. Use after fixing a hard bug, finishing tricky work, or when the user says "document this" / "capture this learning".
---

# Compound Learnings

The first time you solve a problem costs research; documented, the next occurrence costs minutes. Knowledge compounds — but only if captured **while context is fresh**, so run this at the end of the session that did the work.

## 1. Extract, from the current conversation

- **The problem** — symptom as first observed, in the user's words.
- **The investigation** — what was tried, what ruled each hypothesis out, the winning one.
- **The solution** — what changed and why it works. Reference commits/PRs/ADRs by link; don't restate them.
- **The gotcha** — the non-obvious fact that made this hard. This is the payload; if you can't name one, the learning may not be worth a doc — say so instead of padding.

## 2. Write one file

`docs/solutions/<category>/<slug>.md`, category from the problem type (`build`, `runtime`, `test`, `integration`, `perf`, `tooling` — extend as needed):

```markdown
---
title: <one line>
symptoms: [<greppable phrases an agent would search when hitting this again>]
component: <module/area, CONTEXT.md vocabulary>
date: YYYY-MM-DD
---

## Problem
## Investigation
## Solution
## Gotcha
```

`symptoms` is the retrieval key — write the error messages and phrases *verbatim* as they'd appear next time.

## 3. Vocabulary side effect

If a durable domain term surfaced, add it to `CONTEXT.md` via `/domain-modeling`. Terms about the *codebase's own concepts* that don't fit a glossary go in a root `CONCEPTS.md` (create lazily): one `## Term` + a paragraph each.

## 4. Discoverability check

If `AGENTS.md` doesn't yet tell agents to search `docs/solutions/` before diagnosing, add one line saying so. That single pointer is what makes the whole store pay off.

**Done when:** the doc exists with all four sections and verbatim symptoms, vocabulary is filed, and `AGENTS.md` points at the store.
