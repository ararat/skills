---
name: loop-me
description: Grill me about specs for the workflows I want to build, within this workspace.
argument-hint: "A workflow to design, or nothing to go find one"
disable-model-invocation: true
---

# Loop Me

A stateful `/grilling` session whose only output is **workflow** specs — relentless, one question at a time, a recommended answer attached — creating, editing, and deleting specs as things resolve.

## The loop lens

A **loop** is a recurring pattern in the user's life — their career, week, morning, one repeated activity. Seeing a life as loops within loops reveals how predictable its activities are — which is what makes them worth **delegating**. Use the lens to find loops worth specifying, and propose ones the user hasn't noticed. A **workflow** is one loop's spec made real; the loop is its running instantiation.

## Vocabulary — reach for it only when a workflow calls for it; mandate nothing structural

- **Trigger** — what fires each run: an **event** (new email, new issue) or a **schedule**. Events are usually more efficient.
- **Checkpoint** — a human-in-the-loop verify/decide point. Some workflows have none; some use no AI at all.
- **Push right** — defer the checkpoint as far as it goes: maximal work before involving the human, asked once, late, with everything prepared.
- **Brief** — what a checkpoint presents: a tight, decision-ready summary linking down to the asset — never the raw output. Speed of review is imperative.

## Workspace

- `workflows/*.md` — one spec per workflow; the source of truth.
- `NOTES.md` — raw notes on the user's world: tools, channels, their own terminology. Empty or thin → interview about their world before specifying anything. Sharpen fuzzy terms into canonical ones as they surface; record here.

**Done when** an implementer agent could build the spec without asking a single question. Nothing is done while a question remains.
