---
name: diagnosing-bugs
description: Diagnosis loop for hard bugs and performance regressions. Use when the user says "diagnose"/"debug this", or reports something broken, throwing, failing, or slow.
---

# Diagnosing Bugs

A discipline for hard bugs. Skip phases only when explicitly justified. Read `CONTEXT.md` and nearby ADRs first.

## Phase 1 — Build a feedback loop

**This is the skill.** A **tight** pass/fail signal that goes red on *this* bug finds the cause; everything after just consumes it. Spend disproportionate effort here. Be aggressive, creative, relentless.

Ways to construct one, roughly in order: failing test at whatever seam reaches the bug · curl/HTTP script against dev · CLI invocation diffed against a known-good snapshot · headless browser script · replay a captured trace through the code path in isolation · throwaway harness (one service, mocked deps, one function call) · property/fuzz loop (1000 random inputs) · bisection harness for `git bisect run` · differential loop (old vs new, diff outputs) · HITL bash script driving a human (`scripts/hitl-loop.template.sh`) — last resort.

**Tighten it**: faster (cache setup, narrow scope), sharper (assert the exact symptom, not "didn't crash"), deterministic (pin time, seed RNG, isolate FS). A 2-second deterministic loop is a superpower. **Non-deterministic bugs**: raise the reproduction rate (loop 100×, parallelise, stress, inject sleeps) until debuggable.

**Can't build one?** Stop and say so. List what you tried; ask for a reproducing environment, a captured artifact (HAR, logs, core dump, recording), or permission to instrument. Do NOT hypothesise without a loop.

**Done when** you can name **one command** you have already run (paste invocation + output) that is: red-capable (asserts the user's exact symptom), deterministic, fast (seconds), agent-runnable. Reading code to build a theory before this command exists is the exact failure this skill prevents.

## Phase 2 — Reproduce + minimise

Run the loop; watch it go red. Confirm it's the failure the *user* described (wrong bug = wrong fix) and capture the exact symptom. Then shrink to the **smallest scenario that still goes red** — cut inputs, callers, config one at a time, re-running after each cut. Done when every remaining element is load-bearing.

## Phase 3 — Hypothesise

Generate **3–5 ranked, falsifiable hypotheses** before testing any (single-hypothesis anchors). Format: "If X is the cause, then changing Y makes the bug disappear." Can't state the prediction? It's a vibe — discard. Show the ranked list to the user (they re-rank instantly with domain knowledge); don't block if they're AFK.

## Phase 4 — Instrument

Each probe maps to one prediction; change one variable at a time. Prefer debugger/REPL > targeted logs at the boundaries that distinguish hypotheses > never "log everything and grep". **Tag every debug log** with a unique prefix (`[DEBUG-a4f2]`) so cleanup is one grep. **Perf regressions**: logs are usually wrong — baseline measurement first (profiler, timing harness, query plan), then bisect.

## Phase 5 — Fix + regression test

Write the regression test **before the fix** — but only at a **correct seam**, one that exercises the real bug pattern at the call site. A too-shallow seam gives false confidence; **if no correct seam exists, that itself is the finding** — document it and flag for Phase 6. Otherwise: minimised repro → failing test → watch it fail → fix → watch it pass → re-run the Phase 1 loop against the original scenario.

## Phase 6 — Cleanup + post-mortem

- [ ] Original repro no longer reproduces (re-run the loop)
- [ ] Regression test passes (or seam absence documented)
- [ ] All `[DEBUG-…]` instrumentation removed (grep the prefix)
- [ ] Throwaway harnesses deleted
- [ ] The winning hypothesis stated in the commit/PR message

Then ask: **what would have prevented this?** Architectural answers (no test seam, tangled callers) hand off to `/improve-codebase-architecture` — after the fix is in, when you know most. Hard-won diagnosis? `/compound-learnings`.
