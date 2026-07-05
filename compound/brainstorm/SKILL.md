---
name: brainstorm
description: Explore a vague or ambitious idea into right-sized requirements through collaborative dialogue. Use to brainstorm, think through scope, or decide WHAT to build before grilling the HOW. Not for executing already-specified work.
---

# Brainstorm

Answers **WHAT** to build; `/grill-with-docs` then sharpens the **HOW**. This skill implements nothing — it explores, challenges, and documents.

## Principles

- **Assess scope first** — ceremony proportional to size and ambiguity. Simple work → brief alignment; larger → a fuller contract.
- **Be a thinking partner, not a requirements extractor** — suggest alternatives, challenge assumptions, explore what-ifs.
- **Resolve product decisions here** (behaviour, scope boundaries, success criteria); keep implementation out (no libraries, schemas, endpoints) unless the idea is inherently technical.
- **YAGNI applies to carrying cost, not coding effort** — skip speculative complexity, but keep low-maintenance polish that delights.

## Interaction

One question per turn — stacked questions dilute answers. Prefer offering 3–4 genuinely distinct options to pick from; go open-ended only when the answer is inherently narrative or you'd be padding option slots. Ask the question; never narrate the form choice.

## Output

`docs/plans/<date>-<slug>.md`, marked `readiness: requirements-only`:

```markdown
## Problem      — who hurts, and how you know
## Behaviour    — what the user sees/does, as scenarios
## Scope        — in / out, explicitly
## Success      — how you'll know it worked
## Open questions
```

Short sections, brief bullets, only enough detail to support the next decision. Hand off: "ready for `/grill-with-docs` when you are."
