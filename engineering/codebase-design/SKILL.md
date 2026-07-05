---
name: codebase-design
description: Shared vocabulary for designing deep modules. Use when designing or improving a module's interface, finding deepening opportunities, placing a seam, making code testable or AI-navigable, or when another skill needs the deep-module vocabulary.
---

# Codebase Design

Design **deep modules**: a lot of behaviour behind a small interface, at a clean seam, testable through that interface. Use these terms exactly — consistent language is the point.

## Glossary

- **Module** — anything with an interface and an implementation; scale-agnostic (function, class, package, tier-spanning slice). *Avoid*: unit, component, service.
- **Interface** — everything a caller must know to use the module correctly: signature, invariants, ordering, error modes, config, performance. *Avoid*: API, signature (type-level only).
- **Implementation** — what's inside.
- **Depth** — leverage at the interface: behaviour exercised per unit of interface learned. Deep = small interface, lots behind it. Shallow = interface nearly as complex as the implementation.
- **Seam** *(Feathers)* — where you can alter behaviour without editing in that place; where an interface lives. Placement is its own design decision. *Avoid*: boundary (collides with DDD).
- **Adapter** — a concrete thing satisfying an interface at a seam. Role, not substance.
- **Leverage** — what callers get from depth: one implementation pays back across N call sites and M tests.
- **Locality** — what maintainers get: change, bugs, and verification concentrate in one place. Fix once, fixed everywhere.

## Principles

- **Depth is a property of the interface, not the implementation.** A deep module may be internally composed of small swappable parts with **internal seams** for its own tests — they're just not part of the interface.
- **The deletion test.** Imagine deleting the module. Complexity vanishes → it was a pass-through. Complexity reappears across N callers → it was earning its keep.
- **The interface is the test surface.** Callers and tests cross the same seam; wanting to test *past* it means the module is the wrong shape.
- **One adapter = hypothetical seam; two = real.** Don't introduce a seam unless something varies across it.
- When designing an interface ask: fewer methods? simpler params? more hidden inside?

## Designing for testability

Accept dependencies, don't create them (`processOrder(order, gateway)` not `new StripeGateway()` inside). Return results, don't produce side effects (`calculateDiscount(cart): Discount` not mutating the cart). Small surface: fewer methods = fewer tests; fewer params = simpler setup.

## Deepening a cluster

To deepen shallow modules: pick the seam where variation is real, pull the scattered logic behind one interface, keep internal seams private, and **replace tests — don't layer them**: tests that crossed the old shallow interfaces are rewritten at the new deep one, not kept alongside.

## Design it twice

For a non-obvious interface, spin up 2–3 parallel sub-agents, each designing the interface a *radically* different way (different seam placement, different caller contract). Compare on depth, locality, and seam placement; steal the best parts. The first design is rarely the best — the comparison is where the insight lives.

## Rejected framings

Depth as implementation-lines/interface-lines ratio (rewards padding — use depth-as-leverage) · "interface" as the language keyword (too narrow) · "boundary" (say seam or interface).
