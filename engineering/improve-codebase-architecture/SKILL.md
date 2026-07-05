---
name: improve-codebase-architecture
description: Scan a codebase for deepening opportunities, present them as a visual HTML report, then grill through whichever one the user picks.
disable-model-invocation: true
---

# Improve Codebase Architecture

Surface architectural friction and propose **deepening opportunities** — refactors turning shallow modules into deep ones, for testability and AI-navigability. Speak `/codebase-design` vocabulary exactly (module, interface, depth, seam, adapter, leverage, locality) and the domain names in `CONTEXT.md`; ADRs record decisions not to re-litigate.

## 1. Explore

Read `CONTEXT.md` and relevant ADRs, then walk the codebase with an Explore sub-agent. Hunt friction organically: understanding one concept requires bouncing between many small modules · interfaces nearly as complex as their implementations · pure functions extracted "for testability" while the bugs hide in how they're called · coupling leaking across seams · code untestable through its current interface. Apply the **deletion test** to anything suspect — "deleting it would concentrate complexity" is the signal.

## 2. Present candidates as an HTML report

Write a self-contained HTML file to `$TMPDIR` (fallback `/tmp`) as `architecture-review-<timestamp>.html`; open it (`xdg-open`/`open`/`start`) and tell the user the path. Tailwind via CDN for layout; Mermaid via CDN for graph-shaped relationships (call graphs, dependencies, sequences); hand-built divs/SVG for editorial visuals (mass diagrams, collapse animations). Per candidate, a card: **Files · Problem · Solution (plain English) · Benefits (locality + leverage + how tests improve) · Before/After diagram, side by side · Recommendation badge** (`Strong` / `Worth exploring` / `Speculative`). If a candidate contradicts an ADR, surface it only when the friction warrants reopening, with a warning callout naming the ADR. End with a **Top recommendation**.

Do NOT propose interfaces yet. Ask: "Which of these would you like to explore?"

## 3. Grilling loop

On a pick, run `/grilling` through the design tree — constraints, the deepened module's shape, what sits behind the seam, which tests survive. Run `/domain-modeling` inline: new concept named → add to `CONTEXT.md`; fuzzy term sharpened → update it; candidate rejected for a load-bearing reason → offer an ADR ("so future reviews don't re-suggest it" — skip ephemeral reasons); alternative interfaces wanted → `/codebase-design`'s design-it-twice pattern.
