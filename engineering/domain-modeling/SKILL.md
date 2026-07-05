---
name: domain-modeling
description: Build and sharpen a project's domain model. Use when pinning down domain terminology or a ubiquitous language, recording an architectural decision, or when another skill needs to maintain the domain model.
---

# Domain Modeling

The *active* discipline: challenge terms, invent edge-case scenarios, and write glossary entries and decisions down the moment they crystallise. (Merely reading `CONTEXT.md` is not this skill.)

## Files

Single context: `CONTEXT.md` at root + `docs/adr/NNNN-<slug>.md`. Multiple contexts: `CONTEXT-MAP.md` at root pointing at per-context `CONTEXT.md` + `docs/adr/` directories. Create files lazily — only when there's something to write.

## During the session

- **Challenge against the glossary.** A term conflicts with `CONTEXT.md`? Call it out: "Your glossary defines 'cancellation' as X, but you mean Y — which is it?"
- **Sharpen fuzzy language.** "'Account' — the Customer or the User? Different things." Propose a canonical term.
- **Stress-test with scenarios.** Invent edge cases that force precision about the boundaries between concepts.
- **Cross-reference with code.** "Your code cancels entire Orders, but you said partial cancellation exists — which is right?"
- **Update `CONTEXT.md` inline**, the moment a term resolves ([CONTEXT-FORMAT.md](CONTEXT-FORMAT.md)). It is a glossary and nothing else — no implementation details, no spec, no scratch pad.
- **Offer ADRs sparingly** ([ADR-FORMAT.md](ADR-FORMAT.md)) — only when ALL three hold: hard to reverse, surprising without context, the result of a real trade-off. Any missing → skip.
