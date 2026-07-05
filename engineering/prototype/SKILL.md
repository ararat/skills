---
name: prototype
description: Build a throwaway prototype to answer a design question. Use to sanity-check whether a state model or logic feels right, or to explore what a UI should look like.
---

# Prototype

Throwaway code that answers a question. The question decides the shape — getting the branch wrong wastes the whole prototype. Ambiguous and user unreachable? Match the surrounding code (backend module → logic; page/component → UI) and state the assumption at the top.

## Branch: logic — "does this state model feel right?"

A tiny interactive terminal app that pushes the state machine through cases hard to reason about on paper. Number the available actions each turn; after every action, pretty-print the full state — one field per line, **bold** names, dim secondary context (ANSI escapes are fine: `\x1b[1m` bold, `\x1b[2m` dim, `\x1b[0m` reset). Hard-code fixture data; the state transitions are the thing under test, nothing else.

## Branch: UI — "what should this look like?"

Several **radically different** variations of the same screen on a single route, switchable via a URL search param, with a floating bottom bar to flip between them. Obey the project's routing conventions. Real-looking fixture data (never lorem ipsum); differences should be structural — layout, hierarchy, interaction model — not palette swaps.

## Rules for both

1. **Throwaway from day one, marked as such.** Near the code it prototypes for; named so a casual reader sees it's not production.
2. **One command to run**, via the project's existing task runner.
3. **No persistence** — state in memory. If the question is explicitly about a DB, use a scratch one named "PROTOTYPE — wipe me".
4. **Skip the polish.** No tests, no error handling beyond runnable, no abstractions.
5. **Surface the state** after every action or variant switch.
6. **Delete or absorb when done.** The *answer* is the only keepable part — capture it durably (commit message, ADR, issue, `NOTES.md` beside the prototype) with the question it answered, then delete the code.
