---
name: code-review
description: Review changes since a fixed point (commit, branch, tag, merge-base) along two axes — Standards (repo's documented coding standards) and Spec (what the originating issue/PRD asked for). Use to review a branch, a PR, WIP changes, or "review since X".
---

Two-axis review of `git diff <fixed-point>...HEAD`, each axis a **parallel sub-agent** so they don't pollute each other's context. Tracker config: `docs/agents/issue-tracker.md`.

## 1. Pin the fixed point

Use whatever the user named; if nothing, ask. Confirm `git rev-parse <fixed-point>` resolves and the three-dot diff is non-empty — fail here, not inside two sub-agents. Note commits: `git log <fixed-point>..HEAD --oneline`.

## 2. Identify the spec source

In order: issue refs in commit messages (fetch via tracker config) → a path the user passed → a PRD under `docs/`, `specs/`, or `.scratch/` matching the branch → ask. No spec = Spec axis reports "no spec available".

## 3. Identify the standards sources

Whatever the repo documents (`CODING_STANDARDS.md`, `CONTRIBUTING.md`, …) plus the **smell baseline** below. The repo overrides the baseline; every smell is a judgement call ("possible Feature Envy"), never a hard violation; skip anything tooling enforces.

Baseline (Fowler, *Refactoring* ch.3) — *what it is → fix*: **Mysterious Name** (name doesn't reveal purpose → rename; no honest name = murky design) · **Duplicated Code** (same logic shape twice → extract) · **Feature Envy** (method reaches into another object's data → move it there) · **Data Clumps** (same fields travel together → bundle into a type) · **Primitive Obsession** (primitive standing in for a domain concept → give it a type) · **Repeated Switches** (same cascade on the same type recurs → polymorphism or one shared map) · **Shotgun Surgery** (one change forces scattered edits → gather into one module) · **Divergent Change** (one module edited for unrelated reasons → split) · **Speculative Generality** (hooks for needs the spec doesn't have → delete) · **Message Chains** (`a.b().c().d()` → hide the walk) · **Middle Man** (mostly delegates → cut it) · **Refused Bequest** (subclass ignores its inheritance → composition).

## 4. Spawn both sub-agents in parallel

One message, two Agent calls, `general-purpose` type. Each prompt carries the diff command + commit list.

- **Standards**: also the standards files and the full smell baseline (the sub-agent can't see it otherwise). Brief: "Per file/hunk: (a) documented-standard violations, citing file + rule; (b) baseline smells, named, hunk quoted. Distinguish hard violations from judgement calls; repo standards override the baseline; skip what tooling enforces. Under 400 words."
- **Spec**: also the spec contents. Brief: "Report (a) missing/partial requirements; (b) behaviour not asked for (scope creep); (c) implemented-but-wrong. Quote the spec line per finding. Under 400 words."

## 5. Aggregate

Present under `## Standards` and `## Spec`, verbatim or lightly cleaned. Do **not** merge or rerank across axes — code can pass one and fail the other, and reporting separately stops one from masking the other. End with one line: findings per axis and the worst issue *within each*.
