---
name: tdd
description: Test-driven development. Use when the user wants to build features or fix bugs test-first, mentions "red-green-refactor", or wants integration tests.
---

# TDD

The red → green loop, producing tests worth keeping. Read `CONTEXT.md` (if present) so test names match domain language; respect ADRs in the area.

## Seams — where tests go

A **seam** is the public boundary you test at. Tests live at seams, never against internals. **Test only at pre-agreed seams**: before any test, write down the seams under test and confirm them with the user — that's how effort lands on critical paths instead of every edge case.

## What a good test is

Verifies behaviour through the public interface; reads like a specification ("user can checkout with valid cart"); survives refactors; one logical assertion. Expected values come from an independent source of truth (a known-good literal, a worked example, the spec) — never recomputed the way the code computes them.

## Mocking

Mock at **system boundaries** only: external APIs, time/randomness, sometimes DB and filesystem (prefer a test DB). Never mock your own modules or internal collaborators. Design boundaries for mockability: inject dependencies, return results instead of producing side effects.

## Anti-patterns

- **Implementation-coupled** — mocks internals, tests private methods, or asserts through a side channel. Tell: breaks on refactor with behaviour unchanged.
- **Tautological** — the assertion recomputes the expected value the way the code does; passes by construction.
- **Horizontal slicing** — all tests first, then all implementation. Bulk tests verify *imagined* behaviour. Work in **vertical slices**: one test → one implementation → repeat, each a **tracer bullet** informed by the last cycle.

## Rules of the loop

- **Red before green.** Failing test first, then only enough code to pass. No speculative features.
- **One slice at a time.** One seam, one test, one minimal implementation per cycle.
- **Refactoring is not part of the loop** — it belongs to review (`/code-review`, `/simplify-code`).
