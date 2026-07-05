---
name: writing-great-skills
description: Reference for writing and editing skills well — the vocabulary and principles that make a skill predictable.
disable-model-invocation: true
---

# Writing Great Skills

A skill exists to wrangle determinism out of a stochastic system. **Predictability** — the agent taking the same *process* every run, not producing the same output — is the root virtue; every lever below serves it.

## Invocation — two choices, trading different costs

- **Model-invoked**: keeps a `description`, so the agent fires it autonomously and other skills can reach it. Costs **context load** — the description sits in the window every turn. Write the description with rich trigger phrasing ("Use when the user wants…, mentions…").
- **User-invoked** (`disable-model-invocation: true`): zero context load, but spends **cognitive load** — *you* are the index that must remember it exists; no other skill can reach it. The description becomes human-facing: one line, no trigger lists.

Pick model-invocation only when the agent or another skill must reach it on its own. When user-invoked skills multiply past memory, the cure is a **router skill** (like `/navigate`) that names them all.

## Writing the description

Two jobs: state what the skill is, and list the **branches** that trigger it. Every word is context load, so prune hard: front-load the skill's leading word; one trigger per branch (synonyms renaming the same branch are duplication — collapse); cut identity already in the body.

## Information hierarchy

Skills mix two content types — **steps** (ordered actions) and **reference** (rules consulted on demand) — placed on a ladder ranked by how immediately the agent needs them:

1. **In-skill step** — ends on a **completion criterion**: *checkable* (done vs not-done is decidable) and, where it matters, *exhaustive* ("every modified model accounted for", not "produce a change list"). A vague criterion invites premature completion.
2. **In-skill reference** — a flat peer-set of rules is fine, not a smell.
3. **External reference** — pushed to a linked file, loaded only when its **context pointer** fires. The pointer's *wording* decides how reliably the agent reaches it.

**Progressive disclosure** is the move down the ladder. The cleanest test is **branching**: inline what every branch needs; push behind a pointer what only some branches reach. **Co-location** decides what sits beside what: a concept's definition, rules, and caveats under one heading, not scattered.

## When to split

Each cut spends a load, so split only when it earns it. **By invocation** — a distinct leading word should trigger on its own, or another skill must reach it (costs context load for the new description). **By sequence** — when visible later steps tempt the agent to rush the current one; hiding them only works across a real context boundary (a hand-off or subagent dispatch — an inline call clears nothing).

## Pruning

One meaning, one place (**single source of truth** — changing behaviour should be a one-place edit). Check every line for relevance. Then hunt **no-ops** sentence by sentence: does this sentence change behaviour versus the default? Failing sentences get deleted whole, not trimmed.

## Leading words

A **leading word** is a compact concept already in the model's pretraining that the agent thinks with (*tracer bullet*, *fog of war*, *tight*). It serves predictability twice: in the body it anchors execution; in the description it anchors invocation — shared language between your prompts and the skill fires it more reliably. Hunt for collapses: "fast, deterministic, low-overhead" → *tight*; "a loop you believe in" → *red* (a fuzzy gate becomes a binary observable). Fewer tokens *and* a sharper hook. Assume every skill carries restatements a leading word retires.

## Failure modes

- **Premature completion** — ending a step before it's done, attention slipping to *being done*. Fix order: sharpen the completion criterion first (cheap, local); only if irreducibly fuzzy *and* you observe the rush, hide the later steps by splitting.
- **Duplication** — one meaning in two places; costs maintenance and inflates its rank on the ladder.
- **Sediment** — stale layers that settle because adding feels safe and removing feels risky. The default fate of any skill without pruning discipline.
- **Sprawl** — too long even with every line live. Cure: the ladder — disclose reference, split by branch or sequence.
- **No-op** — a line the model obeys by default; you pay load to say nothing. A weak leading word (*be thorough*) is a no-op; the fix is a stronger word (*relentless*), not a different technique.
