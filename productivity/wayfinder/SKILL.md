---
name: wayfinder
description: Plan a chunk of work too big for one agent session as a shared map of investigation tickets on the issue tracker, then resolve them one at a time until the way to the goal is clear.
---

# Wayfinder

A loose idea, too big for one session, wrapped in fog. Chart it as a **shared map** on the tracker (`docs/agents/issue-tracker.md`; absent → local-markdown tracker), then work its tickets. Domain-agnostic: engineering, course content, whatever fits.

**Refer by name.** Every map and ticket is an issue with a title; in everything the human reads, use the name (wrapping its link) — never a bare `#42`. Ids ride inside names, never stand in for them.

## The map

One issue labelled `wayfinder:map` — an **index**, not a store. A decision lives in exactly one place (its ticket); the map gists and links. Loaded once per session. Open tickets aren't listed — they're open child issues, found by query.

```markdown
## Notes
<domain; skills every session should consult; standing preferences>

## Decisions so far
- [<closed ticket title>](link) — <one-line gist>

## Fog
<see Fog of war>
```

## Tickets

Child issues of the map; body is one question sized to a single agent session (`## Question`). Each carries a `wayfinder:<type>` label:

- **research** — knowledge outside the working directory; produces a cited markdown asset.
- **prototype** — raise fidelity with a cheap concrete artifact to react to (via `/prototype`); links it.
- **grilling** — a `/grilling` + `/domain-modeling` conversation. The default.
- **task** — literal manual work with nothing to decide (moving data, provisioning). Automate what you can; otherwise hand a precise checklist. The answer records what was done and facts later tickets depend on.

**Claiming**: assign the ticket to yourself **first**, before any work — the assignee *is* the claim; open + unassigned = unclaimed. **Blocking**: the tracker's native dependency links (so the frontier renders in its UI); only a tracker without native blocking falls back to a body convention. **Frontier** = open, unblocked, unclaimed children. Answers are recorded on resolution, never in the body; assets link from the issue.

## Fog of war

Chart only what you can see. Beyond the tickets lies fog — decisions you can tell are coming but can't pin down. **Ticket when the question is already sharp** (even if blocked); **fog when you can't yet phrase it that sharply** — don't pre-slice fog into ticket-sized pieces; one patch may graduate into several tickets, or none. Resolving a ticket clears fog ahead of it, graduating what's now specifiable.

## Invocation — never resolve more than one ticket per session

**Chart** (user brings a loose idea): grill + domain-model the open decisions → create the map (Notes filled, Decisions empty, Fog sketched) → create the specifiable tickets, then wire blocking in a **second pass** (issues need ids before they can reference each other) → stop; charting is a full session.

**Work** (user brings a map, ticket optional): load the map only → pick the ticket (named, else first frontier) and **claim it** → resolve, zooming into related closed tickets on demand and invoking the skills the Notes name → post the answer as a resolution comment, close, append a gist line to Decisions-so-far → add newly-surfaced tickets (create-then-wire), graduate ripened fog (clearing it from the Fog section), fix any tickets the answer invalidated.

Expect concurrent sessions — the user may run unblocked tickets in parallel.
